import { useState, useMemo, useRef, useEffect } from 'react';
import { useQuery } from '@tanstack/react-query';
import {
  ArrowRight,
  BookOpen,
  CheckCircle2,
  Lightbulb,
  LoaderCircle,
  RefreshCw,
  Headphones,
  Bot,
  User,
  Send,
  Volume2,
  Copy,
  Check,
  Sparkles,
  ClipboardCheck,
  ChevronRight,
  HelpCircle,
  Layers,
} from 'lucide-react';
import AudioPlayerBar, { type AudioTrackItem } from '@/components/audio-player-bar';
import YemenFlag from '@/components/yemen-flag';
import ChatMessageContent from '@/components/chat-message-content';
import { Button } from '@/components/ui/button';
import { Textarea } from '@/components/ui/textarea';

type LessonSection = {
  id: number;
  sectionType: string;
  title: string;
  content: string;
  sortOrder: number;
};

type LessonExample = {
  id: number;
  title: string;
  problem: string;
  solution: string;
  explanation?: string | null;
  difficulty?: string;
  sortOrder: number;
};

type LessonExercise = {
  id: number;
  questionType: string;
  question: string;
  choices?: Array<{ id: string; text: string }> | null;
  correctAnswer?: any;
  explanation?: string | null;
  difficulty?: string;
  sortOrder: number;
};

type LessonRecord = {
  id: number;
  title: string;
  learningObjectives?: string | null;
  content?: string | null;
  sections?: LessonSection[];
  examples?: LessonExample[];
  exercises?: LessonExercise[];
};

type LessonApiResponse = Partial<LessonRecord> & {
  lesson?: Partial<LessonRecord>;
};

type LessonPageProps = {
  lessonId: number;
  lessonTitle: string;
  grade?: string;
  onBack: () => void;
  onSelectLesson?: (lessonId: number, lessonTitle: string) => void;
};

interface DialogueMessage {
  id: string;
  role: 'user' | 'assistant';
  content: string;
  suggestedActions?: Array<{ label: string; prompt: string }>;
  timestamp: string;
}

function getLessonRecord(payload: LessonApiResponse): LessonRecord {
  const base: Partial<LessonRecord> = payload.lesson ?? payload;

  return {
    id: base.id ?? payload.id ?? 0,
    title: base.title ?? payload.title ?? 'الدرس',
    learningObjectives:
      base.learningObjectives ?? payload.learningObjectives ?? null,
    content: base.content ?? payload.content ?? null,
    sections: base.sections ?? payload.sections ?? [],
    examples: base.examples ?? payload.examples ?? [],
    exercises: base.exercises ?? payload.exercises ?? [],
  };
}

function ContentText({ value }: { value?: string | null }) {
  if (!value?.trim()) return null;

  return (
    <p className="whitespace-pre-wrap text-[0.98rem] leading-8 text-slate-700 font-normal">
      {value}
    </p>
  );
}

export default function LessonPage({
  lessonId,
  lessonTitle,
  grade = '9',
  onBack,
}: LessonPageProps) {
  const [activeTab, setActiveTab] = useState<'interactive' | 'textbook'>('interactive');
  const [hasStarted, setHasStarted] = useState<boolean>(false);
  const [conversationId, setConversationId] = useState<number | null>(null);
  const [activeStage, setActiveStage] = useState<number>(1);
  const [completedStages, setCompletedStages] = useState<number[]>([]);
  const [dialogue, setDialogue] = useState<DialogueMessage[]>([]);
  const [chatInput, setChatInput] = useState('');
  const [isSending, setIsSending] = useState(false);
  const [copiedId, setCopiedId] = useState<string | null>(null);
  const [speakingId, setSpeakingId] = useState<string | null>(null);
  const [exerciseAnswers, setExerciseAnswers] = useState<Record<number, string>>({});
  const [exerciseFeedback, setExerciseFeedback] = useState<Record<number, { isCorrect: boolean; text: string }>>({});

  const chatEndRef = useRef<HTMLDivElement>(null);

  // Load lesson data from API
  const {
    data,
    isLoading,
    isError,
    error,
    refetch,
  } = useQuery<LessonRecord>({
    queryKey: ['lesson-detail', lessonId],
    queryFn: async () => {
      const response = await fetch(`/api/lessons/${lessonId}?preview=1`);

      if (!response.ok) {
        if (response.status === 404) {
          throw new Error('لم نعثر على هذا الدرس أو أنه غير متاح حالياً.');
        }
        throw new Error('تعذر تحميل محتوى الدرس من الخادم.');
      }

      const payload = (await response.json()) as LessonApiResponse;
      return getLessonRecord(payload);
    },
    enabled: Number.isInteger(lessonId) && lessonId > 0,
    staleTime: 60_000,
  });

  const sections = useMemo(
    () => [...(data?.sections ?? [])].sort((a, b) => a.sortOrder - b.sortOrder),
    [data?.sections]
  );
  const examples = useMemo(
    () => [...(data?.examples ?? [])].sort((a, b) => a.sortOrder - b.sortOrder),
    [data?.examples]
  );
  const exercises = useMemo(
    () => [...(data?.exercises ?? [])].sort((a, b) => a.sortOrder - b.sortOrder),
    [data?.exercises]
  );

  // Audio support for Quran, English, and Arabic lessons
  const [currentAudioIndex, setCurrentAudioIndex] = useState(0);
  const [selectedReciterId, setSelectedReciterId] = useState('alafasy');

  const { data: audioData } = useQuery({
    queryKey: ['lesson-audio', lessonId, selectedReciterId],
    queryFn: async () => {
      const res = await fetch(`/api/audio/lesson/${lessonId}?reciter=${selectedReciterId}`);
      if (!res.ok) return null;
      return res.json();
    },
    enabled: Number.isInteger(lessonId) && lessonId > 0,
    staleTime: 5 * 60 * 1000,
  });

  const audioTracks: AudioTrackItem[] = useMemo(() => {
    if (!audioData) return [];
    if (audioData.type === 'quran' && audioData.ayat) {
      return audioData.ayat.map((a: any) => ({
        id: `${a.surahNumber}-${a.ayah}`,
        title: `${audioData.surahName} - الآية (${a.ayah})`,
        subtitle: audioData.reciter?.name,
        audioUrl: a.audioUrl,
        textToSpeak: a.text,
        speechLang: 'ar-SA',
      }));
    }
    if (audioData.type === 'english' && audioData.dialogue?.turns) {
      return audioData.dialogue.turns.map((t: any, idx: number) => ({
        id: `turn-${idx}`,
        title: `${t.speaker}: ${t.text.slice(0, 40)}...`,
        subtitle: `${audioData.dialogue.title} · سطر ${idx + 1}`,
        textToSpeak: `${t.speaker} says: ${t.text}`,
        speechLang: 'en-GB',
      }));
    }
    if (audioData.type === 'arabic' && audioData.text?.verses) {
      return audioData.text.verses.map((v: any) => ({
        id: `verse-${v.number}`,
        title: `${audioData.text.title} - البيت (${v.number})`,
        subtitle: audioData.text.poet,
        textToSpeak: `${v.sadr}. ${v.ajuz}`,
        speechLang: 'ar-SA',
      }));
    }
    return [];
  }, [audioData]);

  // Stage Definition based on actual lesson content
  const STAGES = useMemo(() => {
    return [
      {
        id: 1,
        title: 'المرحلة الأولى: الأساسيات والمفاهيم الأولى',
        shortTitle: 'الأساسيات والمفاهيم',
        description: 'التعريف المنهجي والمفاهيم الجوهرية من الصفر.',
      },
      {
        id: 2,
        title: 'المرحلة الثانية: القوانين والتطبيقات والأمثلة المحلولة',
        shortTitle: 'القوانين والأمثلة',
        description: 'شرح القوانين وخطوات الحل الرياضية والعلمية.',
      },
      {
        id: 3,
        title: 'المرحلة الثالثة: الأفكار المتقدمة ونماذج الأسئلة الوزارية',
        shortTitle: 'الأفكار الوزارية المتقدمة',
        description: 'الربط المتقدم ونماذج الامتحانات الوزارية اليمنية.',
      },
      {
        id: 4,
        title: 'المرحلة الرابعة: التدريب والتقييم الختامي',
        shortTitle: 'التدريب والتقييم',
        description: 'حل تمارين الدرس وتثبيت استيعابك للمفاهيم.',
      },
    ];
  }, []);

  // لا يبدأ الشرح تلقائياً عند فتح الدرس، بل ينتظر حتى يطلب الطالب «ابدأ بالشرح»
  useEffect(() => {
    if (!data) return;

    const currentTitle = data.title || lessonTitle;
    const welcomeContent = `أهلاً بك في **«اشرح لي رفيق»**.
لقد اخترت درس: «**${currentTitle}**».

سنتناول هذا الدرس معاً عبر **٤ مراحل مرتبة ومتدرجة** من الأساسيات حتى الأفكار الوزارية المتقدمة:
1. المرحلة الأولى: الأساسيات والمفاهيم الأولى.
2. المرحلة الثانية: القوانين والتطبيقات والأمثلة المحلولة.
3. المرحلة الثالثة: الأفكار المتقدمة والتطبيق الوزاري.
4. المرحلة الرابعة: التدريب والتقييم الختامي.

لن أبدأ الشرح إلا عندما تكون مستعداً؛ اكتب لي **«ابدأ بالشرح»** أو اضغط على الزر أدناه لنبدأ معاً خطوة بخطوة.`;

    setDialogue([
      {
        id: 'lesson-welcome',
        role: 'assistant',
        content: welcomeContent,
        suggestedActions: [
          {
            label: 'ابدأ بالشرح',
            prompt: 'ابدأ بالشرح',
          },
          {
            label: 'عرض أهداف الدرس أولاً',
            prompt: 'مراجعة سريعة لأهداف الدرس',
          },
          {
            label: 'عندي سؤال قبل أن نبدأ',
            prompt: 'لدي استفسار قبل البدء',
          },
        ],
        timestamp: new Date().toLocaleTimeString('ar-YE', { hour: '2-digit', minute: '2-digit' }),
      },
    ]);
    setHasStarted(false);
    setConversationId(null);
    setActiveStage(1);
    setCompletedStages([]);
  }, [data, lessonTitle]);

  useEffect(() => {
    chatEndRef.current?.scrollIntoView({ behavior: 'smooth' });
  }, [dialogue, isSending]);

  // Send message to Rafiq interactive tutor
  const handleSendMessage = async (textToSend?: string) => {
    const text = (textToSend ?? chatInput).trim();
    if (!text) return;

    const userMsg: DialogueMessage = {
      id: Date.now().toString(),
      role: 'user',
      content: text,
      timestamp: new Date().toLocaleTimeString('ar-YE', { hour: '2-digit', minute: '2-digit' }),
    };

    setDialogue((prev) => [...prev, userMsg]);
    setChatInput('');
    setIsSending(true);

    // التحقق إن كان الطالب يطلب إعادة الشرح أو لم يفهم (مع أو بدون مسافات + صيغ النفي المؤنث والمذكر)
    const isReexplainOrConfused =
      text === 'لا' ||
      text.startsWith('لا ') ||
      text.startsWith('لا،') ||
      text.includes('ليست') ||
      text.includes('ليس واضح') ||
      text.includes('لم أفهم') ||
      text.includes('لم افهم') ||
      text.includes('ما فهمت') ||
      text.includes('مافهمت') ||
      text.includes('مافاهم') ||
      text.includes('مش فاهم') ||
      text.includes('مو فاهم') ||
      text.includes('ما استوعبت') ||
      text.includes('تلخبطت') ||
      text.includes('غير واضح') ||
      text.includes('أعد') ||
      text.includes('اعد') ||
      text.includes('إعادة') ||
      text.includes('عيد') ||
      text.includes('بسط') ||
      text.includes('أبسط') ||
      text.includes('وضح') ||
      text.includes('يعني') ||
      text.includes('هل إجابتي') ||
      text.includes('هل اجابتي');

    const wantsStart =
      text.includes('ابدأ') ||
      text.includes('ابدا') ||
      text.includes('المرحلة الأولى');

    if (!hasStarted && (wantsStart || text === 'نعم' || text === 'يلا')) {
      setHasStarted(true);
      setActiveStage(1);
    } else if (!isReexplainOrConfused && hasStarted) {
      const wantsNext =
        text.includes('فهمت') ||
        text.includes('التالية') ||
        text.includes('التالي') ||
        text.includes('كمل') ||
        text.includes('أكمل');

      if (text.includes('المرحلة الثانية') || (activeStage === 1 && wantsNext)) {
        if (!completedStages.includes(1)) setCompletedStages((prev) => [...prev, 1]);
        setActiveStage(2);
      } else if (text.includes('المرحلة الثالثة') || (activeStage === 2 && wantsNext)) {
        if (!completedStages.includes(2)) setCompletedStages((prev) => [...prev, 2]);
        setActiveStage(3);
      } else if (
        text.includes('التدريب') ||
        text.includes('المرحلة الرابعة') ||
        (activeStage === 3 && wantsNext)
      ) {
        if (!completedStages.includes(3)) setCompletedStages((prev) => [...prev, 3]);
        setActiveStage(4);
      }
    }

    try {
      const history = dialogue.slice(-6).map((m) => ({
        role: m.role,
        content: m.content,
      }));

      const res = await fetch('/api/ai/chat', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          message: text,
          lessonId,
          conversationId,
          mode: 'explain',
          conversationHistory: history,
        }),
      });

      const resData = await res.json();
      if (!res.ok) throw new Error(resData.error || 'تعذر التواصل مع رفيق حالياً');

      if (resData.conversationId) {
        setConversationId(resData.conversationId);
      }

      const botMsg: DialogueMessage = {
        id: (Date.now() + 1).toString(),
        role: 'assistant',
        content: resData.reply,
        suggestedActions: resData.suggestedActions || [],
        timestamp: new Date().toLocaleTimeString('ar-YE', { hour: '2-digit', minute: '2-digit' }),
      };

      setDialogue((prev) => [...prev, botMsg]);
    } catch (err: any) {
      const errorMsg: DialogueMessage = {
        id: (Date.now() + 1).toString(),
        role: 'assistant',
        content: `تعذر إكمال الرد: ${err.message || 'يرجى المحاولة مجدداً.'}`,
        timestamp: new Date().toLocaleTimeString('ar-YE', { hour: '2-digit', minute: '2-digit' }),
      };
      setDialogue((prev) => [...prev, errorMsg]);
    } finally {
      setIsSending(false);
    }
  };

  // Jump to a specific stage directly
  const handleStageSelect = (stageNum: number) => {
    setHasStarted(true);
    setActiveStage(stageNum);
    if (stageNum === 1) {
      handleSendMessage('ابدأ بالشرح: المرحلة الأولى');
    } else if (stageNum === 2) {
      handleSendMessage('اشرح لي المرحلة الثانية: القوانين والتطبيقات والأمثلة المحلولة');
    } else if (stageNum === 3) {
      handleSendMessage('اشرح لي المرحلة الثالثة: الأفكار المتقدمة ونماذج الأسئلة الوزارية');
    }
  };

  // Text to Speech
  const handleSpeak = (id: string, text: string) => {
    if (!('speechSynthesis' in window)) {
      alert('المتصفح لا يدعم القراءة الصوتية.');
      return;
    }

    if (speakingId === id) {
      window.speechSynthesis.cancel();
      setSpeakingId(null);
      return;
    }

    window.speechSynthesis.cancel();
    const cleanText = text.replace(/[*#`_$\\]/g, '');
    const utterance = new SpeechSynthesisUtterance(cleanText);
    utterance.lang = 'ar-SA';
    utterance.rate = 0.95;

    utterance.onend = () => setSpeakingId(null);
    utterance.onerror = () => setSpeakingId(null);

    setSpeakingId(id);
    window.speechSynthesis.speak(utterance);
  };

  // Copy text to clipboard
  const handleCopy = (id: string, text: string) => {
    navigator.clipboard.writeText(text);
    setCopiedId(id);
    setTimeout(() => setCopiedId(null), 2000);
  };

  // Evaluate interactive exercise answer
  const handleExerciseChoice = (exerciseId: number, choiceId: string, choiceText: string) => {
    setExerciseAnswers((prev) => ({ ...prev, [exerciseId]: choiceId }));
    const exercise = exercises.find((e) => e.id === exerciseId);
    if (!exercise) return;

    const correct = exercise.correctAnswer;
    const isCorrect =
      choiceId === correct ||
      choiceText === correct ||
      (typeof correct === 'object' && correct?.choiceId === choiceId);

    setExerciseFeedback((prev) => ({
      ...prev,
      [exerciseId]: {
        isCorrect,
        text: isCorrect
          ? 'إجابة صحيحة وموفقة! أحسنت تطبيق ما تعلمته في الدرس.'
          : exercise.explanation || 'إجابة غير دقيقة. راجع خطوات الشرح وحاول مرة أخرى.',
      },
    }));
  };

  return (
    <main className="student-home min-h-[100dvh] w-full bg-slate-50 text-slate-900 font-sans" dir="rtl">
      <div className="home-shell max-w-5xl mx-auto px-4 py-4 sm:py-6 space-y-5">
        {/* Top Header Bar */}
        <header className="flex items-center justify-between bg-white border border-slate-200 rounded-2xl px-4 py-3 shadow-xs">
          <button
            type="button"
            onClick={onBack}
            className="flex items-center gap-1.5 text-sm font-semibold text-slate-600 hover:text-sky-700 transition"
          >
            <ArrowRight className="h-4 w-4" />
            <span>العودة إلى الدروس</span>
          </button>

          <div className="flex items-center gap-2">
            <div
              className="w-8 h-8 rounded-xl flex items-center justify-center text-white shadow-xs"
              style={{ background: 'linear-gradient(115deg, #155da9 0%, #1d76c7 57%, #318bd3 100%)' }}
            >
              <Bot className="h-5 w-5" />
            </div>
            <div className="text-right">
              <div className="flex items-center gap-1.5">
                <span className="text-sm font-extrabold text-slate-900">اشرح لي رفيق</span>
                <div className="hidden sm:inline-flex items-center gap-1 px-1.5 py-0.5 rounded-full bg-slate-100 border border-slate-200 text-[10px] font-bold text-slate-700">
                  <YemenFlag size="sm" />
                  <span>المنهج اليمني</span>
                </div>
              </div>
              <p className="text-[11px] text-slate-500">الشرح التفاعلي المتدرج بالمراحل</p>
            </div>
          </div>
        </header>

        {/* Lesson Hero Banner */}
        <section className="bg-white border border-slate-200 rounded-3xl p-5 sm:p-6 shadow-xs">
          <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
            <div>
              <div className="flex items-center gap-2 text-xs font-bold text-sky-700 mb-1.5">
                <BookOpen className="h-4 w-4" />
                <span>درس معتمد في المنهج الوزاري</span>
                <span className="text-slate-300">•</span>
                <span>رقم الدرس: {lessonId}</span>
              </div>
              <h1 className="text-xl sm:text-2xl font-black text-slate-900 leading-tight">
                {data?.title ?? lessonTitle}
              </h1>
              <p className="text-xs text-slate-600 mt-1">
                تعلّم خطوة بخطوة: شرح مفصل لكل مرحلة، يليه سؤال قياس فهم وتوقف للمحاورة والتصحيح.
              </p>
            </div>

            {/* View Mode Toggle */}
            <div className="flex items-center bg-slate-100 p-1 rounded-2xl border border-slate-200 shrink-0 self-start sm:self-auto">
              <button
                type="button"
                onClick={() => setActiveTab('interactive')}
                className={`flex items-center gap-1.5 px-3.5 py-1.5 rounded-xl text-xs font-bold transition ${
                  activeTab === 'interactive'
                    ? 'bg-white text-sky-800 shadow-xs'
                    : 'text-slate-600 hover:text-slate-900'
                }`}
              >
                <Bot className="h-3.5 w-3.5 text-sky-600" />
                <span>الشرح التفاعلي المتدرج</span>
              </button>
              <button
                type="button"
                onClick={() => setActiveTab('textbook')}
                className={`flex items-center gap-1.5 px-3.5 py-1.5 rounded-xl text-xs font-bold transition ${
                  activeTab === 'textbook'
                    ? 'bg-white text-sky-800 shadow-xs'
                    : 'text-slate-600 hover:text-slate-900'
                }`}
              >
                <Layers className="h-3.5 w-3.5 text-slate-500" />
                <span>مراجع الكتاب المدرسي</span>
              </button>
            </div>
          </div>

          {/* Interactive Audio Player if Lesson has Audio */}
          {audioData && audioTracks.length > 0 && (
            <div className="mt-5 pt-4 border-t border-slate-100">
              <div className="flex items-center gap-2 mb-2 text-xs font-bold text-sky-900">
                <Headphones className="h-4 w-4 text-sky-600" />
                <span>المشغل الصوتي المرفق بالدرس:</span>
              </div>
              <AudioPlayerBar
                tracks={audioTracks}
                currentIndex={currentAudioIndex}
                onIndexChange={(newIdx) => setCurrentAudioIndex(newIdx)}
                reciters={audioData.allReciters}
                selectedReciterId={selectedReciterId}
                onReciterChange={(rId) => setSelectedReciterId(rId)}
                reciterName={audioData.reciter?.name}
                title={data?.title || lessonTitle}
              />
            </div>
          )}
        </section>

        {/* Loading / Error States */}
        {isLoading && (
          <div className="my-8 flex items-center justify-center gap-3 rounded-2xl border border-slate-200 bg-white p-8 text-sky-800 shadow-xs">
            <LoaderCircle className="h-5 w-5 animate-spin" />
            <span className="font-bold text-sm">جاري تحميل مراحل الدرس وتحضير المعلم التفاعلي...</span>
          </div>
        )}

        {isError && (
          <div className="my-8 rounded-2xl border border-rose-200 bg-white p-6 shadow-xs text-rose-800">
            <p className="font-bold text-sm mb-3">
              {error instanceof Error ? error.message : 'حدث خطأ أثناء تحميل الدرس.'}
            </p>
            <button
              type="button"
              onClick={() => void refetch()}
              className="inline-flex items-center gap-2 rounded-xl bg-sky-700 px-4 py-2 text-xs font-bold text-white hover:bg-sky-800"
            >
              <RefreshCw size={14} />
              <span>إعادة المحاولة</span>
            </button>
          </div>
        )}

        {/* Main Content Area */}
        {data && (
          <>
            {activeTab === 'interactive' ? (
              <div className="space-y-5">
                {/* Stages Stepper Navigation */}
                <nav
                  aria-label="مراحل الدرس"
                  className="bg-white border border-slate-200 rounded-3xl p-3 sm:p-4 shadow-xs overflow-x-auto"
                >
                  <div className="flex items-center justify-between min-w-[580px] gap-2">
                    {STAGES.map((stg) => {
                      const isCurrent = activeStage === stg.id;
                      const isDone = completedStages.includes(stg.id);

                      return (
                        <button
                          key={stg.id}
                          type="button"
                          onClick={() => handleStageSelect(stg.id)}
                          className={`flex-1 flex items-center gap-2.5 p-2.5 rounded-2xl text-right transition border cursor-pointer ${
                            isCurrent
                              ? 'bg-sky-50 border-sky-300 text-sky-950 shadow-xs'
                              : isDone
                              ? 'bg-emerald-50/70 border-emerald-200 text-emerald-950'
                              : 'bg-slate-50 border-slate-200 text-slate-600 hover:bg-slate-100'
                          }`}
                        >
                          <span
                            className={`w-7 h-7 rounded-xl flex items-center justify-center text-xs font-bold shrink-0 ${
                              isDone
                                ? 'bg-emerald-600 text-white'
                                : isCurrent
                                ? 'bg-sky-700 text-white'
                                : 'bg-slate-200 text-slate-700'
                            }`}
                          >
                            {isDone ? <Check className="h-4 w-4" /> : stg.id}
                          </span>
                          <div className="overflow-hidden">
                            <span className="text-xs font-bold block truncate">{stg.shortTitle}</span>
                            <span className="text-[10px] text-slate-500 block truncate">
                              {isDone ? 'مكتملة' : isCurrent ? 'قيد الشرح والتفاعل' : 'المرحلة التالية'}
                            </span>
                          </div>
                        </button>
                      );
                    })}
                  </div>
                </nav>

                {/* Stage 4: Mastery Check & Final Practice Component */}
                {activeStage === 4 ? (
                  <section className="bg-white border border-slate-200 rounded-3xl p-5 sm:p-6 shadow-xs space-y-5">
                    <div className="flex items-center gap-2.5 pb-4 border-b border-slate-100">
                      <div className="w-9 h-9 rounded-xl bg-emerald-100 text-emerald-800 flex items-center justify-center shrink-0">
                        <ClipboardCheck className="h-5 w-5" />
                      </div>
                      <div>
                        <h2 className="text-base font-bold text-slate-900">
                          المرحلة الرابعة: التدريب والتقييم الختامي
                        </h2>
                        <p className="text-xs text-slate-500">
                          أجب عن الأسئلة الوزارية التالية لتثبيت فهمك التام للدرس قبل الانتقال لدرس جديد.
                        </p>
                      </div>
                    </div>

                    {exercises.length > 0 ? (
                      <div className="space-y-4">
                        {exercises.map((exe, idx) => {
                          const feedback = exerciseFeedback[exe.id];
                          const selected = exerciseAnswers[exe.id];

                          return (
                            <article
                              key={exe.id}
                              className="p-4 sm:p-5 rounded-2xl border border-slate-200 bg-slate-50/60 space-y-3"
                            >
                              <div className="flex items-center justify-between text-xs text-slate-500">
                                <span className="font-bold text-sky-800">السؤال ({idx + 1})</span>
                                <span className="px-2 py-0.5 rounded-full bg-white border border-slate-200 text-[11px]">
                                  {exe.questionType === 'multiple_choice' ? 'اختيار من متعدد' : 'سؤال تطبيقي'}
                                </span>
                              </div>

                              <p className="font-semibold text-sm text-slate-900 leading-relaxed">
                                {exe.question}
                              </p>

                              {exe.choices && exe.choices.length > 0 && (
                                <div className="grid grid-cols-1 sm:grid-cols-2 gap-2 pt-1">
                                  {exe.choices.map((rawChoice: any, cIdx: number) => {
                                    const choiceId = typeof rawChoice === 'string' ? rawChoice : String(rawChoice?.id ?? cIdx);
                                    const choiceText = typeof rawChoice === 'string' ? rawChoice : String(rawChoice?.text ?? rawChoice?.label ?? rawChoice);
                                    const isChosen = selected === choiceId || selected === choiceText;
                                    return (
                                      <button
                                        key={`${exe.id}-${cIdx}`}
                                        type="button"
                                        onClick={() => handleExerciseChoice(exe.id, choiceId, choiceText)}
                                        className={`p-3 rounded-xl border text-right text-xs font-medium transition cursor-pointer flex items-center justify-between ${
                                          isChosen
                                            ? feedback?.isCorrect
                                              ? 'bg-emerald-100 border-emerald-300 text-emerald-950 font-bold'
                                              : 'bg-rose-100 border-rose-300 text-rose-950 font-bold'
                                            : 'bg-white border-slate-200 text-slate-800 hover:border-sky-300'
                                        }`}
                                      >
                                        <span>{choiceText}</span>
                                        {isChosen && (
                                          <span>
                                            {feedback?.isCorrect ? (
                                              <Check className="h-4 w-4 text-emerald-700" />
                                            ) : (
                                              <HelpCircle className="h-4 w-4 text-rose-700" />
                                            )}
                                          </span>
                                        )}
                                      </button>
                                    );
                                  })}
                                </div>
                              )}

                              {feedback && (
                                <div
                                  className={`p-3 rounded-xl text-xs leading-relaxed font-semibold ${
                                    feedback.isCorrect
                                      ? 'bg-emerald-100/70 text-emerald-950 border border-emerald-200'
                                      : 'bg-rose-50 text-rose-900 border border-rose-200'
                                  }`}
                                >
                                  {feedback.text}
                                </div>
                              )}
                            </article>
                          );
                        })}
                      </div>
                    ) : (
                      <div className="p-6 text-center text-xs text-slate-500 bg-slate-50 rounded-2xl border border-slate-200">
                        لا توجد أسئلة مؤتمتة مضافة في قاعدة البيانات لهذا الدرس، يمكنك المتابعة إلى صفحة «تدرّب» الشاملة.
                      </div>
                    )}

                    {/* Final Mastery Completed Banner */}
                    <div className="flex flex-col sm:flex-row items-center justify-between gap-3 p-4 bg-emerald-50 rounded-2xl border border-emerald-200">
                      <div className="flex items-center gap-2 text-emerald-950 font-bold text-xs">
                        <CheckCircle2 className="h-5 w-5 text-emerald-600 shrink-0" />
                        <span>أحسنت! أكملت مراحل الشرح والتدريب لهذا الدرس بنجاح.</span>
                      </div>
                      <button
                        type="button"
                        onClick={() => {
                          fetch('/api/student/progress', {
                            method: 'POST',
                            headers: {
                              'Content-Type': 'application/json',
                              Authorization: `Bearer ${localStorage.getItem('rafiq_token') || ''}`,
                            },
                            body: JSON.stringify({ lessonId, isCompleted: true }),
                          }).then(() => alert('تم تسجيل الدرس كـ «مكتمل» في ملفك الدراسي بنجاح!'));
                        }}
                        className="px-4 py-2 bg-emerald-600 hover:bg-emerald-700 text-white rounded-xl text-xs font-bold transition shadow-xs cursor-pointer w-full sm:w-auto text-center"
                      >
                        تسجيل الدرس كمكتمل ✓
                      </button>
                    </div>
                  </section>
                ) : null}

                {/* Staged Dialogue Box with Rafiq */}
                {activeStage < 4 && (
                  <section className="bg-white border border-slate-200 rounded-3xl p-4 sm:p-6 shadow-xs space-y-4">
                    {/* Active Stage Header */}
                    <div className="flex items-center justify-between pb-3 border-b border-slate-100">
                      <div className="flex items-center gap-2">
                        <span className="w-8 h-8 rounded-xl bg-sky-100 text-sky-800 font-extrabold flex items-center justify-center text-xs">
                          {hasStarted ? activeStage : '•'}
                        </span>
                        <div>
                          <h2 className="text-sm sm:text-base font-bold text-slate-900">
                            {hasStarted ? STAGES[activeStage - 1].title : 'الاستعداد لبدء الشرح التفاعلي'}
                          </h2>
                          <p className="text-[11px] text-slate-500">
                            {hasStarted
                              ? STAGES[activeStage - 1].description
                              : 'اكتب «ابدأ بالشرح» أو اضغط على زر «ابدأ بالشرح» لننطلق.'}
                          </p>
                        </div>
                      </div>
                      <span className="text-xs font-bold text-sky-700 bg-sky-50 px-2.5 py-1 rounded-full border border-sky-200">
                        {hasStarted ? `مرحلة ${activeStage} من 4` : 'بانتظار أمر البدء'}
                      </span>
                    </div>

                    {/* Messages Flow */}
                    <div className="space-y-4 max-h-[550px] overflow-y-auto pr-1">
                      {dialogue.map((msg) => (
                        <div
                          key={msg.id}
                          className={`flex items-start gap-3 ${
                            msg.role === 'user' ? 'flex-row-reverse' : 'flex-row'
                          }`}
                        >
                          <div
                            className={`w-7 h-7 rounded-full flex items-center justify-center shrink-0 text-white text-xs ${
                              msg.role === 'user' ? 'bg-amber-600' : 'bg-sky-700'
                            }`}
                          >
                            {msg.role === 'user' ? <User className="h-3.5 w-3.5" /> : <Bot className="h-3.5 w-3.5" />}
                          </div>

                          <div
                            className={`max-w-[92%] sm:max-w-[85%] rounded-2xl px-4 py-3.5 text-[13.5px] leading-relaxed shadow-xs ${
                              msg.role === 'user'
                                ? 'bg-sky-700 text-white rounded-tr-none'
                                : 'bg-slate-50 text-slate-800 border border-slate-200 rounded-tl-none'
                            }`}
                          >
                            <ChatMessageContent content={msg.content} isUser={msg.role === 'user'} />

                            {/* Suggested Stage Actions */}
                            {msg.role === 'assistant' && msg.suggestedActions && msg.suggestedActions.length > 0 && (
                              <div className="mt-3 pt-2.5 border-t border-slate-200">
                                <p className="text-[11px] font-bold text-slate-600 mb-2">
                                  اختر الخطوة التالية للمتابعة:
                                </p>
                                <div className="flex flex-wrap gap-1.5">
                                  {msg.suggestedActions.map((act, aIdx) => (
                                    <button
                                      key={aIdx}
                                      type="button"
                                      onClick={() => handleSendMessage(act.prompt)}
                                      className="text-xs bg-white hover:bg-sky-50 text-slate-800 hover:text-sky-900 border border-slate-200 hover:border-sky-300 px-3 py-1.5 rounded-xl font-medium transition cursor-pointer flex items-center gap-1 shadow-2xs"
                                    >
                                      <span>{act.label}</span>
                                      <ChevronRight className="h-3 w-3 text-slate-400 rotate-180" />
                                    </button>
                                  ))}
                                </div>
                              </div>
                            )}

                            {/* Footer Controls */}
                            <div className="flex items-center justify-between mt-2 pt-1 border-t border-black/5 text-[0.7rem]">
                              <span className={msg.role === 'user' ? 'text-sky-100' : 'text-slate-400'}>
                                {msg.timestamp}
                              </span>

                              {msg.role === 'assistant' && (
                                <div className="flex items-center gap-1">
                                  <button
                                    type="button"
                                    onClick={() => handleSpeak(msg.id, msg.content)}
                                    className="p-1 rounded text-slate-400 hover:text-sky-700 transition"
                                    title={speakingId === msg.id ? 'إيقاف الصوت' : 'قراءة الشرح صوتياً'}
                                  >
                                    <Volume2
                                      className={`h-3.5 w-3.5 ${speakingId === msg.id ? 'text-sky-700 animate-pulse' : ''}`}
                                    />
                                  </button>
                                  <button
                                    type="button"
                                    onClick={() => handleCopy(msg.id, msg.content)}
                                    className="p-1 rounded text-slate-400 hover:text-sky-700 transition"
                                    title="نسخ الشرح"
                                  >
                                    {copiedId === msg.id ? (
                                      <Check className="h-3.5 w-3.5 text-emerald-600" />
                                    ) : (
                                      <Copy className="h-3.5 w-3.5" />
                                    )}
                                  </button>
                                </div>
                              )}
                            </div>
                          </div>
                        </div>
                      ))}

                      {isSending && (
                        <div className="flex items-start gap-2.5">
                          <div className="w-7 h-7 rounded-full bg-sky-700 flex items-center justify-center text-white shrink-0">
                            <Bot className="h-3.5 w-3.5" />
                          </div>
                          <div className="bg-slate-50 border border-slate-200 rounded-2xl rounded-tl-none px-4 py-2.5 text-slate-600 text-xs flex items-center gap-2 shadow-xs">
                            <LoaderCircle className="h-4 w-4 animate-spin text-sky-700" />
                            <span>رفيق يراجع فهمك ويعد التوجيه للمرحلة...</span>
                          </div>
                        </div>
                      )}

                      <div ref={chatEndRef} />
                    </div>

                    {/* Chat Input for Student Questions & Interaction */}
                    <div className="pt-2 border-t border-slate-100 flex items-end gap-2">
                      <Textarea
                        value={chatInput}
                        onChange={(e) => setChatInput(e.target.value)}
                        onKeyDown={(e) => {
                          if (e.key === 'Enter' && !e.shiftKey) {
                            e.preventDefault();
                            handleSendMessage();
                          }
                        }}
                        placeholder={
                          hasStarted
                            ? 'أجب عن سؤال التحقق، أو اكتب استفسارك، أو اطلب تبسيط الشرح...'
                            : 'اكتب «ابدأ بالشرح» لنبدأ المرحلة الأولى...'
                        }
                        className="min-h-[44px] max-h-28 text-xs text-right resize-none py-2.5 px-3 rounded-xl border-slate-300 focus:border-sky-600"
                        rows={1}
                      />
                      <Button
                        onClick={() => handleSendMessage()}
                        disabled={isSending || !chatInput.trim()}
                        className="h-10 w-10 p-0 rounded-xl bg-sky-700 hover:bg-sky-800 text-white shrink-0 shadow-sm cursor-pointer"
                      >
                        <Send className="h-4 w-4 rotate-180" />
                      </Button>
                    </div>
                  </section>
                )}
              </div>
            ) : (
              /* Textbook Content View */
              <div className="space-y-6" data-testid="lesson-content">
                {data.learningObjectives && (
                  <section className="rounded-3xl border border-slate-200 bg-white p-5 md:p-6 shadow-xs">
                    <h2 className="mb-3 flex items-center gap-2 text-base font-bold text-sky-900">
                      <CheckCircle2 size={18} className="text-sky-700" />
                      أهداف التعلّم
                    </h2>
                    <ContentText value={data.learningObjectives} />
                  </section>
                )}

                {data.content && (
                  <section className="rounded-3xl border border-slate-200 bg-white p-5 md:p-6 shadow-xs">
                    <h2 className="mb-3 text-base font-bold text-slate-900">مقدمة الدرس</h2>
                    <ContentText value={data.content} />
                  </section>
                )}

                {sections.map((section) => (
                  <section
                    key={section.id}
                    className="rounded-3xl border border-slate-200 bg-white p-5 md:p-6 shadow-xs"
                  >
                    <h2 className="mb-3 text-base font-bold text-slate-900">{section.title}</h2>
                    <ContentText value={section.content} />
                  </section>
                ))}

                {examples.length > 0 && (
                  <section className="space-y-4">
                    <h2 className="flex items-center gap-2 text-lg font-bold text-slate-900">
                      <Lightbulb className="text-amber-500 h-5 w-5" />
                      أمثلة محلولة من الكتاب الوزاري
                    </h2>
                    {examples.map((example, index) => (
                      <article key={example.id} className="rounded-3xl border border-amber-200/80 bg-white p-5 md:p-6 shadow-xs">
                        <h3 className="mb-3 font-bold text-sm text-slate-900">
                          {example.title || `المثال (${index + 1})`}
                        </h3>
                        <div className="space-y-3 text-xs leading-relaxed">
                          <div>
                            <p className="mb-1 font-bold text-slate-500">نص المسألة / المطلوب:</p>
                            <ContentText value={example.problem} />
                          </div>
                          <div>
                            <p className="mb-1 font-bold text-slate-500">خطوات الحل:</p>
                            <ContentText value={example.solution} />
                          </div>
                          {example.explanation && (
                            <div className="rounded-xl bg-amber-50/70 border border-amber-200 p-3.5">
                              <p className="mb-1 font-bold text-amber-900">توضيح إضافي:</p>
                              <ContentText value={example.explanation} />
                            </div>
                          )}
                        </div>
                      </article>
                    ))}
                  </section>
                )}
              </div>
            )}

            {/* Bottom Action Strip */}
            <div className="flex flex-col sm:flex-row items-center justify-between gap-3 p-4 bg-white border border-slate-200 rounded-2xl shadow-xs mt-6">
              <div className="flex items-center gap-2 text-slate-700 text-xs font-semibold">
                <Lightbulb className="h-4 w-4 text-amber-500 shrink-0" />
                <span>هل أنهيت مذاكرة واستيعاب هذا الدرس وتريد قياس قدرتك بالتمارين؟</span>
              </div>
              <div className="flex items-center gap-2 w-full sm:w-auto">
                <button
                  type="button"
                  onClick={() => {
                    fetch('/api/student/progress', {
                      method: 'POST',
                      headers: {
                        'Content-Type': 'application/json',
                        Authorization: `Bearer ${localStorage.getItem('rafiq_token') || ''}`,
                      },
                      body: JSON.stringify({ lessonId, isCompleted: true }),
                    }).then(() => alert('تم تسجيل الدرس كـ «مكتمل» في ملفك الدراسي بنجاح! أحسنت!'));
                  }}
                  className="flex-1 sm:flex-none px-4 py-2 bg-emerald-600 hover:bg-emerald-700 text-white rounded-xl text-xs font-bold transition shadow-xs cursor-pointer text-center"
                >
                  تم إكمال الدرس ✓
                </button>
                <a
                  href="/practice"
                  className="flex-1 sm:flex-none px-4 py-2 bg-sky-700 hover:bg-sky-800 text-white rounded-xl text-xs font-bold transition shadow-xs text-center"
                >
                  ابدأ التدريب الآن ↗
                </a>
              </div>
            </div>
          </>
        )}

        <footer className="home-footer text-center text-xs text-slate-400 py-3" data-testid="text-footer">
          <p>رفيق AI · اشرح لي رفيق · تعلّم بلغتك وعلى مهلِك</p>
        </footer>
      </div>
    </main>
  );
}
