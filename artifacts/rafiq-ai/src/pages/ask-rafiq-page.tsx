import { useState, useRef, useEffect } from 'react';
import {
  Send,
  Camera,
  Image as ImageIcon,
  Bot,
  User,
  ArrowRight,
  BookOpen,
  LoaderCircle,
  X,
  Key,
  Volume2,
  Copy,
  Check,
  Sparkles,
  ExternalLink,
} from 'lucide-react';
import { Button } from '@/components/ui/button';
import { Textarea } from '@/components/ui/textarea';
import { Input } from '@/components/ui/input';
import { useAuth } from '@/lib/auth-context';
import YemenFlag from '@/components/yemen-flag';
import ChatMessageContent from '@/components/chat-message-content';

interface ChatMessage {
  id: string;
  role: 'user' | 'assistant';
  content: string;
  imageUrl?: string;
  sources?: Array<{ title: string; section?: string }>;
  suggestedActions?: Array<{ label: string; prompt: string }>;
  timestamp: string;
}

const GRADES = [
  { id: '9' as const, label: 'الصف التاسع الأساسي', shortLabel: 'التاسع' },
  { id: '12' as const, label: 'الصف الثالث الثانوي', shortLabel: 'ثالث ثانوي' },
];

const GRADE_SUBJECTS: Record<'9' | '12', Array<{ id: string; label: string }>> = {
  '9': [
    { id: 'all', label: 'كل المواد' },
    { id: 'mathematics', label: 'الرياضيات' },
    { id: 'science', label: 'العلوم' },
    { id: 'arabic', label: 'اللغة العربية' },
    { id: 'english', label: 'English' },
    { id: 'quran', label: 'القرآن الكريم' },
    { id: 'islamic', label: 'التربية الإسلامية' },
    { id: 'history', label: 'التاريخ' },
    { id: 'geography', label: 'الجغرافيا' },
    { id: 'national_edu', label: 'التربية الوطنية' },
  ],
  '12': [
    { id: 'all', label: 'كل المواد' },
    { id: 'mathematics', label: 'الرياضيات' },
    { id: 'physics', label: 'الفيزياء' },
    { id: 'chemistry', label: 'الكيمياء' },
    { id: 'biology', label: 'الأحياء' },
    { id: 'english', label: 'English' },
    { id: 'nahw', label: 'النحو والصرف' },
    { id: 'nosos', label: 'النصوص والأدب' },
    { id: 'quran', label: 'القرآن الكريم' },
    { id: 'islamic', label: 'التربية الإسلامية' },
  ],
};

export default function AskRafiqPage({ onBack }: { onBack: () => void }) {
  const { user } = useAuth();
  const initialGrade: '9' | '12' = user?.gradeId === 12 ? '12' : '9';
  const [conversationId, setConversationId] = useState<number | null>(null);
  const [selectedGrade, setSelectedGrade] = useState<'9' | '12'>(initialGrade);
  const [selectedSubject, setSelectedSubject] = useState<string>('all');
  const [messages, setMessages] = useState<ChatMessage[]>([
    {
      id: 'welcome',
      role: 'assistant',
      content: `أهلاً بك يا ${user?.fullName || 'بطل'} في **«اسأل رفيق»**!

لتسهيل الفهم والوصول للإجابة الدقيقة من المنهج اليمني:
١. اختر **الصف الدراسي** من الأعلى.
٢. اختر **المادة** المطلوبة.
٣. اكتب سؤالك أو مسألتك مباشرة وسأجيبك بوضوح واختصار!

(ولشرح الدروس الكاملة بالمراحل انتقل إلى صفحة **«اشرح لي رفيق»**).`,
      sources: [{ title: 'مناهج وزارة التربية والتعليم - الجمهورية اليمنية' }],
      suggestedActions:
        initialGrade === '12'
          ? [
              { label: 'سؤال وزاري في الفيزياء', prompt: 'اختبرني بسؤال وزاري في الفيزياء للصف الثالث الثانوي' },
              { label: 'سؤال وزاري في الكيمياء', prompt: 'اختبرني بسؤال وزاري في الكيمياء للصف الثالث الثانوي' },
              { label: 'سؤال وزاري في الأحياء', prompt: 'اختبرني بسؤال وزاري في الأحياء للصف الثالث الثانوي' },
              { label: 'English Challenge', prompt: 'Give me a quick tricky English grammar question' },
            ]
          : [
              { label: 'سؤال وزاري في العلوم', prompt: 'اختبرني بسؤال وزاري ذكي في العلوم للصف التاسع' },
              { label: 'مسألة رياضية للتحدي', prompt: 'أعطني مسألة رياضية ذكية للتحدي' },
              { label: 'لغز إعرابي في النحو', prompt: 'أعطني لغزاً إعرابياً ذكياً في النحو العربي' },
              { label: 'English Challenge', prompt: 'Give me a quick tricky English grammar question' },
            ],
      timestamp: new Date().toLocaleTimeString('ar-YE', { hour: '2-digit', minute: '2-digit' }),
    },
  ]);
  const [input, setInput] = useState('');
  const currentSubjects = GRADE_SUBJECTS[selectedGrade];
  const activeGradeObj = GRADES.find((g) => g.id === selectedGrade) || GRADES[0];
  const activeSubjectObj = currentSubjects.find((s) => s.id === selectedSubject) || currentSubjects[0];

  const handleSelectGrade = (grade: '9' | '12') => {
    setSelectedGrade(grade);
    const nextList = GRADE_SUBJECTS[grade];
    if (!nextList.some((s) => s.id === selectedSubject)) {
      setSelectedSubject('all');
    }
  };
  const [selectedImage, setSelectedImage] = useState<{
    base64: string;
    mimeType: string;
    preview: string;
  } | null>(null);
  const [isLoading, setIsLoading] = useState(false);
  const [copiedId, setCopiedId] = useState<string | null>(null);
  const [speakingId, setSpeakingId] = useState<string | null>(null);

  // Gemini API Key Config Modal State
  const [showConfigModal, setShowConfigModal] = useState(false);
  const [apiKeyInput, setApiKeyInput] = useState('');
  const [apiConfig, setApiConfig] = useState<{
    hasApiKey: boolean;
    isConfigured: boolean;
    model: string;
    keyPreview: string | null;
  }>({
    hasApiKey: false,
    isConfigured: false,
    model: 'gemini-1.5-flash',
    keyPreview: null,
  });
  const [configSaving, setConfigSaving] = useState(false);
  const [configStatusMessage, setConfigStatusMessage] = useState<{
    type: 'success' | 'error';
    text: string;
  } | null>(null);

  const fileInputRef = useRef<HTMLInputElement>(null);
  const cameraInputRef = useRef<HTMLInputElement>(null);
  const messagesEndRef = useRef<HTMLDivElement>(null);

  // Load API config
  const fetchApiConfig = async () => {
    try {
      const res = await fetch('/api/ai/config');
      if (res.ok) {
        const data = await res.json();
        setApiConfig(data);
      }
    } catch {
      // ignore
    }
  };

  useEffect(() => {
    fetchApiConfig();
  }, []);

  useEffect(() => {
    messagesEndRef.current?.scrollIntoView({ behavior: 'smooth' });
  }, [messages, isLoading]);

  // Handle Save API Key
  const handleSaveApiKey = async () => {
    setConfigSaving(true);
    setConfigStatusMessage(null);
    try {
      const res = await fetch('/api/ai/config', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ apiKey: apiKeyInput }),
      });
      const data = await res.json();
      if (res.ok) {
        setConfigStatusMessage({ type: 'success', text: data.message });
        setApiKeyInput('');
        fetchApiConfig();
        setTimeout(() => {
          setShowConfigModal(false);
          setConfigStatusMessage(null);
        }, 1500);
      } else {
        setConfigStatusMessage({
          type: 'error',
          text: data.error || 'تعذر التحقق من المفتاح، يرجى التأكد منه.',
        });
      }
    } catch {
      setConfigStatusMessage({
        type: 'error',
        text: 'حدث خطأ في الاتصال أثناء التحقق من المفتاح.',
      });
    } finally {
      setConfigSaving(false);
    }
  };

  // Image Selection
  const handleImageSelect = (e: React.ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0];
    if (!file) return;

    if (!file.type.startsWith('image/')) {
      alert('يرجى اختيار ملف صورة صالح (JPEG أو PNG أو WebP).');
      return;
    }

    const reader = new FileReader();
    reader.onload = () => {
      const result = reader.result as string;
      const base64 = result.split(',')[1];
      setSelectedImage({
        base64,
        mimeType: file.type,
        preview: result,
      });
    };
    reader.readAsDataURL(file);
    e.target.value = '';
  };

  // Send Message with session memory and pedagogical scaffolding
  const handleSend = async (customText?: string) => {
    const textToSend = customText !== undefined ? customText : input;
    if (!textToSend.trim() && !selectedImage) return;

    const userMsgId = Date.now().toString();
    const newUserMsg: ChatMessage = {
      id: userMsgId,
      role: 'user',
      content: textToSend.trim(),
      imageUrl: selectedImage?.preview,
      timestamp: new Date().toLocaleTimeString('ar-YE', { hour: '2-digit', minute: '2-digit' }),
    };

    const currentHistory = [...messages, newUserMsg].slice(-10).map((m) => ({
      role: m.role,
      content: m.content,
    }));

    setMessages((prev) => [...prev, newUserMsg]);
    setInput('');
    const imagePayload = selectedImage;
    setSelectedImage(null);
    setIsLoading(true);

    try {
      const res = await fetch('/api/ai/chat', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          message: textToSend.trim(),
          imageBase64: imagePayload?.base64,
          imageMimeType: imagePayload?.mimeType,
          conversationId,
          conversationHistory: currentHistory,
          gradeId: Number(selectedGrade),
          gradeName: activeGradeObj.label,
          subjectCode: selectedSubject !== 'all' ? selectedSubject : undefined,
          subjectName: selectedSubject !== 'all' ? activeSubjectObj.label : undefined,
          mode: 'ask',
        }),
      });

      const data = await res.json();

      if (!res.ok) {
        throw new Error(data.error || 'تعذر معالجة السؤال حالياً');
      }

      if (data.conversationId) {
        setConversationId(data.conversationId);
      }

      const botMsg: ChatMessage = {
        id: (Date.now() + 1).toString(),
        role: 'assistant',
        content: data.reply,
        sources: data.sources,
        suggestedActions: data.suggestedActions || [],
        timestamp: new Date().toLocaleTimeString('ar-YE', { hour: '2-digit', minute: '2-digit' }),
      };

      setMessages((prev) => [...prev, botMsg]);
    } catch (err: any) {
      const errorMsg: ChatMessage = {
        id: (Date.now() + 1).toString(),
        role: 'assistant',
        content: `حدث تعذر في الاتصال: ${
          err.message || 'يرجى التحقق من الشبكة والمحاولة مجدداً.'
        }`,
        timestamp: new Date().toLocaleTimeString('ar-YE', { hour: '2-digit', minute: '2-digit' }),
      };
      setMessages((prev) => [...prev, errorMsg]);
    } finally {
      setIsLoading(false);
    }
  };

  // Copy text to clipboard
  const handleCopy = (id: string, text: string) => {
    navigator.clipboard.writeText(text);
    setCopiedId(id);
    setTimeout(() => setCopiedId(null), 2000);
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

  return (
    <main
      className="flex flex-col h-[100dvh] bg-slate-50 text-slate-900 font-sans"
      dir="rtl"
      data-testid="page-ask-rafiq"
    >
      {/* Top Bar */}
      <header className="flex items-center justify-between px-4 sm:px-6 py-3 bg-white border-b border-slate-200 shadow-xs shrink-0 z-10">
        <button
          onClick={onBack}
          className="flex items-center gap-1.5 text-sm font-semibold text-slate-600 hover:text-sky-700 transition"
        >
          <ArrowRight className="h-4 w-4" />
          <span>العودة للرئيسية</span>
        </button>

        <div className="flex items-center gap-2.5">
          <div
            className="w-8 h-8 rounded-xl flex items-center justify-center text-white shadow-xs"
            style={{ background: 'linear-gradient(115deg, #155da9 0%, #1d76c7 57%, #318bd3 100%)' }}
          >
            <Bot className="h-5 w-5" />
          </div>
          <div>
            <div className="flex items-center gap-1.5">
              <h1 className="text-base font-extrabold text-slate-900 leading-tight">اسأل رفيق</h1>
              <div className="hidden sm:inline-flex items-center gap-1 px-1.5 py-0.5 rounded-full bg-slate-100 border border-slate-200 text-[10px] font-bold text-slate-700">
                <YemenFlag size="sm" />
                <span>المنهج اليمني</span>
              </div>
            </div>
            <p className="text-[0.7rem] text-slate-500">رفيقك الذكي والمرح للإجابة عن كل أسئلتك وحل المسائل</p>
          </div>
        </div>

        {/* Gemini API Key Status / Setting Pill */}
        <button
          type="button"
          onClick={() => setShowConfigModal(true)}
          className={`flex items-center gap-1.5 px-3 py-1.5 rounded-xl text-xs font-bold border transition ${
            apiConfig.hasApiKey
              ? 'bg-emerald-50 text-emerald-800 border-emerald-200 hover:bg-emerald-100'
              : 'bg-sky-50 text-sky-800 border-sky-200 hover:bg-sky-100'
          }`}
          title="إعدادات محرك الذكاء الاصطناعي"
        >
          <Sparkles className="h-3.5 w-3.5 text-sky-600" />
          <span>{apiConfig.hasApiKey ? 'Gemini متصل' : 'المحرك المدمج'}</span>
        </button>
      </header>

      {/* 2-Step Guided Selector: 1. Grade -> 2. Subject + Quick Link to 'اشرح لي رفيق' */}
      <div className="bg-white/95 border-b border-slate-200 px-4 py-2 shrink-0 space-y-2">
        {/* Step 1: Grade Selection */}
        <div className="flex items-center justify-between gap-2 flex-wrap">
          <div className="flex items-center gap-1.5">
            <span className="text-[11px] font-extrabold text-sky-800 bg-sky-50 border border-sky-200 px-2 py-0.5 rounded-md shrink-0">
              ١. اختر الصف:
            </span>
            {GRADES.map((g) => (
              <button
                key={g.id}
                type="button"
                onClick={() => handleSelectGrade(g.id)}
                className={`text-xs px-3 py-1 rounded-full font-bold whitespace-nowrap transition cursor-pointer ${
                  selectedGrade === g.id
                    ? 'bg-sky-700 text-white shadow-xs'
                    : 'bg-slate-100 text-slate-600 hover:bg-slate-200'
                }`}
              >
                {g.label}
              </button>
            ))}
          </div>

          <a
            href="/lessons"
            className="hidden md:inline-flex items-center gap-1 text-[11px] font-bold text-sky-800 bg-sky-50 hover:bg-sky-100 border border-sky-200 px-2.5 py-1 rounded-full whitespace-nowrap transition shrink-0"
            title="لشرح الدروس الكاملة بالمراحل المتدرجة"
          >
            <BookOpen className="h-3 w-3 text-sky-700" />
            <span>لشرح الدروس: اشرح لي رفيق</span>
          </a>
        </div>

        {/* Step 2: Subject Selection (dynamic for selected grade) */}
        <div className="flex items-center gap-1.5 overflow-x-auto pb-0.5">
          <span className="text-[11px] font-extrabold text-slate-600 bg-slate-100 border border-slate-200 px-2 py-0.5 rounded-md shrink-0">
            ٢. اختر المادة:
          </span>
          {currentSubjects.map((s) => (
            <button
              key={s.id}
              type="button"
              onClick={() => setSelectedSubject(s.id)}
              className={`text-xs px-3 py-1 rounded-full font-bold whitespace-nowrap transition cursor-pointer ${
                selectedSubject === s.id
                  ? 'bg-sky-700 text-white shadow-xs'
                  : 'bg-slate-100 text-slate-600 hover:bg-slate-200'
              }`}
            >
              {s.label}
            </button>
          ))}
        </div>
      </div>

      {/* Messages Feed */}
      <div className="flex-1 overflow-y-auto p-4 space-y-4 max-w-3xl mx-auto w-full">
        {messages.map((msg) => (
          <div
            key={msg.id}
            className={`flex items-start gap-3 ${
              msg.role === 'user' ? 'flex-row-reverse' : 'flex-row'
            }`}
          >
            {/* Avatar */}
            <div
              className={`w-8 h-8 rounded-full flex items-center justify-center shrink-0 text-white shadow-xs ${
                msg.role === 'user' ? 'bg-amber-600' : 'bg-sky-700'
              }`}
            >
              {msg.role === 'user' ? <User className="h-4 w-4" /> : <Bot className="h-4 w-4" />}
            </div>

            {/* Bubble */}
            <div
              className={`max-w-[90%] sm:max-w-[82%] rounded-2xl px-4 py-3.5 text-sm leading-relaxed shadow-xs ${
                msg.role === 'user'
                  ? 'bg-sky-700 text-white rounded-tr-none'
                  : 'bg-white text-slate-800 border border-slate-200 rounded-tl-none'
              }`}
            >
              {/* Optional Attached Image */}
              {msg.imageUrl && (
                <div className="mb-2.5 overflow-hidden rounded-xl border border-white/20 bg-black/5 p-1">
                  <img
                    src={msg.imageUrl}
                    alt="مسألة مصورة من الكتاب المدرسي"
                    className="max-h-64 w-auto object-contain rounded-lg mx-auto"
                  />
                  <span className="text-[10px] text-slate-500 block mt-1 text-center font-bold">
                    مسألة مصورة من الكتاب المدرسي
                  </span>
                </div>
              )}

              {/* Message Content - Clean formatted typography */}
              <ChatMessageContent content={msg.content} isUser={msg.role === 'user'} />

              {/* Sources Citation */}
              {msg.sources && msg.sources.length > 0 && (
                <div className="mt-3 pt-2.5 border-t border-slate-100 text-[0.75rem] text-slate-600 flex flex-wrap items-center gap-1.5">
                  <BookOpen className="h-3.5 w-3.5 shrink-0 text-sky-700" />
                  <span className="font-bold text-slate-700">المرجع المنهجي:</span>
                  {msg.sources.map((s, idx) => (
                    <span
                      key={idx}
                      className="bg-slate-100 text-slate-800 px-2 py-0.5 rounded-md border border-slate-200 font-medium text-[11px]"
                    >
                      {s.title} {s.section ? `• ${s.section}` : ''}
                    </span>
                  ))}
                </div>
              )}

              {/* Interactive Follow-up Action Buttons */}
              {msg.role === 'assistant' && msg.suggestedActions && msg.suggestedActions.length > 0 && (
                <div className="mt-3 pt-2.5 border-t border-slate-100">
                  <p className="text-[11px] font-bold text-slate-600 mb-2">
                    المتابعة والتفاعل:
                  </p>
                  <div className="flex flex-wrap gap-1.5">
                    {msg.suggestedActions.map((act, aIdx) => (
                      <button
                        key={aIdx}
                        type="button"
                        onClick={() => handleSend(act.prompt)}
                        className="text-xs bg-slate-50 hover:bg-sky-50 text-slate-800 hover:text-sky-900 border border-slate-200 hover:border-sky-300 px-3 py-1.5 rounded-xl font-medium transition text-right cursor-pointer flex items-center gap-1"
                      >
                        <span>{act.label}</span>
                        <ArrowRight className="h-3 w-3 text-slate-400 rotate-180" />
                      </button>
                    ))}
                  </div>
                </div>
              )}

              {/* Footer Actions (Copy & Read Aloud) */}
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
                      title={speakingId === msg.id ? 'إيقاف الصوت' : 'قراءة صوتية'}
                    >
                      <Volume2
                        className={`h-3.5 w-3.5 ${speakingId === msg.id ? 'text-sky-700 animate-pulse' : ''}`}
                      />
                    </button>
                    <button
                      type="button"
                      onClick={() => handleCopy(msg.id, msg.content)}
                      className="p-1 rounded text-slate-400 hover:text-sky-700 transition"
                      title="نسخ النص"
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

        {isLoading && (
          <div className="flex items-start gap-3">
            <div className="w-8 h-8 rounded-full bg-sky-700 flex items-center justify-center text-white shrink-0">
              <Bot className="h-4 w-4" />
            </div>
            <div className="bg-white border border-slate-200 rounded-2xl rounded-tl-none px-4 py-3 text-slate-600 text-sm flex items-center gap-2.5 shadow-xs">
              <LoaderCircle className="h-4 w-4 animate-spin text-sky-700" />
              <span>رفيق يفكر معك ويجهز الإجابة...</span>
            </div>
          </div>
        )}

        <div ref={messagesEndRef} />
      </div>

      {/* Quick Interactive Prompts - Dynamic for chosen Grade + Subject */}
      <div className="px-4 py-2 max-w-3xl mx-auto w-full shrink-0">
        <div className="flex items-center justify-between mb-1.5">
          <p className="text-[11px] font-bold text-slate-600">
            أسئلة وتحديات سريعة ({activeGradeObj.shortLabel}
            {selectedSubject !== 'all' ? ` • ${activeSubjectObj.label}` : ''}):
          </p>
          <span className="text-[10px] text-slate-400">انقر للبدء فوراً</span>
        </div>
        <div className="flex gap-2 overflow-x-auto pb-1.5">
          {selectedSubject !== 'all' && (
            <button
              type="button"
              onClick={() =>
                handleSend(`اختبرني بسؤال وزاري في ${activeSubjectObj.label} لـ${activeGradeObj.label}`)
              }
              className="text-xs bg-sky-50 hover:bg-sky-100 text-sky-800 font-bold border border-sky-200 px-3 py-1.5 rounded-xl transition shadow-2xs whitespace-nowrap cursor-pointer"
            >
              اختبرني في {activeSubjectObj.label}
            </button>
          )}
          {selectedGrade === '12' ? (
            <>
              <button
                type="button"
                onClick={() => handleSend('اختبرني بسؤال وزاري في الفيزياء للصف الثالث الثانوي')}
                className="text-xs bg-white hover:bg-slate-50 text-slate-700 font-semibold border border-slate-200 px-3 py-1.5 rounded-xl transition shadow-2xs whitespace-nowrap cursor-pointer"
              >
                سؤال فيزياء ثالث ثانوي
              </button>
              <button
                type="button"
                onClick={() => handleSend('اختبرني بسؤال وزاري في الكيمياء للصف الثالث الثانوي')}
                className="text-xs bg-white hover:bg-slate-50 text-slate-700 font-semibold border border-slate-200 px-3 py-1.5 rounded-xl transition shadow-2xs whitespace-nowrap cursor-pointer"
              >
                سؤال كيمياء ثالث ثانوي
              </button>
              <button
                type="button"
                onClick={() => handleSend('اختبرني بسؤال وزاري في الأحياء للصف الثالث الثانوي')}
                className="text-xs bg-white hover:bg-slate-50 text-slate-700 font-semibold border border-slate-200 px-3 py-1.5 rounded-xl transition shadow-2xs whitespace-nowrap cursor-pointer"
              >
                سؤال أحياء ثالث ثانوي
              </button>
              <button
                type="button"
                onClick={() => handleSend('اختبرني بسؤال وزاري في النحو للصف الثالث الثانوي')}
                className="text-xs bg-white hover:bg-slate-50 text-slate-700 font-semibold border border-slate-200 px-3 py-1.5 rounded-xl transition shadow-2xs whitespace-nowrap cursor-pointer"
              >
                سؤال نحو ثالث ثانوي
              </button>
              <button
                type="button"
                onClick={() => handleSend('Give me a tricky quiz question in English grammar')}
                className="text-xs bg-white hover:bg-slate-50 text-slate-700 font-semibold border border-slate-200 px-3 py-1.5 rounded-xl transition shadow-2xs whitespace-nowrap cursor-pointer"
              >
                English Challenge
              </button>
            </>
          ) : (
            <>
              <button
                type="button"
                onClick={() => handleSend('اختبرني بسؤال وزاري ذكي في العلوم للصف التاسع')}
                className="text-xs bg-white hover:bg-slate-50 text-slate-700 font-semibold border border-slate-200 px-3 py-1.5 rounded-xl transition shadow-2xs whitespace-nowrap cursor-pointer"
              >
                سؤال وزاري في العلوم
              </button>
              <button
                type="button"
                onClick={() => handleSend('أعطني مسألة ذكية وتحدي في قانون أوم والمقاومة لنحلها سوا')}
                className="text-xs bg-white hover:bg-slate-50 text-slate-700 font-semibold border border-slate-200 px-3 py-1.5 rounded-xl transition shadow-2xs whitespace-nowrap cursor-pointer"
              >
                تحدي قانون أوم
              </button>
              <button
                type="button"
                onClick={() => handleSend('أعطني لغزاً رياضياً ذكياً في كتابة المجموعات بالصفة المميزة')}
                className="text-xs bg-white hover:bg-slate-50 text-slate-700 font-semibold border border-slate-200 px-3 py-1.5 rounded-xl transition shadow-2xs whitespace-nowrap cursor-pointer"
              >
                لغز في المجموعات
              </button>
              <button
                type="button"
                onClick={() => handleSend('أعطني لغزاً إعرابياً ذكياً في درس البدل والنحو')}
                className="text-xs bg-white hover:bg-slate-50 text-slate-700 font-semibold border border-slate-200 px-3 py-1.5 rounded-xl transition shadow-2xs whitespace-nowrap cursor-pointer"
              >
                سؤال إعرابي في النحو
              </button>
              <button
                type="button"
                onClick={() => handleSend('Give me a tricky quiz question in English grammar')}
                className="text-xs bg-white hover:bg-slate-50 text-slate-700 font-semibold border border-slate-200 px-3 py-1.5 rounded-xl transition shadow-2xs whitespace-nowrap cursor-pointer"
              >
                English Challenge
              </button>
            </>
          )}
        </div>
      </div>

      {/* Input Area */}
      <footer className="p-3 bg-white border-t border-slate-200 max-w-3xl mx-auto w-full shrink-0">
        {/* Selected Image Thumbnail Preview */}
        {selectedImage && (
          <div className="relative inline-flex items-center gap-2 mb-2.5 p-1.5 pr-2.5 bg-slate-50 rounded-xl border border-slate-200 shadow-xs">
            <img
              src={selectedImage.preview}
              alt="معاينة الصورة"
              className="h-12 w-12 object-cover rounded-lg border border-slate-300"
            />
            <div className="text-right">
              <span className="text-xs font-bold text-slate-800 block">صورة مسألة مرفقة</span>
              <span className="text-[10px] text-slate-500 block">
                اضغط إرسال وسنتعاون في خطوات حلها خطوة بخطوة
              </span>
            </div>
            <button
              type="button"
              onClick={() => setSelectedImage(null)}
              className="mr-2 bg-slate-200 hover:bg-red-100 hover:text-red-700 text-slate-700 rounded-full p-1 transition shadow-xs"
              title="إزالة الصورة"
            >
              <X className="h-3.5 w-3.5" />
            </button>
          </div>
        )}

        <div className="flex items-end gap-2">
          {/* Hidden File Inputs */}
          <input
            type="file"
            ref={fileInputRef}
            onChange={handleImageSelect}
            accept="image/*"
            className="hidden"
          />
          <input
            type="file"
            ref={cameraInputRef}
            onChange={handleImageSelect}
            accept="image/*"
            capture="environment"
            className="hidden"
          />

          {/* Camera Button */}
          <Button
            type="button"
            variant="outline"
            size="icon"
            onClick={() => cameraInputRef.current?.click()}
            title="تصوير مسألة بالكاميرا"
            className="h-10 w-10 text-slate-700 hover:text-sky-700 hover:bg-slate-100 border-slate-200 shrink-0 rounded-xl"
          >
            <Camera className="h-5 w-5" />
          </Button>

          {/* Gallery Button */}
          <Button
            type="button"
            variant="outline"
            size="icon"
            onClick={() => fileInputRef.current?.click()}
            title="اختيار صورة من الجهاز"
            className="h-10 w-10 text-slate-700 hover:text-sky-700 hover:bg-slate-100 border-slate-200 shrink-0 rounded-xl"
          >
            <ImageIcon className="h-5 w-5" />
          </Button>

          {/* Textarea */}
          <Textarea
            value={input}
            onChange={(e) => setInput(e.target.value)}
            onKeyDown={(e) => {
              if (e.key === 'Enter' && !e.shiftKey) {
                e.preventDefault();
                handleSend();
              }
            }}
            placeholder={
              selectedSubject !== 'all'
                ? `اكتب سؤالك في [${activeSubjectObj.label} — ${activeGradeObj.label}]...`
                : `اكتب سؤالك في منهج [${activeGradeObj.label}] أو اختر المادة أولاً...`
            }
            className="min-h-[44px] max-h-32 text-sm text-right resize-none py-2.5 px-3 rounded-xl border-slate-300 focus:border-sky-600"
            rows={1}
          />

          {/* Send Button */}
          <Button
            onClick={() => handleSend()}
            disabled={isLoading || (!input.trim() && !selectedImage)}
            className="h-10 w-10 p-0 rounded-xl bg-sky-700 hover:bg-sky-800 text-white shrink-0 shadow-sm"
          >
            <Send className="h-4 w-4 rotate-180" />
          </Button>
        </div>
      </footer>

      {/* Gemini API Key Configuration Dialog Modal */}
      {showConfigModal && (
        <div className="fixed inset-0 z-50 bg-black/50 backdrop-blur-xs flex items-center justify-center p-4">
          <div className="bg-white rounded-3xl p-6 sm:p-7 max-w-md w-full shadow-xl border border-slate-200 relative animate-in fade-in zoom-in-95">
            <button
              type="button"
              onClick={() => setShowConfigModal(false)}
              className="absolute top-4 left-4 text-slate-400 hover:text-slate-600 p-1 rounded-full hover:bg-slate-100"
            >
              <X className="h-5 w-5" />
            </button>

            <div className="flex items-center gap-2.5 mb-2">
              <div className="w-9 h-9 rounded-xl bg-sky-100 text-sky-700 flex items-center justify-center">
                <Key className="h-5 w-5" />
              </div>
              <h2 className="text-lg font-bold text-slate-900">إعدادات محرك الذكاء الاصطناعي</h2>
            </div>
            <p className="text-xs text-slate-500 mb-5 leading-relaxed">
              يعمل «رفيق» بالمحرك المحلي المدمج للمنهج اليمني. ويمكنك ربطه بمفتاح **Google Gemini 1.5 Flash** لحل المسائل المصورة بسرعة واستجابة موسعة.
            </p>

            {/* Current Status Box */}
            <div className="p-3 bg-slate-50 rounded-2xl border border-slate-200 mb-4 text-xs">
              <div className="flex items-center justify-between mb-1">
                <span className="font-bold text-slate-700">الحالة الحالية:</span>
                <span
                  className={`font-bold px-2 py-0.5 rounded-full text-[11px] ${
                    apiConfig.hasApiKey
                      ? 'bg-emerald-100 text-emerald-800'
                      : 'bg-sky-100 text-sky-800'
                  }`}
                >
                  {apiConfig.hasApiKey ? 'Gemini 1.5 متصل' : 'المحرك المحلي المدمج'}
                </span>
              </div>
              {apiConfig.keyPreview && (
                <div className="text-[11px] text-slate-500">
                  المفتاح المفعل: <code className="font-mono text-slate-700">{apiConfig.keyPreview}</code>
                </div>
              )}
            </div>

            {/* Status Alert */}
            {configStatusMessage && (
              <div
                className={`p-3 rounded-xl text-xs font-bold mb-4 flex items-center gap-2 ${
                  configStatusMessage.type === 'success'
                    ? 'bg-emerald-50 text-emerald-800 border border-emerald-200'
                    : 'bg-rose-50 text-rose-800 border border-rose-200'
                }`}
              >
                {configStatusMessage.type === 'success' ? (
                  <Check className="h-4 w-4 text-emerald-600 shrink-0" />
                ) : (
                  <X className="h-4 w-4 text-rose-600 shrink-0" />
                )}
                <span>{configStatusMessage.text}</span>
              </div>
            )}

            {/* Input Form */}
            <div className="space-y-3 mb-5">
              <label className="text-xs font-bold text-slate-700 block">
                مفتاح Gemini API (يبدأ بـ AIza...):
              </label>
              <Input
                type="password"
                value={apiKeyInput}
                onChange={(e) => setApiKeyInput(e.target.value)}
                placeholder="ألصق المفتاح هنا..."
                className="text-left font-mono text-xs rounded-xl"
                dir="ltr"
              />
              <p className="text-[11px] text-slate-400 flex items-center gap-1">
                <span>احصل على مفتاح مجاني من:</span>
                <a
                  href="https://aistudio.google.com/app/apikey"
                  target="_blank"
                  rel="noreferrer"
                  className="text-sky-700 font-bold underline inline-flex items-center gap-0.5"
                >
                  <span>Google AI Studio</span>
                  <ExternalLink className="h-3 w-3" />
                </a>
              </p>
            </div>

            {/* Action Buttons */}
            <div className="flex gap-2">
              <Button
                onClick={handleSaveApiKey}
                disabled={configSaving || !apiKeyInput.trim()}
                className="flex-1 bg-sky-700 hover:bg-sky-800 text-white font-bold py-2.5 rounded-xl text-xs flex items-center justify-center gap-2"
              >
                {configSaving ? (
                  <>
                    <LoaderCircle className="h-4 w-4 animate-spin" />
                    <span>جاري التحقق...</span>
                  </>
                ) : (
                  <span>تحقق وحفظ المفتاح</span>
                )}
              </Button>

              {apiConfig.hasApiKey && (
                <Button
                  variant="outline"
                  onClick={() => {
                    setApiKeyInput('');
                    handleSaveApiKey();
                  }}
                  className="text-rose-600 border-rose-200 hover:bg-rose-50 text-xs font-bold rounded-xl"
                >
                  إزالة المفتاح
                </Button>
              )}
            </div>
          </div>
        </div>
      )}
    </main>
  );
}
