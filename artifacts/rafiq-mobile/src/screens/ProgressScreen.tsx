import React, { useCallback, useState } from 'react';
import {
  ActivityIndicator,
  ScrollView,
  StyleSheet,
  Text,
  TouchableOpacity,
  View,
} from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { LinearGradient } from 'expo-linear-gradient';
import { Ionicons } from '@expo/vector-icons';
import { useFocusEffect } from '@react-navigation/native';
import * as Haptics from 'expo-haptics';
import { RAFIQ_COLORS, RAFIQ_GRADIENT } from '../theme/colors';
import { apiFetch } from '../config/api';
import {
  getCachedJson,
  getCompletedLessonIds,
  setCachedJson,
} from '../storage/offlineCache';

interface ExamQuestion {
  id: number;
  lessonTitle: string;
  question: string;
  choices?: unknown;
}

interface ExamAttemptRecord {
  id: string;
  subjectName: string;
  grade: number;
  score: number;
  total: number;
  date: string;
}

const EXAM_SUBJECTS: Record<'9' | '12', Array<{ code: string; name: string }>> = {
  '9': [
    { code: 'mathematics', name: 'الرياضيات' },
    { code: 'science', name: 'العلوم' },
    { code: 'arabic', name: 'اللغة العربية' },
    { code: 'english', name: 'English' },
    { code: 'islamic', name: 'التربية الإسلامية' },
    { code: 'history', name: 'التاريخ' },
    { code: 'geography', name: 'الجغرافيا' },
  ],
  '12': [
    { code: 'mathematics', name: 'الرياضيات' },
    { code: 'physics', name: 'الفيزياء' },
    { code: 'chemistry', name: 'الكيمياء' },
    { code: 'biology', name: 'الأحياء' },
    { code: 'english', name: 'English' },
    { code: 'nahw', name: 'النحو والصرف' },
    { code: 'quran', name: 'القرآن الكريم' },
  ],
};

function extractChoiceText(c: unknown): string {
  if (typeof c === 'string' || typeof c === 'number') return String(c).trim();
  if (c && typeof c === 'object') {
    const obj = c as Record<string, unknown>;
    return String(obj.text ?? obj.label ?? obj.value ?? '').trim();
  }
  return '';
}

export function ProgressScreen() {
  const [completedCount, setCompletedCount] = useState(0);
  const [history, setHistory] = useState<ExamAttemptRecord[]>([]);

  const [grade, setGrade] = useState<'9' | '12'>('9');
  const [subjectCode, setSubjectCode] = useState('mathematics');
  const [questions, setQuestions] = useState<ExamQuestion[]>([]);
  const [loadingExam, setLoadingExam] = useState(false);
  const [currentIdx, setCurrentIdx] = useState(0);
  const [answers, setAnswers] = useState<Record<number, number>>({});
  const [finished, setFinished] = useState(false);

  useFocusEffect(
    useCallback(() => {
      getCompletedLessonIds().then((ids) => setCompletedCount(ids.length));
      getCachedJson<ExamAttemptRecord[]>('exam_history').then((list) => {
        if (Array.isArray(list)) setHistory(list);
      });
    }, [])
  );

  const subjects = EXAM_SUBJECTS[grade];
  const activeSubject = subjects.find((s) => s.code === subjectCode) ?? subjects[0];

  const startExam = async () => {
    setLoadingExam(true);
    setFinished(false);
    setAnswers({});
    setCurrentIdx(0);
    try {
      const res = await apiFetch<{ exercises: ExamQuestion[] }>(
        `/api/lessons/subject-exercises?subjectCode=${activeSubject.code}&grade=${grade}&limit=8`
      );
      setQuestions(res.exercises ?? []);
    } catch {
      setQuestions([]);
    } finally {
      setLoadingExam(false);
    }
  };

  const finishExam = async () => {
    const answeredCount = Object.keys(answers).length;
    const record: ExamAttemptRecord = {
      id: Date.now().toString(),
      subjectName: activeSubject.name,
      grade: Number(grade),
      score: answeredCount,
      total: questions.length,
      date: new Date().toLocaleDateString('ar-YE'),
    };
    const nextHistory = [record, ...history].slice(0, 10);
    setHistory(nextHistory);
    await setCachedJson('exam_history', nextHistory);
    Haptics.notificationAsync(Haptics.NotificationFeedbackType.Success).catch(() => {});
    setFinished(true);
  };

  const currentQ = questions[currentIdx];

  return (
    <SafeAreaView style={styles.safeArea} edges={['top']}>
      <LinearGradient
        colors={[...RAFIQ_GRADIENT]}
        start={{ x: 0, y: 0 }}
        end={{ x: 1, y: 1 }}
        style={styles.header}
      >
        <Text style={styles.headerTitle}>إنجازي والاختبارات الوزارية</Text>
        <Text style={styles.headerSubtitle}>
          تابع تقدمك وتدرّب على نماذج الأسئلة الوزارية الحقيقية
        </Text>
      </LinearGradient>

      <ScrollView
        style={styles.flexOne}
        contentContainerStyle={{ padding: 14, gap: 14, paddingBottom: 32 }}
      >
        {/* Stats Summary */}
        <View style={styles.statsGrid}>
          <View style={styles.statCard}>
            <Ionicons name="checkmark-done-circle" size={26} color={RAFIQ_COLORS.emerald} />
            <Text style={styles.statValue}>{completedCount}</Text>
            <Text style={styles.statLabel}>درس مكتمل</Text>
          </View>
          <View style={styles.statCard}>
            <Ionicons name="ribbon" size={26} color={RAFIQ_COLORS.amber} />
            <Text style={styles.statValue}>{history.length}</Text>
            <Text style={styles.statLabel}>اختبار منجز</Text>
          </View>
        </View>

        {/* Ministerial Simulator */}
        <View style={styles.card}>
          <Text style={styles.cardTitle}>محاكي الاختبارات الوزارية (اختبر نفسك)</Text>

          {questions.length === 0 ? (
            <>
              <View style={styles.gradeRow}>
                {(['9', '12'] as const).map((g) => (
                  <TouchableOpacity
                    key={g}
                    onPress={() => {
                      setGrade(g);
                      setSubjectCode(EXAM_SUBJECTS[g][0].code);
                    }}
                    style={[styles.gradeBtn, grade === g && styles.gradeBtnActive]}
                  >
                    <Text
                      style={[
                        styles.gradeBtnText,
                        grade === g && styles.gradeBtnTextActive,
                      ]}
                    >
                      {g === '9' ? 'الصف التاسع' : 'الثالث الثانوي'}
                    </Text>
                  </TouchableOpacity>
                ))}
              </View>

              <ScrollView
                horizontal
                showsHorizontalScrollIndicator={false}
                contentContainerStyle={{ gap: 8, paddingVertical: 8 }}
              >
                {subjects.map((s) => {
                  const active = s.code === activeSubject.code;
                  return (
                    <TouchableOpacity
                      key={s.code}
                      onPress={() => setSubjectCode(s.code)}
                      style={[styles.subPill, active && styles.subPillActive]}
                    >
                      <Text
                        style={[
                          styles.subPillText,
                          active && styles.subPillTextActive,
                        ]}
                      >
                        {s.name}
                      </Text>
                    </TouchableOpacity>
                  );
                })}
              </ScrollView>

              <TouchableOpacity
                activeOpacity={0.85}
                onPress={startExam}
                disabled={loadingExam}
                style={styles.startBtn}
              >
                {loadingExam ? (
                  <ActivityIndicator size="small" color="#ffffff" />
                ) : (
                  <>
                    <Ionicons name="play" size={18} color="#ffffff" />
                    <Text style={styles.startBtnText}>
                      بدء اختبار {activeSubject.name}
                    </Text>
                  </>
                )}
              </TouchableOpacity>
            </>
          ) : finished ? (
            <View style={styles.resultBox}>
              <Ionicons name="trophy" size={44} color={RAFIQ_COLORS.amber} />
              <Text style={styles.resultTitle}>أحسنت! أنهيت الاختبار</Text>
              <Text style={styles.resultSub}>
                أجبت على {Object.keys(answers).length} من أصل {questions.length} أسئلة في {activeSubject.name}
              </Text>
              <TouchableOpacity
                onPress={() => setQuestions([])}
                style={styles.startBtn}
              >
                <Text style={styles.startBtnText}>اختبار جديد</Text>
              </TouchableOpacity>
            </View>
          ) : currentQ ? (
            <View style={{ gap: 10 }}>
              <View style={styles.qHeader}>
                <Text style={styles.qCounter}>
                  سؤال {currentIdx + 1} من {questions.length}
                </Text>
                <Text style={styles.qLesson} numberOfLines={1}>
                  {currentQ.lessonTitle}
                </Text>
              </View>
              <Text style={styles.qText}>{currentQ.question}</Text>

              {(Array.isArray(currentQ.choices) ? currentQ.choices : [])
                .map(extractChoiceText)
                .filter(Boolean)
                .map((txt, cIdx) => {
                  const picked = answers[currentQ.id] === cIdx;
                  return (
                    <TouchableOpacity
                      key={cIdx}
                      onPress={() => {
                        Haptics.selectionAsync().catch(() => {});
                        setAnswers((prev) => ({ ...prev, [currentQ.id]: cIdx }));
                      }}
                      style={[styles.choiceBtn, picked && styles.choiceBtnPicked]}
                    >
                      <Text
                        style={[
                          styles.choiceText,
                          picked && styles.choiceTextPicked,
                        ]}
                      >
                        {txt}
                      </Text>
                    </TouchableOpacity>
                  );
                })}

              <View style={styles.navRow}>
                <TouchableOpacity
                  onPress={() => setCurrentIdx((i) => Math.max(0, i - 1))}
                  disabled={currentIdx === 0}
                  style={styles.navSecondary}
                >
                  <Text style={styles.navSecondaryText}>السابق</Text>
                </TouchableOpacity>
                {currentIdx + 1 < questions.length ? (
                  <TouchableOpacity
                    onPress={() => setCurrentIdx((i) => i + 1)}
                    style={styles.navPrimary}
                  >
                    <Text style={styles.navPrimaryText}>التالي</Text>
                  </TouchableOpacity>
                ) : (
                  <TouchableOpacity onPress={finishExam} style={styles.navFinish}>
                    <Text style={styles.navPrimaryText}>إنهاء الاختبار</Text>
                  </TouchableOpacity>
                )}
              </View>
            </View>
          ) : null}
        </View>

        {/* Recent Exam History */}
        {history.length > 0 && (
          <View style={styles.card}>
            <Text style={styles.cardTitle}>سجل اختباراتك الأخيرة</Text>
            {history.map((h) => (
              <View key={h.id} style={styles.historyRow}>
                <View>
                  <Text style={styles.historySub}>
                    {h.subjectName} (الصف {h.grade})
                  </Text>
                  <Text style={styles.historyDate}>{h.date}</Text>
                </View>
                <View style={styles.historyScore}>
                  <Text style={styles.historyScoreText}>
                    {h.score} / {h.total}
                  </Text>
                </View>
              </View>
            ))}
          </View>
        )}
      </ScrollView>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  safeArea: { flex: 1, backgroundColor: RAFIQ_COLORS.background },
  flexOne: { flex: 1 },
  header: { paddingHorizontal: 16, paddingTop: 12, paddingBottom: 16 },
  headerTitle: { fontSize: 19, fontWeight: '800', color: '#ffffff' },
  headerSubtitle: { fontSize: 12, color: '#e0f2fe', marginTop: 2 },
  statsGrid: { flexDirection: 'row', gap: 10 },
  statCard: {
    flex: 1,
    backgroundColor: '#ffffff',
    borderRadius: 16,
    padding: 14,
    alignItems: 'center',
    borderWidth: 1,
    borderColor: RAFIQ_COLORS.border,
  },
  statValue: {
    fontSize: 22,
    fontWeight: '800',
    color: RAFIQ_COLORS.textPrimary,
    marginTop: 4,
  },
  statLabel: { fontSize: 12, color: RAFIQ_COLORS.textSecondary, fontWeight: '700' },
  card: {
    backgroundColor: '#ffffff',
    borderRadius: 16,
    padding: 15,
    borderWidth: 1,
    borderColor: RAFIQ_COLORS.border,
    gap: 10,
  },
  cardTitle: { fontSize: 15.5, fontWeight: '800', color: RAFIQ_COLORS.primary },
  gradeRow: { flexDirection: 'row', gap: 8 },
  gradeBtn: {
    flex: 1,
    paddingVertical: 8,
    borderRadius: 10,
    backgroundColor: '#f1f5f9',
    alignItems: 'center',
  },
  gradeBtnActive: { backgroundColor: RAFIQ_COLORS.primary },
  gradeBtnText: { fontSize: 12.5, fontWeight: '700', color: RAFIQ_COLORS.textSecondary },
  gradeBtnTextActive: { color: '#ffffff' },
  subPill: {
    paddingHorizontal: 12,
    paddingVertical: 6,
    borderRadius: 999,
    backgroundColor: '#f1f5f9',
    borderWidth: 1,
    borderColor: RAFIQ_COLORS.border,
  },
  subPillActive: {
    backgroundColor: RAFIQ_COLORS.primarySoft,
    borderColor: RAFIQ_COLORS.primary,
  },
  subPillText: { fontSize: 12, fontWeight: '700', color: RAFIQ_COLORS.textSecondary },
  subPillTextActive: { color: RAFIQ_COLORS.primary },
  startBtn: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'center',
    gap: 8,
    backgroundColor: RAFIQ_COLORS.primary,
    paddingVertical: 12,
    borderRadius: 12,
  },
  startBtnText: { color: '#ffffff', fontSize: 14, fontWeight: '800' },
  qHeader: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
  },
  qCounter: { fontSize: 12, fontWeight: '800', color: RAFIQ_COLORS.primary },
  qLesson: { flex: 1, fontSize: 11.5, color: RAFIQ_COLORS.textMuted, textAlign: 'left' },
  qText: { fontSize: 14.5, fontWeight: '800', color: RAFIQ_COLORS.textPrimary, lineHeight: 22 },
  choiceBtn: {
    padding: 11,
    borderRadius: 10,
    backgroundColor: '#f8fafc',
    borderWidth: 1,
    borderColor: RAFIQ_COLORS.border,
  },
  choiceBtnPicked: {
    backgroundColor: RAFIQ_COLORS.primarySoft,
    borderColor: RAFIQ_COLORS.primary,
  },
  choiceText: { fontSize: 13.5, fontWeight: '600', color: RAFIQ_COLORS.textPrimary },
  choiceTextPicked: { color: RAFIQ_COLORS.primary, fontWeight: '800' },
  navRow: { flexDirection: 'row', gap: 10, marginTop: 6 },
  navSecondary: {
    flex: 1,
    paddingVertical: 10,
    borderRadius: 10,
    backgroundColor: '#f1f5f9',
    alignItems: 'center',
  },
  navSecondaryText: { fontSize: 13, fontWeight: '700', color: RAFIQ_COLORS.textSecondary },
  navPrimary: {
    flex: 1,
    paddingVertical: 10,
    borderRadius: 10,
    backgroundColor: RAFIQ_COLORS.primary,
    alignItems: 'center',
  },
  navFinish: {
    flex: 1,
    paddingVertical: 10,
    borderRadius: 10,
    backgroundColor: RAFIQ_COLORS.emerald,
    alignItems: 'center',
  },
  navPrimaryText: { fontSize: 13, fontWeight: '800', color: '#ffffff' },
  resultBox: { alignItems: 'center', gap: 10, paddingVertical: 12 },
  resultTitle: { fontSize: 18, fontWeight: '800', color: RAFIQ_COLORS.textPrimary },
  resultSub: { fontSize: 13.5, color: RAFIQ_COLORS.textSecondary, textAlign: 'center' },
  historyRow: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    paddingVertical: 8,
    borderTopWidth: 1,
    borderTopColor: RAFIQ_COLORS.border,
  },
  historySub: { fontSize: 13.5, fontWeight: '700', color: RAFIQ_COLORS.textPrimary },
  historyDate: { fontSize: 11.5, color: RAFIQ_COLORS.textMuted },
  historyScore: {
    backgroundColor: RAFIQ_COLORS.emeraldLight,
    paddingHorizontal: 10,
    paddingVertical: 4,
    borderRadius: 999,
  },
  historyScoreText: { fontSize: 12.5, fontWeight: '800', color: RAFIQ_COLORS.emerald },
});
