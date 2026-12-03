import {

  createContext,

  useContext,

  useState,

  type Dispatch,

  type ReactNode,

  type SetStateAction,

} from 'react';

import {

  QueryClient,

  QueryClientProvider,

  useQuery,

} from '@tanstack/react-query';

import { ErrorBoundary } from '@/components/error-boundary';

import { Toaster } from '@/components/ui/toaster';

import { TooltipProvider } from '@/components/ui/tooltip';

import NotFound from '@/pages/not-found';
import HomeDashboard from '@/pages/home-dashboard';
import LessonPage from '@/pages/lesson-page';
import PracticePage from '@/pages/practice-page';
import SelfTestPage from '@/pages/self-test-page';
import AskRafiqPage from '@/pages/ask-rafiq-page';
import ProgressPage from '@/pages/progress-page';
import AudioPage from '@/pages/audio-page';
import AdminPage from '@/pages/admin-page';
import OfflineIndicator from '@/components/offline-indicator';
import { AuthProvider } from '@/lib/auth-context';
import { AuthModal } from '@/components/auth-modal';
import YemenFlag from '@/components/yemen-flag';
import RafiqHeroMascot from '@/components/rafiq-hero-mascot';

import {
  BookOpen,
  Calculator,
  Check,
  CheckCircle2,
  Brain,
  ChevronDown,
  ClipboardCheck,
  FlaskConical,
  GraduationCap,
  School,
  MessageCircle,
  ArrowRight,
  ShieldCheck,
  Sparkles,
  TrendingUp,
} from 'lucide-react';

import {

  Link,

  Route,

  Switch,

  useLocation,

  Router as WouterRouter,

} from 'wouter';


const queryClient = new QueryClient();


type StudyPart = 'part-1' | 'part-2' | null;

type ApiLesson = {

  id: number;

  title: string;

  sortOrder: number;

};


type StudentJourneyState = {
  grade: string;
  setGrade: Dispatch<SetStateAction<string>>;
  selectedSubject: string | null;
  setSelectedSubject: Dispatch<SetStateAction<string | null>>;
  selectedPart: StudyPart;
  setSelectedPart: Dispatch<SetStateAction<StudyPart>>;
  selectedUnitId: number | null;
  setSelectedUnitId: Dispatch<SetStateAction<number | null>>;
  unitSelected: boolean;
  setUnitSelected: Dispatch<SetStateAction<boolean>>;
  selectedLesson: string | null;
  setSelectedLesson: Dispatch<SetStateAction<string | null>>;
  selectedLessonId: number | null;
  setSelectedLessonId: Dispatch<SetStateAction<number | null>>;
};

import {
  GRADE_SUBJECTS_MAP,
  SUBJECT_UNITS_CATALOG,
  getUnitsForSelection,
  type UnitItem,
} from "./curriculum-catalog";

const StudentJourneyContext = createContext<StudentJourneyState | null>(null);


function useStudentJourney() {

  const journey = useContext(StudentJourneyContext);

  if (!journey) {

    throw new Error('StudentJourneyContext is missing');

  }

  return journey;

}


function LessonsPage() {

  const {

    grade,
    setGrade,
    selectedSubject,
    setSelectedSubject,
    selectedPart,
    setSelectedPart,
    selectedUnitId,
    setSelectedUnitId,
    unitSelected,
    setUnitSelected,
    selectedLesson,
    setSelectedLesson,
    selectedLessonId,
    setSelectedLessonId,
  } = useStudentJourney();

  const [, setLocation] = useLocation();

  const shouldLoadLessons =
    Boolean(grade) &&
    Boolean(selectedSubject) &&
    selectedPart !== null &&
    selectedUnitId !== null;

  const currentUnits =
    selectedSubject && selectedPart
      ? getUnitsForSelection(grade, selectedSubject, selectedPart)
      : null;

  const {
    data: unitLessonsData,
    isLoading: unitLessonsLoading,
    error: unitLessonsError,
  } = useQuery<{ lessons: ApiLesson[] }>({
    queryKey: ['unit-lessons', selectedUnitId],
    enabled: shouldLoadLessons,
    queryFn: async () => {
      const response = await fetch(`/api/lessons?unitId=${selectedUnitId}`);

      if (!response.ok) {
        throw new Error('تعذر تحميل قائمة الدروس');
      }

      return response.json() as Promise<{ lessons: ApiLesson[] }>;
    },
  });

  return (

    <main className="student-home min-h-[100dvh] w-full" dir="rtl">

      <div className="home-shell">

        <header className="home-topbar" data-testid="header-brand">
          <div className="brand-lockup flex items-center gap-3">
            <div className="brand-mark" aria-hidden="true">
              <svg viewBox="0 0 48 48" fill="none">
                <path d="M24 5.5 40 14.7v18.6L24 42.5 8 33.3V14.7L24 5.5Z" fill="currentColor" />
                <path d="M15.5 28.5c4-1.5 8.4-1.5 12.5 0 1.9.7 3.3 2.3 3.5 4.5M15.5 18.5c4-1.5 8.4-1.5 12.5 0 1.9.7 3.3 2.3 3.5 4.5M24 17v15" stroke="#fff" strokeWidth="2.4" strokeLinecap="round" />
                <circle cx="34.5" cy="13.5" r="3.5" fill="#F7C660" />
              </svg>
            </div>
            <div className="brand-name flex items-baseline gap-2">
              <span>رفيق</span>
              <small>Rafiq AI</small>
            </div>

            {/* Yemen National Identity Badge */}
            <div className="hidden sm:inline-flex items-center gap-1.5 px-2.5 py-1 rounded-full bg-slate-100 hover:bg-slate-200/80 border border-slate-200 text-xs font-bold text-slate-800 shadow-2xs transition">
              <YemenFlag size="sm" />
              <span className="text-[11px] font-extrabold text-slate-700">الجمهورية اليمنية</span>
            </div>
          </div>

          <Link href="/" className="topbar-note lessons-home-link" data-testid="link-home">
            <ArrowRight aria-hidden="true" />
            <span>العودة للرئيسية</span>
          </Link>
        </header>

        {/* Unified Hero Section with Yemen Flag & AI Robot Mascot next to Book */}
        <section className="home-hero" aria-labelledby="home-title">
          <div className="hero-copy">
            <div className="hero-yemen-badge">
              <YemenFlag size="md" />
              <span className="badge-title text-amber-300 font-extrabold">الجمهورية اليمنية</span>
              <span className="w-1 h-1 rounded-full bg-white/40" />
              <span className="badge-subtitle text-white/90 font-medium">قائمة الدروس والمناهج الوزارية</span>
            </div>

            <h1 id="home-title" data-testid="text-home-title">
              دروس ومناهج <span className="text-amber-400 font-black">رفيق</span> الذكي
            </h1>

            <p data-testid="text-home-intro">
              لكل خطوة في التعلّم بداية. اختر صفك الدراسي، وسنجهّز لك مساحة تناسب رحلتك لمتابعة المقررات والوحدات المعتمدة خطوة بخطوة.
            </p>

            <div className="hero-feature-tags">
              <span className="hero-tag">
                <School className="w-3.5 h-3.5 text-amber-300 shrink-0" />
                <span>الصف التاسع الأساسي</span>
              </span>
              <span className="hero-tag">
                <GraduationCap className="w-3.5 h-3.5 text-sky-300 shrink-0" />
                <span>الصف الثالث الثانوي (علمي)</span>
              </span>
              <span className="hero-tag">
                <Sparkles className="w-3.5 h-3.5 text-emerald-300 shrink-0" />
                <span>820 درساً وزارياً مؤتمتاً</span>
              </span>
            </div>
          </div>

          <div className="hero-illustration" aria-hidden="true">
            <RafiqHeroMascot />
          </div>
        </section>


        <section className="home-section" aria-labelledby="grade-title" data-testid="section-lessons">

          <div className="section-heading">

            <div>

              <h2 id="grade-title">الدروس</h2>

              <p>اختر الصف، ثم المادة والجزء والوحدة والدرس.</p>

            </div>

            <span className="step-label">من الصف إلى الدرس</span>

          </div>

          <div className="grade-panel">

            <div className="grade-intro">

              <span className="grade-icon" aria-hidden="true"><GraduationCap /></span>

              <div>

                <h3>ما صفّك الدراسي؟</h3>

                <p>اختيارك مؤقت داخل التطبيق فقط.</p>

              </div>

            </div>

            <div className="grade-control">

              <label htmlFor="grade-select">الصف الدراسي</label>

              <div className="grade-select-wrap">

                <select

                  id="grade-select"

                  value={grade}

                  onChange={(event) => {

                    setGrade(event.target.value);

                    setSelectedSubject(null);

                    setSelectedPart(null);
                    setSelectedUnitId(null);
                    setUnitSelected(false);
                    setSelectedLesson(null);
                    setSelectedLessonId(null);
                  }}
                  data-testid="select-grade"
                >
                  <option value="">اختر صفك الدراسي</option>
                  {Array.from({ length: 12 }, (_, index) => (
                    <option key={index + 1} value={String(index + 1)}>
                      الصف {['الأول', 'الثاني', 'الثالث', 'الرابع', 'الخامس', 'السادس', 'السابع', 'الثامن', 'التاسع', 'الأول الثانوي', 'الثاني الثانوي', 'الثالث الثانوي'][index]}
                    </option>
                  ))}
                </select>
                <ChevronDown className="select-chevron" aria-hidden="true" />
              </div>
              <p className="grade-status" aria-live="polite" data-testid="text-grade-status">
                <ShieldCheck aria-hidden="true" />
                {grade
                  ? 'تم اختيار الصف. اختيارك مؤقت داخل التطبيق فقط.'
                  : 'لا يتم إرسال اختيارك أو حفظه خارج هذه الصفحة.'}
              </p>
              {grade && (
                <div className="subject-picker" data-testid="subject-picker">
                  <h4 className="subject-picker-title">المواد المتاحة لصفك</h4>
                  {GRADE_SUBJECTS_MAP[grade] ? (
                    <>
                      <div className="flex flex-wrap gap-2">
                        {GRADE_SUBJECTS_MAP[grade].map((subj) => (
                          <button
                            key={subj.code}
                            type="button"
                            className={`subject-option ${selectedSubject === subj.code ? 'is-selected' : ''}`}
                            aria-pressed={selectedSubject === subj.code}
                            onClick={() => {
                              const nextCode = selectedSubject === subj.code ? null : subj.code;
                              setSelectedSubject(nextCode);
                              if (nextCode && !subj.hasTwoParts) {
                                setSelectedPart('part-1');
                              } else {
                                setSelectedPart(null);
                              }
                              setSelectedUnitId(null);
                              setUnitSelected(false);
                              setSelectedLesson(null);
                              setSelectedLessonId(null);
                            }}
                            data-testid={
                              subj.code === 'mathematics'
                                ? 'button-subject-mathematics'
                                : subj.code === 'science'
                                ? 'button-subject-science'
                                : `button-subject-${subj.code}`
                            }
                          >
                            <span className="subject-option-main">
                              <span className="subject-option-icon" aria-hidden="true">
                                {subj.code === 'mathematics' ? (
                                  <Calculator />
                                ) : subj.code === 'science' ? (
                                  <FlaskConical />
                                ) : (
                                  <BookOpen />
                                )}
                              </span>
                              <span className="subject-option-name">
                                {subj.name}
                                {subj.badge && (
                                  <span className="mr-1.5 px-1.5 py-0.5 text-xs bg-amber-500/20 text-amber-600 rounded">
                                    {subj.badge}
                                  </span>
                                )}
                              </span>
                            </span>
                            <span className="subject-option-indicator" aria-hidden="true">
                              {selectedSubject === subj.code && <Check />}
                            </span>
                          </button>
                        ))}
                      </div>

                      <p className="subject-picker-hint" aria-live="polite" data-testid="text-subject-selection">
                        {selectedSubject === 'mathematics'
                          ? 'تم اختيار الرياضيات. اختر الجزء للمتابعة.'
                          : selectedSubject === 'science'
                          ? 'تم اختيار العلوم. اختر الجزء للمتابعة.'
                          : selectedSubject
                          ? `تم اختيار ${GRADE_SUBJECTS_MAP[grade]?.find((s) => s.code === selectedSubject)?.name || 'المادة'}.`
                          : 'اختر المادة للمتابعة.'}
                      </p>

                      {selectedSubject && (
                        <div className="part-picker" data-testid="part-picker">
                          <h5 className="part-picker-title">الجزء</h5>
                          <div className="part-options">
                            {(() => {
                              const sMeta = GRADE_SUBJECTS_MAP[grade]?.find((s) => s.code === selectedSubject);
                              const p1Label = sMeta?.part1Label || (selectedSubject === 'english' ? 'الجزء الأول والثاني' : 'الجزء الأول');
                              const p2Label = sMeta?.part2Label || (selectedSubject === 'english' ? '(Work Book)' : 'الجزء الثاني');
                              return [
                                { value: 'part-1' as const, label: p1Label },
                                ...(sMeta?.hasTwoParts !== false ? [{ value: 'part-2' as const, label: p2Label }] : []),
                              ].map((part) => (
                                <button
                                  key={part.value}
                                  type="button"
                                  className={`subject-option part-option ${selectedPart === part.value ? 'is-selected' : ''}`}
                                  aria-pressed={selectedPart === part.value}
                                  onClick={() => {
                                    if (selectedPart !== part.value) {
                                      setSelectedPart(part.value);
                                      setSelectedUnitId(null);
                                      setUnitSelected(false);
                                      setSelectedLesson(null);
                                      setSelectedLessonId(null);
                                    }
                                  }}
                                  data-testid={`button-${part.value}`}
                                >
                                  <span className="subject-option-name">{part.label}</span>
                                  <span className="subject-option-indicator" aria-hidden="true">
                                    {selectedPart === part.value && <Check />}
                                  </span>
                                </button>
                              ));
                            })()}
                          </div>

                          <p className="part-selection-hint" aria-live="polite" data-testid="text-part-selection">
                            {(() => {
                              const sMeta = GRADE_SUBJECTS_MAP[grade]?.find((s) => s.code === selectedSubject);
                              const p1Label = sMeta?.part1Label || (selectedSubject === 'english' ? 'الجزء الأول والثاني' : 'الجزء الأول');
                              const p2Label = sMeta?.part2Label || (selectedSubject === 'english' ? '(Work Book)' : 'الجزء الثاني');
                              return selectedPart
                                ? `تم اختيار ${selectedPart === 'part-1' ? p1Label : p2Label}.`
                                : 'اختر الجزء للمتابعة.';
                            })()}
                          </p>

                          {selectedPart && currentUnits && (
                            <div className="unit-picker" data-testid="unit-picker">
                              <h5 className="unit-picker-title">
                                {(() => {
                                  const sMeta = GRADE_SUBJECTS_MAP[grade]?.find((s) => s.code === selectedSubject);
                                  const subjName = sMeta?.name || 'المادة';
                                  const p1Label = sMeta?.part1Label || (selectedSubject === 'english' ? 'الجزء الأول والثاني' : 'الجزء الأول');
                                  const p2Label = sMeta?.part2Label || (selectedSubject === 'english' ? '(Work Book)' : 'الجزء الثاني');
                                  return `وحدات ${subjName} · ${selectedPart === 'part-1' ? p1Label : p2Label}`;
                                })()}
                              </h5>

                              <div className="flex flex-col gap-2 mb-4">
                                {currentUnits.map((unit) => {
                                  const isSelected = selectedUnitId === unit.id;
                                  return (
                                    <button
                                      key={unit.id}
                                      type="button"
                                      className={`subject-option unit-option ${isSelected ? 'is-selected' : ''}`}
                                      aria-pressed={isSelected}
                                      onClick={() => {
                                        const nextUnitId = isSelected ? null : unit.id;
                                        setSelectedUnitId(nextUnitId);
                                        setUnitSelected(nextUnitId !== null);
                                        setSelectedLesson(null);
                                        setSelectedLessonId(null);
                                      }}
                                      data-testid={`button-unit-${unit.id}`}
                                    >
                                      <span className="subject-option-main">
                                        <span className="unit-number" aria-hidden="true">{unit.num}</span>
                                        <span className="unit-option-copy">
                                          <span className="unit-option-label">{unit.label}</span>
                                          <span className="subject-option-name">{unit.title}</span>
                                        </span>
                                      </span>
                                      <span className="subject-option-indicator" aria-hidden="true">
                                        {isSelected && <Check />}
                                      </span>
                                    </button>
                                  );
                                })}
                              </div>

                              {selectedUnitId !== null && (
                                <>
                                  <p className="unit-selection-hint" aria-live="polite" data-testid="text-unit-selection">
                                    تم اختيار الوحدة. اختر درساً للمتابعة.
                                  </p>

                                  <div className="lesson-picker" data-testid="lesson-picker">
                                    <h6 className="lesson-picker-title">دروس الوحدة</h6>

                                    {unitLessonsLoading && (
                                      <p>جاري تحميل الدروس...</p>
                                    )}

                                    {unitLessonsError && (
                                      <p>تعذر تحميل الدروس. تحقق من اتصال الخادم.</p>
                                    )}

                                    {!unitLessonsLoading &&
                                      !unitLessonsError &&
                                      (unitLessonsData?.lessons?.length ?? 0) === 0 && (
                                        <p>لا توجد دروس متاحة في هذه الوحدة حالياً.</p>
                                      )}

                                    <ol className="lesson-list" aria-label="دروس الوحدة">
                                      {(unitLessonsData?.lessons ?? []).map((lesson, index) => {
                                        const easternNumbers = ['١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩', '١٠'];
                                        const isSelected = selectedLessonId === lesson.id;
                                        return (
                                          <li key={lesson.id}>
                                            <button
                                              type="button"
                                              className={`subject-option lesson-option ${
                                                isSelected ? 'is-selected' : ''
                                              }`}
                                              aria-pressed={isSelected}
                                              onClick={() => {
                                                setSelectedLesson(isSelected ? null : lesson.title);
                                                setSelectedLessonId(isSelected ? null : lesson.id);
                                              }}
                                              data-testid={`button-lesson-${lesson.id}`}
                                            >
                                              <span className="subject-option-main">
                                                <span className="lesson-number" aria-hidden="true">
                                                  {easternNumbers[index] ?? String(index + 1)}
                                                </span>
                                                <span className="lesson-name">{lesson.title}</span>
                                              </span>
                                              <span className="subject-option-indicator" aria-hidden="true">
                                                {isSelected && <Check />}
                                              </span>
                                            </button>
                                          </li>
                                        );
                                      })}
                                    </ol>

                                    {selectedLesson && (
                                      <>
                                        <p className="lesson-selection-hint" aria-live="polite" data-testid="text-lesson-selection">
                                          تم اختيار الدرس: {selectedLesson}. اختر طريقة المتابعة.
                                        </p>

                                        <div className="lesson-actions" data-testid="lesson-actions">
                                          <button
                                            type="button"
                                            className="lesson-action-button lesson-action-button--explain"
                                            onClick={() => setLocation('/lesson')}
                                            data-testid="button-explain-lesson"
                                          >
                                            <MessageCircle aria-hidden="true" />
                                            <span>اشرح لي رفيق</span>
                                          </button>

                                          <button
                                            type="button"
                                            className="lesson-action-button lesson-action-button--practice"
                                            onClick={() => setLocation('/practice')}
                                            data-testid="button-practice-lesson"
                                          >
                                            <ClipboardCheck aria-hidden="true" />
                                            <span>تدرّب</span>
                                          </button>
                                        </div>
                                      </>
                                    )}
                                  </div>
                                </>
                              )}
                            </div>
                          )}

                        </div>

                      )}

                    </>

                  ) : (

                    <p className="subject-empty" data-testid="text-subjects-empty">

                      لا توجد مواد مضافة لهذا الصف بعد.

                    </p>

                  )}

                </div>

              )}

            </div>

          </div>

          <div className="lessons-notice">
            <div className="section-heading">
              <div>
                <h3>مساحتك الدراسية والتدريبية</h3>
                <p>اختر الصف والمادة والدرس المطلوب لبدء الشرح التفاعلي أو التدريب المباشر.</p>
              </div>
            </div>

            <div className="bg-emerald-50 border border-emerald-200 rounded-2xl p-5 flex flex-col sm:flex-row items-start sm:items-center justify-between gap-4" data-testid="status-materials">
              <div className="flex items-start gap-3">
                <span className="w-10 h-10 rounded-xl bg-emerald-600 text-white flex items-center justify-center shrink-0 mt-0.5" aria-hidden="true">
                  <CheckCircle2 className="h-5 w-5" />
                </span>
                <div>
                  <h4 className="text-sm font-bold text-emerald-950 mb-1">
                    المحتوى التعليمي وبنك الأسئلة متاح ومفعل بالكامل
                  </h4>
                  <p className="text-xs text-emerald-800 leading-relaxed">
                    يمكنك الانتقال مباشرة إلى صفحة «تدرّب» لحل تدريبات الوحدات والدروس، أو «اختبر نفسك» لخوض اختبار وزاري تجريبي شامل.
                  </p>
                </div>
              </div>
              <div className="flex items-center gap-2 w-full sm:w-auto shrink-0">
                <button
                  type="button"
                  onClick={() => setLocation('/practice')}
                  className="flex-1 sm:flex-initial bg-emerald-600 hover:bg-emerald-700 text-white text-xs font-bold px-4 py-2.5 rounded-xl transition flex items-center justify-center gap-1.5 shadow-xs cursor-pointer"
                >
                  <ClipboardCheck className="h-4 w-4" />
                  <span>صفحة تدرّب ←</span>
                </button>
                <button
                  type="button"
                  onClick={() => setLocation('/self-test')}
                  className="flex-1 sm:flex-initial bg-amber-600 hover:bg-amber-700 text-white text-xs font-bold px-4 py-2.5 rounded-xl transition flex items-center justify-center gap-1.5 shadow-xs cursor-pointer"
                >
                  <Brain className="h-4 w-4" />
                  <span>اختبر نفسك ←</span>
                </button>
              </div>
            </div>
          </div>

        </section>


        <footer className="home-footer" data-testid="text-footer">

          <span className="footer-mark" />

          <p>رفيق AI · تعلّم بلغتك، وعلى مهلِك</p>

          <span className="footer-mark" />

        </footer>

      </div>

    </main>

  );

}


function AppSectionPage({

  title,

  description,

  icon,

  actionHref,

  actionLabel,

}: {

  title: string;

  description: string;

  icon: ReactNode;

  actionHref?: string;

  actionLabel?: string;

}) {

  return (

    <main className="student-home min-h-[100dvh] w-full" dir="rtl">

      <div className="home-shell">

        <header className="section-page-topbar">

          <Link href="/" className="section-back-link" data-testid="link-home">

            <ArrowRight aria-hidden="true" />

            <span>الرئيسية</span>

          </Link>

        </header>

        <section className="home-section app-section-page" aria-labelledby="app-section-title" data-testid="app-section-page">

          <div className="section-heading">

            <div>

              <h1 id="app-section-title" data-testid="text-section-title">{title}</h1>

              <p>{description}</p>

            </div>

          </div>

          <div className="coming-panel" data-testid="status-section-coming-soon">

            <span className="coming-symbol" aria-hidden="true">{icon}</span>

            <div className="coming-copy">

              <h2>واجهة القسم قيد التجهيز</h2>

              <p>ستُضاف وظائف هذا القسم لاحقاً. لا توجد أدوات أو بيانات متصلة حالياً.</p>

            </div>

            <span className="coming-tag">قريباً</span>

          </div>

          {actionHref && actionLabel && (

            <Link href={actionHref} className="section-primary-link" data-testid="link-section-action">

              {actionLabel}

            </Link>

          )}

        </section>

        <footer className="home-footer" data-testid="text-footer">

          <span className="footer-mark" />

          <p>رفيق AI · تعلّم بلغتك، وعلى مهلِك</p>

          <span className="footer-mark" />

        </footer>

      </div>

    </main>

  );

}


function AskRafiqRoute() {
  const [, setLocation] = useLocation();
  return <AskRafiqPage onBack={() => setLocation('/')} />;
}

function ProgressRoute() {
  const [, setLocation] = useLocation();
  return (
    <ProgressPage
      onBack={() => setLocation('/')}
      onNavigateToPractice={() => setLocation('/practice')}
      onNavigateToSelfTest={() => setLocation('/self-test')}
    />
  );
}

function AudioRoute() {
  const [, setLocation] = useLocation();
  return <AudioPage onBack={() => setLocation('/')} />;
}

function AdminRoute() {
  const [, setLocation] = useLocation();
  return <AdminPage onBack={() => setLocation('/')} />;
}

function LessonRoute() {
  const { grade, selectedLesson, selectedLessonId } = useStudentJourney();
  const [, setLocation] = useLocation();

  const activeLessonId = selectedLessonId ?? (grade === '12' ? 647 : 336);
  const activeLessonTitle = selectedLesson ?? (grade === '12' ? 'الموجات الميكانيكية' : 'سورة الفرقان: صفات عباد الرحمن (63 - 77)');

  return (
    <LessonPage
      lessonId={activeLessonId}
      lessonTitle={activeLessonTitle}
      grade={grade || '9'}
      onBack={() => setLocation('/lessons')}
    />
  );
}

function PracticeRoute() {
  const { grade, selectedLesson, selectedLessonId } = useStudentJourney();
  const [, setLocation] = useLocation();

  return (
    <PracticePage
      initialGrade={grade || '9'}
      initialLessonId={selectedLessonId}
      initialLessonTitle={selectedLesson}
      onBack={() => setLocation('/')}
      onNavigateToSelfTest={() => setLocation('/self-test')}
    />
  );
}

function SelfTestRoute() {
  const { grade, selectedSubject } = useStudentJourney();
  const [, setLocation] = useLocation();

  return (
    <SelfTestPage
      initialGrade={grade || '9'}
      initialSubject={selectedSubject || 'mathematics'}
      onBack={() => setLocation('/')}
      onNavigateToPractice={() => setLocation('/practice')}
    />
  );
}


function Router() {
  const [grade, setGrade] = useState('');
  const [selectedSubject, setSelectedSubject] = useState<string | null>(null);
  const [selectedPart, setSelectedPart] = useState<StudyPart>(null);
  const [selectedUnitId, setSelectedUnitId] = useState<number | null>(null);
  const [unitSelected, setUnitSelected] = useState(false);
  const [selectedLesson, setSelectedLesson] = useState<string | null>(null);
  const [selectedLessonId, setSelectedLessonId] = useState<number | null>(null);

  const journey: StudentJourneyState = {
    grade,
    setGrade,
    selectedSubject,
    setSelectedSubject,
    selectedPart,
    setSelectedPart,
    selectedUnitId,
    setSelectedUnitId,
    unitSelected,
    setUnitSelected,
    selectedLesson,
    setSelectedLesson,
    selectedLessonId,
    setSelectedLessonId,
  };


  return (

    <StudentJourneyContext.Provider value={journey}>

      <RoutedErrorBoundary>
        <Switch>
          <Route path="/" component={HomeDashboard} />
          <Route path="/lessons" component={LessonsPage} />
          <Route path="/lesson" component={LessonRoute} />
          <Route path="/practice" component={PracticeRoute} />
          <Route path="/ask" component={AskRafiqRoute} />
          <Route path="/audio" component={AudioRoute} />
          <Route path="/self-test" component={SelfTestRoute} />
          <Route path="/progress" component={ProgressRoute} />
          <Route path="/admin" component={AdminRoute} />
          <Route component={NotFound} />
        </Switch>
      </RoutedErrorBoundary>
    </StudentJourneyContext.Provider>
  );
}

function RoutedErrorBoundary({ children }: { children: ReactNode }) {
  const [location] = useLocation();
  return <ErrorBoundary resetKey={location}>{children}</ErrorBoundary>;
}

function App() {
  return (
    <QueryClientProvider client={queryClient}>
      <AuthProvider>
        <TooltipProvider>
          <OfflineIndicator />
          <WouterRouter base={import.meta.env.BASE_URL.replace(/\/$/, '')}>
            <Router />
          </WouterRouter>
          <AuthModal />
          <Toaster />
        </TooltipProvider>
      </AuthProvider>
    </QueryClientProvider>
  );
}

export default App;
