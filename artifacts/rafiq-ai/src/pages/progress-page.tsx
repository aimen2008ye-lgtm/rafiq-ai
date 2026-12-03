import { useState, useMemo, useEffect } from 'react';
import { useQuery } from '@tanstack/react-query';
import {
  TrendingUp,
  Award,
  BookOpen,
  CheckCircle2,
  XCircle,
  Clock,
  ArrowRight,
  Sparkles,
  BarChart3,
  Calendar,
  LogIn,
  Layers,
  Calculator,
  Atom,
  Languages,
  Landmark,
  Compass,
  ShieldCheck,
  Trophy,
  Flame,
  Check,
  ChevronLeft,
  User,
  Settings,
  MapPin,
  School,
  Target,
  Edit3,
} from 'lucide-react';
import { Button } from '@/components/ui/button';
import { Input } from '@/components/ui/input';
import { useAuth } from '@/lib/auth-context';
import { GRADE_SUBJECTS_MAP } from '@/curriculum-catalog';
import YemenFlag from '@/components/yemen-flag';

export interface SubjectBreakdownItem {
  code: string;
  name: string;
  attempted: number;
  correct: number;
  accuracy: number;
}

export interface BadgeItem {
  id: string;
  title: string;
  description: string;
  category: string;
  isUnlocked: boolean;
  progress: number;
  maxProgress: number;
}

export interface RecentAttemptItem {
  id: number;
  isCorrect: boolean;
  exerciseId: number;
  selectedAnswer: string;
  attemptedAt: string;
  question: string;
  lessonTitle: string;
  subjectCode: string;
  subjectName: string;
}

export interface ProgressData {
  totalCompleted: number;
  totalExercisesAttempted: number;
  correctExercises: number;
  accuracy: number;
  subjectBreakdown: SubjectBreakdownItem[];
  badges: BadgeItem[];
  unlockedBadgesCount: number;
  totalBadgesCount: number;
  progress: Array<{
    id: number;
    lessonId: number;
    lessonTitle: string;
    isCompleted: boolean;
    updatedAt: string;
  }>;
  recentHistory: RecentAttemptItem[];
}

const YEMEN_GOVERNORATES = [
  'أمانة العاصمة (صنعاء)',
  'صنعاء',
  'عدن',
  'تعز',
  'إب',
  'حضرموت',
  'الحديدة',
  'ذمار',
  'مأرب',
  'صعدة',
  'عمران',
  'المحويت',
  'حجة',
  'البيضاء',
  'شبوة',
  'لحج',
  'أبين',
  'الضالع',
  'المهرة',
  'الجوف',
  'سقطرى',
  'ريمة',
];

// Helper for subject icons
function getSubjectTheme(code: string) {
  switch (code) {
    case 'math':
    case 'mathematics':
      return {
        icon: Calculator,
        color: 'text-blue-600',
        bg: 'bg-blue-50',
        border: 'border-blue-200',
        bar: 'bg-blue-600',
      };
    case 'science':
      return {
        icon: Atom,
        color: 'text-emerald-600',
        bg: 'bg-emerald-50',
        border: 'border-emerald-200',
        bar: 'bg-emerald-600',
      };
    case 'arabic':
      return {
        icon: BookOpen,
        color: 'text-amber-600',
        bg: 'bg-amber-50',
        border: 'border-amber-200',
        bar: 'bg-amber-600',
      };
    case 'english':
      return {
        icon: Languages,
        color: 'text-purple-600',
        bg: 'bg-purple-50',
        border: 'border-purple-200',
        bar: 'bg-purple-600',
      };
    case 'quran':
    case 'islamic':
      return {
        icon: Sparkles,
        color: 'text-teal-600',
        bg: 'bg-teal-50',
        border: 'border-teal-200',
        bar: 'bg-teal-600',
      };
    case 'history':
      return {
        icon: Landmark,
        color: 'text-orange-600',
        bg: 'bg-orange-50',
        border: 'border-orange-200',
        bar: 'bg-orange-600',
      };
    case 'geography':
      return {
        icon: Compass,
        color: 'text-cyan-600',
        bg: 'bg-cyan-50',
        border: 'border-cyan-200',
        bar: 'bg-cyan-600',
      };
    case 'national_edu':
    default:
      return {
        icon: ShieldCheck,
        color: 'text-rose-600',
        bg: 'bg-rose-50',
        border: 'border-rose-200',
        bar: 'bg-rose-600',
      };
  }
}

// Helper for badge icon
function getBadgeIcon(id: string) {
  switch (id) {
    case 'first_step':
      return Sparkles;
    case 'math_hero':
      return Calculator;
    case 'science_genius':
      return Atom;
    case 'arabic_knight':
      return BookOpen;
    case 'english_pioneer':
      return Languages;
    case 'quran_scholar':
      return Sparkles;
    case 'yemen_historian':
      return Landmark;
    case 'perseverance':
      return Flame;
    case 'excellence_medal':
    default:
      return Trophy;
  }
}

interface ProgressPageProps {
  onBack: () => void;
  onNavigateToPractice?: () => void;
  onNavigateToSelfTest?: () => void;
}

export default function ProgressPage({
  onBack,
  onNavigateToPractice,
  onNavigateToSelfTest,
}: ProgressPageProps) {
  const { user, isAuthenticated, openAuthModal } = useAuth();
  const [activeTab, setActiveTab] = useState<'badges' | 'subjects' | 'history' | 'settings'>('badges');

  // Student profile settings state (persisted locally & synced)
  const [studentName, setStudentName] = useState(() => {
    return user?.fullName || localStorage.getItem('rafiq_student_name') || 'بطل المنهج اليمني';
  });
  const [governorate, setGovernorate] = useState(() => {
    return localStorage.getItem('rafiq_student_governorate') || 'أمانة العاصمة (صنعاء)';
  });
  const [schoolName, setSchoolName] = useState(() => {
    return localStorage.getItem('rafiq_student_school') || 'مدرسة الشهداء الأساسية';
  });
  const [targetGoal, setTargetGoal] = useState(() => {
    return localStorage.getItem('rafiq_student_goal') || 'الحصول على الترتيب الأول في أوائل الجمهورية 🇾🇪';
  });
  const [isEditingProfile, setIsEditingProfile] = useState(false);
  const [saveMessage, setSaveMessage] = useState('');

  // Sync state if user changes
  useEffect(() => {
    if (user?.fullName) {
      setStudentName(user.fullName);
    }
  }, [user]);

  // Fetch student progress from backend
  const { data, isLoading, refetch } = useQuery<ProgressData>({
    queryKey: ['student-progress'],
    enabled: isAuthenticated,
    queryFn: async () => {
      const res = await fetch('/api/student/progress', {
        headers: {
          Authorization: `Bearer ${localStorage.getItem('rafiq_token') || ''}`,
        },
      });
      if (!res.ok) throw new Error('تعذر تحميل بيانات التقدم');
      return res.json();
    },
  });

  // Fallback defaults for guest or local mode
  const totalCompleted = data?.totalCompleted || 0;
  const totalExercises = data?.totalExercisesAttempted || 0;
  const correctExercises = data?.correctExercises || 0;
  const accuracy = data?.accuracy || 0;
  const unlockedBadgesCount = data?.unlockedBadgesCount || 0;
  const totalBadgesCount = data?.totalBadgesCount || 9;

  // Fallback default badges if data not loaded
  const badges: BadgeItem[] = useMemo(() => {
    if (data?.badges && data.badges.length > 0) return data.badges;
    return [
      {
        id: 'first_step',
        title: 'خطوة البداية',
        description: 'حل أول تمرين بنجاح في المنصة التعليمية',
        category: 'milestone',
        isUnlocked: false,
        progress: 0,
        maxProgress: 1,
      },
      {
        id: 'math_hero',
        title: 'بطل الرياضيات',
        description: 'إتقان وحل ٥ تمارين صحيحة في الرياضيات',
        category: 'subject',
        isUnlocked: false,
        progress: 0,
        maxProgress: 5,
      },
      {
        id: 'science_genius',
        title: 'عبقري العلوم',
        description: 'إتقان وحل ٥ تمارين صحيحة في العلوم العامة',
        category: 'subject',
        isUnlocked: false,
        progress: 0,
        maxProgress: 5,
      },
      {
        id: 'arabic_knight',
        title: 'فارس لغة الضاد',
        description: 'إتقان وحل ٥ تمارين صحيحة في اللغة العربية',
        category: 'subject',
        isUnlocked: false,
        progress: 0,
        maxProgress: 5,
      },
      {
        id: 'english_pioneer',
        title: 'رائد اللغة الإنجليزية',
        description: 'إتقان وحل ٥ تمارين صحيحة في اللغة الإنجليزية',
        category: 'subject',
        isUnlocked: false,
        progress: 0,
        maxProgress: 5,
      },
      {
        id: 'quran_scholar',
        title: 'نور القرآن والإيمان',
        description: 'إتقان ٥ تمارين في القرآن الكريم والتربية الإسلامية',
        category: 'subject',
        isUnlocked: false,
        progress: 0,
        maxProgress: 5,
      },
      {
        id: 'yemen_historian',
        title: 'مؤرخ وجغرافي اليمن',
        description: 'إتقان ٥ تمارين في التاريخ والجغرافيا والتربية الوطنية',
        category: 'subject',
        isUnlocked: false,
        progress: 0,
        maxProgress: 5,
      },
      {
        id: 'perseverance',
        title: 'شعلة المواظبة والاجتهاد',
        description: 'إنجاز ١٠ تمارين تدريبية أو دروس مقررة',
        category: 'milestone',
        isUnlocked: false,
        progress: 0,
        maxProgress: 10,
      },
      {
        id: 'excellence_medal',
        title: 'فارس الشهادة الأساسية',
        description: 'تحقيق نسبة إتقان عامة ٨٥٪ أو أكثر مع إنجاز ١٠ تمارين',
        category: 'milestone',
        isUnlocked: false,
        progress: 0,
        maxProgress: 1,
      },
    ];
  }, [data]);

  // Fallback default subject breakdown
  const subjectBreakdown: SubjectBreakdownItem[] = useMemo(() => {
    if (data?.subjectBreakdown && data.subjectBreakdown.length > 0) return data.subjectBreakdown;
    return [
      { code: 'math', name: 'الرياضيات', attempted: 0, correct: 0, accuracy: 0 },
      { code: 'science', name: 'العلوم', attempted: 0, correct: 0, accuracy: 0 },
      { code: 'arabic', name: 'اللغة العربية', attempted: 0, correct: 0, accuracy: 0 },
      { code: 'english', name: 'اللغة الإنجليزية', attempted: 0, correct: 0, accuracy: 0 },
      { code: 'quran', name: 'القرآن الكريم وعلومه', attempted: 0, correct: 0, accuracy: 0 },
      { code: 'islamic', name: 'التربية الإسلامية', attempted: 0, correct: 0, accuracy: 0 },
      { code: 'history', name: 'التاريخ', attempted: 0, correct: 0, accuracy: 0 },
      { code: 'geography', name: 'الجغرافيا', attempted: 0, correct: 0, accuracy: 0 },
      { code: 'national_edu', name: 'التربية الوطنية', attempted: 0, correct: 0, accuracy: 0 },
    ];
  }, [data]);

  // Save profile settings
  const handleSaveProfile = async () => {
    localStorage.setItem('rafiq_student_name', studentName);
    localStorage.setItem('rafiq_student_governorate', governorate);
    localStorage.setItem('rafiq_student_school', schoolName);
    localStorage.setItem('rafiq_student_goal', targetGoal);

    // If authenticated, also sync with API
    if (isAuthenticated) {
      try {
        await fetch('/api/student/profile', {
          method: 'PUT',
          headers: {
            'Content-Type': 'application/json',
            Authorization: `Bearer ${localStorage.getItem('rafiq_token') || ''}`,
          },
          body: JSON.stringify({ fullName: studentName }),
        });
      } catch {
        // ignore
      }
    }

    setSaveMessage('تم حفظ بياناتك بنجاح ✨');
    setIsEditingProfile(false);
    setTimeout(() => setSaveMessage(''), 3000);
  };

  return (
    <main className="min-h-[100dvh] bg-slate-50 font-sans" dir="rtl" data-testid="page-progress">
      {/* Top Bar */}
      <header className="flex items-center justify-between px-4 sm:px-6 py-3.5 bg-white border-b border-slate-200 sticky top-0 z-20">
        <button
          onClick={onBack}
          className="flex items-center gap-1.5 text-sm font-semibold text-slate-700 hover:text-sky-700 transition"
        >
          <ArrowRight className="h-4 w-4" />
          <span>العودة للرئيسية</span>
        </button>

        <div className="flex items-center gap-2.5">
          <div
            className="w-8 h-8 rounded-xl flex items-center justify-center text-white shadow-xs"
            style={{ background: 'linear-gradient(115deg, #155da9 0%, #1d76c7 57%, #318bd3 100%)' }}
          >
            <TrendingUp className="h-4 w-4" />
          </div>
          <div>
            <div className="flex items-center gap-1.5">
              <h1 className="text-base font-bold text-slate-900 leading-tight">مساري وإنجازاتي</h1>
              <div className="hidden sm:inline-flex items-center gap-1 px-1.5 py-0.5 rounded-full bg-slate-100 border border-slate-200 text-[10px] font-bold text-slate-700">
                <YemenFlag size="sm" />
                <span>الجمهورية اليمنية</span>
              </div>
            </div>
            <p className="text-[0.72rem] text-slate-500">لوحة المتابعة والأوسمة التعليمية</p>
          </div>
        </div>

        <div className="w-16" />
      </header>

      <div className="max-w-5xl mx-auto px-4 py-6 sm:py-8 space-y-6">
        {/* Student Profile Hero Card */}
        <div className="bg-white rounded-3xl p-6 sm:p-7 border border-slate-200 shadow-sm relative overflow-hidden">
          <div
            className="absolute top-0 right-0 left-0 h-2.5"
            style={{ background: 'linear-gradient(115deg, #155da9 0%, #1d76c7 57%, #318bd3 100%)' }}
          />

          <div className="flex flex-col sm:flex-row items-start sm:items-center justify-between gap-5">
            <div className="flex items-start gap-4">
              <div
                className="w-16 h-16 rounded-2xl text-white flex items-center justify-center font-extrabold text-2xl shadow-md shrink-0"
                style={{ background: 'linear-gradient(115deg, #155da9 0%, #1d76c7 57%, #318bd3 100%)' }}
              >
                {studentName.charAt(0) || 'ر'}
              </div>

              <div>
                <div className="flex items-center gap-2 flex-wrap mb-1">
                  <h2 className="text-xl sm:text-2xl font-black text-slate-900">{studentName}</h2>
                  <span className="text-[11px] font-bold bg-sky-100 text-sky-800 px-2.5 py-0.5 rounded-full">
                    الصف التاسع الأساسي
                  </span>
                  <span className="text-[11px] font-bold bg-emerald-100 text-emerald-800 px-2.5 py-0.5 rounded-full">
                    الشهادة الأساسية 🇾🇪
                  </span>
                </div>

                <div className="flex items-center gap-4 text-xs text-slate-500 flex-wrap mt-1.5">
                  <span className="flex items-center gap-1">
                    <MapPin className="h-3.5 w-3.5 text-slate-400" />
                    <span>{governorate}</span>
                  </span>
                  <span className="flex items-center gap-1">
                    <School className="h-3.5 w-3.5 text-slate-400" />
                    <span>{schoolName}</span>
                  </span>
                  <span className="flex items-center gap-1 text-amber-700 font-medium">
                    <Target className="h-3.5 w-3.5 text-amber-600" />
                    <span>{targetGoal}</span>
                  </span>
                </div>
              </div>
            </div>

            <div className="flex items-center gap-2 self-end sm:self-center">
              <Button
                variant="outline"
                size="sm"
                onClick={() => setActiveTab('settings')}
                className="text-xs font-semibold rounded-xl border-slate-300 flex items-center gap-1.5"
              >
                <Edit3 className="h-3.5 w-3.5" />
                <span>تعديل البيانات</span>
              </Button>

              {!isAuthenticated && (
                <Button
                  size="sm"
                  onClick={openAuthModal}
                  className="bg-sky-600 hover:bg-sky-700 text-white text-xs font-bold rounded-xl flex items-center gap-1.5"
                >
                  <LogIn className="h-3.5 w-3.5" />
                  <span>حفظ الحساب سحابياً</span>
                </Button>
              )}
            </div>
          </div>

          {/* Guest Info Alert */}
          {!isAuthenticated && (
            <div className="mt-5 p-3.5 bg-sky-50/80 rounded-2xl border border-sky-200 text-xs text-sky-950 flex items-center justify-between gap-3">
              <div className="flex items-center gap-2">
                <Sparkles className="h-4 w-4 text-sky-600 shrink-0" />
                <span>
                  يتم حفظ إنجازاتك وأوسمتك حالياً على هذا الجهاز. سجّل حسابك المجاني لمزامنة تقدمك من أي هاتف أو جهاز كمبيوتر.
                </span>
              </div>
              <button
                type="button"
                onClick={openAuthModal}
                className="text-sky-800 font-bold underline whitespace-nowrap text-xs"
              >
                تسجيل الدخول الآن
              </button>
            </div>
          )}
        </div>

        {/* 4 Core Performance Metrics Grid */}
        <div className="grid grid-cols-2 sm:grid-cols-4 gap-3 sm:gap-4">
          {/* Card 1: Completed Lessons */}
          <div className="bg-white p-5 rounded-2xl border border-slate-200 shadow-xs flex flex-col justify-between">
            <div className="flex items-center justify-between text-slate-500 mb-2">
              <span className="text-xs font-bold">الدروس المكتملة</span>
              <BookOpen className="h-4 w-4 text-sky-600" />
            </div>
            <div>
              <div className="text-2xl sm:text-3xl font-black text-slate-900">
                {totalCompleted} <span className="text-xs text-slate-400 font-normal">/ 396</span>
              </div>
              <div className="w-full bg-slate-100 h-1.5 rounded-full mt-2.5 overflow-hidden">
                <div
                  className="bg-sky-600 h-full rounded-full transition-all duration-300"
                  style={{ width: `${Math.min((totalCompleted / 396) * 100, 100)}%` }}
                />
              </div>
            </div>
            <span className="text-[11px] text-slate-400 mt-2 block">
              {Math.round((totalCompleted / 396) * 100)}% من كامل المنهج
            </span>
          </div>

          {/* Card 2: Attempted Exercises */}
          <div className="bg-white p-5 rounded-2xl border border-slate-200 shadow-xs flex flex-col justify-between">
            <div className="flex items-center justify-between text-slate-500 mb-2">
              <span className="text-xs font-bold">التدريبات المنجزة</span>
              <BarChart3 className="h-4 w-4 text-amber-600" />
            </div>
            <div>
              <div className="text-2xl sm:text-3xl font-black text-slate-900">
                {totalExercises}
              </div>
              <span className="text-xs text-emerald-600 font-bold mt-1 block">
                {correctExercises} إجابة صحيحة
              </span>
            </div>
            <span className="text-[11px] text-slate-400 mt-2 block">سؤالاً تم حله واختباره</span>
          </div>

          {/* Card 3: Accuracy */}
          <div className="bg-white p-5 rounded-2xl border border-slate-200 shadow-xs flex flex-col justify-between">
            <div className="flex items-center justify-between text-slate-500 mb-2">
              <span className="text-xs font-bold">معدل الإتقان</span>
              <Award className="h-4 w-4 text-emerald-600" />
            </div>
            <div>
              <div className="text-2xl sm:text-3xl font-black text-emerald-600">
                {accuracy}%
              </div>
              <div className="w-full bg-slate-100 h-1.5 rounded-full mt-2.5 overflow-hidden">
                <div
                  className="bg-emerald-600 h-full rounded-full transition-all duration-300"
                  style={{ width: `${accuracy}%` }}
                />
              </div>
            </div>
            <span className="text-[11px] text-slate-400 mt-2 block">في كافة التمارين</span>
          </div>

          {/* Card 4: Badges */}
          <div className="bg-white p-5 rounded-2xl border border-slate-200 shadow-xs flex flex-col justify-between">
            <div className="flex items-center justify-between text-slate-500 mb-2">
              <span className="text-xs font-bold">الأوسمة المحققة</span>
              <Trophy className="h-4 w-4 text-amber-500" />
            </div>
            <div>
              <div className="text-2xl sm:text-3xl font-black text-amber-600">
                {unlockedBadgesCount} <span className="text-xs text-slate-400 font-normal">/ {totalBadgesCount}</span>
              </div>
              <div className="w-full bg-slate-100 h-1.5 rounded-full mt-2.5 overflow-hidden">
                <div
                  className="bg-amber-500 h-full rounded-full transition-all duration-300"
                  style={{ width: `${(unlockedBadgesCount / totalBadgesCount) * 100}%` }}
                />
              </div>
            </div>
            <span className="text-[11px] text-slate-400 mt-2 block">وسام تميز وتفوق</span>
          </div>
        </div>

        {/* Tab Controls */}
        <div className="flex gap-2 border-b border-slate-200 pb-2 overflow-x-auto">
          <button
            type="button"
            onClick={() => setActiveTab('badges')}
            className={`py-2.5 px-4 rounded-xl text-xs sm:text-sm font-bold transition flex items-center gap-2 shrink-0 ${
              activeTab === 'badges'
                ? 'bg-amber-500 text-white shadow-xs'
                : 'bg-white text-slate-600 hover:bg-slate-100 border border-slate-200'
            }`}
          >
            <Trophy className="h-4 w-4" />
            <span>أوسمة الإنجاز ({unlockedBadgesCount})</span>
          </button>

          <button
            type="button"
            onClick={() => setActiveTab('subjects')}
            className={`py-2.5 px-4 rounded-xl text-xs sm:text-sm font-bold transition flex items-center gap-2 shrink-0 ${
              activeTab === 'subjects'
                ? 'bg-sky-600 text-white shadow-xs'
                : 'bg-white text-slate-600 hover:bg-slate-100 border border-slate-200'
            }`}
          >
            <Layers className="h-4 w-4" />
            <span>إتقان المواد الـ ٩</span>
          </button>

          <button
            type="button"
            onClick={() => setActiveTab('history')}
            className={`py-2.5 px-4 rounded-xl text-xs sm:text-sm font-bold transition flex items-center gap-2 shrink-0 ${
              activeTab === 'history'
                ? 'bg-emerald-600 text-white shadow-xs'
                : 'bg-white text-slate-600 hover:bg-slate-100 border border-slate-200'
            }`}
          >
            <Clock className="h-4 w-4" />
            <span>سجل التمارين الأخيرة</span>
          </button>

          <button
            type="button"
            onClick={() => setActiveTab('settings')}
            className={`py-2.5 px-4 rounded-xl text-xs sm:text-sm font-bold transition flex items-center gap-2 shrink-0 ${
              activeTab === 'settings'
                ? 'bg-slate-800 text-white shadow-xs'
                : 'bg-white text-slate-600 hover:bg-slate-100 border border-slate-200'
            }`}
          >
            <Settings className="h-4 w-4" />
            <span>بيانات الطالب</span>
          </button>
        </div>

        {/* TAB 1: ACHIEVEMENTS & BADGES */}
        {activeTab === 'badges' && (
          <div className="space-y-4">
            <div className="bg-white rounded-2xl p-6 border border-slate-200 shadow-xs">
              <div className="flex items-center justify-between mb-4">
                <div>
                  <h3 className="text-base font-bold text-slate-900">
                    أوسمة التميز لطلاب الشهادة الأساسية 🇾🇪
                  </h3>
                  <p className="text-xs text-slate-500 mt-0.5">
                    احصل على الأوسمة التحفيزية عبر حل تدريبات الدروس وخوض الاختبارات الوزارية.
                  </p>
                </div>
                <span className="text-xs font-bold text-amber-700 bg-amber-50 px-3 py-1.5 rounded-full border border-amber-200">
                  {unlockedBadgesCount} من {totalBadgesCount} أوسمة محققة
                </span>
              </div>

              <div className="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-3.5">
                {badges.map((badge) => {
                  const Icon = getBadgeIcon(badge.id);
                  const isUnlocked = badge.isUnlocked;

                  return (
                    <div
                      key={badge.id}
                      className={`p-4 rounded-2xl border transition relative flex flex-col justify-between ${
                        isUnlocked
                          ? 'border-amber-300 bg-gradient-to-br from-amber-50/70 to-white shadow-xs'
                          : 'border-slate-200 bg-slate-50/60 opacity-80'
                      }`}
                    >
                      <div>
                        <div className="flex items-center justify-between mb-3">
                          <div
                            className={`w-11 h-11 rounded-xl flex items-center justify-center ${
                              isUnlocked
                                ? 'bg-amber-100 text-amber-600 shadow-xs'
                                : 'bg-slate-200 text-slate-400'
                            }`}
                          >
                            <Icon className="h-6 w-6" />
                          </div>

                          {isUnlocked ? (
                            <span className="text-[10px] font-bold bg-emerald-100 text-emerald-800 px-2 py-0.5 rounded-full flex items-center gap-1">
                              <Check className="h-3 w-3" />
                              <span>محقّق 🌟</span>
                            </span>
                          ) : (
                            <span className="text-[10px] font-semibold bg-slate-200 text-slate-600 px-2 py-0.5 rounded-full">
                              قيد الإنجاز 🔒
                            </span>
                          )}
                        </div>

                        <h4 className="text-sm font-bold text-slate-900 mb-1">{badge.title}</h4>
                        <p className="text-xs text-slate-500 leading-relaxed mb-3">
                          {badge.description}
                        </p>
                      </div>

                      {/* Progress bar inside card */}
                      <div>
                        <div className="flex items-center justify-between text-[10px] font-bold text-slate-400 mb-1">
                          <span>التقدم</span>
                          <span>
                            {badge.progress} / {badge.maxProgress}
                          </span>
                        </div>
                        <div className="w-full bg-slate-200 h-1.5 rounded-full overflow-hidden">
                          <div
                            className={`h-full rounded-full transition-all duration-300 ${
                              isUnlocked ? 'bg-amber-500' : 'bg-slate-400'
                            }`}
                            style={{
                              width: `${Math.min((badge.progress / badge.maxProgress) * 100, 100)}%`,
                            }}
                          />
                        </div>
                      </div>
                    </div>
                  );
                })}
              </div>
            </div>
          </div>
        )}

        {/* TAB 2: SUBJECT MASTERY BREAKDOWN */}
        {activeTab === 'subjects' && (
          <div className="bg-white rounded-2xl p-6 border border-slate-200 shadow-xs space-y-4">
            <div className="flex items-center justify-between mb-2">
              <div>
                <h3 className="text-base font-bold text-slate-900">
                  إتقان مواد الصف التاسع الأساسي (الشهادة الأساسية)
                </h3>
                <p className="text-xs text-slate-500 mt-0.5">
                  تفصيل أدائك وإجاباتك الصحيحة في كل مادة من المواد الـ ٩.
                </p>
              </div>
            </div>

            <div className="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-3.5">
              {subjectBreakdown.map((s) => {
                const theme = getSubjectTheme(s.code);
                const Icon = theme.icon;

                return (
                  <div
                    key={s.code}
                    className={`p-4 rounded-2xl border ${theme.border} bg-white flex flex-col justify-between shadow-xs`}
                  >
                    <div>
                      <div className="flex items-center justify-between mb-3">
                        <div className={`p-2.5 rounded-xl ${theme.bg} ${theme.color}`}>
                          <Icon className="h-5 w-5" />
                        </div>
                        <span
                          className={`text-xs font-extrabold px-2.5 py-1 rounded-lg ${
                            s.accuracy >= 80
                              ? 'bg-emerald-50 text-emerald-700'
                              : s.attempted > 0
                              ? 'bg-sky-50 text-sky-700'
                              : 'bg-slate-100 text-slate-500'
                          }`}
                        >
                          {s.attempted > 0 ? `${s.accuracy}% إتقان` : 'لم تبدأ بعد'}
                        </span>
                      </div>

                      <h4 className="text-sm font-bold text-slate-900 mb-1">{s.name}</h4>
                      <div className="text-xs text-slate-500 space-y-1 mb-3">
                        <p>
                          المحاولات: <strong className="text-slate-800">{s.attempted}</strong> تمرين
                        </p>
                        <p>
                          الصحيحة: <strong className="text-emerald-700">{s.correct}</strong> إجابة
                        </p>
                      </div>

                      {/* Bar */}
                      <div className="w-full bg-slate-100 h-2 rounded-full overflow-hidden mb-4">
                        <div
                          className={`h-full rounded-full transition-all duration-300 ${theme.bar}`}
                          style={{ width: `${s.accuracy}%` }}
                        />
                      </div>
                    </div>

                    {/* Quick Action buttons */}
                    <div className="flex gap-2 pt-2 border-t border-slate-100">
                      {onNavigateToPractice && (
                        <Button
                          size="sm"
                          variant="outline"
                          onClick={onNavigateToPractice}
                          className="flex-1 text-[11px] font-bold h-8 rounded-lg"
                        >
                          تدريب
                        </Button>
                      )}
                      {onNavigateToSelfTest && (
                        <Button
                          size="sm"
                          onClick={onNavigateToSelfTest}
                          className="flex-1 text-[11px] font-bold h-8 rounded-lg bg-slate-800 hover:bg-slate-900 text-white"
                        >
                          اختبار شامل
                        </Button>
                      )}
                    </div>
                  </div>
                );
              })}
            </div>
          </div>
        )}

        {/* TAB 3: ACTIVITY HISTORY */}
        {activeTab === 'history' && (
          <div className="bg-white rounded-2xl p-6 border border-slate-200 shadow-xs">
            <h3 className="text-base font-bold text-slate-900 mb-4 flex items-center gap-2">
              <Clock className="h-5 w-5 text-emerald-600" />
              <span>سجل آخر التدريبات والتمارين المحلولة:</span>
            </h3>

            {data?.recentHistory && data.recentHistory.length > 0 ? (
              <div className="divide-y divide-slate-100">
                {data.recentHistory.map((item) => (
                  <div
                    key={item.id}
                    className="py-3.5 flex items-start justify-between gap-3 hover:bg-slate-50 px-2 rounded-xl transition"
                  >
                    <div className="flex items-start gap-3">
                      {item.isCorrect ? (
                        <CheckCircle2 className="h-5 w-5 text-emerald-600 shrink-0 mt-0.5" />
                      ) : (
                        <XCircle className="h-5 w-5 text-amber-600 shrink-0 mt-0.5" />
                      )}
                      <div>
                        <h4 className="text-sm font-semibold text-slate-900 leading-snug">
                          {item.question}
                        </h4>
                        <div className="flex items-center gap-3 text-xs text-slate-500 mt-1 flex-wrap">
                          <span className="font-medium text-slate-700">{item.subjectName}</span>
                          <span>•</span>
                          <span>الدرس: {item.lessonTitle}</span>
                          <span>•</span>
                          <span className="text-slate-400">
                            {new Date(item.attemptedAt).toLocaleTimeString('ar-YE', {
                              hour: '2-digit',
                              minute: '2-digit',
                            })}{' '}
                            - {new Date(item.attemptedAt).toLocaleDateString('ar-YE')}
                          </span>
                        </div>
                      </div>
                    </div>

                    <span
                      className={`text-xs px-2.5 py-1 rounded-md font-bold shrink-0 ${
                        item.isCorrect
                          ? 'bg-emerald-50 text-emerald-700 border border-emerald-200'
                          : 'bg-amber-50 text-amber-700 border border-amber-200'
                      }`}
                    >
                      {item.isCorrect ? 'إجابة صحيحة' : 'تحتاج مراجعة'}
                    </span>
                  </div>
                ))}
              </div>
            ) : (
              <div className="text-center py-12 text-slate-400">
                <BarChart3 className="h-10 w-10 mx-auto text-slate-300 mb-2" />
                <p className="text-sm">لم تقم بحل تدريبات بعد في هذا الحساب.</p>
                <div className="flex justify-center gap-3 mt-4">
                  {onNavigateToPractice && (
                    <Button
                      onClick={onNavigateToPractice}
                      className="bg-sky-600 hover:bg-sky-700 text-white text-xs font-bold"
                    >
                      بدء تدريب الدروس الآن
                    </Button>
                  )}
                  {onNavigateToSelfTest && (
                    <Button
                      onClick={onNavigateToSelfTest}
                      className="bg-amber-600 hover:bg-amber-700 text-white text-xs font-bold"
                    >
                      بدء اختبار وزاري شامل
                    </Button>
                  )}
                </div>
              </div>
            )}
          </div>
        )}

        {/* TAB 4: PROFILE SETTINGS */}
        {activeTab === 'settings' && (
          <div className="bg-white rounded-2xl p-6 border border-slate-200 shadow-xs max-w-xl mx-auto">
            <h3 className="text-base font-bold text-slate-900 mb-1 flex items-center gap-2">
              <Settings className="h-5 w-5 text-slate-700" />
              <span>إعدادات الملف الدراسي للطالب:</span>
            </h3>
            <p className="text-xs text-slate-500 mb-6">
              تساعد هذه البيانات في تخصيص رحلتك الأكاديمية وإصدار الشهادات والتقييمات باسمك ومدرستك.
            </p>

            {saveMessage && (
              <div className="mb-4 p-3 bg-emerald-50 border border-emerald-200 rounded-xl text-xs font-bold text-emerald-800 flex items-center gap-2">
                <Check className="h-4 w-4 text-emerald-600" />
                <span>{saveMessage}</span>
              </div>
            )}

            <div className="space-y-4">
              <div>
                <label className="text-xs font-bold text-slate-700 block mb-1.5">الاسم الكامل للطالب:</label>
                <Input
                  value={studentName}
                  onChange={(e) => setStudentName(e.target.value)}
                  placeholder="اكتب اسمك الثلاثي أو الرباعي..."
                  className="text-right text-sm rounded-xl"
                />
              </div>

              <div>
                <label className="text-xs font-bold text-slate-700 block mb-1.5">المحافظة:</label>
                <select
                  value={governorate}
                  onChange={(e) => setGovernorate(e.target.value)}
                  className="w-full text-right p-2.5 rounded-xl border border-slate-300 text-sm bg-white focus:border-sky-600"
                >
                  {YEMEN_GOVERNORATES.map((gov) => (
                    <option key={gov} value={gov}>
                      {gov}
                    </option>
                  ))}
                </select>
              </div>

              <div>
                <label className="text-xs font-bold text-slate-700 block mb-1.5">اسم المدرسة:</label>
                <Input
                  value={schoolName}
                  onChange={(e) => setSchoolName(e.target.value)}
                  placeholder="اسم مدرستك..."
                  className="text-right text-sm rounded-xl"
                />
              </div>

              <div>
                <label className="text-xs font-bold text-slate-700 block mb-1.5">هدفك الدراسي وطموحك:</label>
                <Input
                  value={targetGoal}
                  onChange={(e) => setTargetGoal(e.target.value)}
                  placeholder="مثال: الحصول على معدل 95% والتفوق في الشهادة الأساسية..."
                  className="text-right text-sm rounded-xl"
                />
              </div>

              <div className="pt-4">
                <Button
                  onClick={handleSaveProfile}
                  className="bg-sky-600 hover:bg-sky-700 text-white font-bold w-full py-2.5 rounded-xl"
                >
                  حفظ البيانات وتحديث الملف
                </Button>
              </div>
            </div>
          </div>
        )}
      </div>
    </main>
  );
}
