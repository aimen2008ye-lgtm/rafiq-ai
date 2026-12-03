import React, { useEffect, useRef, useState } from 'react';
import {
  ActivityIndicator,
  FlatList,
  KeyboardAvoidingView,
  Platform,
  ScrollView,
  StyleSheet,
  Text,
  TextInput,
  TouchableOpacity,
  View,
} from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { LinearGradient } from 'expo-linear-gradient';
import { Ionicons } from '@expo/vector-icons';
import { NativeStackScreenProps } from '@react-navigation/native-stack';
import { RAFIQ_COLORS, RAFIQ_GRADIENT } from '../theme/colors';
import { apiFetch } from '../config/api';
import {
  getCachedJson,
  markLessonCompletedLocally,
  setCachedJson,
} from '../storage/offlineCache';
import { MarkdownText } from '../components/MarkdownText';
import type { CurriculumStackParamList } from '../navigation/RootNavigator';

type Props = NativeStackScreenProps<CurriculumStackParamList, 'LessonExplain'>;

interface LessonDetailPayload {
  lesson: {
    id: number;
    title: string;
    learningObjectives?: string | null;
    content?: string | null;
  };
  sections: Array<{
    id: number;
    title: string;
    content: string;
    sortOrder: number;
  }>;
  examples: Array<{
    id: number;
    title?: string | null;
    problem: string;
    solution: string;
    explanation?: string | null;
  }>;
  exercises: Array<{
    id: number;
    question: string;
    choices?: unknown;
    correctAnswer?: unknown;
    explanation?: string | null;
  }>;
}

interface DialogueMessage {
  id: string;
  role: 'user' | 'assistant';
  content: string;
  suggestedActions?: Array<{ label: string; prompt: string }>;
}

function extractChoiceText(c: unknown): string {
  if (typeof c === 'string' || typeof c === 'number') return String(c).trim();
  if (c && typeof c === 'object') {
    const obj = c as Record<string, unknown>;
    return String(obj.text ?? obj.label ?? obj.value ?? '').trim();
  }
  return '';
}

const STAGE_LABELS = ['١. الأساسيات', '٢. القوانين', '٣. الوزاري', '٤. التدريب'];

export function LessonExplainScreen({ route, navigation }: Props) {
  const { lessonId, lessonTitle, subjectName } = route.params;

  const [tab, setTab] = useState<'explain' | 'book'>('explain');
  const [detail, setDetail] = useState<LessonDetailPayload | null>(null);
  const [loadingLesson, setLoadingLesson] = useState(true);
  const [isOfflineCache, setIsOfflineCache] = useState(false);

  const [activeStage, setActiveStage] = useState(1);
  const [hasStarted, setHasStarted] = useState(false);
  const [conversationId, setConversationId] = useState<number | null>(null);
  const [dialogue, setDialogue] = useState<DialogueMessage[]>([]);
  const [inputText, setInputText] = useState('');
  const [isSending, setIsSending] = useState(false);
  const [selectedAnswers, setSelectedAnswers] = useState<Record<number, number>>({});
  const [isCompleted, setIsCompleted] = useState(false);

  const listRef = useRef<FlatList<DialogueMessage>>(null);

  useEffect(() => {
    let active = true;
    const cacheKey = `lesson_detail_${lessonId}`;

    async function load() {
      setLoadingLesson(true);
      try {
        const res = await apiFetch<LessonDetailPayload>(`/api/lessons/${lessonId}`);
        if (!active) return;
        setDetail(res);
        setIsOfflineCache(false);
        await setCachedJson(cacheKey, res);
      } catch {
        const cached = await getCachedJson<LessonDetailPayload>(cacheKey);
        if (active && cached) {
          setDetail(cached);
          setIsOfflineCache(true);
        }
      } finally {
        if (active) setLoadingLesson(false);
      }
    }
    load();

    const currentTitle = lessonTitle;
    setDialogue([
      {
        id: 'welcome',
        role: 'assistant',
        content: `أهلاً بك في **«اشرح لي رفيق»**.\nلقد اخترت درس: «**${currentTitle}**».\n\nسنتناول الدرس معاً عبر **٤ مراحل متدرجة** حتى تتقنه تماماً.\nاضغط على **«ابدأ بالشرح»** أو اكتب لي سؤالك لننطلق!`,
        suggestedActions: [
          { label: 'ابدأ بالشرح', prompt: 'ابدأ بالشرح' },
          { label: 'أهداف الدرس أولاً', prompt: 'مراجعة سريعة لأهداف الدرس' },
        ],
      },
    ]);

    return () => {
      active = false;
    };
  }, [lessonId, lessonTitle]);

  const sendExplainMessage = async (customText?: string) => {
    const text = (customText ?? inputText).trim();
    if (!text || isSending) return;

    const userMsg: DialogueMessage = {
      id: Date.now().toString(),
      role: 'user',
      content: text,
    };

    const nextHistory = [...dialogue, userMsg].slice(-8).map((m) => ({
      role: m.role,
      content: m.content,
    }));

    setDialogue((prev) => [...prev, userMsg]);
    if (!customText) setInputText('');
    setIsSending(true);

    const isNegation =
      text === 'لا' ||
      text.startsWith('لا ') ||
      text.includes('ليست') ||
      text.includes('ما فهمت') ||
      text.includes('مافهمت') ||
      text.includes('لم أفهم') ||
      text.includes('أعد') ||
      text.includes('بسط') ||
      text.includes('وضح');

    if (!hasStarted && (text.includes('ابدأ') || text === 'نعم')) {
      setHasStarted(true);
      setActiveStage(1);
    } else if (!isNegation && hasStarted) {
      if (text.includes('المرحلة الثانية') || (activeStage === 1 && text.includes('فهمت'))) {
        setActiveStage(2);
      } else if (text.includes('المرحلة الثالثة') || (activeStage === 2 && text.includes('فهمت'))) {
        setActiveStage(3);
      } else if (text.includes('التدريب') || text.includes('المرحلة الرابعة')) {
        setActiveStage(4);
      }
    }

    try {
      const res = await apiFetch<{
        reply: string;
        conversationId?: number;
        suggestedActions?: Array<{ label: string; prompt: string }>;
      }>('/api/ai/chat', {
        method: 'POST',
        body: JSON.stringify({
          message: text,
          lessonId,
          conversationId,
          mode: 'explain',
          conversationHistory: nextHistory,
        }),
      });

      if (res.conversationId) setConversationId(res.conversationId);

      setDialogue((prev) => [
        ...prev,
        {
          id: (Date.now() + 1).toString(),
          role: 'assistant',
          content: res.reply,
          suggestedActions: res.suggestedActions ?? [],
        },
      ]);
    } catch {
      setDialogue((prev) => [
        ...prev,
        {
          id: (Date.now() + 1).toString(),
          role: 'assistant',
          content:
            'تعذر الاتصال بالخادم حالياً. يمكنك تصفح **«محتوى الدرس والتدريب»** من التبويب العلوي أوفلاين!',
        },
      ]);
    } finally {
      setIsSending(false);
    }
  };

  const handleMarkCompleted = async () => {
    await markLessonCompletedLocally(lessonId);
    setIsCompleted(true);
  };

  return (
    <SafeAreaView style={styles.safeArea} edges={['top']}>
      {/* Top Native Header */}
      <LinearGradient
        colors={[...RAFIQ_GRADIENT]}
        start={{ x: 0, y: 0 }}
        end={{ x: 1, y: 1 }}
        style={styles.header}
      >
        <View style={styles.headerTop}>
          <TouchableOpacity
            onPress={() => navigation.goBack()}
            style={styles.backBtn}
          >
            <Ionicons name="arrow-forward" size={20} color="#ffffff" />
          </TouchableOpacity>
          <View style={styles.headerTitles}>
            <Text style={styles.subjectLabel}>{subjectName}</Text>
            <Text style={styles.lessonTitle} numberOfLines={1}>
              {detail?.lesson?.title || lessonTitle}
            </Text>
          </View>
          {isOfflineCache && (
            <View style={styles.offlineBadge}>
              <Text style={styles.offlineBadgeText}>أوفلاين</Text>
            </View>
          )}
        </View>

        {/* 4-Stage Stepper */}
        <View style={styles.stagesRow}>
          {STAGE_LABELS.map((label, idx) => {
            const num = idx + 1;
            const active = activeStage === num;
            const passed = activeStage > num;
            return (
              <View
                key={num}
                style={[
                  styles.stagePill,
                  active && styles.stagePillActive,
                  passed && styles.stagePillPassed,
                ]}
              >
                <Text
                  style={[
                    styles.stagePillText,
                    (active || passed) && styles.stagePillTextActive,
                  ]}
                >
                  {label}
                </Text>
              </View>
            );
          })}
        </View>
      </LinearGradient>

      {/* Sub-Tabs */}
      <View style={styles.subTabBar}>
        <TouchableOpacity
          onPress={() => setTab('explain')}
          style={[styles.subTab, tab === 'explain' && styles.subTabActive]}
        >
          <Text
            style={[
              styles.subTabText,
              tab === 'explain' && styles.subTabTextActive,
            ]}
          >
            اشرح لي رفيق
          </Text>
        </TouchableOpacity>
        <TouchableOpacity
          onPress={() => setTab('book')}
          style={[styles.subTab, tab === 'book' && styles.subTabActive]}
        >
          <Text
            style={[
              styles.subTabText,
              tab === 'book' && styles.subTabTextActive,
            ]}
          >
            محتوى الدرس والتدريب
          </Text>
        </TouchableOpacity>
      </View>

      {tab === 'explain' ? (
        <KeyboardAvoidingView
          style={styles.chatFlex}
          behavior={Platform.OS === 'ios' ? 'padding' : undefined}
        >
          <FlatList
            ref={listRef}
            data={dialogue}
            keyExtractor={(item) => item.id}
            contentContainerStyle={styles.chatList}
            onContentSizeChange={() =>
              listRef.current?.scrollToEnd({ animated: true })
            }
            renderItem={({ item }) => {
              const isUser = item.role === 'user';
              return (
                <View
                  style={[
                    styles.bubbleWrap,
                    isUser ? styles.bubbleWrapUser : styles.bubbleWrapBot,
                  ]}
                >
                  <View
                    style={[
                      styles.bubble,
                      isUser ? styles.bubbleUser : styles.bubbleBot,
                    ]}
                  >
                    <MarkdownText content={item.content} isUser={isUser} />
                  </View>

                  {!isUser &&
                    item.suggestedActions &&
                    item.suggestedActions.length > 0 && (
                      <View style={styles.actionsWrap}>
                        {item.suggestedActions.map((act, i) => (
                          <TouchableOpacity
                            key={i}
                            activeOpacity={0.8}
                            onPress={() => sendExplainMessage(act.prompt)}
                            style={styles.actionChip}
                          >
                            <Text style={styles.actionChipText}>
                              {act.label}
                            </Text>
                          </TouchableOpacity>
                        ))}
                      </View>
                    )}
                </View>
              );
            }}
            ListFooterComponent={
              isSending ? (
                <View style={styles.typingRow}>
                  <ActivityIndicator size="small" color={RAFIQ_COLORS.primary} />
                  <Text style={styles.typingText}>رفيق يجهز التوضيح...</Text>
                </View>
              ) : undefined
            }
          />

          <View style={styles.inputBar}>
            <TextInput
              value={inputText}
              onChangeText={setInputText}
              placeholder="اكتب إجابتك أو النقطة التي لم تفهمها..."
              placeholderTextColor={RAFIQ_COLORS.textMuted}
              style={styles.textInput}
              multiline
              textAlign="right"
            />
            <TouchableOpacity
              onPress={() => sendExplainMessage()}
              disabled={!inputText.trim() || isSending}
              style={[
                styles.sendBtn,
                (!inputText.trim() || isSending) && styles.sendBtnDisabled,
              ]}
            >
              <Ionicons name="send" size={18} color="#ffffff" />
            </TouchableOpacity>
          </View>
        </KeyboardAvoidingView>
      ) : (
        <ScrollView
          style={styles.bookScroll}
          contentContainerStyle={styles.bookContent}
        >
          {loadingLesson ? (
            <ActivityIndicator
              size="large"
              color={RAFIQ_COLORS.primary}
              style={{ marginTop: 32 }}
            />
          ) : (
            <>
              {detail?.lesson?.learningObjectives && (
                <View style={styles.bookCard}>
                  <Text style={styles.bookCardTitle}>أهداف الدرس</Text>
                  <Text style={styles.bookCardBody}>
                    {detail.lesson.learningObjectives}
                  </Text>
                </View>
              )}

              {detail?.sections?.map((sec) => (
                <View key={sec.id} style={styles.bookCard}>
                  <Text style={styles.bookCardTitle}>{sec.title}</Text>
                  <Text style={styles.bookCardBody}>{sec.content}</Text>
                </View>
              ))}

              {detail?.examples?.map((ex) => (
                <View key={ex.id} style={[styles.bookCard, styles.exampleCard]}>
                  <Text style={styles.bookCardTitle}>
                    مثال محلول: {ex.title || ''}
                  </Text>
                  <Text style={styles.bookCardBody}>السؤال: {ex.problem}</Text>
                  <Text style={[styles.bookCardBody, styles.solutionText]}>
                    الحل: {ex.solution}
                  </Text>
                </View>
              ))}

              {detail?.exercises?.map((ex, idx) => {
                const rawChoices = Array.isArray(ex.choices) ? ex.choices : [];
                const choiceTexts = rawChoices.map(extractChoiceText).filter(Boolean);
                const chosen = selectedAnswers[ex.id];
                return (
                  <View key={ex.id} style={styles.bookCard}>
                    <Text style={styles.bookCardTitle}>
                      تدريب {idx + 1}: {ex.question}
                    </Text>
                    <View style={{ gap: 8, marginTop: 8 }}>
                      {choiceTexts.map((txt, cIdx) => {
                        const isPicked = chosen === cIdx;
                        return (
                          <TouchableOpacity
                            key={cIdx}
                            onPress={() =>
                              setSelectedAnswers((prev) => ({
                                ...prev,
                                [ex.id]: cIdx,
                              }))
                            }
                            style={[
                              styles.choiceBtn,
                              isPicked && styles.choiceBtnPicked,
                            ]}
                          >
                            <Text
                              style={[
                                styles.choiceText,
                                isPicked && styles.choiceTextPicked,
                              ]}
                            >
                              {txt}
                            </Text>
                          </TouchableOpacity>
                        );
                      })}
                    </View>
                    {chosen !== undefined && ex.explanation && (
                      <Text style={styles.explanationNote}>
                        التوضيح: {ex.explanation}
                      </Text>
                    )}
                  </View>
                );
              })}

              <TouchableOpacity
                activeOpacity={0.85}
                onPress={handleMarkCompleted}
                style={[
                  styles.completeBtn,
                  isCompleted && styles.completeBtnDone,
                ]}
              >
                <Ionicons
                  name={isCompleted ? 'checkmark-circle' : 'ribbon-outline'}
                  size={20}
                  color="#ffffff"
                />
                <Text style={styles.completeBtnText}>
                  {isCompleted ? 'تم إكمال هذا الدرس بنجاح' : 'تحديد الدرس كمكتمل'}
                </Text>
              </TouchableOpacity>
            </>
          )}
        </ScrollView>
      )}
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  safeArea: { flex: 1, backgroundColor: RAFIQ_COLORS.background },
  header: { paddingHorizontal: 14, paddingTop: 10, paddingBottom: 14 },
  headerTop: { flexDirection: 'row', alignItems: 'center', gap: 10 },
  backBtn: {
    width: 36,
    height: 36,
    borderRadius: 10,
    backgroundColor: 'rgba(255,255,255,0.2)',
    alignItems: 'center',
    justifyContent: 'center',
  },
  headerTitles: { flex: 1 },
  subjectLabel: { fontSize: 11, color: '#bae6fd', fontWeight: '700' },
  lessonTitle: { fontSize: 16, fontWeight: '800', color: '#ffffff' },
  offlineBadge: {
    backgroundColor: '#fef3c7',
    paddingHorizontal: 8,
    paddingVertical: 3,
    borderRadius: 999,
  },
  offlineBadgeText: { fontSize: 10.5, fontWeight: '800', color: '#92400e' },
  stagesRow: { flexDirection: 'row', gap: 6, marginTop: 12 },
  stagePill: {
    flex: 1,
    paddingVertical: 5,
    borderRadius: 8,
    backgroundColor: 'rgba(255,255,255,0.16)',
    alignItems: 'center',
  },
  stagePillActive: { backgroundColor: '#ffffff' },
  stagePillPassed: { backgroundColor: 'rgba(16, 185, 129, 0.9)' },
  stagePillText: { fontSize: 10.5, fontWeight: '700', color: '#e0f2fe' },
  stagePillTextActive: { color: RAFIQ_COLORS.primary },
  subTabBar: {
    flexDirection: 'row',
    backgroundColor: '#ffffff',
    borderBottomWidth: 1,
    borderBottomColor: RAFIQ_COLORS.border,
  },
  subTab: { flex: 1, paddingVertical: 11, alignItems: 'center' },
  subTabActive: {
    borderBottomWidth: 2.5,
    borderBottomColor: RAFIQ_COLORS.primary,
  },
  subTabText: { fontSize: 13, fontWeight: '700', color: RAFIQ_COLORS.textMuted },
  subTabTextActive: { color: RAFIQ_COLORS.primary },
  chatFlex: { flex: 1 },
  chatList: { padding: 14, gap: 12 },
  bubbleWrap: { maxWidth: '88%' },
  bubbleWrapUser: { alignSelf: 'flex-start' },
  bubbleWrapBot: { alignSelf: 'flex-end', width: '92%' },
  bubble: { borderRadius: 16, padding: 13 },
  bubbleUser: {
    backgroundColor: RAFIQ_COLORS.primary,
    borderTopRightRadius: 4,
  },
  bubbleBot: {
    backgroundColor: '#ffffff',
    borderWidth: 1,
    borderColor: RAFIQ_COLORS.border,
    borderTopLeftRadius: 4,
  },
  actionsWrap: {
    flexDirection: 'row',
    flexWrap: 'wrap',
    gap: 6,
    marginTop: 8,
  },
  actionChip: {
    backgroundColor: RAFIQ_COLORS.primarySoft,
    borderWidth: 1,
    borderColor: '#bae6fd',
    paddingHorizontal: 11,
    paddingVertical: 7,
    borderRadius: 12,
  },
  actionChipText: {
    fontSize: 12,
    fontWeight: '700',
    color: RAFIQ_COLORS.primary,
  },
  typingRow: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 8,
    paddingVertical: 8,
  },
  typingText: { fontSize: 12.5, color: RAFIQ_COLORS.textSecondary },
  inputBar: {
    flexDirection: 'row',
    alignItems: 'flex-end',
    gap: 8,
    padding: 10,
    backgroundColor: '#ffffff',
    borderTopWidth: 1,
    borderTopColor: RAFIQ_COLORS.border,
  },
  textInput: {
    flex: 1,
    minHeight: 42,
    maxHeight: 110,
    backgroundColor: '#f8fafc',
    borderWidth: 1,
    borderColor: RAFIQ_COLORS.border,
    borderRadius: 14,
    paddingHorizontal: 12,
    paddingVertical: 9,
    fontSize: 14,
    color: RAFIQ_COLORS.textPrimary,
  },
  sendBtn: {
    width: 42,
    height: 42,
    borderRadius: 14,
    backgroundColor: RAFIQ_COLORS.primary,
    alignItems: 'center',
    justifyContent: 'center',
  },
  sendBtnDisabled: { opacity: 0.45 },
  bookScroll: { flex: 1 },
  bookContent: { padding: 14, gap: 12, paddingBottom: 32 },
  bookCard: {
    backgroundColor: '#ffffff',
    borderRadius: 14,
    padding: 14,
    borderWidth: 1,
    borderColor: RAFIQ_COLORS.border,
  },
  exampleCard: {
    backgroundColor: '#f0f9ff',
    borderColor: '#bae6fd',
  },
  bookCardTitle: {
    fontSize: 14.5,
    fontWeight: '800',
    color: RAFIQ_COLORS.primary,
    marginBottom: 6,
  },
  bookCardBody: {
    fontSize: 13.5,
    color: RAFIQ_COLORS.textPrimary,
    lineHeight: 22,
  },
  solutionText: {
    marginTop: 6,
    fontWeight: '700',
    color: RAFIQ_COLORS.emerald,
  },
  choiceBtn: {
    padding: 10,
    borderRadius: 10,
    backgroundColor: '#f8fafc',
    borderWidth: 1,
    borderColor: RAFIQ_COLORS.border,
  },
  choiceBtnPicked: {
    backgroundColor: RAFIQ_COLORS.primarySoft,
    borderColor: RAFIQ_COLORS.primary,
  },
  choiceText: { fontSize: 13, fontWeight: '600', color: RAFIQ_COLORS.textPrimary },
  choiceTextPicked: { color: RAFIQ_COLORS.primary, fontWeight: '800' },
  explanationNote: {
    marginTop: 8,
    fontSize: 12.5,
    color: RAFIQ_COLORS.emerald,
    fontWeight: '700',
  },
  completeBtn: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'center',
    gap: 8,
    backgroundColor: RAFIQ_COLORS.primary,
    paddingVertical: 13,
    borderRadius: 14,
    marginTop: 4,
  },
  completeBtnDone: { backgroundColor: RAFIQ_COLORS.emerald },
  completeBtnText: { color: '#ffffff', fontSize: 14, fontWeight: '800' },
});
