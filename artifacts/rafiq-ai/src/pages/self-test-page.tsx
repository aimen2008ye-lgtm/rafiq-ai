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
  Timer,
  FileCheck2,
  Trophy,
} from 'lucide-react';
import { Button } from '@/components/ui/button';
import { Input } from '@/components/ui/input';
import { useAuth } from '@/lib/auth-context';
import YemenFlag from '@/components/yemen-flag';
import { GRADE_SUBJECTS_MAP } from '@/curriculum-catalog';
import { GRADES_LIST } from './practice-page';
import './practice-page.css';

// Subject Theme Helper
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

interface SelfTestQuestion {
  id: number;
  lessonId: number;
  lessonTitle: string;
  unitId: number;
  unitTitle: string;
  partNumber: number;
  subjectName: string;
  questionType: string;
  question: string;
  choices?: Array<{ id: string; text: string }> | string[] | null;
  explanation?: string | null;
  difficulty?: string;
  sortOrder: number;
}

interface SelfTestPageProps {
  initialGrade?: string;
  initialSubject?: string | null;
  onBack: () => void;
  onNavigateToPractice?: () => void;
}

export default function SelfTestPage({
  initialGrade = '9',
  initialSubject = 'mathematics',
  onBack,
  onNavigateToPractice,
}: SelfTestPageProps) {
  const { user } = useAuth();

  // Selection state - Strictly Full Subject (no unit or lesson selection)
  const [selectedGrade, setSelectedGrade] = useState<string>(initialGrade || '9');
  const [selectedSubjectCode, setSelectedSubjectCode] = useState<string>(
    initialSubject || 'mathematics'
  );
  const [examScope, setExamScope] = useState<'all' | 'part-1' | 'part-2'>('all');
  const [questionCount, setQuestionCount] = useState<number>(15);
  const [isSelecting, setIsSelecting] = useState<boolean>(true);

  // Active Test States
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
  const [timerSeconds, setTimerSeconds] = useState(0);
  const [isTimerRunning, setIsTimerRunning] = useState(false);
  const [stats, setStats] = useState<{
    correct: number;
    totalAnswered: number;
    history: Array<{
      question: string;
      unitTitle: string;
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
  const [isExamComplete, setIsExamComplete] = useState(false);

  // Available subjects for selected Grade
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

  // Fetch subject-level questions across the ENTIRE subject
  const {
    data: questionsData,
    isLoading: questionsLoading,
    isError: questionsError,
    refetch: refetchQuestions,
  } = useQuery<{ exercises: SelfTestQuestion[]; totalAvailable: number }>({
    queryKey: [
      'self-test-exercises',
      selectedGrade,
      selectedSubjectCode,
      examScope,
      questionCount,
    ],
    enabled: !isSelecting && Boolean(selectedSubjectCode),
    queryFn: async () => {
      let url = `/api/lessons/subject-exercises?subjectCode=${selectedSubjectCode}&grade=${selectedGrade}&limit=${questionCount}&preview=1`;
      if (examScope === 'part-1') url += '&part=1';
      if (examScope === 'part-2') url += '&part=2';

      const res = await fetch(url);
      if (!res.ok) throw new Error('تعذر تحميل أسئلة الاختبار الشامل');
      return res.json();
    },
  });

  const questions = questionsData?.exercises || [];
  const currentQuestion = questions[currentIndex];

  // Timer effect
  useEffect(() => {
    let interval: NodeJS.Timeout | null = null;
    if (isTimerRunning && !isExamComplete) {
      interval = setInterval(() => {
        setTimerSeconds((prev) => prev + 1);
      }, 1000);
    }
    return () => {
      if (interval) clearInterval(interval);
    };
  }, [isTimerRunning, isExamComplete]);

  // Format seconds to mm:ss
  const formatTime = (secs: number) => {
    const m = Math.floor(secs / 60);
    const s = secs % 60;
    return `${m.toString().padStart(2, '0')}:${s.toString().padStart(2, '0')}`;
  };

  // Normalize choices
  const normalizedChoices = useMemo(() => {
    if (!currentQuestion?.choices || !Array.isArray(currentQuestion.choices)) return [];
    return currentQuestion.choices.map((c: any, idx: number) => {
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
  }, [currentQuestion]);

  // Start exam handler
  const handleStartExam = () => {
    setCurrentIndex(0);
    setStudentAnswer('');
    setFeedback(null);
    setStats({ correct: 0, totalAnswered: 0, history: [] });
    setTimerSeconds(0);
    setIsExamComplete(false);
    setIsSelecting(false);
    setIsTimerRunning(true);
    refetchQuestions();
  };

  // Submit answer
  const handleSubmitAnswer = async () => {
    if (!currentQuestion || !studentAnswer.trim() || isSubmitting) return;

    setIsSubmitting(true);
    try {
      const res = await fetch('/api/student/practice/submit', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          exerciseId: currentQuestion.id,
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
            question: currentQuestion.question,
            unitTitle: currentQuestion.unitTitle,
            studentAnswer: studentAnswer.trim(),
            correctAnswer: result.correctAnswer || studentAnswer.trim(),
            isCorrect: result.isCorrect,
            explanation: result.explanation,
          },
        ],
      }));
    } catch {
      alert('حدث خطأ أثناء فحص الإجابة، يرجى المحاولة ثانية.');
    } finally {
      setIsSubmitting(false);
    }
  };

  const handleNextQuestion = () => {
    setFeedback(null);
    setStudentAnswer('');
    if (currentIndex + 1 < questions.length) {
      setCurrentIndex((prev) => prev + 1);
    } else {
      setIsExamComplete(true);
      setIsTimerRunning(false);
    }
  };

  // --- 1. SELECTION SCREEN (FULL SUBJECT EXAM CONFIG) ---
  if (isSelecting) {
    const currentTheme = getSubjectTheme(selectedSubjectCode);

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
                  <strong>اختبر نفسك</strong>
                  <small>محاكي الاختبارات الوزارية الشاملة</small>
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
                  <span className="text-white/90">محاكي الاختبارات الوزارية المؤتمتة</span>
                </div>
                <h1 className="text-xl sm:text-2xl font-black text-white">
                  محاكي الاختبارات الوزارية الشاملة
                </h1>
                <p className="text-xs sm:text-sm text-sky-100 max-w-lg mt-1 leading-relaxed">
                  اختبار شامل لكافة وحدات المنهج مع عدّاد زمني وتصحيح فوري محاكٍ تماماً لاختبارات الشهادة الوزارية.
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
            {/* Banner info */}
            <div className="text-center max-w-xl mx-auto mb-7">
              <div className="inline-flex items-center gap-2 bg-amber-50 text-amber-900 text-xs font-bold px-3 py-1.5 rounded-full mb-3 border border-amber-200">
                <Trophy className="h-4 w-4 text-amber-600" />
                <span>اختبار تجريبي شامل للمادة كاملة</span>
              </div>
              <h1 className="text-2xl sm:text-3xl font-extrabold text-slate-900 tracking-tight mb-2">
                محاكي الاختبارات الوزارية
              </h1>
              <p className="text-sm text-slate-600 leading-relaxed">
                اختبار متكامل يشمل جميع وحدات ودروس المادة دفعة واحدة دون تحديد وحدة أو درس، لقياس
                مستوى الاستعداد الحقيقي للاختبارات النهائية.
              </p>
            </div>

            {/* Prompt for Unit-by-Unit Practice */}
            {onNavigateToPractice && (
              <div className="mb-7 p-3.5 bg-gradient-to-r from-sky-50 to-blue-50 rounded-xl border border-sky-200 flex items-center justify-between gap-3">
                <div className="flex items-center gap-2.5">
                  <BookOpen className="h-5 w-5 text-sky-600 shrink-0" />
                  <div className="text-right">
                    <p className="text-xs font-bold text-sky-950">
                      هل تريد التدرب على وحدة أو درس معين؟
                    </p>
                    <p className="text-[11px] text-sky-700">
                      يمكنك الانتقال إلى صفحة «تدرّب» لتحديد الدروس والوحدات الفردية.
                    </p>
                  </div>
                </div>
                <button
                  type="button"
                  onClick={onNavigateToPractice}
                  className="bg-sky-600 hover:bg-sky-700 text-white text-xs font-bold px-3.5 py-1.5 rounded-lg whitespace-nowrap transition"
                >
                  صفحة تدرب ←
                </button>
              </div>
            )}

            {/* Step 1: Grade Selection (الصف الدراسي) */}
            <div className="mb-8">
              <div className="flex items-center gap-2 mb-3">
                <span className="w-6 h-6 rounded-full bg-amber-600 text-white text-xs font-bold flex items-center justify-center">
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
                      onClick={() => setSelectedGrade(g.id)}
                      className={`p-4 rounded-xl border text-right transition flex items-start justify-between gap-3 ${
                        isSelected
                          ? 'border-amber-600 bg-amber-50/80 ring-2 ring-amber-500/20 text-amber-950 font-bold shadow-sm'
                          : 'border-slate-200 hover:border-slate-300 bg-white text-slate-700'
                      }`}
                    >
                      <div className="flex items-start gap-3">
                        <div
                          className={`p-2 rounded-lg mt-0.5 ${
                            isSelected ? 'bg-amber-600 text-white' : 'bg-slate-100 text-slate-600'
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
                        <div className="w-5 h-5 rounded-full bg-amber-600 text-white flex items-center justify-center shrink-0 mt-1">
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
                    تم تفعيل بنك الاختبارات الشاملة للصف الثالث الثانوي (الشهادة الثانوية) بنظام الأتمتة الوزاري لجميع المواد.
                  </span>
                </div>
              )}
            </div>

            {/* Step 2: Subject Selection (المادة كاملة) */}
            <div className="mb-8">
              <div className="flex items-center gap-2 mb-3">
                <span className="w-6 h-6 rounded-full bg-amber-600 text-white text-xs font-bold flex items-center justify-center">
                  ٢
                </span>
                <h2 className="text-base font-bold text-slate-800">اختر مادة الاختبار الشامل:</h2>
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
                      onClick={() => setSelectedSubjectCode(s.code)}
                      className={`p-3.5 rounded-xl border text-right transition flex flex-col items-start gap-2 relative ${
                        isSelected
                          ? `${sTheme.border} ${sTheme.bg} ring-2 ring-amber-500/30 shadow-sm`
                          : 'border-slate-200 hover:border-slate-300 bg-white hover:bg-slate-50'
                      }`}
                    >
                      <div className={`p-2 rounded-lg ${sTheme.bg} ${sTheme.color}`}>
                        <Icon className="h-5 w-5" />
                      </div>
                      <span className="text-xs font-bold text-slate-800 block">{s.name}</span>
                      {isSelected && (
                        <div className="absolute top-2 left-2 w-2 h-2 rounded-full bg-amber-600" />
                      )}
                    </button>
                  );
                })}
              </div>
            </div>

            {/* Step 3: Exam Scope (نطاق المادة) */}
            <div className="mb-8">
              <div className="flex items-center gap-2 mb-3">
                <span className="w-6 h-6 rounded-full bg-amber-600 text-white text-xs font-bold flex items-center justify-center">
                  ٣
                </span>
                <h2 className="text-base font-bold text-slate-800">نطاق المادة للاختبار:</h2>
              </div>
              <div className="grid grid-cols-1 sm:grid-cols-3 gap-3">
                <button
                  type="button"
                  onClick={() => setExamScope('all')}
                  className={`p-3.5 rounded-xl border text-right transition ${
                    examScope === 'all'
                      ? 'border-amber-600 bg-amber-50/80 text-amber-950 ring-2 ring-amber-500/20 font-bold'
                      : 'border-slate-200 hover:border-slate-300 bg-white text-slate-700'
                  }`}
                >
                  <span className="text-sm font-bold block mb-1">
                    🌟 المادة كاملة (الفصلان معاً)
                  </span>
                  <span className="text-xs text-slate-500 block">
                    محاكاة للاختبار الوزاري النهائي لكامل الكتابين.
                  </span>
                </button>

                <button
                  type="button"
                  onClick={() => setExamScope('part-1')}
                  className={`p-3.5 rounded-xl border text-right transition ${
                    examScope === 'part-1'
                      ? 'border-amber-600 bg-amber-50/80 text-amber-950 ring-2 ring-amber-500/20 font-bold'
                      : 'border-slate-200 hover:border-slate-300 bg-white text-slate-700'
                  }`}
                >
                  <span className="text-sm font-bold block mb-1">
                    {currentSubjectMeta.code === 'english' ? '📘 الجزء الأول والثاني' : '📘 الفصل الدراسي الأول كاملاً'}
                  </span>
                  <span className="text-xs text-slate-500 block">
                    {currentSubjectMeta.code === 'english' ? 'يشمل كافة وحدات كتاب الحصة.' : 'يشمل كافة وحدات الجزء الأول دون استثناء.'}
                  </span>
                </button>

                <button
                  type="button"
                  onClick={() => setExamScope('part-2')}
                  className={`p-3.5 rounded-xl border text-right transition ${
                    examScope === 'part-2'
                      ? 'border-amber-600 bg-amber-50/80 text-amber-950 ring-2 ring-amber-500/20 font-bold'
                      : 'border-slate-200 hover:border-slate-300 bg-white text-slate-700'
                  }`}
                >
                  <span className="text-sm font-bold block mb-1">
                    {currentSubjectMeta.code === 'english' ? '📗 (Work Book)' : '📗 الفصل الدراسي الثاني كاملاً'}
                  </span>
                  <span className="text-xs text-slate-500 block">
                    {currentSubjectMeta.code === 'english' ? 'يشمل كافة وحدات وتمارين كتاب الأنشطة.' : 'يشمل كافة وحدات الجزء الثاني دون استثناء.'}
                  </span>
                </button>
              </div>
            </div>

            {/* Step 4: Number of Questions */}
            <div className="mb-8">
              <div className="flex items-center gap-2 mb-3">
                <span className="w-6 h-6 rounded-full bg-amber-600 text-white text-xs font-bold flex items-center justify-center">
                  ٤
                </span>
                <h2 className="text-base font-bold text-slate-800">عدد أسئلة الاختبار:</h2>
              </div>
              <div className="flex gap-3 max-w-md">
                {[10, 15, 20].map((count) => (
                  <button
                    key={count}
                    type="button"
                    onClick={() => setQuestionCount(count)}
                    className={`flex-1 py-3 px-4 rounded-xl border text-center font-bold text-sm transition ${
                      questionCount === count
                        ? 'border-amber-600 bg-amber-50 text-amber-900 ring-2 ring-amber-500/20'
                        : 'border-slate-200 hover:border-slate-300 text-slate-700 bg-white'
                    }`}
                  >
                    {count} سؤالاً
                  </button>
                ))}
              </div>
            </div>

            {/* Launch Exam Button */}
            <div className="pt-6 border-t border-slate-200">
              <Button
                onClick={handleStartExam}
                className="bg-amber-600 hover:bg-amber-700 text-white font-bold py-3.5 px-8 rounded-xl text-base w-full sm:w-auto flex items-center justify-center gap-2.5 shadow-sm"
              >
                <Trophy className="h-5 w-5" />
                <span>بدء الاختبار الوزاري الشامل في {currentSubjectMeta.name}</span>
              </Button>
            </div>
          </section>
        </div>
      </main>
    );
  }

  // --- 2. LOADING STATE ---
  if (questionsLoading) {
    return (
      <main className="practice-page flex items-center justify-center min-h-[100dvh]" dir="rtl">
        <div className="flex flex-col items-center gap-3 text-amber-900">
          <LoaderCircle className="h-8 w-8 animate-spin text-amber-600" />
          <p className="font-bold text-sm">
            جاري سحب وتجهيز أسئلة الاختبار الوزاري الشامل من كافة وحدات المادة...
          </p>
        </div>
      </main>
    );
  }

  // --- 3. EMPTY / ERROR STATE ---
  if (questionsError || questions.length === 0) {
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
              <span>العودة لاختيار مادة أخرى</span>
            </button>
          </header>
          <div className="text-center py-16 bg-white rounded-2xl shadow-sm border border-slate-200 mt-6 px-4 max-w-lg mx-auto">
            <BookOpen className="h-12 w-12 text-slate-400 mx-auto mb-3" />
            <h2 className="text-lg font-bold text-slate-800 mb-1">
              تعذر تجهيز أسئلة كافية لهذه المادة
            </h2>
            <p className="text-sm text-slate-500 mb-6">
              يرجى اختيار مادة أخرى أو تقليل عدد الأسئلة للاختبار.
            </p>
            <Button
              onClick={() => setIsSelecting(true)}
              className="bg-amber-600 hover:bg-amber-700 text-white font-medium"
            >
              العودة لاختيار المادة
            </Button>
          </div>
        </div>
      </main>
    );
  }

  // --- 4. EXAM COMPLETED RESULTS & CERTIFICATE SCREEN ---
  if (isExamComplete) {
    const accuracy = Math.round((stats.correct / questions.length) * 100);

    let ratingText = 'ممتاز (مع مرتبة الشرف)';
    let ratingColor = 'text-emerald-700 bg-emerald-50 border-emerald-200';
    let praise =
      'أداء استثنائي ومتقن! تدل نتيجتك على استيعابك الكامل لمنهج المادة وجاهزيتك للاختبار النهائي 🌟';

    if (accuracy < 50) {
      ratingText = 'يحتاج إلى مراجعة مكثفة';
      ratingColor = 'text-rose-700 bg-rose-50 border-rose-200';
      praise =
        'تحتاج إلى مزيد من المذاكرة والتدريب على الوحدات. ننصحك بالرجوع إلى صفحة تدرب ومراجعة شروحات الدروس 📚';
    } else if (accuracy < 65) {
      ratingText = 'مقبول';
      ratingColor = 'text-amber-700 bg-amber-50 border-amber-200';
      praise = 'أداء لا بأس به، لكنك بحاجة لترسيخ المفاهيم أكثر للوصول إلى الدرجات العالية 👍';
    } else if (accuracy < 85) {
      ratingText = 'جيد جداً';
      ratingColor = 'text-blue-700 bg-blue-50 border-blue-200';
      praise = 'أحسنت يا بطل! أداء قوي جداً ومستوى متميز في المادة ✨';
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
              <span>اختبار مادة أخرى</span>
            </button>
          </header>

          <section className="bg-white rounded-3xl p-6 sm:p-9 text-center shadow-md border-2 border-amber-200 mt-6 max-w-2xl mx-auto relative overflow-hidden">
            {/* Top decorative ribbon */}
            <div className="absolute top-0 right-0 left-0 h-3 bg-gradient-to-r from-amber-500 via-orange-400 to-amber-600" />

            <div className="w-20 h-20 rounded-full bg-amber-100 text-amber-600 flex items-center justify-center mx-auto mb-4 animate-bounce">
              <Trophy className="h-10 w-10" />
            </div>

            <div className="inline-block bg-slate-100 text-slate-700 text-xs font-bold px-3 py-1 rounded-full mb-2">
              {currentGradeMeta.name} • {currentSubjectMeta.name}
            </div>

            <h1 className="text-2xl sm:text-3xl font-extrabold text-slate-900 mb-2">
              شهادة تقييم الاختبار الوزاري الشامل
            </h1>
            <p className="text-xs sm:text-sm text-slate-600 max-w-md mx-auto mb-5 leading-relaxed">
              {praise}
            </p>

            {/* Official Yemeni Rating Badge */}
            <div
              className={`inline-flex items-center gap-2 px-5 py-2 rounded-2xl border text-base font-extrabold mb-6 ${ratingColor}`}
            >
              <span>التقدير العام:</span>
              <span>{ratingText}</span>
            </div>

            {/* Scorecard */}
            <div className="grid grid-cols-3 gap-3 my-6">
              <div className="bg-slate-50 p-4 rounded-xl border border-slate-200">
                <span className="text-xs text-slate-500 block mb-1">الدرجة المحققة</span>
                <span className="text-2xl font-extrabold text-emerald-600">
                  {stats.correct} / {questions.length}
                </span>
              </div>
              <div className="bg-slate-50 p-4 rounded-xl border border-slate-200">
                <span className="text-xs text-slate-500 block mb-1">النسبة المئوية</span>
                <span className="text-2xl font-extrabold text-amber-600">{accuracy}%</span>
              </div>
              <div className="bg-slate-50 p-4 rounded-xl border border-slate-200">
                <span className="text-xs text-slate-500 block mb-1">وقت الاختبار</span>
                <span className="text-2xl font-extrabold text-slate-700">
                  {formatTime(timerSeconds)}
                </span>
              </div>
            </div>

            {/* Questions Detailed Review */}
            {stats.history.length > 0 && (
              <div className="mt-8 text-right">
                <h3 className="text-sm font-bold text-slate-800 mb-3 flex items-center gap-2">
                  <FileCheck2 className="h-4 w-4 text-amber-600" />
                  <span>مراجعة تفصيلية لجميع أسئلة الاختبار:</span>
                </h3>
                <div className="space-y-3 max-h-72 overflow-y-auto pl-1">
                  {stats.history.map((item, idx) => (
                    <div
                      key={idx}
                      className={`p-3.5 rounded-xl border text-xs leading-relaxed ${
                        item.isCorrect
                          ? 'border-emerald-200 bg-emerald-50/50 text-slate-800'
                          : 'border-amber-200 bg-amber-50/50 text-slate-800'
                      }`}
                    >
                      <div className="flex items-center justify-between mb-1.5">
                        <div className="font-bold flex items-center gap-1.5">
                          <span>س{idx + 1}: {item.question}</span>
                        </div>
                        {item.isCorrect ? (
                          <span className="text-emerald-700 font-bold shrink-0 flex items-center gap-1">
                            <Check className="h-3.5 w-3.5" /> صحيحة
                          </span>
                        ) : (
                          <span className="text-amber-700 font-bold shrink-0 flex items-center gap-1">
                            <XCircle className="h-3.5 w-3.5" /> خاطئة
                          </span>
                        )}
                      </div>
                      <div className="text-[11px] text-slate-500 mb-1">
                        مصدر السؤال: {item.unitTitle}
                      </div>
                      {!item.isCorrect && (
                        <div className="mt-1.5 pt-1.5 border-t border-amber-200/60 text-slate-800">
                          <span className="font-bold text-slate-900">الإجابة المعتمدة: </span>
                          <span className="text-emerald-700 font-bold">{item.correctAnswer}</span>
                        </div>
                      )}
                    </div>
                  ))}
                </div>
              </div>
            )}

            {/* Actions */}
            <div className="flex flex-col sm:flex-row gap-3 justify-center mt-8">
              <Button
                onClick={handleStartExam}
                variant="outline"
                className="flex items-center justify-center gap-2 border-slate-300"
              >
                <RotateCcw className="h-4 w-4" />
                <span>إعادة الاختبار بأسئلة جديدة</span>
              </Button>
              <Button
                onClick={() => setIsSelecting(true)}
                className="bg-amber-600 hover:bg-amber-700 text-white font-medium flex items-center justify-center gap-2"
              >
                <SlidersHorizontal className="h-4 w-4" />
                <span>اختيار مادة أخرى</span>
              </Button>
            </div>
          </section>
        </div>
      </main>
    );
  }

  // --- 5. ACTIVE EXAM QUESTION SURFACE ---
  const currentSubjectTheme = getSubjectTheme(selectedSubjectCode);

  return (
    <main className="practice-page" dir="rtl" data-testid="page-self-test">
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

          {/* Change Subject Pill */}
          <button
            type="button"
            onClick={() => setIsSelecting(true)}
            className="inline-flex items-center gap-2 border border-amber-200 bg-amber-50/80 hover:bg-amber-100/80 text-amber-950 px-3.5 py-1.5 rounded-xl text-xs font-bold transition"
            title="تغيير المادة"
          >
            <SlidersHorizontal className="h-3.5 w-3.5 text-amber-600" />
            <span>تغيير المادة</span>
          </button>

          <div className="flex items-center gap-2">
            <div className="hidden sm:inline-flex items-center gap-1.5 px-2.5 py-1 rounded-full bg-slate-100 hover:bg-slate-200/80 border border-slate-200 text-xs font-bold text-slate-800 shadow-2xs transition">
              <YemenFlag size="sm" />
              <span className="text-[11px] font-extrabold text-slate-700">الجمهورية اليمنية</span>
            </div>
            {/* Timer Display */}
            <div className="flex items-center gap-2 bg-slate-100 text-slate-800 px-3 py-1.5 rounded-xl text-xs font-mono font-bold">
              <Timer className="h-4 w-4 text-amber-600" />
              <span>{formatTime(timerSeconds)}</span>
            </div>
          </div>
        </header>

        {/* Exam Banner */}
        <section className="practice-page__lesson" aria-labelledby="practice-lesson-title">
          <div className="practice-page__lesson-icon" aria-hidden="true">
            <Trophy />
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
              <span className="text-[11px] text-amber-800 bg-amber-50 px-2 py-0.5 rounded-md border border-amber-200 font-bold">
                {examScope === 'all'
                  ? 'المادة كاملة (شامل)'
                  : examScope === 'part-1'
                  ? (currentSubjectMeta.part1Label || (currentSubjectMeta.code === 'english' ? 'الجزء الأول والثاني' : 'الجزء الأول'))
                  : (currentSubjectMeta.part2Label || (currentSubjectMeta.code === 'english' ? '(Work Book)' : 'الجزء الثاني'))}
              </span>
            </div>
            <h1 id="practice-lesson-title" className="text-base sm:text-lg font-bold text-slate-900">
              اختبار وزاري تجريبي شامل في {currentSubjectMeta.name}
            </h1>
          </div>
          <div className="text-left shrink-0">
            <span className="bg-amber-50 text-amber-900 text-xs font-bold px-3 py-1.5 rounded-full border border-amber-200 block text-center">
              السؤال {currentIndex + 1} من {questions.length}
            </span>
          </div>
        </section>

        {/* Active Question Box */}
        <section className="bg-white rounded-2xl p-5 sm:p-7 shadow-sm border border-slate-200 mt-5">
          {/* Animated Progress Bar */}
          <div className="w-full bg-slate-100 h-2 rounded-full mb-6 overflow-hidden">
            <div
              className="bg-amber-600 h-full transition-all duration-300 rounded-full"
              style={{ width: `${((currentIndex + 1) / questions.length) * 100}%` }}
            />
          </div>

          {/* Question Metadata */}
          <div className="mb-6">
            <div className="flex items-center gap-2 mb-2 flex-wrap">
              <span className="text-xs font-bold text-amber-800 bg-amber-50 px-2.5 py-1 rounded-md inline-block">
                {currentQuestion.questionType === 'multiple_choice'
                  ? 'اختيار من متعدد'
                  : 'سؤال تطبيقي'}
              </span>
              <span className="text-xs text-slate-600 bg-slate-100 px-2.5 py-1 rounded-md">
                {currentQuestion.unitTitle}
              </span>
            </div>
            <h2 className="text-lg sm:text-xl font-bold text-slate-900 leading-relaxed mt-2">
              {currentQuestion.question}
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
                  choiceStyle = 'border-amber-600 bg-amber-50 text-amber-950 ring-2 ring-amber-600/20';
                }

                if (feedback?.checked) {
                  const isCorrectChoice =
                    feedback.correctAnswer === choice.text ||
                    (feedback.isCorrect && isSelected);

                  if (isCorrectChoice) {
                    choiceStyle = 'border-emerald-500 bg-emerald-50 text-emerald-950 font-bold';
                  } else if (isSelected && !feedback.isCorrect) {
                    choiceStyle = 'border-rose-400 bg-rose-50 text-rose-950';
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
                      <div className="w-2.5 h-2.5 rounded-full bg-amber-600" />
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
                className="text-right text-base py-3 px-4 rounded-xl border-slate-300 focus:border-amber-600"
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
                  <span>الإجابة المعتمدة من الكتاب الوزاري: </span>
                  <span className="text-emerald-700 font-bold">
                    {String(feedback.correctAnswer)}
                  </span>
                </div>
              )}

              {/* Explanation & Steps */}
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
                className="bg-amber-600 hover:bg-amber-700 text-white px-6 py-2.5 rounded-xl font-medium w-full sm:w-auto"
              >
                {isSubmitting ? (
                  <span className="flex items-center gap-2">
                    <LoaderCircle className="h-4 w-4 animate-spin" />
                    جاري التحقق...
                  </span>
                ) : (
                  'تحقق وتسجيل الإجابة'
                )}
              </Button>
            ) : (
              <div className="flex items-center gap-3 w-full justify-end">
                <Button
                  onClick={handleNextQuestion}
                  className="bg-emerald-600 hover:bg-emerald-700 text-white px-6 py-2.5 rounded-xl font-medium"
                >
                  <span>
                    {currentIndex + 1 < questions.length
                      ? 'السؤال التالي'
                      : 'عرض نتيجة الاختبار والشهادة'}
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
