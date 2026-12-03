import { useState, useMemo, useEffect } from 'react';
import { useQuery } from '@tanstack/react-query';
import {
  ArrowRight,
  BookOpen,
  Headphones,
  Volume2,
  Play,
  Languages,
  GraduationCap,
  School,
  Check,
} from 'lucide-react';
import AudioPlayerBar, { type AudioTrackItem } from '@/components/audio-player-bar';
import YemenFlag from '@/components/yemen-flag';

interface AudioPageProps {
  onBack: () => void;
  initialTab?: 'quran' | 'english';
  initialGrade?: '9' | '12';
}

export default function AudioPage({
  onBack,
  initialTab = 'quran',
  initialGrade = '9',
}: AudioPageProps) {
  // --- Grade Switcher State ('9' | '12') ---
  const [selectedGrade, setSelectedGrade] = useState<'9' | '12'>(initialGrade);

  // --- Active Tab State (القرآن الكريم والمحادثات الإنجليزية فقط) ---
  const [activeTab, setActiveTab] = useState<'quran' | 'english'>(initialTab);

  // --- Semester Filter ('all' | 1 | 2) ---
  const [quranSemesterFilter, setQuranSemesterFilter] = useState<'all' | 1 | 2>('all');
  const [englishSemesterFilter, setEnglishSemesterFilter] = useState<'all' | 1 | 2>('all');

  // --- Quran State ---
  const [selectedSurahNumber, setSelectedSurahNumber] = useState<number>(selectedGrade === '9' ? 36 : 24);
  const [selectedReciterId, setSelectedReciterId] = useState<string>('alafasy');
  const [selectedLessonFilter, setSelectedLessonFilter] = useState<number | 'all'>('all');
  const [currentQuranAyaIndex, setCurrentQuranAyaIndex] = useState<number>(0);

  // --- English State ---
  const [selectedDialogueId, setSelectedDialogueId] = useState<string>(
    selectedGrade === '9' ? 'eng-g9-u1-presents' : 'eng-g12-u1-architecture'
  );
  const [currentEnglishTurnIndex, setCurrentEnglishTurnIndex] = useState<number>(0);
  const [showEnglishTranslation, setShowEnglishTranslation] = useState<boolean>(true);

  // Handle grade change and reset defaults
  const handleGradeChange = (grade: '9' | '12') => {
    setSelectedGrade(grade);
    setQuranSemesterFilter('all');
    setEnglishSemesterFilter('all');
    if (grade === '9') {
      setSelectedSurahNumber(36);
      setSelectedDialogueId('eng-g9-u1-presents');
    } else {
      setSelectedSurahNumber(24);
      setSelectedDialogueId('eng-g12-u1-architecture');
    }
    setSelectedLessonFilter('all');
    setCurrentQuranAyaIndex(0);
    setCurrentEnglishTurnIndex(0);
  };

  // 1. Fetch Quran Surahs Catalog for Selected Grade
  const { data: surahsCatalogData } = useQuery({
    queryKey: ['audio-quran-surahs', selectedGrade],
    queryFn: async () => {
      const res = await fetch(`/api/audio/quran/surahs?grade=${selectedGrade}`);
      if (!res.ok) throw new Error('فشل جلب قائمة السور');
      return res.json();
    },
    staleTime: 5 * 60 * 1000,
  });

  // Filtered surahs by semester
  const visibleSurahs = useMemo(() => {
    const all = surahsCatalogData?.surahs || [];
    if (quranSemesterFilter === 'all') return all;
    return all.filter((s: any) => s.semester === quranSemesterFilter);
  }, [surahsCatalogData, quranSemesterFilter]);

  // Ensure selectedSurahNumber is valid for current grade & semester filter
  useEffect(() => {
    if (visibleSurahs.length > 0) {
      const exists = visibleSurahs.some((s: any) => s.surahNumber === selectedSurahNumber);
      if (!exists) {
        setSelectedSurahNumber(visibleSurahs[0].surahNumber);
        setSelectedLessonFilter('all');
        setCurrentQuranAyaIndex(0);
      }
    }
  }, [visibleSurahs, selectedSurahNumber]);

  // 2. Fetch Quran Surah Details & Ayat
  const { data: quranData, isLoading: isQuranLoading } = useQuery({
    queryKey: ['audio-quran-detail', selectedSurahNumber, selectedReciterId],
    queryFn: async () => {
      const res = await fetch(`/api/audio/quran/surah/${selectedSurahNumber}?reciter=${selectedReciterId}`);
      if (!res.ok) throw new Error('فشل جلب بيانات السورة والآيات');
      return res.json();
    },
    staleTime: 5 * 60 * 1000,
  });

  // 3. Fetch English Dialogues for Selected Grade
  const { data: englishData } = useQuery({
    queryKey: ['audio-english-dialogues', selectedGrade],
    queryFn: async () => {
      const res = await fetch(`/api/audio/english/dialogues?grade=${selectedGrade}`);
      if (!res.ok) throw new Error('فشل جلب المحادثات الإنجليزية');
      return res.json();
    },
    staleTime: 5 * 60 * 1000,
  });

  // Filtered English dialogues by semester
  const visibleDialogues = useMemo(() => {
    const all = englishData?.dialogues || [];
    if (englishSemesterFilter === 'all') return all;
    return all.filter((d: any) => d.semester === englishSemesterFilter);
  }, [englishData, englishSemesterFilter]);

  // Ensure selectedDialogueId is valid for current grade & semester filter
  useEffect(() => {
    if (visibleDialogues.length > 0) {
      const exists = visibleDialogues.some((d: any) => d.id === selectedDialogueId);
      if (!exists) {
        setSelectedDialogueId(visibleDialogues[0].id);
        setCurrentEnglishTurnIndex(0);
      }
    }
  }, [visibleDialogues, selectedDialogueId]);

  // Extract distinct Quran lessons inside the selected surah
  const quranLessons = useMemo(() => {
    if (!quranData?.ayat) return [];
    const map = new Map<number, string>();
    for (const item of quranData.ayat) {
      if (!map.has(item.lessonId)) {
        map.set(item.lessonId, item.lessonTitle);
      }
    }
    return Array.from(map.entries()).map(([id, title]) => ({ id, title }));
  }, [quranData]);

  // Filtered Quran Ayat
  const filteredQuranAyat = useMemo(() => {
    if (!quranData?.ayat) return [];
    if (selectedLessonFilter === 'all') return quranData.ayat;
    return quranData.ayat.filter((a: any) => a.lessonId === selectedLessonFilter);
  }, [quranData, selectedLessonFilter]);

  // Tracks for Quran AudioPlayerBar
  const quranTracks: AudioTrackItem[] = useMemo(() => {
    const surahName = quranData?.surah?.name || 'القرآن الكريم';
    return filteredQuranAyat.map((a: any) => ({
      id: `${a.surahNumber}-${a.ayah}`,
      title: `${surahName} - الآية (${a.ayah})`,
      subtitle: a.lessonTitle,
      audioUrl: a.audioUrl,
      textToSpeak: a.text,
      speechLang: 'ar-SA',
    }));
  }, [filteredQuranAyat, quranData]);

  // Active English Dialogue
  const activeDialogue = useMemo(() => {
    if (!visibleDialogues.length) return null;
    return visibleDialogues.find((d: any) => d.id === selectedDialogueId) || visibleDialogues[0];
  }, [visibleDialogues, selectedDialogueId]);

  // Tracks for English AudioPlayerBar
  const englishTracks: AudioTrackItem[] = useMemo(() => {
    if (!activeDialogue?.turns) return [];
    return activeDialogue.turns.map((t: any, idx: number) => ({
      id: `${activeDialogue.id}-turn-${idx}`,
      title: `${t.speaker}: ${t.text.slice(0, 48)}${t.text.length > 48 ? '...' : ''}`,
      subtitle: `${activeDialogue.title} · سطر ${idx + 1}`,
      textToSpeak: `${t.speaker} says: ${t.text}`,
      speechLang: t.accent || 'en-GB',
    }));
  }, [activeDialogue]);

  // Helper for single turn English pronunciation
  const playWordAudio = (text: string, lang = 'en-GB') => {
    if (!('speechSynthesis' in window)) return;
    window.speechSynthesis.cancel();
    const utter = new SpeechSynthesisUtterance(text);
    utter.lang = lang;
    utter.rate = 0.88;
    window.speechSynthesis.speak(utter);
  };

  return (
    <main className="min-h-[100dvh] w-full bg-slate-50 text-slate-800 pb-16" dir="rtl">
      {/* Top Header */}
      <header className="sticky top-0 z-30 bg-white/95 backdrop-blur-md border-b border-slate-200 px-4 py-3 shadow-xs">
        <div className="max-w-5xl mx-auto flex items-center justify-between">
          <button
            type="button"
            onClick={onBack}
            className="flex items-center gap-2 text-sm font-bold text-sky-800 hover:text-sky-950 transition cursor-pointer"
          >
            <ArrowRight className="h-4 w-4" />
            <span>العودة للرئيسية</span>
          </button>

          <div className="flex items-center gap-2">
            <div className="w-8 h-8 rounded-xl bg-amber-500/10 border border-amber-500/20 flex items-center justify-center text-amber-600">
              <Headphones className="h-4 w-4" />
            </div>
            <div>
              <h1 className="text-base font-bold text-slate-900 leading-tight">المكتبة والمشغل الصوتي</h1>
              <p className="text-[11px] text-slate-500">
                {selectedGrade === '9' ? 'منهج الصف التاسع الأساسي' : 'منهج الصف الثالث الثانوي'} · القرآن الكريم والإنجليزية
              </p>
            </div>
          </div>

          {/* Quick Grade Badge in Header */}
          <div className="hidden sm:flex items-center gap-2 px-3 py-1 rounded-full bg-slate-100 hover:bg-slate-200/80 border border-slate-200 text-xs font-bold text-slate-700 shadow-2xs transition">
            <YemenFlag size="sm" />
            <School className="h-3.5 w-3.5 text-sky-700" />
            <span>{selectedGrade === '9' ? 'الصف التاسع' : 'الثالث الثانوي'}</span>
          </div>
        </div>
      </header>

      {/* Hero Banner with Unified Signature Rafiq Blue Gradient & Grade Switcher */}
      <section
        className="relative overflow-hidden text-white py-7 px-4 mb-6 shadow-md border-b border-sky-600/30"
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
        <div className="relative z-10 max-w-5xl mx-auto flex flex-col md:flex-row items-center justify-between gap-5">
          <div className="space-y-2.5 text-center md:text-right">
            <div className="inline-flex items-center gap-2 px-3.5 py-1 rounded-full bg-white/10 backdrop-blur-md border border-white/20 text-xs font-bold shadow-xs">
              <YemenFlag size="sm" />
              <span className="text-amber-300 font-extrabold">الجمهورية اليمنية</span>
              <span className="w-1 h-1 rounded-full bg-white/40" />
              <span className="text-white/90">المكتبة الصوتية المنهجية</span>
            </div>
            <h2 className="text-xl sm:text-2xl font-black text-white">
              استمع، ردد، وثبّت مقرراتك الدراسية
            </h2>
            <p className="text-xs sm:text-sm text-sky-100 max-w-xl leading-relaxed">
              جميع الآيات القرآنية المقررة للحفظ والتلاوة بصوت كبار القراء، ومحادثات اللغة الإنجليزية الكاملة للفصلين الأول والثاني وفق المنهج اليمني.
            </p>
          </div>

          {/* Grade Selector Box */}
          <div className="w-full md:w-auto bg-black/20 backdrop-blur-md border border-white/20 p-3 rounded-2xl shadow-xl">
            <label className="text-[11px] font-bold text-sky-100 block mb-2 text-center">
              اختر الصف الدراسي لعرض مقرراته:
            </label>
            <div className="grid grid-cols-2 gap-2">
              <button
                type="button"
                onClick={() => handleGradeChange('9')}
                className={`flex items-center justify-center gap-2 px-4 py-2.5 rounded-xl text-xs font-black transition cursor-pointer ${
                  selectedGrade === '9'
                    ? 'bg-amber-400 text-slate-900 shadow-md ring-2 ring-white/60 font-black'
                    : 'bg-white/10 text-white hover:bg-white/20 border border-white/15'
                }`}
              >
                <School className="h-4 w-4 shrink-0" />
                <span>الصف التاسع الأساسي</span>
                {selectedGrade === '9' && <Check className="h-3.5 w-3.5 shrink-0" />}
              </button>

              <button
                type="button"
                onClick={() => handleGradeChange('12')}
                className={`flex items-center justify-center gap-2 px-4 py-2.5 rounded-xl text-xs font-black transition cursor-pointer ${
                  selectedGrade === '12'
                    ? 'bg-amber-400 text-slate-900 shadow-md ring-2 ring-white/60 font-black'
                    : 'bg-white/10 text-white hover:bg-white/20 border border-white/15'
                }`}
              >
                <GraduationCap className="h-4 w-4 shrink-0" />
                <span>الثالث الثانوي</span>
                {selectedGrade === '12' && <Check className="h-3.5 w-3.5 shrink-0" />}
              </button>
            </div>
          </div>
        </div>
      </section>

      {/* Main Content Container */}
      <div className="max-w-5xl mx-auto px-4 space-y-6">
        {/* Two Clean Main Tabs: Quran & English ONLY */}
        <div className="grid grid-cols-2 gap-3 bg-white p-2 rounded-2xl border border-slate-200 shadow-xs">
          <button
            type="button"
            onClick={() => setActiveTab('quran')}
            className={`flex items-center justify-center gap-2 py-3 px-4 rounded-xl text-xs sm:text-sm font-bold transition cursor-pointer ${
              activeTab === 'quran'
                ? 'bg-sky-700 text-white shadow-sm'
                : 'text-slate-600 hover:bg-slate-100'
            }`}
          >
            <BookOpen className="h-4 w-4" />
            <span>القرآن الكريم ({surahsCatalogData?.surahs?.length || 0} سور)</span>
          </button>

          <button
            type="button"
            onClick={() => setActiveTab('english')}
            className={`flex items-center justify-center gap-2 py-3 px-4 rounded-xl text-xs sm:text-sm font-bold transition cursor-pointer ${
              activeTab === 'english'
                ? 'bg-sky-700 text-white shadow-sm'
                : 'text-slate-600 hover:bg-slate-100'
            }`}
          >
            <Languages className="h-4 w-4" />
            <span>محادثات الإنجليزية للفصلين ({englishData?.dialogues?.length || 0})</span>
          </button>
        </div>

        {/* ============================================================
            TAB 1: القرآن الكريم المقرر (حفظ وتفسير + تلاوة وتجويد)
            ============================================================ */}
        {activeTab === 'quran' && (
          <div className="space-y-5">
            {/* Semester Filter + Surah Picker */}
            <div className="bg-white rounded-2xl border border-slate-200 p-4 sm:p-5 shadow-xs space-y-4">
              <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-3">
                <div>
                  <h3 className="text-sm font-extrabold text-slate-900">
                    السور والآيات المقررة — {selectedGrade === '9' ? 'الصف التاسع الأساسي' : 'الصف الثالث الثانوي'}
                  </h3>
                  <p className="text-xs text-slate-500 mt-0.5">
                    اختر الفصل الدراسي والسورة للاستماع للآيات آية بآية مع الترديد
                  </p>
                </div>

                {/* Semester Filter Pills */}
                <div className="flex items-center gap-1.5 bg-slate-100 p-1 rounded-xl self-start sm:self-auto">
                  {[
                    { id: 'all' as const, label: 'الفصلين' },
                    { id: 1 as const, label: 'الفصل الأول' },
                    { id: 2 as const, label: 'الفصل الثاني' },
                  ].map((sem) => (
                    <button
                      key={String(sem.id)}
                      type="button"
                      onClick={() => setQuranSemesterFilter(sem.id)}
                      className={`px-3 py-1 rounded-lg text-xs font-bold transition cursor-pointer ${
                        quranSemesterFilter === sem.id
                          ? 'bg-sky-700 text-white shadow-xs'
                          : 'text-slate-600 hover:text-slate-900'
                      }`}
                    >
                      {sem.label}
                    </button>
                  ))}
                </div>
              </div>

              {/* Surahs Grid */}
              <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-2.5">
                {visibleSurahs.map((surah: any) => {
                  const isSelected = surah.surahNumber === selectedSurahNumber;
                  return (
                    <button
                      key={surah.surahNumber}
                      type="button"
                      onClick={() => {
                        setSelectedSurahNumber(surah.surahNumber);
                        setSelectedLessonFilter('all');
                        setCurrentQuranAyaIndex(0);
                      }}
                      className={`text-right p-3.5 rounded-xl border transition cursor-pointer ${
                        isSelected
                          ? 'bg-sky-50 border-sky-400 shadow-xs ring-1 ring-sky-300'
                          : 'bg-slate-50/70 border-slate-200 hover:border-sky-300 hover:bg-white'
                      }`}
                    >
                      <div className="flex items-center justify-between gap-2 mb-1">
                        <span className="font-extrabold text-sm text-slate-900">{surah.name}</span>
                        <span
                          className={`text-[10px] font-bold px-2 py-0.5 rounded-full ${
                            surah.category === 'حفظ وتفسير'
                              ? 'bg-emerald-100 text-emerald-800'
                              : 'bg-sky-100 text-sky-800'
                          }`}
                        >
                          {surah.category}
                        </span>
                      </div>
                      <div className="flex items-center justify-between text-[11px] text-slate-500">
                        <span>{surah.lessonRange}</span>
                        <span className="font-semibold text-slate-600">
                          {surah.semester === 1 ? 'الفصل الأول' : 'الفصل الثاني'} · {surah.ayatCount} آية
                        </span>
                      </div>
                    </button>
                  );
                })}
              </div>
            </div>

            {/* Active Quran Player */}
            {quranData && (
              <div className="bg-white rounded-2xl border border-slate-200 p-4 sm:p-6 shadow-xs space-y-5">
                <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-3 border-b border-slate-100 pb-4">
                  <div>
                    <h3 className="text-base font-black text-slate-900">
                      {quranData.surah?.name} — {quranData.surah?.lessonRange}
                    </h3>
                    <p className="text-xs text-slate-500 mt-0.5">{quranData.surah?.description}</p>
                  </div>

                  {/* Lesson Section Filter inside Surah */}
                  {quranLessons.length > 1 && (
                    <select
                      value={selectedLessonFilter}
                      onChange={(e) => {
                        const val = e.target.value === 'all' ? 'all' : Number(e.target.value);
                        setSelectedLessonFilter(val);
                        setCurrentQuranAyaIndex(0);
                      }}
                      className="text-xs font-semibold bg-slate-50 border border-slate-200 rounded-xl px-3 py-2 text-slate-700 max-w-xs"
                    >
                      <option value="all">جميع آيات السورة ({quranData.totalAyat} آية)</option>
                      {quranLessons.map((l) => (
                        <option key={l.id} value={l.id}>
                          {l.title}
                        </option>
                      ))}
                    </select>
                  )}
                </div>

                {/* Audio Player Bar */}
                {quranTracks.length > 0 && (
                  <AudioPlayerBar
                    tracks={quranTracks}
                    currentIndex={currentQuranAyaIndex}
                    onIndexChange={(idx) => setCurrentQuranAyaIndex(idx)}
                    reciters={quranData.allReciters}
                    selectedReciterId={selectedReciterId}
                    onReciterChange={(rId) => setSelectedReciterId(rId)}
                    reciterName={quranData.reciter?.name}
                    title={quranData.surah?.name}
                  />
                )}

                {/* Ayat List */}
                {isQuranLoading ? (
                  <p className="text-center text-sm text-slate-500 py-8">جاري تحميل الآيات الكريمة...</p>
                ) : (
                  <div className="space-y-2.5 max-h-[520px] overflow-y-auto pl-1">
                    {filteredQuranAyat.map((item: any, idx: number) => {
                      const isActive = idx === currentQuranAyaIndex;
                      return (
                        <button
                          key={`${item.surahNumber}-${item.ayah}`}
                          type="button"
                          onClick={() => setCurrentQuranAyaIndex(idx)}
                          className={`w-full text-right p-4 rounded-2xl border transition cursor-pointer ${
                            isActive
                              ? 'bg-sky-50 border-sky-400 shadow-xs'
                              : 'bg-slate-50/60 border-slate-200/80 hover:bg-white hover:border-sky-200'
                          }`}
                        >
                          <div className="flex items-start justify-between gap-3">
                            <p className="text-lg sm:text-xl leading-loose text-slate-900 font-semibold flex-1">
                              {item.text}{' '}
                              <span className="inline-flex items-center justify-center px-2 py-0.5 mr-1 text-xs font-bold rounded-full bg-sky-100 text-sky-900">
                                ﴿{item.ayah}﴾
                              </span>
                            </p>
                            <span
                              className={`w-8 h-8 rounded-full flex items-center justify-center shrink-0 mt-1 ${
                                isActive
                                  ? 'bg-sky-700 text-white'
                                  : 'bg-white text-sky-700 border border-slate-200'
                              }`}
                            >
                              <Play className="h-3.5 w-3.5 fill-current" />
                            </span>
                          </div>
                          <p className="text-[11px] text-slate-500 mt-1.5">{item.lessonTitle}</p>
                        </button>
                      );
                    })}
                  </div>
                )}
              </div>
            )}
          </div>
        )}

        {/* ============================================================
            TAB 2: محادثات اللغة الإنجليزية للفصلين (التاسع والثالث الثانوي)
            ============================================================ */}
        {activeTab === 'english' && (
          <div className="space-y-5">
            {/* Semester Filter + Dialogues List */}
            <div className="bg-white rounded-2xl border border-slate-200 p-4 sm:p-5 shadow-xs space-y-4">
              <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-3">
                <div>
                  <h3 className="text-sm font-extrabold text-slate-900">
                    محادثات اللغة الإنجليزية — {selectedGrade === '9' ? 'الصف التاسع (الفصلين)' : 'الثالث الثانوي (الفصلين)'}
                  </h3>
                  <p className="text-xs text-slate-500 mt-0.5">
                    جميع وحدات الفصل الأول والثاني مع النطق الصوتي والترجمة العربية
                  </p>
                </div>

                {/* Semester Filter Pills */}
                <div className="flex items-center gap-1.5 bg-slate-100 p-1 rounded-xl self-start sm:self-auto">
                  {[
                    { id: 'all' as const, label: 'الفصلين' },
                    { id: 1 as const, label: 'الفصل الأول' },
                    { id: 2 as const, label: 'الفصل الثاني' },
                  ].map((sem) => (
                    <button
                      key={String(sem.id)}
                      type="button"
                      onClick={() => setEnglishSemesterFilter(sem.id)}
                      className={`px-3 py-1 rounded-lg text-xs font-bold transition cursor-pointer ${
                        englishSemesterFilter === sem.id
                          ? 'bg-sky-700 text-white shadow-xs'
                          : 'text-slate-600 hover:text-slate-900'
                      }`}
                    >
                      {sem.label}
                    </button>
                  ))}
                </div>
              </div>

              {/* Dialogues Selector Grid */}
              <div className="grid grid-cols-1 sm:grid-cols-2 gap-2.5">
                {visibleDialogues.map((dlg: any) => {
                  const isSelected = dlg.id === activeDialogue?.id;
                  return (
                    <button
                      key={dlg.id}
                      type="button"
                      onClick={() => {
                        setSelectedDialogueId(dlg.id);
                        setCurrentEnglishTurnIndex(0);
                      }}
                      className={`text-right p-3.5 rounded-xl border transition cursor-pointer ${
                        isSelected
                          ? 'bg-sky-50 border-sky-400 shadow-xs ring-1 ring-sky-300'
                          : 'bg-slate-50/70 border-slate-200 hover:border-sky-300 hover:bg-white'
                      }`}
                    >
                      <div className="flex items-center justify-between gap-2 mb-1">
                        <span className="text-[11px] font-bold text-sky-800">{dlg.unit}</span>
                        <span className="text-[10px] font-bold px-2 py-0.5 rounded-full bg-slate-100 text-slate-700 border border-slate-200">
                          {dlg.semester === 1 ? 'الفصل الأول' : 'الفصل الثاني'}
                        </span>
                      </div>
                      <p className="font-extrabold text-sm text-slate-900" dir="ltr">
                        {dlg.title}
                      </p>
                      <p className="text-xs text-slate-600 mt-0.5">{dlg.arabicTitle}</p>
                    </button>
                  );
                })}
              </div>
            </div>

            {/* Active English Dialogue Player */}
            {activeDialogue && (
              <div className="bg-white rounded-2xl border border-slate-200 p-4 sm:p-6 shadow-xs space-y-5">
                <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-3 border-b border-slate-100 pb-4">
                  <div>
                    <div className="flex items-center gap-2 text-xs font-bold text-sky-700 mb-1">
                      <span>{activeDialogue.unit}</span>
                      <span>•</span>
                      <span>{activeDialogue.semester === 1 ? 'الفصل الأول' : 'الفصل الثاني'}</span>
                      <span>•</span>
                      <span>{activeDialogue.bookType}</span>
                    </div>
                    <h3 className="text-base font-black text-slate-900" dir="ltr">
                      {activeDialogue.title}
                    </h3>
                    <p className="text-xs text-slate-500 mt-0.5">{activeDialogue.description}</p>
                  </div>

                  <button
                    type="button"
                    onClick={() => setShowEnglishTranslation((prev) => !prev)}
                    className="px-3.5 py-2 rounded-xl text-xs font-bold border border-slate-200 bg-slate-50 hover:bg-slate-100 text-slate-700 transition cursor-pointer shrink-0 self-start sm:self-auto"
                  >
                    {showEnglishTranslation ? 'إخفاء الترجمة العربية' : 'إظهار الترجمة العربية'}
                  </button>
                </div>

                {/* Audio Player Bar */}
                {englishTracks.length > 0 && (
                  <AudioPlayerBar
                    tracks={englishTracks}
                    currentIndex={currentEnglishTurnIndex}
                    onIndexChange={(idx) => setCurrentEnglishTurnIndex(idx)}
                    title={activeDialogue.title}
                  />
                )}

                {/* Dialogue Turns */}
                <div className="space-y-3">
                  {activeDialogue.turns.map((turn: any, idx: number) => {
                    const isActive = idx === currentEnglishTurnIndex;
                    return (
                      <div
                        key={idx}
                        onClick={() => {
                          setCurrentEnglishTurnIndex(idx);
                          playWordAudio(turn.text, turn.accent || 'en-GB');
                        }}
                        className={`p-4 rounded-2xl border transition cursor-pointer ${
                          isActive
                            ? 'bg-sky-50 border-sky-400 shadow-xs'
                            : 'bg-slate-50/60 border-slate-200/80 hover:bg-white hover:border-sky-200'
                        }`}
                      >
                        <div className="flex items-start justify-between gap-3">
                          <div className="flex-1 space-y-1.5">
                            <div className="flex items-center gap-2 text-xs">
                              <span className="font-extrabold text-sky-900">{turn.speaker}</span>
                              <span className="text-[11px] text-slate-500">({turn.speakerRole})</span>
                            </div>
                            <p className="text-sm sm:text-base font-semibold text-slate-900 leading-relaxed" dir="ltr">
                              {turn.text}
                            </p>
                            {showEnglishTranslation && (
                              <p className="text-xs text-slate-600 leading-relaxed pt-1 border-t border-slate-200/60">
                                {turn.arabicTranslation}
                              </p>
                            )}
                          </div>
                          <button
                            type="button"
                            onClick={(e) => {
                              e.stopPropagation();
                              setCurrentEnglishTurnIndex(idx);
                              playWordAudio(turn.text, turn.accent || 'en-GB');
                            }}
                            className={`w-9 h-9 rounded-full flex items-center justify-center shrink-0 transition ${
                              isActive
                                ? 'bg-sky-700 text-white'
                                : 'bg-white text-sky-700 border border-slate-200 hover:bg-sky-50'
                            }`}
                            title="استمع للجملة"
                          >
                            <Volume2 className="h-4 w-4" />
                          </button>
                        </div>
                      </div>
                    );
                  })}
                </div>
              </div>
            )}
          </div>
        )}
      </div>
    </main>
  );
}
