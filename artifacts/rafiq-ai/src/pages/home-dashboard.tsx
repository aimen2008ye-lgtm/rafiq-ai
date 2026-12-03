import { useState } from 'react';
import {
  BookOpen,
  Brain,
  ClipboardCheck,
  CloudDownload,
  Headphones,
  MessageCircle,
  ShieldCheck,
  Sparkles,
  TrendingUp,
  User,
  LogIn,
  Settings,
  School,
  GraduationCap,
} from 'lucide-react';
import { Link } from 'wouter';
import { useAuth } from '@/lib/auth-context';
import PwaInstallBanner from '@/components/pwa-install-banner';
import OfflinePreloaderModal from '@/components/offline-preloader-modal';
import YemenFlag from '@/components/yemen-flag';
import RafiqHeroMascot from '@/components/rafiq-hero-mascot';
import './home-dashboard.css';

const sections = [
  {
    href: '/lessons',
    label: 'الدروس',
    description: 'اكتشف دروسك وتعلّم خطوة بخطوة.',
    icon: BookOpen,
    id: 'lessons',
  },
  {
    href: '/practice',
    label: 'تدرّب',
    description: 'ثبّت فهمك بالتدريب والمراجعة.',
    icon: ClipboardCheck,
    id: 'practice',
  },
  {
    href: '/ask',
    label: 'اسأل رفيق',
    description: 'لديك سؤال؟ ابدأ من هنا.',
    icon: MessageCircle,
    id: 'ask',
  },
  {
    href: '/audio',
    label: 'المكتبة الصوتية',
    description: 'تلاوات القرآن الكريم ومحادثات الإنجليزية للفصلين.',
    icon: Headphones,
    id: 'audio',
  },
  {
    href: '/self-test',
    label: 'اختبر نفسك',
    description: 'راجع ما تعلّمته على راحتك.',
    icon: Brain,
    id: 'self-test',
  },
  {
    href: '/progress',
    label: 'تقدّمي الدراسي',
    description: 'تابع خطواتك وما أنجزته.',
    icon: TrendingUp,
    id: 'progress',
  },
];

function HomeDashboard() {
  const { user, isAuthenticated, isAdmin, openAuthModal, logout } = useAuth();
  const [showPreloadModal, setShowPreloadModal] = useState(false);

  return (
    <main className="rafiq-home-dashboard student-home" dir="rtl">
      <div className="home-shell rafiq-dashboard-shell">
        {/* Header Navigation */}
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

            {/* Yemen National Identity Badge in Topbar */}
            <div className="hidden sm:inline-flex items-center gap-1.5 px-2.5 py-1 rounded-full bg-slate-100 hover:bg-slate-200/80 border border-slate-200 text-xs font-bold text-slate-800 shadow-2xs transition">
              <YemenFlag size="sm" />
              <span className="text-[11px] font-extrabold text-slate-700">الجمهورية اليمنية</span>
            </div>
          </div>

          <div className="flex items-center gap-2">
            <button
              type="button"
              onClick={() => setShowPreloadModal(true)}
              className="flex items-center gap-1.5 text-xs font-bold bg-amber-50 hover:bg-amber-100 text-amber-900 border border-amber-300 px-3 py-1.5 rounded-lg transition shadow-2xs cursor-pointer"
              title="تنزيل المحتوى للمذاكرة بدون إنترنت"
            >
              <CloudDownload className="h-3.5 w-3.5 text-amber-600" />
              <span className="hidden sm:inline">مذاكرة بدون إنترنت</span>
            </button>

            {isAuthenticated ? (
              <div className="flex items-center gap-2">
                {isAdmin && (
                  <Link
                    href="/admin"
                    className="text-xs font-semibold bg-red-100 hover:bg-red-200 text-red-800 px-3 py-1.5 rounded-lg transition flex items-center gap-1"
                  >
                    <Settings className="h-3.5 w-3.5" />
                    <span>لوحة الإدارة</span>
                  </Link>
                )}
                <div className="flex items-center gap-1.5 bg-sky-50 text-sky-900 border border-sky-200 px-3 py-1.5 rounded-lg text-xs font-bold">
                  <User className="h-3.5 w-3.5 text-sky-600" />
                  <span>{user?.fullName}</span>
                </div>
                <button
                  type="button"
                  onClick={logout}
                  className="text-xs text-slate-500 hover:text-red-600 transition px-2 py-1 cursor-pointer"
                >
                  خروج
                </button>
              </div>
            ) : (
              <button
                type="button"
                onClick={openAuthModal}
                className="flex items-center gap-1.5 text-xs font-bold bg-sky-600 hover:bg-sky-700 text-white px-3.5 py-1.5 rounded-lg transition shadow-xs cursor-pointer"
              >
                <LogIn className="h-3.5 w-3.5" />
                <span>دخول / حساب جديد</span>
              </button>
            )}
          </div>
        </header>

        <PwaInstallBanner />

        {/* Enhanced Hero Section with Modern Aesthetic, Yemen Flag & AI Robot Mascot next to Book */}
        <section className="home-hero" aria-labelledby="home-title">
          <div className="hero-copy">
            {/* Proud Yemen National Curriculum Pill */}
            <div className="hero-yemen-badge">
              <YemenFlag size="md" />
              <span className="badge-title text-amber-300 font-extrabold">الجمهورية اليمنية</span>
              <span className="w-1 h-1 rounded-full bg-white/40" />
              <span className="badge-subtitle text-white/90 font-medium">المنهج الوزاري المعتمد</span>
            </div>

            <h1 id="home-title" data-testid="text-home-title">
              أهلاً بك في <span className="text-amber-400 font-black">رفيق</span> الذكي
            </h1>
            <p data-testid="text-home-intro">
              رفيقك التعليمي المعتمد لمناهج اليمن: تعلّم بذكاء خطوة بخطوة، تدرّب على أسئلة الأتمتة الوزارية، واستمع للتلاوات والمحادثات الصوتية في أي وقت وبدون إنترنت.
            </p>

            {/* Quick Curriculum Highlights Chips */}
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

          {/* Dedicated AI Robot Mascot Standing Beside the Open Book */}
          <div className="hero-illustration" aria-hidden="true">
            <RafiqHeroMascot />
          </div>
        </section>

        {/* Dashboard Sections Grid */}
        <nav className="rafiq-dashboard-grid" aria-label="الأقسام الدراسية" data-testid="home-section-cards">
          {sections.map(({ href, label, description, icon: Icon, id }) => (
            <Link
              key={id}
              href={href}
              className={`rafiq-dashboard-card rafiq-dashboard-card--${id}`}
              data-testid={`link-home-${id}`}
            >
              <span className="rafiq-dashboard-card-icon" aria-hidden="true">
                <Icon />
              </span>
              <span className="rafiq-dashboard-card-copy">
                <span className="rafiq-dashboard-card-title">{label}</span>
                <span className="rafiq-dashboard-card-description">{description}</span>
              </span>
              <span className="rafiq-dashboard-card-arrow" aria-hidden="true">←</span>
            </Link>
          ))}
        </nav>

        {/* Cohesive Footer with National Touch */}
        <footer className="home-footer" data-testid="text-footer">
          <span className="footer-mark" />
          <div className="flex items-center gap-2 text-xs text-slate-500 font-medium">
            <span>رفيق AI · تعلّم بلغتك، وعلى مهلِك</span>
            <span>·</span>
            <span className="inline-flex items-center gap-1 text-slate-600 font-semibold">
              <YemenFlag size="sm" /> لطلاب الجمهورية اليمنية
            </span>
          </div>
          <span className="footer-mark" />
        </footer>
      </div>

      <OfflinePreloaderModal
        isOpen={showPreloadModal}
        onClose={() => setShowPreloadModal(false)}
      />
    </main>
  );
}

export default HomeDashboard;
