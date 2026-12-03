interface YemenFlagProps {
  className?: string;
  size?: 'sm' | 'md' | 'lg';
  withBorder?: boolean;
}

export function YemenFlag({
  className = '',
  size = 'md',
  withBorder = true,
}: YemenFlagProps) {
  const sizeClasses = {
    sm: 'w-5 h-3.5',
    md: 'w-7 h-4.5',
    lg: 'w-9 h-6',
  };

  return (
    <span
      className={`inline-flex shrink-0 overflow-hidden rounded-xs shadow-2xs select-none ${
        withBorder ? 'ring-1 ring-black/15 ring-inset' : ''
      } ${sizeClasses[size]} ${className}`}
      title="علم الجمهورية اليمنية"
      aria-label="علم الجمهورية اليمنية"
      role="img"
    >
      <svg
        viewBox="0 0 36 24"
        fill="none"
        xmlns="http://www.w3.org/2000/svg"
        className="w-full h-full block"
      >
        {/* الأحمر: يرمز للثورة والتضحية ودماء الشهداء */}
        <rect width="36" height="8" fill="#CE1126" />
        {/* الأبيض: يرمز للسلام والإيمان والمستقبل المشرق */}
        <rect y="8" width="36" height="8" fill="#FFFFFF" />
        {/* الأسود: يرمز لزوال عهود الظلام والاستعمار */}
        <rect y="16" width="36" height="8" fill="#000000" />
      </svg>
    </span>
  );
}

export function YemenNationalBadge({ className = '' }: { className?: string }) {
  return (
    <div
      className={`inline-flex items-center gap-2 px-3 py-1.5 rounded-full bg-white/10 hover:bg-white/15 backdrop-blur-md border border-white/20 text-white shadow-xs transition ${className}`}
    >
      <YemenFlag size="sm" />
      <span className="text-xs font-bold tracking-tight">الجمهورية اليمنية</span>
      <span className="w-1 h-1 rounded-full bg-amber-400" />
      <span className="text-[11px] text-sky-200 font-medium">المنهج الوزاري المعتمد</span>
    </div>
  );
}

export default YemenFlag;
