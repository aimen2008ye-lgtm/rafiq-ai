import { useState, useEffect } from 'react';
import { Download, Smartphone, X, CheckCircle2, Sparkles } from 'lucide-react';
import { Button } from '@/components/ui/button';

interface BeforeInstallPromptEvent extends Event {
  prompt: () => Promise<void>;
  userChoice: Promise<{ outcome: 'accepted' | 'dismissed' }>;
}

export default function PwaInstallBanner() {
  const [deferredPrompt, setDeferredPrompt] = useState<BeforeInstallPromptEvent | null>(null);
  const [isInstallable, setIsInstallable] = useState(false);
  const [isDismissed, setIsDismissed] = useState(false);
  const [isInstalled, setIsInstalled] = useState(false);

  useEffect(() => {
    // Check if already in standalone mode (already installed)
    const isStandalone =
      window.matchMedia('(display-mode: standalone)').matches ||
      (window.navigator as any).standalone === true;

    if (isStandalone) {
      setIsInstalled(true);
      return;
    }

    const handler = (e: Event) => {
      e.preventDefault();
      setDeferredPrompt(e as BeforeInstallPromptEvent);
      setIsInstallable(true);
    };

    window.addEventListener('beforeinstallprompt', handler);

    window.addEventListener('appinstalled', () => {
      setIsInstalled(true);
      setIsInstallable(false);
      setDeferredPrompt(null);
    });

    return () => {
      window.removeEventListener('beforeinstallprompt', handler);
    };
  }, []);

  const handleInstallClick = async () => {
    if (!deferredPrompt) {
      // If prompt event not fired (e.g. iOS Safari or desktop browser), show instructions
      alert(
        'لتثبيت رفيق AI على جهازك:\n\n' +
        '• على متصفح Chrome/Edge: اضغط على القائمة (⋮) ثم اختر «تثبيت التطبيق» أو «Add to Home screen».\n' +
        '• على هواتف iPhone (Safari): اضغط على زر المشاركة ثم اختر «إضافة إلى الشاشة الرئيسية».'
      );
      return;
    }

    try {
      await deferredPrompt.prompt();
      const choice = await deferredPrompt.userChoice;
      if (choice.outcome === 'accepted') {
        setIsInstalled(true);
      }
      setDeferredPrompt(null);
      setIsInstallable(false);
    } catch (err) {
      console.warn('Install prompt error:', err);
    }
  };

  if (isInstalled || isDismissed) {
    return null;
  }

  return (
    <div
      className="bg-gradient-to-r from-sky-900 via-sky-800 to-indigo-900 text-white rounded-2xl p-4 shadow-md border border-sky-600/40 my-4 transition-all"
      dir="rtl"
    >
      <div className="flex flex-col sm:flex-row items-start sm:items-center justify-between gap-3">
        <div className="flex items-center gap-3">
          <div className="w-10 h-10 rounded-xl bg-amber-400 text-slate-950 flex items-center justify-center shrink-0 shadow-sm font-black">
            <Smartphone className="h-5 w-5" />
          </div>
          <div>
            <div className="flex items-center gap-2">
              <h4 className="text-sm font-black text-white">ثبّت تطبيق رفيق على جهازك</h4>
              <span className="bg-amber-400/20 text-amber-300 text-[10px] font-bold px-2 py-0.5 rounded-full border border-amber-300/30">
                PWA مجاناً
              </span>
            </div>
            <p className="text-xs text-sky-100/90 mt-0.5">
              يعمل كـ تطبيق هاتف كامل وبدون إنترنت، مع سرعة تصفح فائقة ومذاكرة دون انقطاع.
            </p>
          </div>
        </div>

        <div className="flex items-center gap-2 w-full sm:w-auto justify-end">
          <Button
            type="button"
            onClick={handleInstallClick}
            className="bg-amber-400 hover:bg-amber-300 text-slate-950 font-bold px-4 py-2 rounded-xl text-xs flex items-center gap-1.5 shadow-sm w-full sm:w-auto justify-center cursor-pointer"
          >
            <Download className="h-4 w-4" />
            <span>تثبيت الآن 📲</span>
          </Button>

          <button
            type="button"
            onClick={() => setIsDismissed(true)}
            className="p-1.5 text-sky-300 hover:text-white rounded-lg transition"
            title="إغلاق"
          >
            <X className="h-4 w-4" />
          </button>
        </div>
      </div>
    </div>
  );
}
