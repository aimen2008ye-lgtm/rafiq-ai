import { Router, type Request, type Response } from "express";
import quranRawData from "../data/quran-ayat.json";

const audioRouter = Router();

// =================================================================
// 1. قراء المصحف الشريف المعتمدون (EveryAyah CDN)
// =================================================================

export interface QuranReciter {
  id: string;
  name: string;
  subname: string;
  style: "murattal" | "muallim" | "mujawwad";
  baseUrl: string;
}

export const RECITERS: QuranReciter[] = [
  {
    id: "alafasy",
    name: "مشاري راشد العفاسي",
    subname: "تلاوة عذبة ومرتلة",
    style: "murattal",
    baseUrl: "https://everyayah.com/data/Alafasy_128kbps",
  },
  {
    id: "husary_muallim",
    name: "محمود خليل الحصري (المصحف المعلم)",
    subname: "ترديد وتلقين للطلاب مع مراعاة التجويد",
    style: "muallim",
    baseUrl: "https://everyayah.com/data/Husary_Muallim_128kbps",
  },
  {
    id: "husary",
    name: "محمود خليل الحصري (مرتل)",
    subname: "تلاوة تعليمية متقنة لأحكام التجويد",
    style: "murattal",
    baseUrl: "https://everyayah.com/data/Husary_128kbps",
  },
  {
    id: "abdulbasit",
    name: "عبد الباسط عبد الصمد (مرتل)",
    subname: "صوت الخشوع والإتقان",
    style: "murattal",
    baseUrl: "https://everyayah.com/data/Abdul_Basit_Murattal_192kbps",
  },
  {
    id: "minshawy",
    name: "محمد صديق المنشاوي (مرتل)",
    subname: "تلاوة خاشعة بلهجة الوقار والتأمل",
    style: "murattal",
    baseUrl: "https://everyayah.com/data/Minshawy_Murattal_128kbps",
  },
];

// =================================================================
// 2. بناء الآيات القرآنية الكاملة المقررة للصف التاسع والثالث الثانوي
//    من النص العثماني الموثق (quran-ayat.json) مع ربطها بدروس المنهج اليمني
// =================================================================

export interface QuranAyahItem {
  ayah: number;
  text: string;
  lessonId: number;
  lessonTitle: string;
}

export interface QuranSurahMeta {
  surahNumber: number;
  name: string;
  englishName: string;
  grade: number;
  semester: 1 | 2;
  category: "حفظ وتفسير" | "تلاوة وتجويد";
  ayatCount: number;
  revelationType: "مكية" | "مدنية";
  description: string;
  lessonRange: string;
}

interface LessonRangeMap {
  start: number;
  end: number;
  lessonId: number;
  lessonTitle: string;
}

const rawSurahs = quranRawData as Record<
  string,
  {
    number: number;
    name: string;
    englishName: string;
    revelationType: string;
    numberOfAyahs: number;
    ayahs: Array<{ numberInSurah: number; text: string }>;
  }
>;

function buildSurahAyat(
  surahNumber: number,
  ranges: LessonRangeMap[],
  sliceStart = 1,
  sliceEnd?: number
): QuranAyahItem[] {
  const src = rawSurahs[String(surahNumber)];
  if (!src) return [];
  const endNum = sliceEnd ?? src.numberOfAyahs;
  return src.ayahs
    .filter((a) => a.numberInSurah >= sliceStart && a.numberInSurah <= endNum)
    .map((a) => {
      const matched =
        ranges.find((r) => a.numberInSurah >= r.start && a.numberInSurah <= r.end) ||
        ranges[ranges.length - 1];
      return {
        ayah: a.numberInSurah,
        text: a.text,
        lessonId: matched.lessonId,
        lessonTitle: matched.lessonTitle,
      };
    });
}

// --- الصف التاسع الأساسي (الفصل الأول والثاني) ---
const YASIN_AYAT = buildSurahAyat(36, [
  { start: 1, end: 12, lessonId: 312, lessonTitle: "سورة يس (1 - 12): من ينتفعون بالقرآن الكريم" },
  { start: 13, end: 19, lessonId: 313, lessonTitle: "سورة يس (13 - 19): تكذيب المعرضين وتشاؤمهم بالهداة" },
  { start: 20, end: 32, lessonId: 314, lessonTitle: "سورة يس (20 - 32): موقف بطولي إيماني (حبيب النجار)" },
  { start: 33, end: 44, lessonId: 315, lessonTitle: "سورة يس (33 - 44): التفكر في آيات الكون" },
  { start: 45, end: 54, lessonId: 316, lessonTitle: "سورة يس (45 - 54): خطورة الإعراض عن هدى الله" },
  { start: 55, end: 68, lessonId: 317, lessonTitle: "سورة يس (55 - 68): نعيم المؤمنين وجزاء المجرمين" },
  { start: 69, end: 76, lessonId: 318, lessonTitle: "سورة يس (69 - 76): نعمة القرآن وتسخير الأنعام" },
  { start: 77, end: 83, lessonId: 319, lessonTitle: "سورة يس (77 - 83): قدرة الله المطلقة ودلائل البعث" },
]);

const LUQMAN_AYAT = buildSurahAyat(31, [
  { start: 1, end: 7, lessonId: 325, lessonTitle: "سورة لقمان (1 - 7): القرآن بين قلب يهتدي وقلب يعرض" },
  { start: 8, end: 11, lessonId: 326, lessonTitle: "سورة لقمان (8 - 11): وعد الله حقاً وبديع خلقه" },
  { start: 12, end: 19, lessonId: 327, lessonTitle: "سورة لقمان (12 - 19): وصايا لقمان الحكيم" },
  { start: 20, end: 24, lessonId: 328, lessonTitle: "سورة لقمان (20 - 24): نعم الله والعروة الوثقى" },
  { start: 25, end: 28, lessonId: 329, lessonTitle: "سورة لقمان (25 - 28): سعة هدى الله وكلماته" },
  { start: 29, end: 32, lessonId: 330, lessonTitle: "سورة لقمان (29 - 32): انكشاف الفطرة عند الشدائد" },
  { start: 33, end: 34, lessonId: 331, lessonTitle: "سورة لقمان (33 - 34): عظمة الله ومفاتح الغيب الخمس" },
]);

const FURQAN_IBAD_AYAT = buildSurahAyat(
  25,
  [{ start: 63, end: 77, lessonId: 336, lessonTitle: "سورة الفرقان: صفات عباد الرحمن (63 - 77)" }],
  63,
  77
);

const HUJURAT_AYAT = buildSurahAyat(49, [
  { start: 1, end: 5, lessonId: 4901, lessonTitle: "سورة الحجرات (1 - 5): الأدب مع الله ورسوله" },
  { start: 6, end: 10, lessonId: 4902, lessonTitle: "سورة الحجرات (6 - 10): التثبت من الأخبار والإصلاح" },
  { start: 11, end: 13, lessonId: 4903, lessonTitle: "سورة الحجرات (11 - 13): حرمة السخرية والغيبة" },
  { start: 14, end: 18, lessonId: 4904, lessonTitle: "سورة الحجرات (14 - 18): حقيقة الإيمان الصادق" },
]);

const YUSUF_AYAT = buildSurahAyat(12, [
  { start: 1, end: 35, lessonId: 322, lessonTitle: "تلاوة سورة يوسف (1 - 35): الرؤيا وابتلاء يوسف عليه السلام" },
  { start: 36, end: 75, lessonId: 322, lessonTitle: "تلاوة سورة يوسف (36 - 75): الدعوة في السجن والتمكين" },
  { start: 76, end: 111, lessonId: 322, lessonTitle: "تلاوة سورة يوسف (76 - 111): العفو واللقاء والعبرة" },
]);

const RAD_AYAT = buildSurahAyat(13, [
  { start: 1, end: 21, lessonId: 323, lessonTitle: "تلاوة سورة الرعد (1 - 21): دلائل القدرة الإلهية" },
  { start: 22, end: 43, lessonId: 323, lessonTitle: "تلاوة سورة الرعد (22 - 43): جزاء الصابرين وثبات الحق" },
]);

const IBRAHIM_AYAT = buildSurahAyat(14, [
  { start: 1, end: 27, lessonId: 324, lessonTitle: "تلاوة سورة إبراهيم (1 - 27): شكر النعم والكلمة الطيبة" },
  { start: 28, end: 52, lessonId: 324, lessonTitle: "تلاوة سورة إبراهيم (28 - 52): دعاء إبراهيم عليه السلام" },
]);

const HIJR_AYAT = buildSurahAyat(15, [
  { start: 1, end: 50, lessonId: 334, lessonTitle: "تلاوة سورة الحجر (1 - 50): حفظ القرآن وقصة الخلق" },
  { start: 51, end: 99, lessonId: 334, lessonTitle: "تلاوة سورة الحجر (51 - 99): قصص الأنبياء والأمر بالاستقامة" },
]);

const NAHL_AYAT = buildSurahAyat(16, [
  { start: 1, end: 44, lessonId: 335, lessonTitle: "تلاوة سورة النحل (1 - 44): آيات النعم في السماء والأرض" },
  { start: 45, end: 89, lessonId: 335, lessonTitle: "تلاوة سورة النحل (45 - 89): آية النحل والعدل والإحسان" },
  { start: 90, end: 128, lessonId: 335, lessonTitle: "تلاوة سورة النحل (90 - 128): الوفاء بالعهد والدعوة بالحكمة" },
]);

// --- الصف الثالث الثانوي (الفصل الأول والثاني) ---
const NUR_AYAT = buildSurahAyat(24, [
  { start: 1, end: 3, lessonId: 950, lessonTitle: "سورة النور (1 - 3): فاحشة الزنا وعقوبتها" },
  { start: 4, end: 10, lessonId: 951, lessonTitle: "سورة النور (4 - 10): جريمة القذف واللعان" },
  { start: 11, end: 20, lessonId: 952, lessonTitle: "سورة النور (11 - 20): حادثة الإفك والدروس التربوية" },
  { start: 21, end: 26, lessonId: 953, lessonTitle: "سورة النور (21 - 26): خطورة خطوات الشيطان" },
  { start: 27, end: 29, lessonId: 954, lessonTitle: "سورة النور (27 - 29): آداب الاستئذان لدخول البيوت" },
  { start: 30, end: 31, lessonId: 955, lessonTitle: "سورة النور (30 - 31): عوامل الطهر والعفة" },
  { start: 32, end: 34, lessonId: 956, lessonTitle: "سورة النور (32 - 34): الحث على الزواج والتعفف" },
  { start: 35, end: 40, lessonId: 957, lessonTitle: "سورة النور (35 - 40): نور الإيمان وظلمات الكفر" },
  { start: 41, end: 46, lessonId: 958, lessonTitle: "سورة النور (41 - 46): من دلائل قدرة الله في الكون" },
  { start: 47, end: 54, lessonId: 959, lessonTitle: "سورة النور (47 - 54): طاعة الله ورسوله" },
  { start: 55, end: 57, lessonId: 960, lessonTitle: "سورة النور (55 - 57): استخلاف الله للمؤمنين في الأرض" },
  { start: 58, end: 61, lessonId: 961, lessonTitle: "سورة النور (58 - 61): آداب الاستئذان داخل البيوت" },
  { start: 62, end: 64, lessonId: 962, lessonTitle: "سورة النور (62 - 64): علاقة الأمة بقيادتها المؤمنة" },
]);

const TAWBAH_AYAT = buildSurahAyat(9, [
  { start: 1, end: 12, lessonId: 967, lessonTitle: "تلاوة سورة التوبة (1 - 12)" },
  { start: 13, end: 24, lessonId: 968, lessonTitle: "تلاوة سورة التوبة (13 - 24)" },
  { start: 25, end: 36, lessonId: 969, lessonTitle: "تلاوة سورة التوبة (25 - 36)" },
  { start: 37, end: 48, lessonId: 970, lessonTitle: "تلاوة سورة التوبة (37 - 48)" },
  { start: 49, end: 60, lessonId: 971, lessonTitle: "تلاوة سورة التوبة (49 - 60)" },
  { start: 61, end: 72, lessonId: 972, lessonTitle: "تلاوة سورة التوبة (61 - 72)" },
  { start: 73, end: 84, lessonId: 973, lessonTitle: "تلاوة سورة التوبة (73 - 84)" },
  { start: 85, end: 96, lessonId: 974, lessonTitle: "تلاوة سورة التوبة (85 - 96)" },
  { start: 97, end: 108, lessonId: 975, lessonTitle: "تلاوة سورة التوبة (97 - 108)" },
  { start: 109, end: 120, lessonId: 976, lessonTitle: "تلاوة سورة التوبة (109 - 120)" },
  { start: 121, end: 129, lessonId: 977, lessonTitle: "تلاوة سورة التوبة (121 - 129)" },
]);

const RUM_AYAT = buildSurahAyat(
  30,
  [{ start: 17, end: 27, lessonId: 3001, lessonTitle: "سورة الروم (17 - 27): آيات الله في الأنفس والآفاق" }],
  17,
  27
);

export const QURAN_SURAHS_META: QuranSurahMeta[] = [
  // الصف التاسع - الحفظ والتفسير
  {
    surahNumber: 36,
    name: "سورة يس",
    englishName: "Surah Ya-Sin",
    grade: 9,
    semester: 1,
    category: "حفظ وتفسير",
    ayatCount: YASIN_AYAT.length,
    revelationType: "مكية",
    description: "مقرر الحفظ والتفسير الكامل للفصل الأول - الصف التاسع الأساسي (الآيات 1 - 83).",
    lessonRange: "الآيات 1 - 83 (كاملة)",
  },
  {
    surahNumber: 31,
    name: "سورة لقمان",
    englishName: "Surah Luqman",
    grade: 9,
    semester: 2,
    category: "حفظ وتفسير",
    ayatCount: LUQMAN_AYAT.length,
    revelationType: "مكية",
    description: "مقرر الحفظ والتفسير الكامل للفصل الثاني - الصف التاسع الأساسي (الآيات 1 - 34).",
    lessonRange: "الآيات 1 - 34 (كاملة)",
  },
  {
    surahNumber: 25,
    name: "سورة الفرقان (عباد الرحمن)",
    englishName: "Surah Al-Furqan (Ibad Al-Rahman)",
    grade: 9,
    semester: 1,
    category: "حفظ وتفسير",
    ayatCount: FURQAN_IBAD_AYAT.length,
    revelationType: "مكية",
    description: "آيات صفات عباد الرحمن المقررة للحفظ والفهم في الصف التاسع (الآيات 63 - 77).",
    lessonRange: "الآيات 63 - 77",
  },
  {
    surahNumber: 49,
    name: "سورة الحجرات",
    englishName: "Surah Al-Hujurat",
    grade: 9,
    semester: 2,
    category: "حفظ وتفسير",
    ayatCount: HUJURAT_AYAT.length,
    revelationType: "مدنية",
    description: "سورة الآداب والأخلاق الاجتماعية المقررة في التعليم الأساسي (الآيات 1 - 18).",
    lessonRange: "الآيات 1 - 18 (كاملة)",
  },
  // الصف التاسع - سور التلاوة والتجويد (الفصل الأول والثاني)
  {
    surahNumber: 12,
    name: "سورة يوسف",
    englishName: "Surah Yusuf",
    grade: 9,
    semester: 1,
    category: "تلاوة وتجويد",
    ayatCount: YUSUF_AYAT.length,
    revelationType: "مكية",
    description: "مقرر التلاوة والتطبيقات التجويدية للفصل الأول - الصف التاسع (الآيات 1 - 111).",
    lessonRange: "الآيات 1 - 111 (كاملة)",
  },
  {
    surahNumber: 13,
    name: "سورة الرعد",
    englishName: "Surah Ar-Ra'd",
    grade: 9,
    semester: 1,
    category: "تلاوة وتجويد",
    ayatCount: RAD_AYAT.length,
    revelationType: "مدنية",
    description: "مقرر التلاوة والتطبيقات التجويدية للفصل الأول - الصف التاسع (الآيات 1 - 43).",
    lessonRange: "الآيات 1 - 43 (كاملة)",
  },
  {
    surahNumber: 14,
    name: "سورة إبراهيم",
    englishName: "Surah Ibrahim",
    grade: 9,
    semester: 1,
    category: "تلاوة وتجويد",
    ayatCount: IBRAHIM_AYAT.length,
    revelationType: "مكية",
    description: "مقرر التلاوة والتطبيقات التجويدية للفصل الأول - الصف التاسع (الآيات 1 - 52).",
    lessonRange: "الآيات 1 - 52 (كاملة)",
  },
  {
    surahNumber: 15,
    name: "سورة الحجر",
    englishName: "Surah Al-Hijr",
    grade: 9,
    semester: 2,
    category: "تلاوة وتجويد",
    ayatCount: HIJR_AYAT.length,
    revelationType: "مكية",
    description: "مقرر التلاوة والتطبيقات التجويدية للفصل الثاني - الصف التاسع (الآيات 1 - 99).",
    lessonRange: "الآيات 1 - 99 (كاملة)",
  },
  {
    surahNumber: 16,
    name: "سورة النحل",
    englishName: "Surah An-Nahl",
    grade: 9,
    semester: 2,
    category: "تلاوة وتجويد",
    ayatCount: NAHL_AYAT.length,
    revelationType: "مكية",
    description: "مقرر التلاوة (سورة النعم) للفصل الثاني - الصف التاسع (الآيات 1 - 128).",
    lessonRange: "الآيات 1 - 128 (كاملة)",
  },
  // الصف الثالث الثانوي - الحفظ والتفسير والتلاوة
  {
    surahNumber: 24,
    name: "سورة النور",
    englishName: "Surah An-Nur",
    grade: 12,
    semester: 1,
    category: "حفظ وتفسير",
    ayatCount: NUR_AYAT.length,
    revelationType: "مدنية",
    description: "مقرر الحفظ والتفسير الكامل للصف الثالث الثانوي - المنهج اليمني (الآيات 1 - 64).",
    lessonRange: "الآيات 1 - 64 (كاملة)",
  },
  {
    surahNumber: 9,
    name: "سورة التوبة",
    englishName: "Surah At-Tawbah",
    grade: 12,
    semester: 2,
    category: "تلاوة وتجويد",
    ayatCount: TAWBAH_AYAT.length,
    revelationType: "مدنية",
    description: "مقرر التلاوة الكامل للصف الثالث الثانوي - الوحدة الرابعة (الآيات 1 - 129).",
    lessonRange: "الآيات 1 - 129 (كاملة)",
  },
  {
    surahNumber: 30,
    name: "سورة الروم (آيات التفكر)",
    englishName: "Surah Ar-Rum",
    grade: 12,
    semester: 2,
    category: "حفظ وتفسير",
    ayatCount: RUM_AYAT.length,
    revelationType: "مكية",
    description: "آيات التفكر في الكون والأنفس المقررة للصف الثالث الثانوي (الآيات 17 - 27).",
    lessonRange: "الآيات 17 - 27",
  },
];

const SURAH_AYAT_MAP: Record<number, QuranAyahItem[]> = {
  36: YASIN_AYAT,
  31: LUQMAN_AYAT,
  25: FURQAN_IBAD_AYAT,
  49: HUJURAT_AYAT,
  12: YUSUF_AYAT,
  13: RAD_AYAT,
  14: IBRAHIM_AYAT,
  15: HIJR_AYAT,
  16: NAHL_AYAT,
  24: NUR_AYAT,
  9: TAWBAH_AYAT,
  30: RUM_AYAT,
};

function getAyahAudioUrl(surahNum: number, ayahNum: number, reciterId: string): string {
  const reciter = RECITERS.find((r) => r.id === reciterId) || RECITERS[0];
  const s = String(surahNum).padStart(3, "0");
  const a = String(ayahNum).padStart(3, "0");
  return `${reciter.baseUrl}/${s}${a}.mp3`;
}

// =================================================================
// 3. محادثات اللغة الإنجليزية الكاملة للفصلين (الصف التاسع والثالث الثانوي)
// =================================================================

export interface EnglishDialogueTurn {
  speaker: string;
  speakerRole: string;
  text: string;
  arabicTranslation: string;
  accent?: "en-GB" | "en-US";
}

export interface EnglishDialogue {
  id: string;
  grade: 9 | 12;
  semester: 1 | 2;
  bookType: "Pupil's Book" | "Work Book";
  unit: string;
  title: string;
  arabicTitle: string;
  lessonId?: number;
  description: string;
  turns: EnglishDialogueTurn[];
}

export const ENGLISH_DIALOGUES: EnglishDialogue[] = [
  // ===============================================================
  // الصف التاسع الأساسي - الفصل الأول (Units 1 - 4)
  // ===============================================================
  {
    id: "eng-g9-u1-presents",
    grade: 9,
    semester: 1,
    bookType: "Pupil's Book",
    unit: "Unit 1: Revision",
    title: "Presents from London",
    arabicTitle: "هدايا من لندن (الوحدة الأولى)",
    lessonId: 536,
    description: "محادثة استقبال الهدايا والحديث عن الأشياء المفضلة ومراجعة الأزمنة الأساسية.",
    turns: [
      { speaker: "Fatima", speakerRole: "الأخت", text: "Welcome back from London, Tariq! How was your flight?", arabicTranslation: "أهلاً بعودتك من لندن يا طارق! كيف كانت رحلتك الجوية؟", accent: "en-GB" },
      { speaker: "Tariq", speakerRole: "الأخ", text: "It was wonderful, thank you! Look, I brought some nice presents for everyone in the family.", arabicTranslation: "كانت رائعة، شكراً لكِ! انظري، لقد أحضرت بعض الهدايا الجميلة للجميع في العائلة.", accent: "en-GB" },
      { speaker: "Fatima", speakerRole: "الأخت", text: "Oh, how exciting! What did you buy for our little brother Ali?", arabicTranslation: "يا إلهي، كم هذا مثير! ماذا اشتريت لأخينا الصغير علي؟", accent: "en-GB" },
      { speaker: "Tariq", speakerRole: "الأخ", text: "I bought him a red model London bus and a colourful picture book about famous places.", arabicTranslation: "اشتريت له نموذجاً أحمر لحافلة لندن وكتاب صور ملوناً عن الأماكن المشهورة.", accent: "en-GB" },
      { speaker: "Fatima", speakerRole: "الأخت", text: "He is going to love it! And what is inside that small blue box?", arabicTranslation: "سيحبها كثيراً! وماذا يوجد داخل ذلك الصندوق الأزرق الصغير؟", accent: "en-GB" },
      { speaker: "Tariq", speakerRole: "الأخ", text: "That one is for you, Fatima. It is a silver watch with a dark blue strap.", arabicTranslation: "ذلك الصندوق لكِ يا فاطمة. إنها ساعة فضية بحزام أزرق داكن.", accent: "en-GB" },
    ],
  },
  {
    id: "eng-g9-u2-plans",
    grade: 9,
    semester: 1,
    bookType: "Pupil's Book",
    unit: "Unit 2: Describing & Making Plans",
    title: "Arranging to Meet & Describing People",
    arabicTitle: "ترتيب موعد ووصف الأشخاص (الوحدة الثانية)",
    lessonId: 545,
    description: "محادثة وصف المظهر الخارجي وترتيب المواعيد واستخدام صيغة (going to) للخطط المستقبلية.",
    turns: [
      { speaker: "Hassan", speakerRole: "صديق", text: "Hi Saleh! Are you free tomorrow afternoon? I am going to visit the new library.", arabicTranslation: "مرحباً صالح! هل أنت متفرغ غداً بعد الظهر؟ سأزور المكتبة الجديدة.", accent: "en-GB" },
      { speaker: "Saleh", speakerRole: "صديق", text: "Yes, I'd love to come! What time shall we meet outside the school gate?", arabicTranslation: "نعم، يسعدني أن آتي! في أي وقت نلتقي أمام بوابة المدرسة؟", accent: "en-GB" },
      { speaker: "Hassan", speakerRole: "صديق", text: "Let's meet at half past three. My cousin Nabil is going to join us too.", arabicTranslation: "لنلتقِ الساعة الثالثة والنصف. ابن عمي نبيل سينضم إلينا أيضاً.", accent: "en-GB" },
      { speaker: "Saleh", speakerRole: "صديق", text: "I haven't met Nabil before. What does he look like?", arabicTranslation: "لم أقابل نبيل من قبل. كيف يبدو شكله؟", accent: "en-GB" },
      { speaker: "Hassan", speakerRole: "صديق", text: "He is quite tall and slim, with short black hair and glasses. He always carries a green backpack.", arabicTranslation: "إنه طويل ونحيف نوعاً ما، شعره أسود قصير ويرتدي نظارات، ودائماً يحمل حقيبة ظهر خضراء.", accent: "en-GB" },
      { speaker: "Saleh", speakerRole: "صديق", text: "Great! I'll recognize him easily. See you both at three thirty!", arabicTranslation: "رائع! سأتعرف عليه بسهولة. أراكما في الثالثة والنصف!", accent: "en-GB" },
    ],
  },
  {
    id: "eng-g9-u3-weather",
    grade: 9,
    semester: 1,
    bookType: "Pupil's Book",
    unit: "Unit 3: Other Countries",
    title: "The Weather in Yemen & Comparing Countries",
    arabicTitle: "الطقس في اليمن ومقارنة البلدان (الوحدة الثالثة)",
    lessonId: 553,
    description: "محادثة عن فصول السنة وتنوع المناخ في اليمن والمقارنة بين الدول باستخدام صيغ المقارنة.",
    turns: [
      { speaker: "Yuki", speakerRole: "صديق ياباني", text: "What is the weather like in Yemen during the summer months, Fuad?", arabicTranslation: "كيف يكون الطقس في اليمن خلال أشهر الصيف يا فؤاد؟", accent: "en-GB" },
      { speaker: "Fuad", speakerRole: "طالب يمني", text: "It depends on where you go! On the coast in Aden and Hodeidah, it is very hot and humid.", arabicTranslation: "يعتمد الأمر على المكان! على الساحل في عدن والحديدة يكون حاراً جداً ورطباً.", accent: "en-GB" },
      { speaker: "Yuki", speakerRole: "صديق ياباني", text: "What about the mountains, like Sana'a and Ibb?", arabicTranslation: "وماذا عن الجبال، مثل صنعاء وإب؟", accent: "en-GB" },
      { speaker: "Fuad", speakerRole: "طالب يمني", text: "The mountains are much cooler than the coast. In Ibb, it rains a lot in summer and the hills turn completely green!", arabicTranslation: "الجبال أبرد بكثير من الساحل. وفي إب تهطل الأمطار بغزارة في الصيف وتتحول التلال إلى اللون الأخضر بالكامل!", accent: "en-GB" },
      { speaker: "Yuki", speakerRole: "صديق ياباني", text: "That sounds amazing! Japan is wetter than Yemen in spring, and it snows heavily in northern Japan in winter.", arabicTranslation: "يبدو ذلك رائعاً! اليابان أكثر رطوبة ومطراً من اليمن في الربيع، وتتساقط الثلوج بكثافة في شمال اليابان شتاءً.", accent: "en-GB" },
    ],
  },
  {
    id: "eng-g9-u4-japan",
    grade: 9,
    semester: 1,
    bookType: "Pupil's Book",
    unit: "Unit 4: Visiting Japan",
    title: "Fuad Meets Yuki in Japan",
    arabicTitle: "فؤاد يلتقي يوكي في مطار طوكيو (الوحدة الرابعة)",
    lessonId: 564,
    description: "محادثة السفر بالطائرة ولقاء الصديق الياباني يوكي والتعرف على العادات اليابانية.",
    turns: [
      { speaker: "Yuki", speakerRole: "يوكي", text: "Excuse me, are you Fuad from Yemen?", arabicTranslation: "عفواً، هل أنت فؤاد القادم من اليمن؟", accent: "en-GB" },
      { speaker: "Fuad", speakerRole: "فؤاد", text: "Yes, I am! And you must be Yuki! I recognized you from your photograph.", arabicTranslation: "نعم، أنا هو! وأنت بالتأكيد يوكي! لقد تعرفت عليك من صورتك.", accent: "en-GB" },
      { speaker: "Yuki", speakerRole: "يوكي", text: "Welcome to Tokyo! Please meet my father, Mr. Ono. He drove us here to pick you up.", arabicTranslation: "أهلاً بك في طوكيو! تفضل بالتعرف على والدي السيد أونو، لقد أوصلنا بالسيارة لاستقبالك.", accent: "en-GB" },
      { speaker: "Mr. Ono", speakerRole: "والد يوكي", text: "How do you do, Fuad? We are very happy to have you as our guest in Japan.", arabicTranslation: "كيف حالك يا فؤاد؟ نحن سعداء جداً باستضافتك في اليابان.", accent: "en-GB" },
      { speaker: "Fuad", speakerRole: "فؤاد", text: "How do you do, Mr. Ono? Thank you so much. Everything here looks so modern and clean!", arabicTranslation: "تشرفنا يا سيد أونو، شكراً جزيلاً لكم. كل شيء هنا يبدو حديثاً ونظيفاً للغاية!", accent: "en-GB" },
    ],
  },

  // ===============================================================
  // الصف التاسع الأساسي - الفصل الثاني (Units 5 - 8)
  // ===============================================================
  {
    id: "eng-g9-u5-safety",
    grade: 9,
    semester: 2,
    bookType: "Pupil's Book",
    unit: "Unit 5: Safety",
    title: "Road Safety & Giving Advice",
    arabicTitle: "السلامة المرورية وتقديم النصيحة (الوحدة الخامسة)",
    lessonId: 572,
    description: "محادثة الفصل الثاني حول إرشادات السلامة والتحذيرات واستخدام (always / never / should / shouldn't).",
    turns: [
      { speaker: "Father", speakerRole: "الأب", text: "Wait a minute, Sami! Before you ride your bicycle, where is your helmet?", arabicTranslation: "انتظر لحظة يا سامي! قبل أن تركب دراجتك، أين خوذة الحماية الخاصة بك؟", accent: "en-GB" },
      { speaker: "Sami", speakerRole: "الابن", text: "I'm only going to the corner shop, Dad. It's very close.", arabicTranslation: "أنا ذاهب فقط إلى الدكان القريب يا أبي، إنه قريب جداً.", accent: "en-GB" },
      { speaker: "Father", speakerRole: "الأب", text: "Accidents can happen even close to home. You should always wear a helmet and check your brakes.", arabicTranslation: "يمكن أن تقع الحوادث حتى بالقرب من المنزل. يجب أن ترتدي الخوذة دائماً وتفحص المكابح.", accent: "en-GB" },
      { speaker: "Sami", speakerRole: "الابن", text: "You're right, Dad. I'll put it on now. Should I cross at the zebra crossing?", arabicTranslation: "معك حق يا أبي، سأرتديها الآن. هل أعبر من ممر المشاة؟", accent: "en-GB" },
      { speaker: "Father", speakerRole: "الأب", text: "Yes, always look left, then right, then left again before crossing, and never ride too fast.", arabicTranslation: "نعم، انظر دائماً يساراً ثم يميناً ثم يساراً قبل العبور، ولا تقد بسرعة زائدة أبداً.", accent: "en-GB" },
    ],
  },
  {
    id: "eng-g9-u6-emergency",
    grade: 9,
    semester: 2,
    bookType: "Pupil's Book",
    unit: "Unit 6: Helping Others",
    title: "What to Do in an Emergency & Helping Others",
    arabicTitle: "التصرف في الطوارئ ومساعدة الآخرين (الوحدة السادسة)",
    lessonId: 579,
    description: "محادثة الفصل الثاني حول الإسعافات الأولية والتعامل الهادئ مع الحالات الطارئة.",
    turns: [
      { speaker: "Nurse", speakerRole: "الممرضة", text: "Hello, emergency clinic. How can I help you today?", arabicTranslation: "مرحباً، عيادة الطوارئ. كيف يمكنني مساعدتك اليوم؟", accent: "en-GB" },
      { speaker: "Amina", speakerRole: "أمينة", text: "My little brother burned his hand slightly with hot tea. What should we do first?", arabicTranslation: "أخي الصغير أصيب بحرق بسيط في يده من الشاي الساخن. ماذا يجب أن نفعل أولاً؟", accent: "en-GB" },
      { speaker: "Nurse", speakerRole: "الممرضة", text: "Stay calm, Amina. Immediately hold his hand under cool running water for ten minutes.", arabicTranslation: "ابقي هادئة يا أمينة. ضعي يده فوراً تحت ماء بارد جارٍ لمدة عشر دقائق.", accent: "en-GB" },
      { speaker: "Amina", speakerRole: "أمينة", text: "Should we put butter or oil on the burn?", arabicTranslation: "هل نضع زبدة أو زيتاً على الحرق؟", accent: "en-GB" },
      { speaker: "Nurse", speakerRole: "الممرضة", text: "No! Never put oil or butter on a burn. Just cover it gently with a clean bandage and bring him to the clinic.", arabicTranslation: "لا! لا تضعوا زيتاً أو زبدة على الحرق أبداً. غطّوه بلطف بضمادة نظيفة وأحضروه إلى العيادة.", accent: "en-GB" },
    ],
  },
  {
    id: "eng-g9-u7-communications",
    grade: 9,
    semester: 2,
    bookType: "Pupil's Book",
    unit: "Unit 7: Communications",
    title: "Sending a Letter & Modern Communications",
    arabicTitle: "إرسال الرسائل ووسائل التواصل (الوحدة السابعة)",
    lessonId: 586,
    description: "محادثة الفصل الثاني حول إرسال الرسائل بالبريد ومقارنة وسائل التواصل الحديثة والقديمة.",
    turns: [
      { speaker: "Nadia", speakerRole: "نادية", text: "Good morning. I'd like to send this airmail letter to my friend in England, please.", arabicTranslation: "صباح الخير. أود إرسال هذه الرسالة بالبريد الجوي إلى صديقتي في إنجلترا من فضلك.", accent: "en-GB" },
      { speaker: "Clerk", speakerRole: "موظف البريد", text: "Good morning! Let me weigh the envelope first. Have you written the full address and postcode clearly?", arabicTranslation: "صباح الخير! دعيني أزن الظرف أولاً. هل كتبتِ العنوان الكامل والرمز البريدي بوضوح؟", accent: "en-GB" },
      { speaker: "Nadia", speakerRole: "نادية", text: "Yes, I checked it twice. How long will it take to arrive in London?", arabicTranslation: "نعم، راجعته مرتين. كم سيستغرق وصولها إلى لندن؟", accent: "en-GB" },
      { speaker: "Clerk", speakerRole: "موظف البريد", text: "By airmail, it usually takes about five to seven days. Here are your stamps.", arabicTranslation: "بالبريد الجوي تستغرق عادة من خمسة إلى سبعة أيام. تفضلي طوابعك البريدية.", accent: "en-GB" },
      { speaker: "Nadia", speakerRole: "نادية", text: "Thank you very much! Even with emails today, receiving a real handwritten letter feels special.", arabicTranslation: "شكراً جزيلاً! حتى مع وجود البريد الإلكتروني اليوم، يظل استلام رسالة مكتوبة باليد أمراً مميزاً.", accent: "en-GB" },
    ],
  },
  {
    id: "eng-g9-u8-medals",
    grade: 9,
    semester: 2,
    bookType: "Pupil's Book",
    unit: "Unit 8: Winning Medals",
    title: "The School Games & Winning Medals",
    arabicTitle: "المسابقات المدرسية والفوز بالميداليات (الوحدة الثامنة)",
    lessonId: 595,
    description: "محادثة الفصل الثاني حول الرياضة المدرسية والروح الرياضية وتبادل التهاني بالفوز.",
    turns: [
      { speaker: "Coach", speakerRole: "المدرب", text: "Congratulations, Omar! You ran the 400-metre race faster than anyone else today!", arabicTranslation: "مبارك يا عمر! لقد ركضت سباق 400 متر أسرع من أي شخص آخر اليوم!", accent: "en-GB" },
      { speaker: "Omar", speakerRole: "عمر", text: "Thank you, Coach! I trained every morning for two months to win the gold medal.", arabicTranslation: "شكراً لك يا مدرب! لقد تدربت كل صباح لمدة شهرين للفوز بالميدالية الذهبية.", accent: "en-GB" },
      { speaker: "Tariq", speakerRole: "طارق", text: "Well done, Omar! I came second and won the silver medal. That last hundred metres was so close!", arabicTranslation: "أحسنت يا عمر! لقد جئت ثانياً وفزت بالميدالية الفضية. كانت آخر مئة متر متقاربة جداً!", accent: "en-GB" },
      { speaker: "Omar", speakerRole: "عمر", text: "You ran brilliantly too, Tariq! The most important thing in the school games is fair play and teamwork.", arabicTranslation: "أنت أيضاً ركضت ببراعة يا طارق! أهم شيء في الألعاب المدرسية هو اللعب النظيف وروح الفريق.", accent: "en-GB" },
    ],
  },

  // ===============================================================
  // الصف الثالث الثانوي - الفصل الأول (Units 1 - 3: Pupil's Book & Work Book)
  // ===============================================================
  {
    id: "eng-g12-u1-architecture",
    grade: 12,
    semester: 1,
    bookType: "Pupil's Book",
    unit: "Unit 1: Describing Things",
    title: "Yemeni Architecture: Tower Houses and Qamariyahs",
    arabicTitle: "العمارة اليمنية: البيوت البرجية والقمريات (كتاب الطالب - وحدة 1)",
    description: "محادثة متقدمة حول وصف المواد والأشكال في العمارة اليمنية الفريدة بصنعاء القديمة وشبام.",
    turns: [
      { speaker: "Architect", speakerRole: "مهندس معماري", text: "Look closely at the traditional tower houses of Old Sana'a. What strikes you most about their design?", arabicTranslation: "انظر بدقة إلى البيوت البرجية التقليدية في صنعاء القديمة. ما أكثر ما يلفت نظرك في تصميمها؟", accent: "en-GB" },
      { speaker: "Student", speakerRole: "طالب ثالث ثانوي", text: "The contrast between the dark basalt stone at the base and the baked red brick decorated with white gypsum.", arabicTranslation: "التباين بين حجر البازلت الداكن في القاعدة والآجر الأحمر المزخرف بالجص الأبيض.", accent: "en-GB" },
      { speaker: "Architect", speakerRole: "مهندس معماري", text: "Precisely. And those semi-circular stained-glass windows above the wooden shutters are called Qamariyahs.", arabicTranslation: "بالضبط. وتلك النوافذ نصف الدائرية ذات الزجاج الملون فوق النوافذ الخشبية تسمى القمريات.", accent: "en-GB" },
      { speaker: "Student", speakerRole: "طالب ثالث ثانوي", text: "They filter the bright mountain sunlight into vibrant patterns while keeping the rooms naturally cool.", arabicTranslation: "إنها تصفي ضوء الشمس الجبلي الساطع إلى أنماط زاهية بينما تحافظ على برودة الغرف بشكل طبيعي.", accent: "en-GB" },
    ],
  },
  {
    id: "eng-g12-u1-wb-crafts",
    grade: 12,
    semester: 1,
    bookType: "Work Book",
    unit: "Unit 1 (Workbook): Describing Materials",
    title: "Traditional Crafts & Materials in Old Sana'a",
    arabicTitle: "الحرف التقليدية والمواد في سوق صنعاء (كتاب التمارين - وحدة 1)",
    description: "محادثة تطبيقية من كتاب التمارين حول وصف المواد (نحاس، فضة، طين، خشب) وخصائصها.",
    turns: [
      { speaker: "Visitor", speakerRole: "زائر", text: "Excuse me, what is this round silver tray made of? It feels very solid and heavy.", arabicTranslation: "عفواً، ممّ صُنعت هذه الصينية الدائرية؟ تبدو صلبة وثقيلة جداً.", accent: "en-GB" },
      { speaker: "Craftsman", speakerRole: "حرفي يمني", text: "It is hand-engraved copper coated with silver. Notice the delicate geometric patterns along the rim.", arabicTranslation: "إنها نحاس منقوش يدوياً ومطلي بالفضة. لاحظ الزخارف الهندسية الدقيقة على الحافة.", accent: "en-GB" },
      { speaker: "Visitor", speakerRole: "زائر", text: "And what about these smooth red clay pots next to them? Are they used for cooling water?", arabicTranslation: "وماذا عن هذه الأواني الفخارية الحمراء الملساء بجانبها؟ هل تُستخدم لتبريد الماء؟", accent: "en-GB" },
      { speaker: "Craftsman", speakerRole: "حرفي يمني", text: "Yes! Because the clay is slightly porous, water evaporates gently through it and stays refreshingly cool.", arabicTranslation: "نعم! لأن الطين مسامي قليلاً، يتبخر الماء بلطف من خلاله ويبقى بارداً ومنعشاً.", accent: "en-GB" },
    ],
  },
  {
    id: "eng-g12-u2-reporting",
    grade: 12,
    semester: 1,
    bookType: "Pupil's Book",
    unit: "Unit 2: Reporting Events",
    title: "International Emergency Response: The Red Crescent",
    arabicTitle: "تغطية إخبارية: عمليات الإغاثة والهلال الأحمر (كتاب الطالب - وحدة 2)",
    description: "محادثة صحفية لتدريب طلاب ثالث ثانوي على الكلام المنقول (Reported Speech) ونقل الأخبار.",
    turns: [
      { speaker: "Reporter", speakerRole: "مراسل صحفي", text: "Can you tell our listeners how the relief operation began after the heavy rains last night?", arabicTranslation: "هل يمكنك إخبار مستمعينا كيف بدأت عملية الإغاثة بعد الأمطار الغزيرة الليلة الماضية؟", accent: "en-GB" },
      { speaker: "Coordinator", speakerRole: "منسق الهلال الأحمر", text: "Within thirty minutes of the alert, our volunteer teams were dispatched with medical supplies and blankets.", arabicTranslation: "خلال ثلاثين دقيقة من البلاغ، تم إرسال فرق المتطوعين ومعهم الإمدادات الطبية والبطانيات.", accent: "en-GB" },
      { speaker: "Reporter", speakerRole: "مراسل صحفي", text: "What did the local doctors report about the condition of the affected families?", arabicTranslation: "ماذا أفاد الأطباء المحليون بشأن حالة الأسر المتضررة؟", accent: "en-GB" },
      { speaker: "Coordinator", speakerRole: "منسق الهلال الأحمر", text: "They confirmed that everyone had been safely evacuated and that clean drinking water had already arrived.", arabicTranslation: "أكدوا أنه تم إجلاء الجميع بأمان وأن مياه الشرب النظيفة قد وصلت بالفعل.", accent: "en-GB" },
    ],
  },
  {
    id: "eng-g12-u2-wb-news",
    grade: 12,
    semester: 1,
    bookType: "Work Book",
    unit: "Unit 2 (Workbook): News & Interviews",
    title: "Reporting a Flood Rescue & Community Help",
    arabicTitle: "تقرير إنقاذ سيول وتعاون المجتمع (كتاب التمارين - وحدة 2)",
    description: "حوار تطبيقي حول صياغة التقارير الإخبارية واستخدام المبني للمجهول في الزمن الماضي.",
    turns: [
      { speaker: "Editor", speakerRole: "محرر أخبار", text: "Did you interview the eyewitnesses from the valley before writing your news report?", arabicTranslation: "هل أجريت مقابلة مع شهود العيان في الوادي قبل كتابة تقريرك الإخباري؟", accent: "en-GB" },
      { speaker: "Journalist", speakerRole: "صحفي", text: "Yes, the farmer told me that the flash flood had risen quickly, so neighbours immediately helped move the livestock.", arabicTranslation: "نعم، أخبرني المزارع أن السيل ارتفع بسرعة، فهبّ الجيران فوراً للمساعدة في إنقاذ المواشي.", accent: "en-GB" },
      { speaker: "Editor", speakerRole: "محرر أخبار", text: "That shows remarkable solidarity. Make sure the headline highlights how the road was reopened before dawn.", arabicTranslation: "هذا يُظهر تكافلاً رائعاً. تأكد من أن العنوان يبرز كيف أُعيد فتح الطريق قبل الفجر.", accent: "en-GB" },
    ],
  },
  {
    id: "eng-g12-u3-job",
    grade: 12,
    semester: 1,
    bookType: "Pupil's Book",
    unit: "Unit 3: Looking for a Job",
    title: "Job Interview: Civil Engineer for Marib Project",
    arabicTitle: "مقابلة عمل: مهندس لمشروع ري مأرب (كتاب الطالب - وحدة 3)",
    description: "محادثة مقابلة وظيفية احترافية ومفردات المؤهلات والمهارات المستقبلية.",
    turns: [
      { speaker: "Interviewer", speakerRole: "مدير التوظيف", text: "Good morning, Khaled. Thank you for applying. Why are you interested in our agricultural engineering project?", arabicTranslation: "صباح الخير يا خالد. شكراً لتقديمك. لماذا أنت مهتم بمشروعنا في الهندسة الزراعية؟", accent: "en-GB" },
      { speaker: "Khaled", speakerRole: "خريج هندسة", text: "Good morning. I graduated in civil engineering and focused my research on modern drip irrigation systems for Yemen.", arabicTranslation: "صباح الخير. تخرجت في الهندسة المدنية وركزت بحثي على أنظمة الري بالتنقيط الحديثة لليمن.", accent: "en-GB" },
      { speaker: "Interviewer", speakerRole: "مدير التوظيف", text: "That's directly relevant. Are you comfortable leading field teams in rural areas?", arabicTranslation: "هذا مرتبط مباشرة بعملنا. هل تجد راحة في قيادة الفرق الميدانية في المناطق الريفية؟", accent: "en-GB" },
      { speaker: "Khaled", speakerRole: "خريج هندسة", text: "Absolutely. I completed two summer internships on site and speak both Arabic and English fluently.", arabicTranslation: "بالتأكيد. لقد أتممت تدريبين صيفيين في الموقع وأتحدث العربية والإنجليزية بطلاقة.", accent: "en-GB" },
    ],
  },
  {
    id: "eng-g12-u3-wb-career",
    grade: 12,
    semester: 1,
    bookType: "Work Book",
    unit: "Unit 3 (Workbook): Career Plans & CV",
    title: "Career Advice: Preparing a CV & Future Goals",
    arabicTitle: "التوجيه المهني وإعداد السيرة الذاتية (كتاب التمارين - وحدة 3)",
    description: "محادثة من كتاب التمارين حول كتابة السيرة الذاتية واختيار التخصص الجامعي المناسب.",
    turns: [
      { speaker: "Advisor", speakerRole: "مرشد مهني", text: "Have you decided which university faculty you want to apply for after the Grade 12 exams, Sara?", arabicTranslation: "هل قررتِ أي كلية جامعية تريدين التقديم لها بعد امتحانات الثالث الثانوي يا سارة؟", accent: "en-GB" },
      { speaker: "Sara", speakerRole: "طالبة ثالث ثانوي", text: "I love biology and chemistry, so I'm planning to study pharmacy or medicine.", arabicTranslation: "أحب الأحياء والكيمياء، لذلك أخطط لدراسة الصيدلة أو الطب.", accent: "en-GB" },
      { speaker: "Advisor", speakerRole: "مرشد مهني", text: "Both are noble careers! Start listing your academic achievements and volunteer work in a clear, concise CV.", arabicTranslation: "كلاهما مهنتان نبيـلتان! ابدئي بتدوين إنجازاتك الدراسية وعملك التطوعي في سيرة ذاتية واضحة ومختصرة.", accent: "en-GB" },
    ],
  },

  // ===============================================================
  // الصف الثالث الثانوي - الفصل الثاني (Units 4 - 6: Pupil's Book & Work Book)
  // ===============================================================
  {
    id: "eng-g12-u4-solar",
    grade: 12,
    semester: 2,
    bookType: "Pupil's Book",
    unit: "Unit 4: Tables, Flow Charts & Diagrams",
    title: "Clean Energy Revolution: Solar Power in Rural Yemen",
    arabicTitle: "الطاقة الشمسية وقراءة المخططات (كتاب الطالب - وحدة 4)",
    description: "محادثة الفصل الثاني حول تفسير الرسوم البيانية ومراحل تحويل الطاقة الشمسية.",
    turns: [
      { speaker: "Presenter", speakerRole: "مقدّم علمي", text: "As this flow chart shows, solar panels convert sunlight directly into electrical energy using silicon cells.", arabicTranslation: "كما يوضح هذا المخطط الانسيابي، تحوّل الألواح الشمسية ضوء الشمس مباشرة إلى طاقة كهربائية عبر خلايا السيليكون.", accent: "en-GB" },
      { speaker: "Engineer", speakerRole: "مهندسة طاقة", text: "Exactly. Then the inverter changes direct current into alternating current so homes and water pumps can run safely.", arabicTranslation: "بالضبط. ثم يقوم المحول بتغيير التيار المستمر إلى تيار متردد لتعمل المنازل ومضخات المياه بأمان.", accent: "en-GB" },
      { speaker: "Presenter", speakerRole: "مقدّم علمي", text: "According to the table, solar adoption in Yemeni villages has risen sharply over the last five years.", arabicTranslation: "ووفقاً للجدول، فقد ارتفع الاعتماد على الطاقة الشمسية في القرى اليمنية بشكل كبير خلال السنوات الخمس الأخيرة.", accent: "en-GB" },
    ],
  },
  {
    id: "eng-g12-u4-wb-data",
    grade: 12,
    semester: 2,
    bookType: "Work Book",
    unit: "Unit 4 (Workbook): Reading Charts & Statistics",
    title: "Analyzing Water Conservation & Agricultural Data",
    arabicTitle: "تحليل بيانات المياه والزراعة (كتاب التمارين - وحدة 4)",
    description: "محادثة الفصل الثاني من كتاب التمارين حول قراءة الإحصائيات والرسوم البيانية بلغة علمية دقيقة.",
    turns: [
      { speaker: "Teacher", speakerRole: "المعلم", text: "Look at the bar chart on page 42. Which crop uses the least amount of water per hectare?", arabicTranslation: "انظروا إلى الرسم البياني بالأعمدة في صفحة 42. أي محصول يستهلك أقل كمية ماء للهكتار الواحد؟", accent: "en-GB" },
      { speaker: "Student", speakerRole: "طالب", text: "According to the graph, Yemeni coffee trees on terraced farms use far less water than flood-irrigated crops.", arabicTranslation: "بحسب الرسم البياني، تستهلك أشجار البن اليمني في المدرجات الجبلية مياهاً أقل بكثير من المحاصيل المروية بالغمر.", accent: "en-GB" },
      { speaker: "Teacher", speakerRole: "المعلم", text: "Well observed! And when farmers switch to drip irrigation, water savings increase by nearly forty percent.", arabicTranslation: "ملاحظة ممتازة! وعندما يتحول المزارعون إلى الري بالتنقيط، يزداد توفير المياه بنحو أربعين بالمئة.", accent: "en-GB" },
    ],
  },
  {
    id: "eng-g12-u5-deduction",
    grade: 12,
    semester: 2,
    bookType: "Pupil's Book",
    unit: "Unit 5: Working Things Out",
    title: "The Missing Archaeological Manuscript: Logic & Deduction",
    arabicTitle: "المخطوطة الأثرية المفقودة: الاستنتاج المنطقي (كتاب الطالب - وحدة 5)",
    description: "محادثة الفصل الثاني حول استخدام أفعال الاستنتاج (must have / might have / can't have).",
    turns: [
      { speaker: "Curator", speakerRole: "أمين المتحف", text: "The ancient Musnad inscription copy isn't on the desk! Who could have moved it?", arabicTranslation: "نسخة نقش المسند القديم ليست على المكتب! من يمكن أن يكون قد نقلها؟", accent: "en-GB" },
      { speaker: "Assistant", speakerRole: "مساعد باحث", text: "It can't have been stolen — the security alarm never went off and the glass case is untouched.", arabicTranslation: "لا يمكن أنها سُرقت؛ جهاز الإنذار لم ينطلق أبداً والخزانة الزجاجية لم تُلمس.", accent: "en-GB" },
      { speaker: "Curator", speakerRole: "أمين المتحف", text: "Wait! Dr. Mansour was photographing manuscripts this morning. He must have taken it to the lighting room.", arabicTranslation: "انتظر! الدكتور منصور كان يصور المخطوطات هذا الصباح. لا بد أنه أخذها إلى غرفة الإضاءة.", accent: "en-GB" },
      { speaker: "Assistant", speakerRole: "مساعد باحث", text: "You're right! Look at this note he left under the lamp — he signed it out for scanning.", arabicTranslation: "معك حق! انظر إلى هذه الملاحظة التي تركها تحت المصباح — لقد سجل استعارتها للمسح الضوئي.", accent: "en-GB" },
    ],
  },
  {
    id: "eng-g12-u5-wb-mystery",
    grade: 12,
    semester: 2,
    bookType: "Work Book",
    unit: "Unit 5 (Workbook): Solving Puzzles",
    title: "Working Things Out: The Chemistry Lab Puzzle",
    arabicTitle: "لغز مختبر الكيمياء والاستنتاج (كتاب التمارين - وحدة 5)",
    description: "حوار تطبيقي من الفصل الثاني حول التفكير التحليلي وحل الألغاز العلمية.",
    turns: [
      { speaker: "Lab Partner", speakerRole: "زميل المختبر", text: "Why didn't the blue litmus paper change colour when we dipped it into beaker B?", arabicTranslation: "لماذا لم يتغير لون ورقة تباع الشمس الزرقاء عندما غمسناها في الكأس ب؟", accent: "en-GB" },
      { speaker: "Student", speakerRole: "طالب", text: "If it stayed blue, the solution can't be an acid. It must be either neutral water or an alkali!", arabicTranslation: "إذا بقيت زرقاء، فلا يمكن أن يكون المحلول حمضاً. لا بد أنه إما ماء متعادل أو مادة قلوية!", accent: "en-GB" },
      { speaker: "Lab Partner", speakerRole: "زميل المختبر", text: "Let's test it with red litmus paper next. Look — it turned blue! So beaker B definitely contains an alkali.", arabicTranslation: "لنختبره بورقة تباع الشمس الحمراء الآن. انظر — تحولت للأزرق! إذن الكأس ب يحتوي بالتأكيد على قلوي.", accent: "en-GB" },
    ],
  },
  {
    id: "eng-g12-u6-socotra",
    grade: 12,
    semester: 2,
    bookType: "Pupil's Book",
    unit: "Unit 6: Looking Back",
    title: "Socotra Island: The Galapagos of the Indian Ocean",
    arabicTitle: "جزيرة سقطرى: لؤلؤة المحيط الهندي (كتاب الطالب - وحدة 6)",
    description: "محادثة ختامية للفصل الثاني حول التنوع البيولوجي الفريد في أرخبيل سقطرى اليمني.",
    turns: [
      { speaker: "Biologist", speakerRole: "عالمة أحياء", text: "More than a third of the plant species on Socotra Island are endemic — they grow nowhere else on Earth!", arabicTranslation: "أكثر من ثلث أنواع النباتات في جزيرة سقطرى متوطنة — أي أنها لا تنمو في أي مكان آخر على كوكب الأرض!", accent: "en-GB" },
      { speaker: "Student", speakerRole: "طالب ثالث ثانوي", text: "Especially the Dragon's Blood Tree! Its umbrella shape helps capture moisture from the sea mist.", arabicTranslation: "وخاصة شجرة دم الأخوين! شكلها المظلي يساعدها على التقاط الرطوبة من ضباب البحر.", accent: "en-GB" },
      { speaker: "Biologist", speakerRole: "عالمة أحياء", text: "Correct. That is why UNESCO listed Socotra as a World Heritage Site to protect its unique ecosystem.", arabicTranslation: "صحيح. ولهذا أدرجت اليونسكو سقطرى ضمن مواقع التراث العالمي لحماية نظامها البيئي الفريد.", accent: "en-GB" },
    ],
  },
  {
    id: "eng-g12-u6-wb-revision",
    grade: 12,
    semester: 2,
    bookType: "Work Book",
    unit: "Unit 6 (Workbook): Heritage & Revision",
    title: "Discovering Yemen's Heritage & Eco-Tourism",
    arabicTitle: "استكشاف آثار اليمن والسياحة البيئية (كتاب التمارين - وحدة 6)",
    description: "محادثة مراجعة شاملة للفصل الثاني تجمع قواعد وأفكار المنهج الوزاري للثالث الثانوي.",
    turns: [
      { speaker: "Guide", speakerRole: "مرشد سياحي", text: "Welcome to the ancient dam of Marib. Can you imagine how engineers built this masterpiece thousands of years ago?", arabicTranslation: "أهلاً بكم في سد مأرب القديم. هل تتخيلون كيف بنى المهندسون هذه التحفة قبل آلاف السنين؟", accent: "en-GB" },
      { speaker: "Student", speakerRole: "طالب ثالث ثانوي", text: "It must have required extraordinary knowledge of geometry and water management.", arabicTranslation: "لا بد أن ذلك تطلّب معرفة استثنائية بالهندسة وإدارة المياه.", accent: "en-GB" },
      { speaker: "Guide", speakerRole: "مرشد سياحي", text: "Indeed! Protecting historic landmarks and promoting eco-tourism will help share Yemen's rich heritage with the whole world.", arabicTranslation: "بالفعل! إن حماية المعالم التاريخية وتشجيع السياحة البيئية سيساعدان على تعريف العالم بتراث اليمن العريق.", accent: "en-GB" },
    ],
  },
];

// =================================================================
// 4. مسارات الـ API للمكتبة الصوتية (القرآن الكريم + محادثات الإنجليزية فقط)
// =================================================================

// 1. قائمة القراء والسور القرآنية المقررة (مع دعم تصفية ?grade=9|12 و ?semester=1|2)
audioRouter.get("/quran/surahs", (req: Request, res: Response) => {
  const gradeQuery = req.query.grade ? parseInt(req.query.grade as string, 10) : null;
  const semesterQuery = req.query.semester ? parseInt(req.query.semester as string, 10) : null;

  let surahs = QURAN_SURAHS_META;
  if (gradeQuery === 9 || gradeQuery === 12) {
    surahs = surahs.filter((s) => s.grade === gradeQuery);
  }
  if (semesterQuery === 1 || semesterQuery === 2) {
    surahs = surahs.filter((s) => s.semester === semesterQuery);
  }

  res.json({
    count: surahs.length,
    grade: gradeQuery || "all",
    semester: semesterQuery || "all",
    surahs,
    reciters: RECITERS,
  });
});

// 2. جلب آيات سورة محددة مع روابط التلاوة المباشرة
audioRouter.get("/quran/surah/:surahNumber", (req: Request, res: Response) => {
  const surahNum = parseInt(req.params.surahNumber, 10);
  const reciterId = (req.query.reciter as string) || "alafasy";
  const currentReciter = RECITERS.find((r) => r.id === reciterId) || RECITERS[0];

  const surahMeta = QURAN_SURAHS_META.find((s) => s.surahNumber === surahNum);
  const ayatList = SURAH_AYAT_MAP[surahNum];

  if (!surahMeta || !ayatList) {
    return res.status(404).json({ error: "السورة المطلوبة غير متوفرة حالياً في المنهج المضاف." });
  }

  const ayatWithAudio = ayatList.map((item) => ({
    ...item,
    surahNumber: surahNum,
    audioUrl: getAyahAudioUrl(surahNum, item.ayah, currentReciter.id),
  }));

  res.json({
    surah: surahMeta,
    reciter: currentReciter,
    allReciters: RECITERS,
    totalAyat: ayatWithAudio.length,
    ayat: ayatWithAudio,
  });
});

// 3. محادثات اللغة الإنجليزية للفصلين (مع دعم تصفية ?grade=9|12 و ?semester=1|2)
audioRouter.get("/english/dialogues", (req: Request, res: Response) => {
  const gradeQuery = req.query.grade ? parseInt(req.query.grade as string, 10) : null;
  const semesterQuery = req.query.semester ? parseInt(req.query.semester as string, 10) : null;

  let dialogues = ENGLISH_DIALOGUES;
  if (gradeQuery === 9 || gradeQuery === 12) {
    dialogues = dialogues.filter((d) => d.grade === gradeQuery);
  }
  if (semesterQuery === 1 || semesterQuery === 2) {
    dialogues = dialogues.filter((d) => d.semester === semesterQuery);
  }

  res.json({
    count: dialogues.length,
    grade: gradeQuery || "all",
    semester: semesterQuery || "all",
    subject: "english",
    dialogues,
  });
});

// 4. جلب المحتوى الصوتي المرتبط بدرس معين مباشرة (القرآن الكريم + محادثات الإنجليزية)
audioRouter.get("/lesson/:lessonId", (req: Request, res: Response) => {
  const lessonId = parseInt(req.params.lessonId, 10);
  const reciterId = (req.query.reciter as string) || "alafasy";
  const currentReciter = RECITERS.find((r) => r.id === reciterId) || RECITERS[0];

  // فحص جميع السور الـ 12 المقررة
  for (const meta of QURAN_SURAHS_META) {
    const ayatList = SURAH_AYAT_MAP[meta.surahNumber] || [];
    const matched = ayatList.filter((a) => a.lessonId === lessonId);
    if (matched.length > 0) {
      return res.json({
        type: "quran",
        title: matched[0].lessonTitle,
        surahName: meta.name,
        surahNumber: meta.surahNumber,
        reciter: currentReciter,
        allReciters: RECITERS,
        ayat: matched.map((a) => ({
          ...a,
          surahNumber: meta.surahNumber,
          audioUrl: getAyahAudioUrl(meta.surahNumber, a.ayah, currentReciter.id),
        })),
        startAyah: matched[0].ayah,
        endAyah: matched[matched.length - 1].ayah,
      });
    }
  }

  // فحص محادثات الإنجليزي
  const engDialogue = ENGLISH_DIALOGUES.find((d) => d.lessonId === lessonId);
  if (engDialogue) {
    return res.json({
      type: "english",
      dialogue: engDialogue,
    });
  }

  return res.status(404).json({
    hasAudio: false,
    message: "لا يتوفر ملف صوتي مخصص لهذا الدرس حالياً.",
  });
});

export default audioRouter;
