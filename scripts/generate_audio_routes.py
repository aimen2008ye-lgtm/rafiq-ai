# scripts/generate_audio_routes.py
import json

with open("scripts/quran_audio_verified.json", "r", encoding="utf-8") as f:
    quran = json.load(f)

# Helper to escape backticks and quotes
def esc(s):
    return s.strip().replace("\\", "\\\\").replace("`", "\\`").replace("${", "\\${")

# Build TypeScript code
ts = []
ts.append('import { Router, type Request, type Response } from "express";\n')
ts.append('const audioRouter = Router();\n\n')

ts.append('''// =================================================================
// 1. القراء المعتمدون وسيرفر الصوت EveryAyah CDN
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
    subname: "تلاوة خاشعة بلهجة الحزن والوقار",
    style: "murattal",
    baseUrl: "https://everyayah.com/data/Minshawy_Murattal_128kbps",
  },
];

export function getAyahAudioUrl(surah: number, ayah: number, reciterId = "alafasy"): string {
  const reciter = RECITERS.find((r) => r.id === reciterId) || RECITERS[0];
  const surahStr = String(surah).padStart(3, "0");
  const ayahStr = String(ayah).padStart(3, "0");
  return `${reciter.baseUrl}/${surahStr}${ayahStr}.mp3`;
}
''')

# Now add Yasin ayat (83)
# Lesson mappings for Yasin
def get_yasin_lesson(a):
    if a <= 12: return (312, "سورة يس الآيات (1 - 12): من ينتفعون بالقرآن الكريم")
    if a <= 19: return (313, "سورة يس الآيات (13 - 19): تكذيب المعرضين وتشاؤمهم بالهداة")
    if a <= 32: return (314, "سورة يس الآيات (20 - 32): موقف بطولي إيماني (حبيب النجار)")
    if a <= 44: return (315, "سورة يس الآيات (33 - 44): التفكر في آيات الكون ترسيخ للثقة بالله")
    if a <= 54: return (316, "سورة يس الآيات (45 - 54): خطورة الإعراض عن هدى الله")
    if a <= 68: return (317, "سورة يس الآيات (55 - 68): نعيم المؤمنين وجزاء المجرمين")
    if a <= 76: return (318, "سورة يس الآيات (69 - 76): نعمة القرآن ونعمة تسخير الأنعام")
    return (319, "سورة يس الآيات (77 - 83): قدرة الله المطلقة ودلائل البعث")

# Read existing Yasin from audio.ts directly or write out
print("Generating complete audio.ts routes...")
