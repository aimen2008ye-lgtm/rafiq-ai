import { useState } from 'react';
import { useAuth } from '@/lib/auth-context';
import {
  Dialog,
  DialogContent,
  DialogHeader,
  DialogTitle,
  DialogDescription,
} from '@/components/ui/dialog';
import { Button } from '@/components/ui/button';
import { Input } from '@/components/ui/input';
import { Label } from '@/components/ui/label';
import { UserCheck, UserPlus, LogIn, AlertCircle } from 'lucide-react';

export function AuthModal() {
  const { isAuthModalOpen, closeAuthModal, login } = useAuth();
  const [isRegisterMode, setIsRegisterMode] = useState(false);
  const [username, setUsername] = useState('');
  const [password, setPassword] = useState('');
  const [fullName, setFullName] = useState('');
  const [gradeId, setGradeId] = useState('9');
  const [error, setError] = useState<string | null>(null);
  const [isLoading, setIsLoading] = useState(false);

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setError(null);
    setIsLoading(true);

    try {
      const endpoint = isRegisterMode ? '/api/auth/register' : '/api/auth/login';
      const payload = isRegisterMode
        ? { username, password, fullName, gradeId: Number(gradeId) }
        : { username, password };

      const res = await fetch(endpoint, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(payload),
      });

      const data = await res.json();

      if (!res.ok) {
        throw new Error(data.error || 'حدث خطأ أثناء المعالجة، يرجى المحاولة ثانية');
      }

      login(data.token, data.user);
      setUsername('');
      setPassword('');
      setFullName('');
    } catch (err: any) {
      setError(err.message || 'تعذر الاتصال بالخادم');
    } finally {
      setIsLoading(false);
    }
  };

  return (
    <Dialog open={isAuthModalOpen} onOpenChange={(open) => !open && closeAuthModal()}>
      <DialogContent className="sm:max-w-md text-right font-sans" dir="rtl">
        <DialogHeader className="text-right">
          <DialogTitle className="flex items-center gap-2 text-xl font-bold text-sky-950">
            {isRegisterMode ? (
              <>
                <UserPlus className="h-5 w-5 text-sky-600" />
                إنشاء حساب طالب جديد
              </>
            ) : (
              <>
                <LogIn className="h-5 w-5 text-sky-600" />
                تسجيل الدخول إلى رفيق
              </>
            )}
          </DialogTitle>
          <DialogDescription className="text-slate-600 text-sm">
            {isRegisterMode
              ? 'سجل حسابك لحفظ تقدمك الدراسي ومتابعة نتائج تدريباتك ومحادثاتك مع رفيق.'
              : 'أدخل بيانات حسابك للمتابعة من حيث توقفت.'}
          </DialogDescription>
        </DialogHeader>

        {error && (
          <div className="flex items-center gap-2 p-3 text-sm text-red-700 bg-red-50 rounded-lg border border-red-200">
            <AlertCircle className="h-4 w-4 shrink-0" />
            <span>{error}</span>
          </div>
        )}

        <form onSubmit={handleSubmit} className="space-y-4 pt-2">
          {isRegisterMode && (
            <>
              <div className="space-y-1.5">
                <Label htmlFor="fullName" className="text-slate-800 font-medium text-sm">
                  الاسم الكامل للطالب
                </Label>
                <Input
                  id="fullName"
                  required
                  placeholder="مثال: أحمد عبد الله"
                  value={fullName}
                  onChange={(e) => setFullName(e.target.value)}
                  className="text-right"
                />
              </div>

              <div className="space-y-1.5">
                <Label htmlFor="gradeId" className="text-slate-800 font-medium text-sm">
                  الصف الدراسي
                </Label>
                <select
                  id="gradeId"
                  value={gradeId}
                  onChange={(e) => setGradeId(e.target.value)}
                  className="w-full rounded-md border border-slate-300 bg-white px-3 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-sky-500 text-right"
                >
                  <option value="9">الصف التاسع الأساسي</option>
                  <option value="10">الصف الأول الثانوي</option>
                  <option value="11">الصف الثاني الثانوي</option>
                  <option value="12">الصف الثالث الثانوي (العلمي والأدبي)</option>
                  <option value="8">الصف الثامن</option>
                  <option value="7">الصف السابع</option>
                </select>
              </div>
            </>
          )}

          <div className="space-y-1.5">
            <Label htmlFor="username" className="text-slate-800 font-medium text-sm">
              اسم المستخدم
            </Label>
            <Input
              id="username"
              required
              autoCapitalize="none"
              placeholder="مثال: ahmed_student"
              value={username}
              onChange={(e) => setUsername(e.target.value)}
              className="text-right"
            />
          </div>

          <div className="space-y-1.5">
            <Label htmlFor="password" className="text-slate-800 font-medium text-sm">
              كلمة المرور
            </Label>
            <Input
              id="password"
              type="password"
              required
              placeholder="••••••••"
              value={password}
              onChange={(e) => setPassword(e.target.value)}
              className="text-right"
            />
          </div>

          <Button
            type="submit"
            disabled={isLoading}
            className="w-full bg-sky-600 hover:bg-sky-700 text-white font-medium py-2.5 rounded-lg shadow-sm"
          >
            {isLoading ? 'جاري التحقق...' : isRegisterMode ? 'إنشاء الحساب وبدء التعلّم' : 'تسجيل الدخول'}
          </Button>

          <div className="text-center pt-2">
            <button
              type="button"
              onClick={() => {
                setIsRegisterMode(!isRegisterMode);
                setError(null);
              }}
              className="text-sm text-sky-700 hover:underline font-medium"
            >
              {isRegisterMode
                ? 'لديك حساب بالفعل؟ تسجيل الدخول'
                : 'طالب جديد؟ اضغط هنا لإنشاء حساب'}
            </button>
          </div>
        </form>
      </DialogContent>
    </Dialog>
  );
}
