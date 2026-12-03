import { useState } from 'react';
import { useQuery, useMutation, useQueryClient } from '@tanstack/react-query';
import {
  ShieldAlert,
  Users,
  BookOpen,
  HelpCircle,
  BarChart3,
  Settings,
  Plus,
  Check,
  ArrowRight,
  Sparkles,
  Save,
  Key,
  Layers,
  FileText,
} from 'lucide-react';
import { Button } from '@/components/ui/button';
import { Input } from '@/components/ui/input';
import { Textarea } from '@/components/ui/textarea';
import { useAuth } from '@/lib/auth-context';

export default function AdminPage({ onBack }: { onBack: () => void }) {
  const { user, isAdmin, token } = useAuth();
  const queryClient = useQueryClient();
  const [activeTab, setActiveTab] = useState<'stats' | 'curriculum' | 'settings'>('stats');

  // New Lesson form state
  const [newTitle, setNewTitle] = useState('');
  const [newObjectives, setNewObjectives] = useState('');
  const [newContent, setNewContent] = useState('');
  const [newUnitId, setNewUnitId] = useState('1');
  const [saveSuccess, setSaveSuccess] = useState(false);

  // AI settings state
  const [geminiApiKey, setGeminiApiKey] = useState('');
  const [settingsSuccess, setSettingsSuccess] = useState(false);

  // 1. Fetch Stats
  const { data: stats } = useQuery({
    queryKey: ['admin-stats'],
    enabled: isAdmin,
    queryFn: async () => {
      const res = await fetch('/api/admin/stats', {
        headers: { Authorization: `Bearer ${token}` },
      });
      if (!res.ok) throw new Error('فشل جلب الإحصائيات');
      return res.json();
    },
  });

  // 2. Fetch Curriculum Tree
  const { data: tree } = useQuery({
    queryKey: ['admin-curriculum'],
    enabled: isAdmin,
    queryFn: async () => {
      const res = await fetch('/api/admin/curriculum-tree', {
        headers: { Authorization: `Bearer ${token}` },
      });
      if (!res.ok) throw new Error('فشل جلب المناهج');
      return res.json();
    },
  });

  // Add lesson mutation
  const addLesson = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!newTitle.trim()) return;

    const res = await fetch('/api/admin/lessons', {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        Authorization: `Bearer ${token}`,
      },
      body: JSON.stringify({
        unitId: Number(newUnitId),
        title: newTitle.trim(),
        learningObjectives: newObjectives.trim(),
        content: newContent.trim(),
        isPublished: true,
      }),
    });

    if (res.ok) {
      setNewTitle('');
      setNewObjectives('');
      setNewContent('');
      setSaveSuccess(true);
      setTimeout(() => setSaveSuccess(false), 3000);
      queryClient.invalidateQueries({ queryKey: ['admin-curriculum'] });
      queryClient.invalidateQueries({ queryKey: ['admin-stats'] });
    }
  };

  // Save Settings
  const saveSettings = async (e: React.FormEvent) => {
    e.preventDefault();
    const res = await fetch('/api/admin/settings', {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        Authorization: `Bearer ${token}`,
      },
      body: JSON.stringify({
        key: 'gemini_api_key',
        value: geminiApiKey.trim(),
        description: 'Google Gemini API Key for Yemeni Curriculum Assistant',
      }),
    });

    if (res.ok) {
      setSettingsSuccess(true);
      setTimeout(() => setSettingsSuccess(false), 3000);
    }
  };

  if (!isAdmin) {
    return (
      <main className="min-h-[100dvh] flex items-center justify-center bg-slate-50 p-4" dir="rtl">
        <div className="bg-white border border-red-200 rounded-2xl p-6 sm:p-8 text-center max-w-md shadow-sm">
          <ShieldAlert className="h-12 w-12 text-red-600 mx-auto mb-3" />
          <h1 className="text-xl font-bold text-slate-900 mb-2">منطقة مخصصة للمسؤولين فقط</h1>
          <p className="text-sm text-slate-600 mb-6">
            يجب تسجيل الدخول بحساب مسؤول (Admin) للوصول إلى لوحة التحكم وإدارة المناهج والطلاب.
          </p>
          <Button onClick={onBack} className="bg-slate-800 hover:bg-slate-900 text-white w-full">
            العودة للصفحة الرئيسية
          </Button>
        </div>
      </main>
    );
  }

  return (
    <main className="min-h-[100dvh] bg-slate-50 font-sans" dir="rtl">
      {/* Top Bar */}
      <header className="flex items-center justify-between px-4 sm:px-6 py-3.5 bg-white border-b border-slate-200 sticky top-0 z-10 shadow-xs">
        <button
          onClick={onBack}
          className="flex items-center gap-1.5 text-sm font-medium text-slate-600 hover:text-sky-700 transition"
        >
          <ArrowRight className="h-4 w-4" />
          <span>العودة للمنصة</span>
        </button>

        <div className="flex items-center gap-2">
          <div className="w-8 h-8 rounded-full bg-slate-800 flex items-center justify-center text-white">
            <Settings className="h-4 w-4" />
          </div>
          <div>
            <h1 className="text-base font-bold text-slate-900 leading-tight">لوحة تحكم رفيق AI</h1>
            <p className="text-[0.72rem] text-slate-500">إدارة المناهج، الطلاب، ونماذج الذكاء الاصطناعي</p>
          </div>
        </div>

        <span className="text-xs font-semibold bg-red-100 text-red-800 px-2.5 py-1 rounded-md">
          صلاحية مسؤول
        </span>
      </header>

      {/* Navigation Tabs */}
      <div className="max-w-5xl mx-auto px-4 sm:px-6 pt-6">
        <div className="flex gap-2 border-b border-slate-200 pb-2 overflow-x-auto">
          <button
            onClick={() => setActiveTab('stats')}
            className={`px-4 py-2 rounded-xl text-sm font-semibold transition ${
              activeTab === 'stats'
                ? 'bg-sky-600 text-white'
                : 'text-slate-600 hover:bg-slate-100'
            }`}
          >
            الإحصائيات العامة
          </button>
          <button
            onClick={() => setActiveTab('curriculum')}
            className={`px-4 py-2 rounded-xl text-sm font-semibold transition ${
              activeTab === 'curriculum'
                ? 'bg-sky-600 text-white'
                : 'text-slate-600 hover:bg-slate-100'
            }`}
          >
            إدارة المناهج والدروس
          </button>
          <button
            onClick={() => setActiveTab('settings')}
            className={`px-4 py-2 rounded-xl text-sm font-semibold transition ${
              activeTab === 'settings'
                ? 'bg-sky-600 text-white'
                : 'text-slate-600 hover:bg-slate-100'
            }`}
          >
            إعدادات الذكاء الاصطناعي (AI)
          </button>
        </div>

        {/* Tab 1: Stats */}
        {activeTab === 'stats' && (
          <div className="py-6 space-y-6">
            <div className="grid grid-cols-2 sm:grid-cols-3 gap-4">
              <div className="bg-white p-5 rounded-2xl border border-slate-200 shadow-xs">
                <div className="flex items-center justify-between text-slate-500 mb-2">
                  <span className="text-xs font-medium">عدد الطلاب المسجلين</span>
                  <Users className="h-4 w-4 text-sky-600" />
                </div>
                <div className="text-3xl font-extrabold text-slate-900">
                  {stats?.studentsCount || 0}
                </div>
              </div>

              <div className="bg-white p-5 rounded-2xl border border-slate-200 shadow-xs">
                <div className="flex items-center justify-between text-slate-500 mb-2">
                  <span className="text-xs font-medium">الدروس المسجلة بالمنهج</span>
                  <BookOpen className="h-4 w-4 text-emerald-600" />
                </div>
                <div className="text-3xl font-extrabold text-slate-900">
                  {stats?.lessonsCount || 0}
                </div>
              </div>

              <div className="bg-white p-5 rounded-2xl border border-slate-200 shadow-xs">
                <div className="flex items-center justify-between text-slate-500 mb-2">
                  <span className="text-xs font-medium">التدريبات والمسائل</span>
                  <HelpCircle className="h-4 w-4 text-amber-600" />
                </div>
                <div className="text-3xl font-extrabold text-slate-900">
                  {stats?.exercisesCount || 0}
                </div>
              </div>

              <div className="bg-white p-5 rounded-2xl border border-slate-200 shadow-xs">
                <div className="flex items-center justify-between text-slate-500 mb-2">
                  <span className="text-xs font-medium">جلسات ومحادثات رفيق</span>
                  <Sparkles className="h-4 w-4 text-purple-600" />
                </div>
                <div className="text-3xl font-extrabold text-slate-900">
                  {stats?.conversationsCount || 0}
                </div>
              </div>

              <div className="bg-white p-5 rounded-2xl border border-slate-200 shadow-xs">
                <div className="flex items-center justify-between text-slate-500 mb-2">
                  <span className="text-xs font-medium">محاولات حل التمارين</span>
                  <BarChart3 className="h-4 w-4 text-blue-600" />
                </div>
                <div className="text-3xl font-extrabold text-slate-900">
                  {stats?.exerciseAttemptsCount || 0}
                </div>
              </div>

              <div className="bg-white p-5 rounded-2xl border border-slate-200 shadow-xs">
                <div className="flex items-center justify-between text-slate-500 mb-2">
                  <span className="text-xs font-medium">الدروس المكتملة كلياً</span>
                  <Check className="h-4 w-4 text-emerald-600" />
                </div>
                <div className="text-3xl font-extrabold text-slate-900">
                  {stats?.completedLessonsCount || 0}
                </div>
              </div>
            </div>
          </div>
        )}

        {/* Tab 2: Curriculum Management */}
        {activeTab === 'curriculum' && (
          <div className="py-6 space-y-6">
            {/* Add Lesson Form */}
            <div className="bg-white rounded-2xl p-6 border border-slate-200 shadow-xs">
              <h3 className="text-base font-bold text-slate-900 mb-4 flex items-center gap-2">
                <Plus className="h-5 w-5 text-sky-600" />
                <span>إضافة درس جديد للمنهج اليمني</span>
              </h3>

              {saveSuccess && (
                <div className="p-3 mb-4 bg-emerald-50 text-emerald-800 text-sm rounded-lg border border-emerald-200">
                  تمت إضافة الدرس بنجاح ونشره للطلاب!
                </div>
              )}

              <form onSubmit={addLesson} className="space-y-4">
                <div className="grid grid-cols-1 sm:grid-cols-2 gap-4">
                  <div>
                    <label className="text-xs font-medium text-slate-700 block mb-1">
                      عنوان الدرس
                    </label>
                    <Input
                      required
                      placeholder="مثال: حل معادلتين آنياً من الدرجة الأولى"
                      value={newTitle}
                      onChange={(e) => setNewTitle(e.target.value)}
                      className="text-right"
                    />
                  </div>

                  <div>
                    <label className="text-xs font-medium text-slate-700 block mb-1">
                      الوحدة التابع لها
                    </label>
                    <select
                      value={newUnitId}
                      onChange={(e) => setNewUnitId(e.target.value)}
                      className="w-full rounded-md border border-slate-300 bg-white px-3 py-2 text-sm text-right"
                    >
                      <option value="1">الوحدة الأولى: المجموعات والعلاقات (تاسع)</option>
                      <option value="2">الوحدة الثانية: الأعداد الحقيقية (تاسع)</option>
                      <option value="3">الوحدة الثالثة: كثيرات الحدود (تاسع)</option>
                    </select>
                  </div>
                </div>

                <div>
                  <label className="text-xs font-medium text-slate-700 block mb-1">
                    الأهداف التعليمية للدرس
                  </label>
                  <Input
                    placeholder="أن يفهم الطالب طريقة الحل، وأن يطبق القانون الرياضي..."
                    value={newObjectives}
                    onChange={(e) => setNewObjectives(e.target.value)}
                    className="text-right"
                  />
                </div>

                <div>
                  <label className="text-xs font-medium text-slate-700 block mb-1">
                    نص ومحتوى الشرح الكامل للدرس (Markdown)
                  </label>
                  <Textarea
                    rows={4}
                    placeholder="# شرح الدرس ومفاهيمه وأمثلته وقوانينه..."
                    value={newContent}
                    onChange={(e) => setNewContent(e.target.value)}
                    className="text-right text-sm"
                  />
                </div>

                <Button type="submit" className="bg-sky-600 hover:bg-sky-700 text-white">
                  حفظ ونشر الدرس
                </Button>
              </form>
            </div>

            {/* Existing Lessons List */}
            <div className="bg-white rounded-2xl p-6 border border-slate-200 shadow-xs">
              <h3 className="text-base font-bold text-slate-900 mb-4 flex items-center gap-2">
                <Layers className="h-5 w-5 text-sky-600" />
                <span>قائمة الدروس المتاحة بالنظام</span>
              </h3>

              <div className="divide-y divide-slate-100">
                {tree?.lessons?.map((lesson: any) => (
                  <div key={lesson.id} className="py-3 flex items-center justify-between">
                    <div>
                      <h4 className="text-sm font-semibold text-slate-800">{lesson.title}</h4>
                      <span className="text-xs text-slate-400">معرف الدرس #{lesson.id}</span>
                    </div>
                    <span
                      className={`text-xs px-2.5 py-1 rounded-md font-medium ${
                        lesson.isPublished
                          ? 'bg-emerald-50 text-emerald-700'
                          : 'bg-slate-100 text-slate-500'
                      }`}
                    >
                      {lesson.isPublished ? 'منشور' : 'مسودة'}
                    </span>
                  </div>
                ))}
              </div>
            </div>
          </div>
        )}

        {/* Tab 3: AI Settings */}
        {activeTab === 'settings' && (
          <div className="py-6 space-y-6">
            <div className="bg-white rounded-2xl p-6 border border-slate-200 shadow-xs">
              <h3 className="text-base font-bold text-slate-900 mb-2 flex items-center gap-2">
                <Key className="h-5 w-5 text-amber-600" />
                <span>إعدادات مزود الذكاء الاصطناعي (Google Gemini / OpenAI)</span>
              </h3>
              <p className="text-sm text-slate-600 mb-6">
                يدعم رفيق AI الاتصال المباشر بنماذج الذكاء الاصطناعي لتحليل الصور وشرح المناهج، كما يتضمن محركاً محلياً مدعوماً بمحتوى الكتب اليمنية.
              </p>

              {settingsSuccess && (
                <div className="p-3 mb-4 bg-emerald-50 text-emerald-800 text-sm rounded-lg border border-emerald-200">
                  تم حفظ مفتاح API بنجاح في قاعدة البيانات وتفعيل الخدمة!
                </div>
              )}

              <form onSubmit={saveSettings} className="space-y-4 max-w-xl">
                <div>
                  <label className="text-xs font-semibold text-slate-700 block mb-1">
                    Google Gemini API Key
                  </label>
                  <Input
                    type="password"
                    placeholder="AIzaSy..."
                    value={geminiApiKey}
                    onChange={(e) => setGeminiApiKey(e.target.value)}
                    className="text-left font-mono text-sm"
                  />
                  <span className="text-xs text-slate-400 block mt-1">
                    يتم تخزين المفتاح مشفراً في قاعدة البيانات لاستخدامه في استدعاءات الخادم الخلفي فقط.
                  </span>
                </div>

                <Button type="submit" className="bg-sky-600 hover:bg-sky-700 text-white flex items-center gap-2">
                  <Save className="h-4 w-4" />
                  <span>حفظ إعدادات الذكاء الاصطناعي</span>
                </Button>
              </form>
            </div>
          </div>
        )}
      </div>
    </main>
  );
}
