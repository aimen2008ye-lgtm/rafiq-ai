export const RAFIQ_COLORS = {
  // التدرج الأزرق الموحد لمنصة رفيق AI
  gradientStart: '#155da9',
  gradientMid: '#1d76c7',
  gradientEnd: '#318bd3',
  primary: '#155da9',
  primaryLight: '#e0f2fe',
  primarySoft: '#f0f9ff',

  // الأسطح والنصوص
  background: '#f8fafc',
  card: '#ffffff',
  border: '#e2e8f0',
  textPrimary: '#0f172a',
  textSecondary: '#475569',
  textMuted: '#64748b',

  // ألوان الحالة والأقسام
  emerald: '#059669',
  emeraldLight: '#ecfdf5',
  amber: '#d97706',
  amberLight: '#fffbeb',
  violet: '#7c3aed',
  violetLight: '#f5f3ff',
  rose: '#dc2626',

  // ألوان العلم اليمني
  yemenRed: '#CE1126',
  yemenWhite: '#FFFFFF',
  yemenBlack: '#000000',
} as const;

export const RAFIQ_GRADIENT = [
  RAFIQ_COLORS.gradientStart,
  RAFIQ_COLORS.gradientMid,
  RAFIQ_COLORS.gradientEnd,
] as const;
