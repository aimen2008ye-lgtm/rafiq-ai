import React, { useCallback, useEffect, useMemo, useState } from 'react';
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
import { useFocusEffect, useNavigation } from '@react-navigation/native';
import { NativeStackNavigationProp } from '@react-navigation/native-stack';
import { RAFIQ_COLORS, RAFIQ_GRADIENT } from '../theme/colors';
import { apiFetch } from '../config/api';
import {
  GRADE_SUBJECTS_MAP,
  SUBJECT_UNITS_CATALOG,
  type UnitItem,
} from '../data/curriculumCatalog';
import {
  getCachedJson,
  getCompletedLessonIds,
  setCachedJson,
} from '../storage/offlineCache';
import type { CurriculumStackParamList } from '../navigation/RootNavigator';

interface LessonSummary {
  id: number;
  title: string;
  sortOrder: number;
}

type BrowseNavProp = NativeStackNavigationProp<
  CurriculumStackParamList,
  'CurriculumBrowse'
>;

export function CurriculumBrowseScreen() {
  const navigation = useNavigation<BrowseNavProp>();
  const [grade, setGrade] = useState<'9' | '12'>('9');
  const [subjectCode, setSubjectCode] = useState<string>('mathematics');
  const [partKey, setPartKey] = useState<'part-1' | 'part-2'>('part-1');
  const [expandedUnitId, setExpandedUnitId] = useState<number | null>(null);
  const [lessonsByUnit, setLessonsByUnit] = useState<Record<number, LessonSummary[]>>({});
  const [loadingUnitId, setLoadingUnitId] = useState<number | null>(null);
  const [unitError, setUnitError] = useState<string | null>(null);
  const [completedIds, setCompletedIds] = useState<number[]>([]);

  useFocusEffect(
    useCallback(() => {
      getCompletedLessonIds().then(setCompletedIds);
    }, [])
  );

  const subjects = GRADE_SUBJECTS_MAP[grade] ?? [];
  const activeSubject = useMemo(
    () => subjects.find((s) => s.code === subjectCode) ?? subjects[0],
    [subjects, subjectCode]
  );

  useEffect(() => {
    if (!subjects.some((s) => s.code === subjectCode) && subjects[0]) {
      setSubjectCode(subjects[0].code);
    }
  }, [grade, subjects, subjectCode]);

  const units: UnitItem[] = useMemo(() => {
    if (!activeSubject) return [];
    const key = `${grade}_${activeSubject.code}`;
    const fallbackKey =
      activeSubject.code === 'mathematics' ? `${grade}_math` : key;
    const cat = SUBJECT_UNITS_CATALOG[key] ?? SUBJECT_UNITS_CATALOG[fallbackKey];
    if (!cat) return [];
    if (activeSubject.hasTwoParts) {
      return cat[partKey] ?? cat['part-1'] ?? [];
    }
    return cat['part-1'] ?? Object.values(cat)[0] ?? [];
  }, [grade, activeSubject, partKey]);

  useEffect(() => {
    setExpandedUnitId(null);
    setUnitError(null);
  }, [grade, subjectCode, partKey]);

  const handleToggleUnit = async (unit: UnitItem) => {
    if (expandedUnitId === unit.id) {
      setExpandedUnitId(null);
      return;
    }

    setExpandedUnitId(unit.id);
    setUnitError(null);

    if (lessonsByUnit[unit.id]) return;

    setLoadingUnitId(unit.id);
    const cacheKey = `lessons_unit_${unit.id}`;
    try {
      const data = await apiFetch<{ lessons: LessonSummary[] }>(
        `/api/lessons?unitId=${unit.id}`
      );
      const list = data.lessons ?? [];
      setLessonsByUnit((prev) => ({ ...prev, [unit.id]: list }));
      await setCachedJson(cacheKey, list);
    } catch {
      const cached = await getCachedJson<LessonSummary[]>(cacheKey);
      if (cached && cached.length > 0) {
        setLessonsByUnit((prev) => ({ ...prev, [unit.id]: cached }));
      } else {
        setUnitError('تعذر تحميل دروس هذه الوحدة. تحقق من اتصال الإنترنت.');
      }
    } finally {
      setLoadingUnitId(null);
    }
  };

  return (
    <SafeAreaView style={styles.safeArea} edges={['top']}>
      <LinearGradient
        colors={[...RAFIQ_GRADIENT]}
        start={{ x: 0, y: 0 }}
        end={{ x: 1, y: 1 }}
        style={styles.header}
      >
        <Text style={styles.headerTitle}>المناهج و«اشرح لي رفيق»</Text>
        <Text style={styles.headerSubtitle}>
          اختر الصف والمادة والوحدة ثم ادخل للدرس للشرح التفاعلي
        </Text>

        {/* Grade Toggle */}
        <View style={styles.gradeRow}>
          {(['9', '12'] as const).map((g) => (
            <TouchableOpacity
              key={g}
              activeOpacity={0.85}
              onPress={() => setGrade(g)}
              style={[styles.gradeChip, grade === g && styles.gradeChipActive]}
            >
              <Text
                style={[
                  styles.gradeChipText,
                  grade === g && styles.gradeChipTextActive,
                ]}
              >
                {g === '9' ? 'الصف التاسع الأساسي' : 'الصف الثالث الثانوي'}
              </Text>
            </TouchableOpacity>
          ))}
        </View>
      </LinearGradient>

      {/* Subjects Horizontal Bar */}
      <View style={styles.subjectsBarWrap}>
        <ScrollView
          horizontal
          showsHorizontalScrollIndicator={false}
          contentContainerStyle={styles.subjectsBar}
        >
          {subjects.map((sub) => {
            const active = sub.code === activeSubject?.code;
            return (
              <TouchableOpacity
                key={sub.code}
                activeOpacity={0.8}
                onPress={() => {
                  setSubjectCode(sub.code);
                  setPartKey('part-1');
                }}
                style={[styles.subjectPill, active && styles.subjectPillActive]}
              >
                <Text
                  style={[
                    styles.subjectPillText,
                    active && styles.subjectPillTextActive,
                  ]}
                >
                  {sub.name}
                </Text>
              </TouchableOpacity>
            );
          })}
        </ScrollView>
      </View>

      {/* Part Selector if subject has 2 parts */}
      {activeSubject?.hasTwoParts && (
        <View style={styles.partRow}>
          <TouchableOpacity
            activeOpacity={0.85}
            onPress={() => setPartKey('part-1')}
            style={[styles.partBtn, partKey === 'part-1' && styles.partBtnActive]}
          >
            <Text
              style={[
                styles.partBtnText,
                partKey === 'part-1' && styles.partBtnTextActive,
              ]}
            >
              {activeSubject.part1Label || 'الجزء الأول'}
            </Text>
          </TouchableOpacity>
          <TouchableOpacity
            activeOpacity={0.85}
            onPress={() => setPartKey('part-2')}
            style={[styles.partBtn, partKey === 'part-2' && styles.partBtnActive]}
          >
            <Text
              style={[
                styles.partBtnText,
                partKey === 'part-2' && styles.partBtnTextActive,
              ]}
            >
              {activeSubject.part2Label || 'الجزء الثاني'}
            </Text>
          </TouchableOpacity>
        </View>
      )}

      {/* Units & Lessons List */}
      <ScrollView
        style={styles.listScroll}
        contentContainerStyle={styles.listContent}
        showsVerticalScrollIndicator={false}
      >
        {units.length === 0 ? (
          <View style={styles.emptyCard}>
            <Ionicons
              name="folder-open-outline"
              size={34}
              color={RAFIQ_COLORS.textMuted}
            />
            <Text style={styles.emptyText}>
              لا توجد وحدات متاحة في هذا القسم حالياً.
            </Text>
          </View>
        ) : (
          units.map((unit) => {
            const isOpen = expandedUnitId === unit.id;
            const unitLessons = lessonsByUnit[unit.id] ?? [];
            const isLoading = loadingUnitId === unit.id;

            return (
              <View key={unit.id} style={styles.unitCard}>
                <TouchableOpacity
                  activeOpacity={0.8}
                  onPress={() => handleToggleUnit(unit)}
                  style={styles.unitHeader}
                >
                  <View style={styles.unitBadge}>
                    <Text style={styles.unitBadgeText}>{unit.num}</Text>
                  </View>
                  <View style={styles.unitTitleWrap}>
                    <Text style={styles.unitLabel}>{unit.label}</Text>
                    <Text style={styles.unitTitle}>{unit.title}</Text>
                  </View>
                  <Ionicons
                    name={isOpen ? 'chevron-up' : 'chevron-down'}
                    size={20}
                    color={RAFIQ_COLORS.primary}
                  />
                </TouchableOpacity>

                {isOpen && (
                  <View style={styles.lessonsContainer}>
                    {isLoading ? (
                      <View style={styles.loadingRow}>
                        <ActivityIndicator
                          size="small"
                          color={RAFIQ_COLORS.primary}
                        />
                        <Text style={styles.loadingText}>
                          جارٍ تحميل الدروس...
                        </Text>
                      </View>
                    ) : unitError && unitLessons.length === 0 ? (
                      <Text style={styles.errorText}>{unitError}</Text>
                    ) : unitLessons.length === 0 ? (
                      <Text style={styles.emptyLessonText}>
                        لا توجد دروس منشورة في هذه الوحدة.
                      </Text>
                    ) : (
                      unitLessons.map((lesson, idx) => {
                        const isDone = completedIds.includes(lesson.id);
                        return (
                          <TouchableOpacity
                            key={lesson.id}
                            activeOpacity={0.8}
                            onPress={() =>
                              navigation.navigate('LessonExplain', {
                                lessonId: lesson.id,
                                lessonTitle: lesson.title,
                                subjectName: activeSubject?.name ?? '',
                              })
                            }
                            style={styles.lessonRow}
                          >
                            <View
                              style={[
                                styles.lessonIndex,
                                isDone && styles.lessonIndexDone,
                              ]}
                            >
                              {isDone ? (
                                <Ionicons
                                  name="checkmark"
                                  size={14}
                                  color="#ffffff"
                                />
                              ) : (
                                <Text style={styles.lessonIndexText}>
                                  {idx + 1}
                                </Text>
                              )}
                            </View>
                            <Text style={styles.lessonTitle} numberOfLines={2}>
                              {lesson.title}
                            </Text>
                            <View style={styles.explainTag}>
                              <Text style={styles.explainTagText}>
                                اشرح لي رفيق
                              </Text>
                            </View>
                          </TouchableOpacity>
                        );
                      })
                    )}
                  </View>
                )}
              </View>
            );
          })
        )}
      </ScrollView>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  safeArea: {
    flex: 1,
    backgroundColor: RAFIQ_COLORS.background,
  },
  header: {
    paddingHorizontal: 16,
    paddingTop: 14,
    paddingBottom: 16,
    borderBottomLeftRadius: 20,
    borderBottomRightRadius: 20,
  },
  headerTitle: {
    fontSize: 19,
    fontWeight: '800',
    color: '#ffffff',
  },
  headerSubtitle: {
    fontSize: 12,
    color: '#e0f2fe',
    marginTop: 2,
    marginBottom: 12,
  },
  gradeRow: {
    flexDirection: 'row',
    gap: 8,
  },
  gradeChip: {
    flex: 1,
    paddingVertical: 8,
    borderRadius: 12,
    backgroundColor: 'rgba(255,255,255,0.16)',
    alignItems: 'center',
  },
  gradeChipActive: {
    backgroundColor: '#ffffff',
  },
  gradeChipText: {
    color: '#e0f2fe',
    fontSize: 12.5,
    fontWeight: '700',
  },
  gradeChipTextActive: {
    color: RAFIQ_COLORS.primary,
  },
  subjectsBarWrap: {
    backgroundColor: '#ffffff',
    borderBottomWidth: 1,
    borderBottomColor: RAFIQ_COLORS.border,
  },
  subjectsBar: {
    paddingHorizontal: 12,
    paddingVertical: 10,
    gap: 8,
  },
  subjectPill: {
    paddingHorizontal: 14,
    paddingVertical: 7,
    borderRadius: 999,
    backgroundColor: '#f1f5f9',
    borderWidth: 1,
    borderColor: RAFIQ_COLORS.border,
  },
  subjectPillActive: {
    backgroundColor: RAFIQ_COLORS.primary,
    borderColor: RAFIQ_COLORS.primary,
  },
  subjectPillText: {
    fontSize: 12.5,
    fontWeight: '700',
    color: RAFIQ_COLORS.textSecondary,
  },
  subjectPillTextActive: {
    color: '#ffffff',
  },
  partRow: {
    flexDirection: 'row',
    gap: 8,
    paddingHorizontal: 16,
    paddingTop: 10,
  },
  partBtn: {
    flex: 1,
    paddingVertical: 7,
    borderRadius: 10,
    backgroundColor: '#ffffff',
    borderWidth: 1,
    borderColor: RAFIQ_COLORS.border,
    alignItems: 'center',
  },
  partBtnActive: {
    backgroundColor: RAFIQ_COLORS.primarySoft,
    borderColor: RAFIQ_COLORS.primary,
  },
  partBtnText: {
    fontSize: 12,
    fontWeight: '700',
    color: RAFIQ_COLORS.textSecondary,
  },
  partBtnTextActive: {
    color: RAFIQ_COLORS.primary,
  },
  listScroll: {
    flex: 1,
  },
  listContent: {
    padding: 16,
    gap: 12,
    paddingBottom: 28,
  },
  unitCard: {
    backgroundColor: RAFIQ_COLORS.card,
    borderRadius: 16,
    borderWidth: 1,
    borderColor: RAFIQ_COLORS.border,
    overflow: 'hidden',
  },
  unitHeader: {
    flexDirection: 'row',
    alignItems: 'center',
    padding: 14,
    gap: 12,
  },
  unitBadge: {
    width: 36,
    height: 36,
    borderRadius: 10,
    backgroundColor: RAFIQ_COLORS.primarySoft,
    alignItems: 'center',
    justifyContent: 'center',
  },
  unitBadgeText: {
    fontSize: 14,
    fontWeight: '800',
    color: RAFIQ_COLORS.primary,
  },
  unitTitleWrap: {
    flex: 1,
  },
  unitLabel: {
    fontSize: 11,
    fontWeight: '700',
    color: RAFIQ_COLORS.textMuted,
  },
  unitTitle: {
    fontSize: 14,
    fontWeight: '800',
    color: RAFIQ_COLORS.textPrimary,
  },
  lessonsContainer: {
    borderTopWidth: 1,
    borderTopColor: RAFIQ_COLORS.border,
    backgroundColor: '#f8fafc',
    padding: 10,
    gap: 8,
  },
  loadingRow: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'center',
    gap: 8,
    paddingVertical: 12,
  },
  loadingText: {
    fontSize: 12.5,
    color: RAFIQ_COLORS.textSecondary,
  },
  errorText: {
    fontSize: 12.5,
    color: RAFIQ_COLORS.rose,
    textAlign: 'center',
    paddingVertical: 8,
  },
  emptyLessonText: {
    fontSize: 12.5,
    color: RAFIQ_COLORS.textMuted,
    textAlign: 'center',
    paddingVertical: 8,
  },
  lessonRow: {
    flexDirection: 'row',
    alignItems: 'center',
    backgroundColor: '#ffffff',
    borderRadius: 12,
    padding: 11,
    borderWidth: 1,
    borderColor: RAFIQ_COLORS.border,
    gap: 10,
  },
  lessonIndex: {
    width: 26,
    height: 26,
    borderRadius: 8,
    backgroundColor: RAFIQ_COLORS.primaryLight,
    alignItems: 'center',
    justifyContent: 'center',
  },
  lessonIndexDone: {
    backgroundColor: RAFIQ_COLORS.emerald,
  },
  lessonIndexText: {
    fontSize: 12,
    fontWeight: '800',
    color: RAFIQ_COLORS.primary,
  },
  lessonTitle: {
    flex: 1,
    fontSize: 13.5,
    fontWeight: '700',
    color: RAFIQ_COLORS.textPrimary,
  },
  explainTag: {
    backgroundColor: RAFIQ_COLORS.primarySoft,
    paddingHorizontal: 8,
    paddingVertical: 4,
    borderRadius: 8,
  },
  explainTagText: {
    fontSize: 11,
    fontWeight: '800',
    color: RAFIQ_COLORS.primary,
  },
  emptyCard: {
    backgroundColor: '#ffffff',
    borderRadius: 16,
    padding: 28,
    alignItems: 'center',
    gap: 8,
    borderWidth: 1,
    borderColor: RAFIQ_COLORS.border,
  },
  emptyText: {
    fontSize: 13.5,
    color: RAFIQ_COLORS.textSecondary,
  },
});
