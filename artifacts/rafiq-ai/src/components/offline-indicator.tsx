import { WifiOff, Wifi, CheckCircle2, CloudOff } from 'lucide-react';
import { useOnlineStatus } from '@/hooks/use-online-status';

export default function OfflineIndicator() {
  const { isOnline, wasOffline } = useOnlineStatus();

  // If online and wasn't recently offline, don't show anything
  if (isOnline && !wasOffline) {
    return null;
  }

  // Back online banner (disappears after 4s)
  if (isOnline && wasOffline) {
    return (
      <aside
        aria-live="polite"
        className="sticky top-0 z-50 bg-emerald-600 text-white px-4 py-2 text-xs font-bold shadow-md flex items-center justify-center gap-2 transition-all duration-300 animate-in slide-in-from-top"
        dir="rtl"
      >
        <Wifi className="h-4 w-4" aria-hidden="true" />
        <span>عاد الاتصال بالإنترنت بنجاح. تم تفعيل المزامنة المباشرة.</span>
      </aside>
    );
  }

  // Offline active banner
  return (
    <aside
      aria-live="polite"
      className="sticky top-0 z-50 bg-amber-600 text-white px-4 py-2.5 text-xs font-bold shadow-md flex items-center justify-between gap-3 transition-all duration-300"
      dir="rtl"
    >
      <div className="flex items-center gap-2">
        <WifiOff className="h-4 w-4 shrink-0 animate-pulse" aria-hidden="true" />
        <span>
          أنت الآن في <strong>وضع عدم الاتصال</strong> – يمكنك الاستمرار في دراسة الدروس وحل التمارين المخزنة بدون إنترنت.
        </span>
      </div>

      <div className="hidden sm:flex items-center gap-1.5 bg-amber-700/60 px-2.5 py-1 rounded-lg text-[11px] font-mono">
        <CloudOff className="h-3.5 w-3.5" />
        <span>Offline Ready</span>
      </div>
    </aside>
  );
}
