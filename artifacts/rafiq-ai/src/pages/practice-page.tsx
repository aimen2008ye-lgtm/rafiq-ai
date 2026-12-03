import { useState, useMemo, useEffect } from 'react';
import { useQuery } from '@tanstack/react-query';
import {
  ArrowRight,
  BookOpen,
  CheckCircle2,
  XCircle,
  Lightbulb,
  Award,
  RotateCcw,
  Sparkles,
  ChevronLeft,
  LoaderCircle,
  Layers,
  SlidersHorizontal,
  Calculator,
  Atom,
  Languages,
  Landmark,
  Compass,
  ShieldCheck,
  Check,
  GraduationCap,
  School,
  Sparkle,
  FileText,
} from 'lucide-react';
import { Button } from '@/components/ui/button';
import { Input } from '@/components/ui/input';
import { useAuth } from '@/lib/auth-context';
import YemenFlag from '@/components/yemen-flag';
import {
  GRADE_SUBJECTS_MAP,
  getUnitsForSelection,
  type UnitItem,
  type SubjectMeta,
} from '@/curriculum-catalog';
import './practice-page.css';

// Grades configuration (مبدئياً: الصف التاسع الأساسي والصف الثالث الثانوي فقط)
export const GRADES_LIST = [
  {
    id: '9',
    name: 'الصف التاسع الأساسي',
    stage: 'الشهادة الأساسية (المنهج معتمد ومكتمل)',
    badge: 'مكتمل 100%',
    isAvailable: true,
  },
  {
    id: '12',
    name: 'الصف الثالث الثانوي',
    stage: 'الشهادة الثانوية (القسم العلمي والأدبي)',
    badge: 'مكتمل ومتاح',
    isAvailable: true,
  },
];

// Subject Icon & Accent Color Helper
function getSubjectTheme(code: string) {
  switch (code) {
    case 'mathematics':
    case 'math':
      return {
        icon: Calculator,
        color: 'text-blue-600',
        bg: 'bg-blue-50',
        border: 'border-blue-200',
        badge: 'bg-blue-100 text-blue-800',
      };
    case 'physics':
      return {
        icon: Atom,
        color: 'text-amber-600',
        bg: 'bg-amber-50',
        border: 'border-amber-200',
        badge: 'bg-amber-100 text-amber-800',
      };
    case 'chemistry':
      return {
        icon: Atom,
        color: 'text-emerald-600',
        bg: 'bg-emerald-50',
        border: 'border-emerald-200',
        badge: 'bg-emerald-100 text-emerald-800',
      };
    case 'biology':
      return {
        icon: GraduationCap,
        color: 'text-rose-600',
        bg: 'bg-rose-50',
        border: 'border-rose-200',
        badge: 'bg-rose-100 text-rose-800',
      };
    case 'science':
      return {
        icon: Atom,
        color: 'text-emerald-600',
        bg: 'bg-emerald-50',
        border: 'border-emerald-200',
        badge: 'bg-emerald-100 text-emerald-800',
      };
    case 'arabic':
    case 'nahw':
    case 'nosos':
    case 'reading':
      return {
        icon: BookOpen,
        color: 'text-amber-600',
        bg: 'bg-amber-50',
        border: 'border-amber-200',
        badge: 'bg-amber-100 text-amber-800',
      };
    case 'english':
      return {
        icon: Languages,
        color: 'text-purple-600',
        bg: 'bg-purple-50',
        border: 'border-purple-200',
        badge: 'bg-purple-100 text-purple-800',
      };
    case 'quran':
    case 'islamic':
    case 'fikh':
    case 'eiman':
    case 'hadith':
    case 'sira':
      return {
        icon: Sparkles,
        color: 'text-teal-600',
        bg: 'bg-teal-50',
        border: 'border-teal-200',
        badge: 'bg-teal-100 text-teal-800',
      };
    case 'history':
      return {
        icon: Landmark,
        color: 'text-orange-600',
        bg: 'bg-orange-50',
        border: 'border-orange-200',
        badge: 'bg-orange-100 text-orange-800',
      };
    case 'geography':
      return {
        icon: Compass,
        color: 'text-cyan-600',
        bg: 'bg-cyan-50',
        border: 'border-cyan-200',
        badge: 'bg-cyan-100 text-cyan-800',
      };
    case 'national_edu':
    default:
      return {
        icon: ShieldCheck,
        color: 'text-rose-600',
        bg: 'bg-rose-50',
        border: 'border-rose-200',
        badge: 'bg-rose-100 text-rose-800',
      };
  }
}

export interface Exercise {
  id: number;
  lessonId?: number;
  lessonTitle?: string;
  questionType: string;
  question: string;
  choices?: Array<{ id: string; text: string }> | string[] | null;
  explanation?: string | null;
  difficulty?: string;
  sortOrder: number;
}

interface PracticePageProps {
  initialGrade?: string;
  initialLessonId?: number | null;
  initialLessonTitle?: string | null;
  onBack: () => void;
  onNavigateToSelfTest?: () => void;
}

export default function PracticePage({
  initialGrade = '9',
  initialLessonId,
  initialLessonTitle,
  onBack,
  onNavigateToSelfTest,
}: PracticePageProps) {
  const { user } = useAuth();

  // Grade selection state
  const [selectedGrade, setSelectedGrade] = useState<string>(initialGrade || '9');

  // Navigation / Selection States (strictly Units & Lessons)
  const [selectedSubjectCode, setSelectedSubjectCode] = useState<string>('mathematics');
  const [selectedPart, setSelectedPart] = useState<'part-1' | 'part-2'>('part-1');
  const [selectedUnit, setSelectedUnit] = useState<UnitItem | null>(null);
  const [practiceMode, setPracticeMode] = useState<'unit' | 'lesson'>('unit');
  const [selectedLessonId, setSelectedLessonId] = useState<number | null>(initialLessonId || null);
  const [selectedLessonTitle, setSelectedLessonTitle] = useState<string>(initialLessonTitle || '');
  const [isSelecting, setIsSelecting] = useState<boolean>(!initialLessonId);

  // Active Exercise States
  const [currentIndex, setCurrentIndex] = useState(0);
  const [studentAnswer, setStudentAnswer] = useState('');
  const [feedback, setFeedback] = useState<{
    checked: boolean;
    isCorrect: boolean;
    explanation?: string;
    correctAnswer?: any;
    text: string;
  } | null>(null);
  const [isSubmitting, setIsSubmitting] = useState(false);
  const [stats, setStats] = useState<{
    correct: number;
    totalAnswered: number;
    history: Array<{
      question: string;
      studentAnswer: string;
      correctAnswer: string;
      isCorrect: boolean;
      explanation?: string;
    }>;
  }>({
    correct: 0,
    totalAnswered: 0,
    history: [],
  });
  const [isSessionComplete, setIsSessionComplete] = useState(false);

  // Available subjects for the selected Grade
  const gradeSubjects = useMemo(() => {
    return GRADE_SUBJECTS_MAP[selectedGrade] || GRADE_SUBJECTS_MAP['9'] || [];
  }, [selectedGrade]);

  const currentSubjectMeta = useMemo(
    () => gradeSubjects.find((s) => s.code === selectedSubjectCode) || gradeSubjects[0],
    [gradeSubjects, selectedSubjectCode]
  );

  const currentGradeMeta = useMemo(
    () => GRADES_LIST.find((g) => g.id === selectedGrade) || GRADES_LIST[0],
    [selectedGrade]
  );

  // Units for current selection
  const availableUnits = useMemo(() => {
    return getUnitsForSelection(selectedGrade, selectedSubjectCode, selectedPart);
  }, [selectedGrade, selectedSubjectCode, selectedPart]);

  // Set default unit when availableUnits changes
  useEffect(() => {
    if (availableUnits.length > 0 && (!selectedUnit || !availableUnits.some((u) => u.id === selectedUnit.id))) {
      setSelectedUnit(availableUnits[0]);
    }
  }, [availableUnits, selectedUnit]);

  // Fetch lessons for the selected unit
  const { data: unitLessonsData } = useQuery<{ lessons: Array<{ id: number; title: string }> }>({
    queryKey: ['unit-lessons', selectedUnit?.id],
    enabled: Boolean(selectedUnit?.id),
    queryFn: async () => {
      const res = await fetch(`/api/lessons?unitId=${selectedUnit!.id}`);
      if (!res.ok) throw new Error('تعذر تحميل دروس الوحدة');
      return res.json();
    },
  });

  const unitLessons = unitLessonsData?.lessons || [];

  // Fetch exercises based on practiceMode (Unit mode vs Specific Lesson mode)
  const {
    data: exercisesData,
    isLoading: exercisesLoading,
    isError: exercisesError,
    refetch: refetchExercises,
  } = useQuery<{ exercises: Exercise[] }>({
    queryKey: [
      'practice-exercises',
      practiceMode,
      practiceMode === 'unit' ? selectedUnit?.id : selectedLessonId,
    ],
    enabled:
      !isSelecting &&
      ((practiceMode === 'unit' && Boolean(selectedUnit?.id)) ||
        (practiceMode === 'lesson' && Boolean(selectedLessonId))),
    queryFn: async () => {
      if (practiceMode === 'unit' && selectedUnit?.id) {
        const res = await fetch(`/api/lessons/unit-exercises?unitId=${selectedUnit.id}&preview=1`);
        if (!res.ok) throw new Error('تعذر تحميل تدريبات الوحدة');
        const json = await res.json();
        return { exercises: json.exercises || [] };
      } else if (practiceMode === 'lesson' && selectedLessonId) {
        const res = await fetch(`/api/lessons/${selectedLessonId}?preview=1`);
        if (!res.ok) throw new Error('تعذر تحميل تدريبات الدرس');
        const json = await res.json();
        return { exercises: json.exercises || [] };
      }
      return { exercises: [] };
    },
  });

  const exercises = exercisesData?.exercises || [];
  const currentExercise = exercises[currentIndex];

  // Normalize choices into `{ id: string, text: string }`
  const normalizedChoices = useMemo(() => {
    if (!currentExercise?.choices || !Array.isArray(currentExercise.choices)) return [];
    return currentExercise.choices.map((c: any, idx: number) => {
      if (typeof c === 'string') {
        const arabicLetters = ['أ', 'ب', 'ج', 'د', 'هـ'];
        return {
          id: arabicLetters[idx] || String(idx + 1),
          text: c,
        };
      }
      return {
        id: c.id || String.fromCharCode(1571 + idx),
        text: c.text || c.label || String(c),
      };
    });
  }, [currentExercise]);

  // Submit Answer to API
  const handleSubmitAnswer = async () => {
    if (!currentExercise || !studentAnswer.trim() || isSubmitting) return;

    setIsSubmitting(true);
    try {
      const res = await fetch('/api/student/practice/submit', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          exerciseId: currentExercise.id,
          answer: studentAnswer.trim(),
        }),
      });

      const result = await res.json();

      setFeedback({
        checked: true,
        isCorrect: result.isCorrect,
        explanation: result.explanation,
        correctAnswer: result.correctAnswer,
        text: result.feedback,
      });

      setStats((prev) => ({
        correct: result.isCorrect ? prev.correct + 1 : prev.correct,
        totalAnswered: prev.totalAnswered + 1,
        history: [
          ...prev.history,
          {
            question: currentExercise.question,
            studentAnswer: studentAnswer.trim(),
            correctAnswer: result.correctAnswer || studentAnswer.trim(),
            isCorrect: result.isCorrect,
            explanation: result.explanation,
          },
        ],
      }));
    } catch {
      alert('حدث خطأ في الاتصال أثناء التحقق من الإجابة. يرجى المحاولة ثانية.');
    } finally {
      setIsSubmitting(false);
    }
  };

  const handleNextQuestion = () => {
    setFeedback(null);
    setStudentAnswer('');
    if (currentIndex + 1 < exercises.length) {
      setCurrentIndex((prev) => prev + 1);
    } else {
      setIsSessionComplete(true);
    }
  };

  const handleRestart = () => {
    setCurrentIndex(0);
    setStudentAnswer('');
    setFeedback(null);
    setStats({ correct: 0, totalAnswered: 0, history: [] });
    setIsSessionComplete(false);
    refetchExercises();
  };

  const startPractice = (mode: 'unit' | 'lesson', lesson?: { id: number; title: string }) => {
    setPracticeMode(mode);
    if (mode === 'lesson' && lesson) {
      setSelectedLessonId(lesson.id);
      setSelectedLessonTitle(lesson.title);
    } else {
      setSelectedLessonId(null);
      setSelectedLessonTitle('');
    }
    setCurrentIndex(0);
    setStudentAnswer('');
    setFeedback(null);
    setStats({ correct: 0, totalAnswered: 0, history: [] });
    setIsSessionComplete(false);
    setIsSelecting(false);
  };

  // --- 1. CURRICULUM SELECTOR VIEW ---
  if (isSelecting) {
    const theme = getSubjectTheme(selectedSubjectCode);

    return (
      <main className="practice-page" dir="rtl">
        <div className="practice-page__shell">
          {/* Header */}
          <header className="practice-page__header">
            <button type="button" className="practice-page__back" onClick={onBack}>
              <ArrowRight aria-hidden="true" />
              <span>العودة للرئيسية</span>
            </button>

            <div className="flex items-center gap-2">
              <div className="hidden sm:inline-flex items-center gap-1.5 px-2.5 py-1 rounded-full bg-slate-100 hover:bg-slate-200/80 border border-slate-200 text-xs font-bold text-slate-800 shadow-2xs transition">
                <YemenFlag size="sm" />
                <span className="text-[11px] font-extrabold text-slate-700">الجمهورية اليمنية</span>
              </div>
              <div className="practice-page__brand">
                <span className="practice-page__brand-copy">
                  <strong>تدرّب مع رفيق</strong>
                  <small>تمارين الدروس والوحدات المنهجية</small>
                </span>
              </div>
            </div>
          </header>

          {/* Unified Blue Banner */}
          <div
            className="relative overflow-hidden rounded-2xl p-6 sm:p-7 mb-6 text-white shadow-md"
            style={{
              background: 'linear-gradient(115deg, #155da9 0%, #1d76c7 57%, #318bd3 100%)',
            }}
          >
            <div
              className="absolute inset-0 opacity-15 pointer-events-none"
              style={{
                backgroundImage: 'radial-gradient(rgba(255,255,255,.72) .7px, transparent .7px)',
                backgroundSize: '16px 16px',
              }}
              aria-hidden="true"
            />
            <div className="relative z-10 flex flex-col sm:flex-row items-center justify-between gap-4">
              <div className="text-center sm:text-right">
                <div className="inline-flex items-center gap-2 px-3 py-1 rounded-full bg-white/10 backdrop-blur-md border border-white/20 text-xs font-bold mb-2.5 shadow-xs">
                  <YemenFlag size="sm" />
                  <span className="text-amber-300 font-extrabold">الجمهورية اليمنية</span>
                  <span className="w-1 h-1 rounded-full bg-white/40" />
                  <span className="text-white/90">تدريبات الدروس والوحدات الوزارية</span>
                </div>
                <h1 className="text-xl sm:text-2xl font-black text-white">
                  اختر الصف والوحدة للتدريب
                </h1>
                <p className="text-xs sm:text-sm text-sky-100 max-w-lg mt-1 leading-relaxed">
                  تدرّب خطوة بخطوة على أسئلة الأتمتة المنهجية المعتمدة لترسيخ المفاهيم والاستعداد للاختبارات.
                </p>
              </div>

              {/* Quick Grade Badge Pills */}
              <div className="flex sm:flex-col gap-2 shrink-0">
                <div className="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-xl bg-white/15 backdrop-blur-md border border-white/20 text-xs font-bold text-white">
                  <School className="w-3.5 h-3.5 text-amber-300" />
                  <span>الصف التاسع</span>
                </div>
                <div className="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-xl bg-white/15 backdrop-blur-md border border-white/20 text-xs font-bold text-white">
                  <GraduationCap className="w-3.5 h-3.5 text-sky-200" />
                  <span>الثالث الثانوي</span>
                </div>
              </div>
            </div>
          </div>

          <section className="bg-white rounded-2xl p-6 sm:p-8 shadow-sm border border-slate-200">

            {/* Prompt for Self-Test Exam */}
            {onNavigateToSelfTest && (
              <div className="mb-7 p-3.5 bg-gradient-to-r from-amber-50 to-orange-50 rounded-xl border border-amber-200 flex items-center justify-between gap-3">
                <div className="flex items-center gap-2.5">
                  <FileText className="h-5 w-5 text-amber-600 shrink-0" />
                  <div className="text-right">
                    <p className="text-xs font-bold text-amber-950">
                      هل تريد اختباراً تجريبياً شاملاً في المادة كاملة؟
                    </p>
                    <p className="text-[11px] text-amber-800">
                      انتقل إلى صفحة «اختبر نفسك» لإجراء اختبار وزاري محاكي للمادة بأكملها.
                    </p>
                  </div>
                </div>
                <button
                  type="button"
                  onClick={onNavigateToSelfTest}
                  className="bg-amber-600 hover:bg-amber-700 text-white text-xs font-bold px-3.5 py-1.5 rounded-lg whitespace-nowrap transition"
                >
                  اختبر نفسك الآن ←
                </button>
              </div>
            )}

            {/* Step 1: Grade Selection (الصف الدراسي) */}
            <div className="mb-8">
              <div className="flex items-center gap-2 mb-3">
                <span className="w-6 h-6 rounded-full bg-sky-600 text-white text-xs font-bold flex items-center justify-center">
                  ١
                </span>
                <h2 className="text-base font-bold text-slate-800">اختر الصف الدراسي:</h2>
              </div>
              <div className="grid grid-cols-1 sm:grid-cols-2 gap-3 max-w-xl">
                {GRADES_LIST.map((g) => {
                  const isSelected = selectedGrade === g.id;
                  return (
                    <button
                      key={g.id}
                      type="button"
                      onClick={() => {
                        setSelectedGrade(g.id);
                        const nextSubjects = GRADE_SUBJECTS_MAP[g.id] || [];
                        if (nextSubjects.length > 0) {
                          setSelectedSubjectCode(nextSubjects[0].code);
                          if (!nextSubjects[0].hasTwoParts) {
                            setSelectedPart('part-1');
                          }
                        }
                        setSelectedUnit(null);
                      }}
                      className={`p-4 rounded-xl border text-right transition flex items-start justify-between gap-3 ${
                        isSelected
                          ? 'border-sky-600 bg-sky-50/80 ring-2 ring-sky-500/20 text-sky-950 font-bold shadow-sm'
                          : 'border-slate-200 hover:border-slate-300 bg-white text-slate-700'
                      }`}
                    >
                      <div className="flex items-start gap-3">
                        <div
                          className={`p-2 rounded-lg mt-0.5 ${
                            isSelected ? 'bg-sky-600 text-white' : 'bg-slate-100 text-slate-600'
                          }`}
                        >
                          <GraduationCap className="h-5 w-5" />
                        </div>
                        <div>
                          <div className="flex items-center gap-2 mb-1">
                            <span className="text-sm font-bold block">{g.name}</span>
                            {g.isAvailable ? (
                              <span className="text-[10px] bg-emerald-100 text-emerald-800 px-2 py-0.5 rounded-full font-bold">
                                {g.badge}
                              </span>
                            ) : (
                              <span className="text-[10px] bg-amber-100 text-amber-800 px-2 py-0.5 rounded-full font-bold">
                                {g.badge}
                              </span>
                            )}
                          </div>
                          <span className="text-xs text-slate-500 block">{g.stage}</span>
                        </div>
                      </div>
                      {isSelected && (
                        <div className="w-5 h-5 rounded-full bg-sky-600 text-white flex items-center justify-center shrink-0 mt-1">
                          <Check className="h-3.5 w-3.5" />
                        </div>
                      )}
                    </button>
                  );
                })}
              </div>
              {selectedGrade === '12' && (
                <div className="mt-3 p-3.5 bg-emerald-50 rounded-xl border border-emerald-200 text-xs text-emerald-900 leading-relaxed flex items-center gap-2 max-w-xl">
                  <Sparkles className="h-4 w-4 text-emerald-600 shrink-0" />
                  <span>
                    تم اعتماد وتفعيل كتب وتدريبات الصف الثالث الثانوي (الشهادة الثانوية) بنظام الأتمتة الوزاري لجميع المواد.
                  </span>
                </div>
              )}
            </div>

            {/* Step 2: Subject Selection Grid */}
            <div className="mb-8">
              <div className="flex items-center gap-2 mb-3">
                <span className="w-6 h-6 rounded-full bg-sky-600 text-white text-xs font-bold flex items-center justify-center">
                  ٢
                </span>
                <h2 className="text-base font-bold text-slate-800">اختر المادة الدراسية:</h2>
              </div>
              <div className="grid grid-cols-2 sm:grid-cols-3 md:grid-cols-5 gap-3">
                {gradeSubjects.map((s) => {
                  const sTheme = getSubjectTheme(s.code);
                  const Icon = sTheme.icon;
                  const isSelected = selectedSubjectCode === s.code;

                  return (
                    <button
                      key={s.code}
                      type="button"
                      onClick={() => {
                        setSelectedSubjectCode(s.code);
                        if (!s.hasTwoParts) {
                          setSelectedPart('part-1');
                        }
                        setSelectedUnit(null);
                      }}
                      className={`p-3.5 rounded-xl border text-right transition flex flex-col items-start gap-2 relative ${
                        isSelected
                          ? `${sTheme.border} ${sTheme.bg} ring-2 ring-sky-500/30 shadow-sm`
                          : 'border-slate-200 hover:border-slate-300 bg-white hover:bg-slate-50'
                      }`}
                    >
                      <div className={`p-2 rounded-lg ${sTheme.bg} ${sTheme.color}`}>
                        <Icon className="h-5 w-5" />
                      </div>
                      <span className="text-xs font-bold text-slate-800 block">{s.name}</span>
                      {isSelected && (
                        <div className="absolute top-2 left-2 w-2 h-2 rounded-full bg-sky-600" />
                      )}
                    </button>
                  );
                })}
              </div>
            </div>

            {/* Step 3: Part / Term Selection */}
            <div className="mb-8">
              <div className="flex items-center gap-2 mb-3">
                <span className="w-6 h-6 rounded-full bg-sky-600 text-white text-xs font-bold flex items-center justify-center">
                  ٣
                </span>
                <h2 className="text-base font-bold text-slate-800">اختر الجزء / الفصل الدراسي:</h2>
              </div>
              {currentSubjectMeta?.hasTwoParts !== false ? (
                <div className="flex gap-3 max-w-md">
                  <button
                    type="button"
                    onClick={() => {
                      setSelectedPart('part-1');
                      setSelectedUnit(null);
                    }}
                    className={`flex-1 py-3 px-4 rounded-xl border text-center font-bold text-sm transition ${
                      selectedPart === 'part-1'
                        ? 'border-sky-600 bg-sky-50 text-sky-900 ring-2 ring-sky-500/20'
                        : 'border-slate-200 hover:border-slate-300 text-slate-700 bg-white'
                    }`}
                  >
                    {currentSubjectMeta?.part1Label || (currentSubjectMeta?.code === 'english' ? 'الجزء الأول والثاني' : 'الجزء الأول (الفصل الأول)')}
                  </button>
                  <button
                    type="button"
                    onClick={() => {
                      setSelectedPart('part-2');
                      setSelectedUnit(null);
                    }}
                    className={`flex-1 py-3 px-4 rounded-xl border text-center font-bold text-sm transition ${
                      selectedPart === 'part-2'
                        ? 'border-sky-600 bg-sky-50 text-sky-900 ring-2 ring-sky-500/20'
                        : 'border-slate-200 hover:border-slate-300 text-slate-700 bg-white'
                    }`}
                  >
                    {currentSubjectMeta?.part2Label || (currentSubjectMeta?.code === 'english' ? '(Work Book)' : 'الجزء الثاني (الفصل الثاني)')}
                  </button>
                </div>
              ) : (
                <div className="p-3.5 bg-sky-50 border border-sky-200 rounded-xl max-w-md text-xs text-sky-900 font-bold flex items-center gap-2.5">
                  <BookOpen className="h-4 w-4 text-sky-600 shrink-0" />
                  <span>كتاب وزاري موحد للمادة كاملة (يشمل جميع الوحدات والدروس المعتمدة)</span>
                </div>
              )}
            </div>

            {/* Step 4: Units List (تحديد الوحدة) */}
            <div className="mb-8">
              <div className="flex items-center gap-2 mb-3">
                <span className="w-6 h-6 rounded-full bg-sky-600 text-white text-xs font-bold flex items-center justify-center">
                  ٤
                </span>
                <h2 className="text-base font-bold text-slate-800">اختر الوحدة المقررة:</h2>
              </div>

              {availableUnits.length === 0 ? (
                <div className="p-4 bg-slate-50 rounded-xl text-slate-500 text-sm">
                  لا توجد وحدات مسجلة لهذا الاختيار حالياً.
                </div>
              ) : (
                <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
                  {availableUnits.map((u) => {
                    const isSelected = selectedUnit?.id === u.id;
                    return (
                      <button
                        key={u.id}
                        type="button"
                        onClick={() => setSelectedUnit(u)}
                        className={`p-4 rounded-xl border text-right transition flex items-start gap-3 ${
                          isSelected
                            ? 'border-sky-600 bg-sky-50/60 ring-2 ring-sky-500/20 text-slate-900'
                            : 'border-slate-200 hover:border-slate-300 bg-white text-slate-800'
                        }`}
                      >
                        <div
                          className={`w-7 h-7 rounded-lg flex items-center justify-center text-xs font-bold shrink-0 mt-0.5 ${
                            isSelected ? 'bg-sky-600 text-white' : 'bg-slate-100 text-slate-600'
                          }`}
                        >
                          {u.num}
                        </div>
                        <div className="flex-1">
                          <span className="text-xs text-slate-400 block mb-0.5">{u.label}</span>
                          <span className="text-sm font-bold block">{u.title}</span>
                        </div>
                        {isSelected && <Check className="h-5 w-5 text-sky-600 shrink-0 mt-1" />}
                      </button>
                    );
                  })}
                </div>
              )}
            </div>

            {/* Step 5: Unit Practice vs Specific Lesson Practice */}
            {selectedUnit && (
              <div className="pt-6 border-t border-slate-200">
                <div className="flex items-center gap-2 mb-4">
                  <span className="w-6 h-6 rounded-full bg-sky-600 text-white text-xs font-bold flex items-center justify-center">
                    ٥
                  </span>
                  <h2 className="text-base font-bold text-slate-800">
                    حدد نطاق التدريب (الوحدة أو درس محدد):
                  </h2>
                </div>

                <div className="grid grid-cols-1 sm:grid-cols-2 gap-4 mb-6">
                  {/* Option 1: Full Unit Practice */}
                  <div className="p-5 rounded-2xl border-2 border-sky-600 bg-gradient-to-br from-sky-50/80 to-white flex flex-col justify-between shadow-sm">
                    <div>
                      <div className="flex items-center gap-2 text-sky-800 font-extrabold text-base mb-1.5">
                        <Layers className="h-5 w-5 text-sky-600" />
                        <span>تدريب على الوحدة كاملة</span>
                      </div>
                      <p className="text-xs text-slate-600 leading-relaxed mb-4">
                        حل تدريبات كافة دروس {selectedUnit.title} متتابعة لترسيخ المفاهيم المترابطة.
                      </p>
                    </div>
                    <Button
                      onClick={() => startPractice('unit')}
                      className="bg-sky-600 hover:bg-sky-700 text-white font-bold py-2.5 rounded-xl w-full flex items-center justify-center gap-2"
                    >
                      <Sparkles className="h-4 w-4" />
                      <span>بدء تدريب الوحدة كاملة</span>
                    </Button>
                  </div>

                  {/* Option 2: Specific Lesson Selection */}
                  <div className="p-5 rounded-2xl border border-slate-200 bg-white flex flex-col justify-between">
                    <div>
                      <div className="flex items-center gap-2 text-slate-800 font-bold text-base mb-1.5">
                        <BookOpen className="h-5 w-5 text-slate-600" />
                        <span>تدريب على درس محدد</span>
                      </div>
                      <p className="text-xs text-slate-500 leading-relaxed mb-3">
                        اختر درساً معيناً لحل تدريباته المباشرة:
                      </p>

                      {unitLessons.length === 0 ? (
                        <div className="text-xs text-slate-400 py-2">جاري تحميل دروس الوحدة...</div>
                      ) : (
                        <div className="max-h-40 overflow-y-auto space-y-1.5 mb-4 pl-1">
                          {unitLessons.map((lesson) => (
                            <button
                              key={lesson.id}
                              type="button"
                              onClick={() => startPractice('lesson', lesson)}
                              className="w-full text-right p-2.5 rounded-lg border border-slate-100 hover:border-sky-300 hover:bg-sky-50/50 text-xs font-medium text-slate-800 transition flex items-center justify-between"
                            >
                              <span className="truncate">{lesson.title}</span>
                              <ChevronLeft className="h-3.5 w-3.5 text-slate-400 shrink-0" />
                            </button>
                          ))}
                        </div>
                      )}
                    </div>
                  </div>
                </div>
              </div>
            )}
          </section>
        </div>
      </main>
    );
  }

  // --- 2. LOADING STATE ---
  if (exercisesLoading) {
    return (
      <main className="practice-page flex items-center justify-center min-h-[100dvh]" dir="rtl">
        <div className="flex flex-col items-center gap-3 text-sky-800">
          <LoaderCircle className="h-8 w-8 animate-spin" />
          <p className="font-bold text-sm">جاري تجهيز تدريبات المنهج اليمني المعتمدة...</p>
        </div>
      </main>
    );
  }

  // --- 3. EMPTY / ERROR STATE ---
  if (exercisesError || exercises.length === 0) {
    return (
      <main className="practice-page" dir="rtl">
        <div className="practice-page__shell">
          <header className="practice-page__header">
            <button
              type="button"
              className="practice-page__back"
              onClick={() => setIsSelecting(true)}
            >
              <ArrowRight aria-hidden="true" />
              <span>اختيار وحدة أخرى</span>
            </button>
          </header>
          <div className="text-center py-16 bg-white rounded-2xl shadow-sm border border-slate-200 mt-6 px-4 max-w-lg mx-auto">
            <BookOpen className="h-12 w-12 text-slate-400 mx-auto mb-3" />
            <h2 className="text-lg font-bold text-slate-800 mb-1">
              لا توجد تدريبات متاحة حالياً لهذا الاختيار
            </h2>
            <p className="text-sm text-slate-500 mb-6">
              يمكنك اختيار وحدة أخرى أو تفعيل نمط تدريب الوحدة كاملة للاستفادة من جميع التمارين.
            </p>
            <Button
              onClick={() => setIsSelecting(true)}
              className="bg-sky-600 hover:bg-sky-700 text-white font-medium"
            >
              <SlidersHorizontal className="h-4 w-4 ml-2" />
              <span>تغيير الوحدة أو المادة</span>
            </Button>
          </div>
        </div>
      </main>
    );
  }

  // --- 4. SESSION COMPLETED RESULTS SCREEN ---
  if (isSessionComplete) {
    const accuracy = Math.round((stats.correct / exercises.length) * 100);

    let praiseMessage = 'بداية جيدة! يمكنك إعادة التدريب ومراجعة الشروحات لتثبيت فهمك.';
    if (accuracy >= 90) {
      praiseMessage = 'أداء أسطوري ومتقن جداً! أتقنت تدريبات هذه الوحدة بامتياز 🌟';
    } else if (accuracy >= 70) {
      praiseMessage = 'أحسنت يا بطل! أداء جيد جداً، استمر في المراجعة لتبلغ القمة 👍';
    }

    return (
      <main className="practice-page" dir="rtl">
        <div className="practice-page__shell">
          <header className="practice-page__header">
            <button
              type="button"
              className="practice-page__back"
              onClick={() => setIsSelecting(true)}
            >
              <ArrowRight aria-hidden="true" />
              <span>اختيار وحدة أخرى</span>
            </button>
          </header>

          <section className="bg-white rounded-2xl p-6 sm:p-8 text-center shadow-sm border border-slate-200 mt-6 max-w-2xl mx-auto">
            <div className="w-16 h-16 rounded-full bg-amber-100 text-amber-600 flex items-center justify-center mx-auto mb-4 animate-bounce">
              <Award className="h-9 w-9" />
            </div>

            <h1 className="text-2xl sm:text-3xl font-extrabold text-slate-900 mb-2">
              أحسنت يا بطل! أنهيت التدريب
            </h1>
            <p className="text-sm font-semibold text-slate-600 mb-2">
              {practiceMode === 'unit'
                ? `تدريب ${selectedUnit?.title || 'الوحدة'}`
                : `درس: ${selectedLessonTitle}`}
            </p>
            <p className="text-xs text-sky-700 bg-sky-50 inline-block px-3 py-1 rounded-full border border-sky-200 mb-6">
              {praiseMessage}
            </p>

            {/* Scorecard */}
            <div className="grid grid-cols-2 sm:grid-cols-3 gap-3 my-6">
              <div className="bg-slate-50 p-4 rounded-xl border border-slate-200">
                <span className="text-xs text-slate-500 block mb-1">الإجابات الصحيحة</span>
                <span className="text-2xl font-extrabold text-emerald-600">
                  {stats.correct} / {exercises.length}
                </span>
              </div>
              <div className="bg-slate-50 p-4 rounded-xl border border-slate-200">
                <span className="text-xs text-slate-500 block mb-1">نسبة الإتقان</span>
                <span className="text-2xl font-extrabold text-sky-600">{accuracy}%</span>
              </div>
              <div className="bg-slate-50 p-4 rounded-xl border border-slate-200 col-span-2 sm:col-span-1">
                <span className="text-xs text-slate-500 block mb-1">التقييم التربوي</span>
                <span className="text-sm font-bold text-amber-600 block mt-1">
                  {accuracy >= 90 ? 'ممتاز ★★★' : accuracy >= 70 ? 'جيد جداً ★★' : 'يحتاج مراجعة ★'}
                </span>
              </div>
            </div>

            {/* Review of Questions */}
            {stats.history.length > 0 && (
              <div className="mt-8 text-right">
                <h3 className="text-sm font-bold text-slate-800 mb-3 flex items-center gap-2">
                  <CheckCircle2 className="h-4 w-4 text-emerald-600" />
                  <span>مراجعة إجابات التدريب:</span>
                </h3>
                <div className="space-y-2.5 max-h-60 overflow-y-auto pl-1">
                  {stats.history.map((item, idx) => (
                    <div
                      key={idx}
                      className={`p-3 rounded-xl border text-xs leading-relaxed ${
                        item.isCorrect
                          ? 'border-emerald-200 bg-emerald-50/50 text-slate-800'
                          : 'border-amber-200 bg-amber-50/50 text-slate-800'
                      }`}
                    >
                      <div className="flex items-center justify-between mb-1">
                        <span className="font-bold">
                          السؤال {idx + 1}: {item.question}
                        </span>
                        {item.isCorrect ? (
                          <span className="text-emerald-700 font-bold flex items-center gap-1">
                            <Check className="h-3.5 w-3.5" /> صحيحة
                          </span>
                        ) : (
                          <span className="text-amber-700 font-bold flex items-center gap-1">
                            <XCircle className="h-3.5 w-3.5" /> مراجعة
                          </span>
                        )}
                      </div>
                      {!item.isCorrect && (
                        <div className="mt-1.5 pt-1.5 border-t border-amber-200/60 text-slate-700">
                          <span className="font-semibold text-slate-900">الإجابة المعتمدة: </span>
                          <span>{item.correctAnswer}</span>
                        </div>
                      )}
                    </div>
                  ))}
                </div>
              </div>
            )}

            {/* Action Buttons */}
            <div className="flex flex-col sm:flex-row gap-3 justify-center mt-8">
              <Button
                onClick={handleRestart}
                variant="outline"
                className="flex items-center justify-center gap-2 border-slate-300"
              >
                <RotateCcw className="h-4 w-4" />
                <span>إعادة التدريب مرة أخرى</span>
              </Button>
              <Button
                onClick={() => setIsSelecting(true)}
                className="bg-sky-600 hover:bg-sky-700 text-white font-medium flex items-center justify-center gap-2"
              >
                <SlidersHorizontal className="h-4 w-4" />
                <span>اختيار وحدة أو درس آخر</span>
              </Button>
            </div>
          </section>
        </div>
      </main>
    );
  }

  // --- 5. ACTIVE QUESTION SURFACE ---
  const currentSubjectTheme = getSubjectTheme(selectedSubjectCode);

  return (
    <main className="practice-page" dir="rtl" data-testid="page-practice">
      <div className="practice-page__shell">
        {/* Header Bar */}
        <header className="practice-page__header">
          <button
            type="button"
            className="practice-page__back"
            onClick={onBack}
            aria-label="العودة للرئيسية"
          >
            <ArrowRight aria-hidden="true" />
            <span>الرئيسية</span>
          </button>

          {/* Change Unit / Scope Pill Button */}
          <button
            type="button"
            onClick={() => setIsSelecting(true)}
            className="inline-flex items-center gap-2 border border-sky-200 bg-sky-50/80 hover:bg-sky-100/80 text-sky-900 px-3.5 py-1.5 rounded-xl text-xs font-bold transition"
            title="تغيير الوحدة أو الدرس"
          >
            <SlidersHorizontal className="h-3.5 w-3.5 text-sky-600" />
            <span>تغيير الوحدة / الدرس</span>
          </button>

          <div className="flex items-center gap-2">
            <div className="hidden sm:inline-flex items-center gap-1.5 px-2.5 py-1 rounded-full bg-slate-100 hover:bg-slate-200/80 border border-slate-200 text-xs font-bold text-slate-800 shadow-2xs transition">
              <YemenFlag size="sm" />
              <span className="text-[11px] font-extrabold text-slate-700">الجمهورية اليمنية</span>
            </div>
            <div className="practice-page__brand">
              <span className="practice-page__brand-copy">
                <strong>تدرّب مع رفيق</strong>
                <small>{currentGradeMeta.name}</small>
              </span>
            </div>
          </div>
        </header>

        {/* Selected Scope Banner */}
        <section className="practice-page__lesson" aria-labelledby="practice-lesson-title">
          <div className="practice-page__lesson-icon" aria-hidden="true">
            <BookOpen />
          </div>
          <div className="practice-page__lesson-copy">
            <div className="flex items-center gap-2 mb-1">
              <span className="text-[11px] font-bold bg-slate-100 text-slate-800 px-2 py-0.5 rounded-md">
                {currentGradeMeta.name}
              </span>
              <span
                className={`text-[11px] font-bold px-2 py-0.5 rounded-md ${currentSubjectTheme.badge}`}
              >
                {currentSubjectMeta.name}
              </span>
              <span className="text-[11px] text-slate-500">
                {practiceMode === 'unit' ? 'تدريب الوحدة كاملة' : 'تدريب درس محدد'}
              </span>
            </div>
            <h1 id="practice-lesson-title" className="text-base sm:text-lg font-bold text-slate-900">
              {practiceMode === 'unit'
                ? selectedUnit?.title || 'الوحدة المقررة'
                : selectedLessonTitle || 'الدرس المقرر'}
            </h1>
          </div>
          <div className="text-left shrink-0">
            <span className="bg-sky-50 text-sky-800 text-xs font-bold px-3 py-1.5 rounded-full border border-sky-200 block text-center">
              السؤال {currentIndex + 1} من {exercises.length}
            </span>
          </div>
        </section>

        {/* Active Question Box */}
        <section className="bg-white rounded-2xl p-5 sm:p-7 shadow-sm border border-slate-200 mt-5">
          {/* Animated Progress Bar */}
          <div className="w-full bg-slate-100 h-2 rounded-full mb-6 overflow-hidden">
            <div
              className="bg-sky-600 h-full transition-all duration-300 rounded-full"
              style={{ width: `${((currentIndex + 1) / exercises.length) * 100}%` }}
            />
          </div>

          {/* Question Metadata & Title */}
          <div className="mb-6">
            <div className="flex items-center gap-2 mb-2">
              <span className="text-xs font-bold text-sky-700 bg-sky-50 px-2.5 py-1 rounded-md inline-block">
                {currentExercise.questionType === 'multiple_choice'
                  ? 'اختيار من متعدد'
                  : 'سؤال تطبيقي'}
              </span>
              {currentExercise.lessonTitle && (
                <span className="text-xs text-slate-500 bg-slate-100 px-2.5 py-1 rounded-md">
                  الدرس: {currentExercise.lessonTitle}
                </span>
              )}
            </div>
            <h2 className="text-lg sm:text-xl font-bold text-slate-900 leading-relaxed mt-2">
              {currentExercise.question}
            </h2>
          </div>

          {/* Multiple Choice Options */}
          {normalizedChoices.length > 0 ? (
            <div className="space-y-2.5 mb-6">
              {normalizedChoices.map((choice) => {
                const isSelected = studentAnswer === choice.text;
                let choiceStyle =
                  'border-slate-200 hover:border-slate-300 bg-white text-slate-800';

                if (isSelected) {
                  choiceStyle = 'border-sky-600 bg-sky-50 text-sky-900 ring-2 ring-sky-600/20';
                }

                if (feedback?.checked) {
                  const isCorrectChoice =
                    feedback.correctAnswer === choice.text ||
                    (feedback.isCorrect && isSelected);

                  if (isCorrectChoice) {
                    choiceStyle = 'border-emerald-500 bg-emerald-50 text-emerald-950 font-bold';
                  } else if (isSelected && !feedback.isCorrect) {
                    choiceStyle = 'border-amber-500 bg-amber-50 text-amber-950';
                  }
                }

                return (
                  <button
                    key={choice.id}
                    disabled={feedback?.checked}
                    onClick={() => setStudentAnswer(choice.text)}
                    className={`w-full text-right p-3.5 rounded-xl border transition text-sm font-medium flex items-center justify-between ${choiceStyle}`}
                  >
                    <div className="flex items-center gap-3">
                      <span className="w-6 h-6 rounded-lg bg-slate-100 text-slate-700 flex items-center justify-center text-xs font-bold">
                        {choice.id}
                      </span>
                      <span>{choice.text}</span>
                    </div>
                    {isSelected && !feedback?.checked && (
                      <div className="w-2.5 h-2.5 rounded-full bg-sky-600" />
                    )}
                  </button>
                );
              })}
            </div>
          ) : (
            /* Text Input for Math / Short Answer */
            <div className="mb-6">
              <label className="text-xs text-slate-600 block mb-2 font-medium">
                اكتب إجابتك هنا (بالرموز أو الأرقام العربية):
              </label>
              <Input
                disabled={feedback?.checked}
                value={studentAnswer}
                onChange={(e) => setStudentAnswer(e.target.value)}
                onKeyDown={(e) => {
                  if (e.key === 'Enter' && !feedback?.checked) {
                    handleSubmitAnswer();
                  }
                }}
                placeholder="اكتب الإجابة..."
                className="text-right text-base py-3 px-4 rounded-xl border-slate-300 focus:border-sky-600"
              />
            </div>
          )}

          {/* Feedback Section (Shown after checking) */}
          {feedback?.checked && (
            <div
              className={`p-4 rounded-xl mb-6 border transition-all ${
                feedback.isCorrect
                  ? 'bg-emerald-50 border-emerald-200 text-emerald-950'
                  : 'bg-amber-50 border-amber-200 text-amber-950'
              }`}
            >
              <div className="flex items-center gap-2 mb-2 font-bold">
                {feedback.isCorrect ? (
                  <>
                    <CheckCircle2 className="h-5 w-5 text-emerald-600 shrink-0" />
                    <span>{feedback.text}</span>
                  </>
                ) : (
                  <>
                    <XCircle className="h-5 w-5 text-amber-600 shrink-0" />
                    <span>{feedback.text}</span>
                  </>
                )}
              </div>

              {/* Show Textbook Correct Answer if incorrect */}
              {!feedback.isCorrect && feedback.correctAnswer && (
                <div className="mt-2 text-xs sm:text-sm font-semibold text-slate-900 bg-white/70 p-2.5 rounded-lg border border-amber-200/60">
                  <span>الإجابة المعتمدة من الكتاب المدرسي: </span>
                  <span className="text-emerald-700 font-bold">
                    {String(feedback.correctAnswer)}
                  </span>
                </div>
              )}

              {/* Explanation & Steps from Yemeni Textbook */}
              {feedback.explanation && (
                <div className="mt-3 pt-3 border-t border-black/10 text-xs sm:text-sm leading-relaxed flex items-start gap-2">
                  <Lightbulb className="h-4 w-4 text-amber-600 shrink-0 mt-0.5" />
                  <div>
                    <span className="font-semibold block mb-0.5">شرح خطوات الحل المنهجية:</span>
                    <p className="text-slate-800">{feedback.explanation}</p>
                  </div>
                </div>
              )}
            </div>
          )}

          {/* Action Buttons */}
          <div className="flex items-center justify-between pt-2">
            {!feedback?.checked ? (
              <Button
                onClick={handleSubmitAnswer}
                disabled={!studentAnswer.trim() || isSubmitting}
                className="bg-sky-600 hover:bg-sky-700 text-white px-6 py-2.5 rounded-xl font-medium w-full sm:w-auto"
              >
                {isSubmitting ? (
                  <span className="flex items-center gap-2">
                    <LoaderCircle className="h-4 w-4 animate-spin" />
                    جاري التحقق...
                  </span>
                ) : (
                  'تحقق من الإجابة'
                )}
              </Button>
            ) : (
              <div className="flex items-center gap-3 w-full justify-end">
                {!feedback.isCorrect && (
                  <Button
                    variant="outline"
                    onClick={() => {
                      setFeedback(null);
                      setStudentAnswer('');
                    }}
                    className="border-slate-300"
                  >
                    محاولة مجدداً
                  </Button>
                )}
                <Button
                  onClick={handleNextQuestion}
                  className="bg-emerald-600 hover:bg-emerald-700 text-white px-6 py-2.5 rounded-xl font-medium"
                >
                  <span>
                    {currentIndex + 1 < exercises.length
                      ? 'السؤال التالي'
                      : 'عرض النتيجة الختامية'}
                  </span>
                  <ChevronLeft className="h-4 w-4 mr-1" />
                </Button>
              </div>
            )}
          </div>
        </section>
      </div>
    </main>
  );
}
