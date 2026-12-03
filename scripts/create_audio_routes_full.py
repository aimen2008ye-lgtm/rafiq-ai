# scripts/create_audio_routes_full.py
import json

with open("scripts/quran_audio_verified.json", "r", encoding="utf-8") as f:
    quran_data = json.load(f)

# Read existing Yasin from audio.ts
with open("artifacts/api-server/src/routes/audio.ts", "r", encoding="utf-8") as f:
    orig_audio = f.read()

# Extract YASIN_AYAT block
yasin_start = orig_audio.find("export const YASIN_AYAT")
yasin_end = orig_audio.find("export const SURAHS_CATALOG")
yasin_block = orig_audio[yasin_start:yasin_end].strip()

# Build Hujurat Ayat
hujurat_list = []
for item in quran_data["hujurat"]:
    ay = item["ayah"]
    t = item["text"].strip().replace('"', '\\"')
    if ay <= 5:
        lid = 325
        ltitle = "سورة الحجرات: الآداب مع الله ورسوله (1 - 5)"
    elif ay <= 10:
        lid = 326
        ltitle = "سورة الحجرات: التثبت والإصلاح والأخوة (6 - 10)"
    else:
        lid = 327
        ltitle = "سورة الحجرات: آفات اللسان ومقاييس التفاضل (11 - 18)"
    hujurat_list.append(f'  {{ ayah: {ay}, text: "{t}", lessonId: {lid}, lessonTitle: "{ltitle}" }}')
hujurat_code = "export const HUJURAT_AYAT: Array<{\n  ayah: number;\n  text: string;\n  lessonId: number;\n  lessonTitle: string;\n}> = [\n" + ",\n".join(hujurat_list) + "\n];\n"

# Build Furqan Ibad Ayat
furqan_list = []
for item in quran_data["furqan_ibad"]:
    ay = item["ayah"]
    t = item["text"].strip().replace('"', '\\"')
    lid = 336
    ltitle = "سورة الفرقان: صفات عباد الرحمن (63 - 77)"
    furqan_list.append(f'  {{ ayah: {ay}, text: "{t}", lessonId: {lid}, lessonTitle: "{ltitle}" }}')
furqan_code = "export const FURQAN_IBAD_AYAT: Array<{\n  ayah: number;\n  text: string;\n  lessonId: number;\n  lessonTitle: string;\n}> = [\n" + ",\n".join(furqan_list) + "\n];\n"

# Build Nur Ayat
nur_list = []
for item in quran_data["nur"]:
    ay = item["ayah"]
    t = item["text"].strip().replace('"', '\\"')
    if 27 <= ay <= 29:
        lid = 954
        ltitle = "سورة النور: آداب الاستئذان لدخول البيوت (27 - 29)"
    elif 30 <= ay <= 31:
        lid = 955
        ltitle = "سورة النور: عوامل الطهر والعفة وغض البصر (30 - 31)"
    elif 32 <= ay <= 34:
        lid = 956
        ltitle = "سورة النور: الحث على الزواج والأمر بالتعفف (32 - 34)"
    elif 35 <= ay <= 40:
        lid = 957
        ltitle = "سورة النور: نور الإيمان وظلمات الكفر وآية النور (35 - 40)"
    elif 41 <= ay <= 46:
        lid = 958
        ltitle = "سورة النور: من دلائل قدرة الله في الكون والسحاب (41 - 46)"
    else:
        lid = 961
        ltitle = "سورة النور: آداب الاستئذان داخل البيوت وعورات الأوقات (58 - 61)"
    nur_list.append(f'  {{ ayah: {ay}, text: "{t}", lessonId: {lid}, lessonTitle: "{ltitle}" }}')
nur_code = "export const NUR_AYAT: Array<{\n  ayah: number;\n  text: string;\n  lessonId: number;\n  lessonTitle: string;\n}> = [\n" + ",\n".join(nur_list) + "\n];\n"

# Build Rum Ayat
rum_list = []
for item in quran_data["rum"]:
    ay = item["ayah"]
    t = item["text"].strip().replace('"', '\\"')
    lid = 1094
    ltitle = "سورة الروم: من آيات الله تعالى في الكون والأنفس (17 - 27)"
    rum_list.append(f'  {{ ayah: {ay}, text: "{t}", lessonId: {lid}, lessonTitle: "{ltitle}" }}')
rum_code = "export const RUM_AYAT: Array<{\n  ayah: number;\n  text: string;\n  lessonId: number;\n  lessonTitle: string;\n}> = [\n" + ",\n".join(rum_list) + "\n];\n"

out = []
out.append('''import { Router, type Request, type Response } from "express";

const audioRouter = Router();

// =================================================================
// 1. بيانات القرآن الكريم وقراء المصحف الشريف (EveryAyah CDN)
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
''')

out.append(yasin_block + "\n\n")
out.append(hujurat_code + "\n")
out.append(furqan_code + "\n")
out.append(nur_code + "\n")
out.append(rum_code + "\n")

out.append('''export const SURAHS_CATALOG = [
  {
    surahNumber: 36,
    name: "سورة يس",
    englishName: "Surah Ya-Sin",
    totalAyat: 83,
    type: "مكية",
    grade: 9,
    description: "قلب القرآن الكريم، سورة الحفظ والتفسير المقررة في الفصل الأول للصف التاسع الأساسي باليمن.",
    lessons: [
      { id: 312, title: "سورة يس الآيات (1 - 12)", ayatRange: [1, 12] },
      { id: 313, title: "سورة يس الآيات (13 - 19)", ayatRange: [13, 19] },
      { id: 314, title: "سورة يس الآيات (20 - 32)", ayatRange: [20, 32] },
      { id: 315, title: "سورة يس الآيات (33 - 44)", ayatRange: [33, 44] },
      { id: 316, title: "سورة يس الآيات (45 - 54)", ayatRange: [45, 54] },
      { id: 317, title: "سورة يس الآيات (55 - 68)", ayatRange: [55, 68] },
      { id: 318, title: "سورة يس الآيات (69 - 76)", ayatRange: [69, 76] },
      { id: 319, title: "سورة يس الآيات (77 - 83)", ayatRange: [77, 83] },
    ],
  },
  {
    surahNumber: 49,
    name: "سورة الحجرات",
    englishName: "Surah Al-Hujurat",
    totalAyat: 18,
    type: "مدنية",
    grade: 9,
    description: "سورة الآداب والأخلاق الإسلامية والوحدة الإيمانية المقررة في الجزء الثاني للصف التاسع الأساسي.",
    lessons: [
      { id: 325, title: "سورة الحجرات: الآداب مع الله ورسوله (1 - 5)", ayatRange: [1, 5] },
      { id: 326, title: "سورة الحجرات: التثبت والإصلاح والأخوة (6 - 10)", ayatRange: [6, 10] },
      { id: 327, title: "سورة الحجرات: آفات اللسان ومقاييس التفاضل (11 - 18)", ayatRange: [11, 18] },
    ],
  },
  {
    surahNumber: 25,
    name: "سورة الفرقان (عباد الرحمن)",
    englishName: "Surah Al-Furqan (Ibad Al-Rahman)",
    totalAyat: 15,
    type: "مكية",
    grade: 9,
    description: "آيات صفات عباد الرحمن المقررة في كتاب اللغة العربية (نصوص وتذوق) للصف التاسع الأساسي (الآيات 63 - 77).",
    lessons: [
      { id: 336, title: "عباد الرحمن (سورة الفرقان 63 - 77)", ayatRange: [63, 77] },
    ],
  },
  {
    surahNumber: 24,
    name: "سورة النور",
    englishName: "Surah An-Nur",
    totalAyat: 24,
    type: "مدنية",
    grade: 12,
    description: "سورة الحفظ والتفسير وآداب المجتمع والعفة وآية النور العظيمة المقررة للصف الثالث الثانوي.",
    lessons: [
      { id: 954, title: "سورة النور: آداب الاستئذان (27 - 29)", ayatRange: [27, 29] },
      { id: 955, title: "سورة النور: عوامل الطهر والعفة (30 - 31)", ayatRange: [30, 31] },
      { id: 956, title: "سورة النور: الحث على الزواج (32 - 34)", ayatRange: [32, 34] },
      { id: 957, title: "سورة النور: آية النور وظلمات الكفر (35 - 40)", ayatRange: [35, 40] },
      { id: 958, title: "سورة النور: دلائل قدرة الله في الكون (41 - 46)", ayatRange: [41, 46] },
      { id: 961, title: "سورة النور: عورات الأوقات والاستئذان (58 - 61)", ayatRange: [58, 61] },
    ],
  },
  {
    surahNumber: 30,
    name: "سورة الروم (آيات التفكر)",
    englishName: "Surah Ar-Rum",
    totalAyat: 11,
    type: "مكية",
    grade: 12,
    description: "آيات التفكر في الكون والنفس المقررة في كتاب القراءة والمطالعة للصف الثالث الثانوي (الآيات 17 - 27).",
    lessons: [
      { id: 1094, title: "من آيات الله تعالى (سورة الروم 17 - 27)", ayatRange: [17, 27] },
    ],
  },
];

// Helper to build Quran audio URL for EveryAyah
export function getAyahAudioUrl(surah: number, ayah: number, reciterId = "alafasy"): string {
  const reciter = RECITERS.find((r) => r.id === reciterId) || RECITERS[0];
  const surahStr = String(surah).padStart(3, "0");
  const ayahStr = String(ayah).padStart(3, "0");
  return `${reciter.baseUrl}/${surahStr}${ayahStr}.mp3`;
}
''')

# English Dialogues
out.append('''// =================================================================
// 2. محادثات ونصوص اللغة الإنجليزية (Grade 9 & Grade 12 Crescent)
// =================================================================

export interface EnglishDialogueTurn {
  speaker: string;
  avatar: string;
  text: string;
  arabicTranslation: string;
}

export interface EnglishVocabWord {
  word: string;
  phonetic: string;
  partOfSpeech: string;
  meaning: string;
  example: string;
}

export interface EnglishDialogueItem {
  id: string;
  lessonId: number;
  grade: 9 | 12;
  unit: string;
  title: string;
  topic: string;
  turns: EnglishDialogueTurn[];
  vocabulary: EnglishVocabWord[];
}

export const ENGLISH_DIALOGUES: EnglishDialogueItem[] = [
  // --- Grade 9 Crescent 3 Dialogues ---
  {
    id: "eng-g9-u1-presents",
    lessonId: 536,
    grade: 9,
    unit: "Unit 1: Revision & Communication",
    title: "Presents from London",
    topic: "Visiting relatives, welcoming travelers, and choosing appropriate cultural gifts.",
    turns: [
      { speaker: "Muna", avatar: "👩", text: "Welcome back, Fatimah! How was your trip to London?", arabicTranslation: "أهلاً بعودتك يا فاطمة! كيف كانت رحلتكِ إلى لندن؟" },
      { speaker: "Fatimah", avatar: "🧕", text: "It was wonderful, thank you! London is a huge and exciting city, but I really missed Yemen.", arabicTranslation: "كانت رائعة جداً، شكراً لكِ! لندن مدينة ضخمة ومثيرة، لكنني اشتقت لليمن حقاً." },
      { speaker: "Muna", avatar: "👩", text: "Did you buy any souvenirs for your family and friends?", arabicTranslation: "هل اشتريتِ أي هدايا تذكارية لعائلتكِ وصديقاتكِ؟" },
      { speaker: "Fatimah", avatar: "🧕", text: "Yes, I did! Look at this miniature Big Ben for my brother, and I got a beautiful woolen scarf for my mother.", arabicTranslation: "نعم فعلت! انظري إلى هذا المجسم الصغير لساعة بيغ بن لأخي، واشتريت وشاحاً صوفياً جميلاً لأمي." },
      { speaker: "Muna", avatar: "👩", text: "That is so thoughtful of you! How about getting something for your teacher Mrs. Maryam?", arabicTranslation: "هذا لطف كبير منكِ! وما رأيكِ في إهداء شيء لمعلمتكِ الأستاذة مريم؟" },
      { speaker: "Fatimah", avatar: "🧕", text: "I bought her an English-Arabic illustrated dictionary. I hope she likes it!", arabicTranslation: "لقد اشتريتُ لها معجماً مصوّراً إنجليزياً-عربياً. آمل أن ينال إعجابها!" },
    ],
    vocabulary: [
      { word: "Souvenir", phonetic: "/ˌsuːvəˈnɪər/", partOfSpeech: "noun", meaning: "هدية تذكارية", example: "I bought a silver dagger as a Yemeni souvenir." },
      { word: "Miniature", phonetic: "/ˈmɪnətʃər/", partOfSpeech: "adjective", meaning: "مُجسّم مُصغّر", example: "He has a miniature model of Shibam city." },
      { word: "Thoughtful", phonetic: "/ˈθɔːtfəl/", partOfSpeech: "adjective", meaning: "مُراعٍ للآخرين / لطيف", example: "It was thoughtful of you to remember my birthday." },
      { word: "Illustrated", phonetic: "/ˈɪləstreɪtɪd/", partOfSpeech: "adjective", meaning: "مُصوّر / مُزَيّن بالرسومات", example: "Our Grade 9 textbook is richly illustrated." },
    ],
  },
  {
    id: "eng-g9-u2-health",
    lessonId: 545,
    grade: 9,
    unit: "Unit 2: Health and Nutrition",
    title: "At the Health Clinic: Doctor's Advice",
    topic: "Healthy habits, balanced diet, and avoiding junk food.",
    turns: [
      { speaker: "Doctor", avatar: "👨‍⚕️", text: "Good morning, Tariq. You look pale today. What is troubling you?", arabicTranslation: "صباح الخير يا طارق. تبدو شاحباً اليوم. ما الذي يُتعبك؟" },
      { speaker: "Tariq", avatar: "👦", text: "Good morning, Doctor. I feel tired during class and I often get severe stomach cramps.", arabicTranslation: "صباح الخير يا دكتور. أشعر بالتعب أثناء الحصص الدراسية وغالباً ما تصيبني تقلصات شديدة في المعدة." },
      { speaker: "Doctor", avatar: "👨‍⚕️", text: "Let me check your pulse and temperature. What do you usually have for breakfast?", arabicTranslation: "دعني أفحص نبضك وحرارتك. ماذا تتناول عادة في وجبة الإفطار؟" },
      { speaker: "Tariq", avatar: "👦", text: "To be honest, I often skip breakfast or just drink a can of soda with potato crisps on the way to school.", arabicTranslation: "بصراحة، غالباً ما أتخطى الإفطار أو أكتفي بعلبة صودا مع رقائق البطاطس في طريقي للمدرسة." },
      { speaker: "Doctor", avatar: "👨‍⚕️", text: "That explains everything! Fast food lacks essential vitamins and minerals. You must eat eggs, fresh fruit, honey, and whole wheat bread every morning.", arabicTranslation: "هذا يفسر كل شيء! الوجبات السريعة تفتقر إلى الفيتامينات والمعادن الضرورية. يجب أن تتناول البيض، الفواكه الطازجة، العسل، وخبز القمح الكامل كل صباح." },
      { speaker: "Tariq", avatar: "👦", text: "I promise I will follow your advice, Doctor. Good health is indeed a great blessing.", arabicTranslation: "أعدك بأنني سأتبع نصيحتك يا دكتور. الصحة الجيدة نعمة عظيمة حقاً." },
    ],
    vocabulary: [
      { word: "Nutrition", phonetic: "/njuːˈtrɪʃən/", partOfSpeech: "noun", meaning: "التغذية الصحية", example: "Good nutrition improves student concentration." },
      { word: "Cramps", phonetic: "/kræmps/", partOfSpeech: "noun", meaning: "تقلصات أو مغص", example: "Cold drinks caused stomach cramps." },
      { word: "Essential", phonetic: "/ɪˈsenʃəl/", partOfSpeech: "adjective", meaning: "أساسي / جوهري", example: "Water is essential for human life." },
      { word: "Concentration", phonetic: "/ˌkɒnsənˈtreɪʃən/", partOfSpeech: "noun", meaning: "التركيز الذهني", example: "Breakfast boosts memory and concentration." },
    ],
  },
  {
    id: "eng-g9-u3-weather",
    lessonId: 553,
    grade: 9,
    unit: "Unit 3: Other Countries & Climates",
    title: "The Weather in Yemen & Across the Globe",
    topic: "Comparing monsoon seasons, mountain weather, and coastal climates.",
    turns: [
      { speaker: "Fuad", avatar: "🇾🇪", text: "Hello John! Are you enjoying your visit to Sana'a?", arabicTranslation: "مرحباً جون! هل تستمتع بزيارتك لصنعاء؟" },
      { speaker: "John", avatar: "🇬🇧", text: "It is astonishing! The sun is shining brightly, yet the mountain air is pleasantly cool.", arabicTranslation: "إنها مذهلة! الشمس مشرقة بوضوح، ومع ذلك فهواء الجبال عليل ومنعش." },
      { speaker: "Fuad", avatar: "🇾🇪", text: "Yes, Sana'a is elevated more than 2,200 meters above sea level, so our summers are mild compared to Aden and Hodeidah.", arabicTranslation: "نعم، صنعاء ترتفع أكثر من 2200 متر عن سطح البحر، ولذا فإن صيفنا معتدل مقارنة بعدن والحديدة." },
      { speaker: "John", avatar: "🇬🇧", text: "In England, it rains throughout the year, but I heard Yemen has specific rainy seasons called Monsoons.", arabicTranslation: "في إنجلترا تهطل الأمطار طوال العام، لكني سمعت أن اليمن له مواسم أمطار محددة تُعرف بالرياح الموسمية." },
      { speaker: "Fuad", avatar: "🇾🇪", text: "Exactly! In spring and late summer, heavy showers bring life to our terraced farms in Ibb and Mahwit.", arabicTranslation: "بالضبط! في فصلي الربيع وأواخر الصيف، تروي الأمطار الغزيرة مدرجاتنا الزراعية في إب والمحويت." },
    ],
    vocabulary: [
      { word: "Elevated", phonetic: "/ˈelɪveɪtɪd/", partOfSpeech: "adjective", meaning: "مرتفع عن سطح البحر", example: "Sana'a is an elevated highland city." },
      { word: "Mild", phonetic: "/maɪld/", partOfSpeech: "adjective", meaning: "معتدل ولطيف", example: "The mountain climate is mild and dry." },
      { word: "Terraced", phonetic: "/ˈterəst/", partOfSpeech: "adjective", meaning: "مُدرَّج (مدرجات جبلية)", example: "Yemeni farmers cultivate green terraced fields." },
      { word: "Monsoon", phonetic: "/mɒnˈsuːn/", partOfSpeech: "noun", meaning: "رياح وأمطار موسمية", example: "Monsoon rains irrigate agricultural valleys." },
    ],
  },
  {
    id: "eng-g9-u4-japan",
    lessonId: 564,
    grade: 9,
    unit: "Unit 4: Visiting Japan",
    title: "Fuad Meets Yuki at Tokyo Airport",
    topic: "Meeting international friends, greetings, and intercultural communication.",
    turns: [
      { speaker: "Yuki", avatar: "🇯🇵", text: "Konnichiwa! Are you Fuad from Yemen?", arabicTranslation: "كونيتشوا! هل أنت فؤاد القادم من اليمن؟" },
      { speaker: "Fuad", avatar: "🇾🇪", text: "Yes! Hello Yuki, it is wonderful to meet you in person after exchanging so many letters!", arabicTranslation: "نعم! مرحباً يوكي، رائع جداً أن ألتقي بك شخصياً بعد كل تلك الرسائل المتبادلة!" },
      { speaker: "Yuki", avatar: "🇯🇵", text: "Welcome to Tokyo! You must be exhausted after such a long international flight.", arabicTranslation: "أهلاً بك في طوكيو! لا بد أنك مرهق بعد هذه الرحلة الجوية الدولية الطويلة." },
      { speaker: "Fuad", avatar: "🇾🇪", text: "A little tired, but extremely excited! My parents sent some exquisite Yemeni Sidr honey for your family.", arabicTranslation: "مرهق قليلاً، لكني متحمس للغاية! أرسل والداي عسل سدر يمني فاخر كهدية لعائلتك." },
      { speaker: "Yuki", avatar: "🇯🇵", text: "Arigato! My parents will be delighted. Let us take the high-speed Shinkansen train home.", arabicTranslation: "أريغاتو (شكراً)! سيسعد والداي كثيراً. دعنا نستقل قطار شينكانسن فائق السرعة إلى المنزل." },
    ],
    vocabulary: [
      { word: "Exhausted", phonetic: "/ɪɡˈzɔːstɪd/", partOfSpeech: "adjective", meaning: "مُنهَك / شديد التعب", example: "After the long journey, the travelers were exhausted." },
      { word: "Exquisite", phonetic: "/ɪkˈskwɪzɪt/", partOfSpeech: "adjective", meaning: "فاخر / فائق الجودة", example: "Yemeni honey has an exquisite taste." },
      { word: "High-speed", phonetic: "/ˈhaɪ spiːd/", partOfSpeech: "adjective", meaning: "فائق السرعة", example: "Bullet trains travel at high speeds." },
      { word: "Delighted", phonetic: "/dɪˈlaɪtɪd/", partOfSpeech: "adjective", meaning: "مبتهج وسعيد للغاية", example: "We were delighted by the warm hospitality." },
    ],
  },

  // --- Grade 12 Crescent 6 Dialogues ---
  {
    id: "eng-g12-u1-architecture",
    lessonId: 897,
    grade: 12,
    unit: "Unit 1: Describing Things & Architecture",
    title: "Yemeni Architecture: Tower Houses and Qamariyahs",
    topic: "Traditional engineering, multi-story mud skyscrapers, gypsum decorations, and alabaster windows.",
    turns: [
      { speaker: "Alex", avatar: "🏛️", text: "Engineer Tariq, standing before Old Sana'a feels like stepping into a living fairy tale! How do these six-story buildings stay structurally sound without steel beams?", arabicTranslation: "مهندس طارق، الوقوف أمام صنعاء القديمة كأنه دخول في أسطورة حية! كيف تصمد هذه المباني ذات الستة طوابق دون عوارض فولاذية؟" },
      { speaker: "Tariq", avatar: "🇾🇪", text: "It is an engineering triumph, Alex. The foundations and lower floors are built from solid basalt and limestone, while the upper stories use fired clay bricks to reduce the load.", arabicTranslation: "إنه إنجاز هندسي تاريخي يا أليكس. القواعد والطوابق السفلية مشيدة من صخور البازلت والحجر الجيري الصلب، بينما الطوابق العليا تستخدم الطوب اللبن المحروق لتخفيف الوزن." },
      { speaker: "Alex", avatar: "🏛️", text: "And what about those colorful stained-glass arches above the windows?", arabicTranslation: "وماذا عن تلك الأقواس الزجاجية الملونة البديعة التي تعلو النوافذ؟" },
      { speaker: "Tariq", avatar: "🇾🇪", text: "Those are the famous Qamariyahs! Crafted from carved gypsum plaster and vibrant tinted glass, they filter the blazing Arabian sun into gentle, rainbow-tinted illumination.", arabicTranslation: "تلك هي القمريات الشهيرة! تُصنع يدوياً من الجص المنحوت والزجاج الملون الزاهي، حيث تكسر شمس الجزيرة الساطعة لتحولها إلى إضاءة هادئة بألوان قوس قزح." },
      { speaker: "Alex", avatar: "🏛️", text: "And Shibam Hadramout uses unbaked sun-dried mud bricks, correct?", arabicTranslation: "ومدينة شبام حضرموت تستخدم الطوب الطيني المجفف بالشمس، أليس كذلك؟" },
      { speaker: "Tariq", avatar: "🇾🇪", text: "Yes! Mud brick mixed with straw offers unparalleled thermal insulation, keeping the interior cool in 45-degree heat. UNESCO rightfully declared both sites World Heritage Marvels.", arabicTranslation: "نعم! الطين المخلوط بالتبن يوفر عزلاً حرارياً لا يُضاهى، فيحفظ البرودة الداخلية عند 45 درجة مئوية. وقد صنفتهما اليونسكو بحق كمعالم تراث عالمي فريدة." },
    ],
    vocabulary: [
      { word: "Thermal Insulation", phonetic: "/ˈθɜːməl ˌɪnsjʊˈleɪʃən/", partOfSpeech: "noun", meaning: "العزل الحراري", example: "Mud bricks provide outstanding natural thermal insulation." },
      { word: "Gypsum Plaster", phonetic: "/ˈdʒɪpsəm ˈplɑːstər/", partOfSpeech: "noun", meaning: "مادة الجص الطبيعي", example: "Intricate Qamariyah frames are hand-carved in gypsum." },
      { word: "Structurally Sound", phonetic: "/ˈstrʌktʃərəli saʊnd/", partOfSpeech: "adjective", meaning: "سليم وثابت إنشائياً", example: "The multi-story stone foundations ensure the tower is structurally sound." },
      { word: "Tinted Glass", phonetic: "/ˈtɪntɪd ɡlɑːs/", partOfSpeech: "noun", meaning: "زجاج ملوّن", example: "Tinted glass softens daylight entering traditional salons." },
    ],
  },
  {
    id: "eng-g12-u2-journalism",
    lessonId: 906,
    grade: 12,
    unit: "Unit 2: Reporting Events & Emergency Rescue",
    title: "International Emergency Response: The Red Crescent Operation",
    topic: "Disaster journalism, search-and-rescue protocols, field hospitals, and humanitarian coordination.",
    turns: [
      { speaker: "Reem", avatar: "🎙️", text: "This is Reem Al-Hashemi reporting live from the disaster coordination center. Dr. Zayd, what is the current assessment following the severe flash floods in the valley?", arabicTranslation: "معكم ريم الهاشمي في بث مباشر من مركز تنسيق الكوارث. دكتور زيد، ما هو التقييم الراهن بعد السيول الجارفة التي اجتاحت الوادي؟" },
      { speaker: "Dr. Zayd", avatar: "🚑", text: "Our emergency medical teams arrived within forty minutes. We dispatched four mobile clinics, water purification units, and heavy earth-moving machinery to clear blocked highways.", arabicTranslation: "وصلت فرقنا الطبية للطوارئ خلال أربعين دقيقة. أرسلنا أربع عيادات متنقلة ووحدات لتنقية المياه وآليات ثقيلة لفتح الطرق السريعة المغلقة." },
      { speaker: "Reem", avatar: "🎙️", text: "Have all stranded villagers been evacuated to designated safe shelters?", arabicTranslation: "هل تم إجلاء جميع القرويين المحاصرين إلى ملاجئ آمنة مخصصة؟" },
      { speaker: "Dr. Zayd", avatar: "🚑", text: "Helicopters airlifted thirty-two families cut off by rising waters. The Red Crescent is currently distributing blankets, emergency rations, and hygiene kits.", arabicTranslation: "أجلت المروحيات 32 عائلة حاصرتها المياه المرتفعة. ويقوم الهلال الأحمر حالياً بتوزيع البطانيات والوجبات الغذائية الطارئة وحقائب النظافة." },
      { speaker: "Reem", avatar: "🎙️", text: "What is your highest priority over the next twenty-four hours?", arabicTranslation: "ما هي أولويتكم القصوى خلال الأربع وعشرين ساعة القادمة؟" },
      { speaker: "Dr. Zayd", avatar: "🚑", text: "Preventing waterborne illnesses by ensuring uninterrupted access to chlorinated drinking water and vaccinating vulnerable children.", arabicTranslation: "منع انتشار الأمراض المنقولة بالمياه عبر ضمان توفير مياه شرب معقمة بالكلور وتطعيم الأطفال الأكثر عرضة للمخاطر." },
    ],
    vocabulary: [
      { word: "Dispatched", phonetic: "/dɪˈspætʃt/", partOfSpeech: "verb", meaning: "أرسل في مهمة طارئة", example: "Emergency ambulances were immediately dispatched." },
      { word: "Waterborne", phonetic: "/ˈwɔːtərbɔːn/", partOfSpeech: "adjective", meaning: "منقول بواسطة المياه الملوثة", example: "Clean wells prevent catastrophic waterborne diseases." },
      { word: "Airlifted", phonetic: "/ˈeəlɪftɪd/", partOfSpeech: "verb", meaning: "أُجلي جوّاً بواسطة المروحيات", example: "Injured flood victims were airlifted to Sana'a General Hospital." },
      { word: "Hygiene Kit", phonetic: "/ˈhaɪdʒiːn kɪt/", partOfSpeech: "noun", meaning: "حقيبة مستلزمات النظافة الوقائية", example: "Volunteers distributed thousands of hygiene kits to displaced citizens." },
    ],
  },
  {
    id: "eng-g12-u3-interview",
    lessonId: 915,
    grade: 12,
    unit: "Unit 3: Looking for a Job & Careers",
    title: "Job Interview: Civil Engineer for Marib Irrigation Project",
    topic: "Professional interviews, qualifications, technical problem solving, and CV highlights.",
    turns: [
      { speaker: "Dr. Salim", avatar: "👔", text: "Good morning, Engineer Nabil. Welcome to the Ministry of Public Works interview panel. Please take a seat.", arabicTranslation: "صباح الخير يا مهندس نبيل. أهلاً بك أمام لجنة مقابلات وزارة الأشغال العامة. تفضل بالجلوس." },
      { speaker: "Nabil", avatar: "👨‍💼", text: "Good morning, Dr. Salim. Thank you for this opportunity to present my credentials for the Water Dam Rehabilitation Project.", arabicTranslation: "صباح الخير يا دكتور سليم. شكراً لكم على هذه الفرصة لعرض مؤهلاتي لمشروع تأهيل سد مأرب وقنوات الري." },
      { speaker: "Dr. Salim", avatar: "👔", text: "Your academic transcript from Sana'a University is impressive. Could you describe your hands-on experience with spillway calculations and reinforced concrete?", arabicTranslation: "سجلك الأكاديمي من جامعة صنعاء ممتاز. هل يمكنك وصف خبرتك العملية في حسابات مفيض السدود والخرسانة المسلحة؟" },
      { speaker: "Nabil", avatar: "👨‍💼", text: "During my internship, I monitored concrete curing temperatures and conducted hydraulic flow simulations using CAD software to prevent soil erosion downstream.", arabicTranslation: "خلال فترة تدريبي، راقبت درجات حرارة تصلب الخرسانة وأجريت محاكاة للتدفق الهيدروليكي باستخدام برمجيات CAD لمنع انجراف التربة أسفل المجرى." },
      { speaker: "Dr. Salim", avatar: "👔", text: "How do you handle unexpected delays or equipment breakdown under remote desert conditions?", arabicTranslation: "كيف تتعامل مع التأخير غير المتوقع أو تعطل المعدات في البيئات الصحراوية النائية؟" },
      { speaker: "Nabil", avatar: "👨‍💼", text: "By establishing proactive maintenance schedules, stockpiling critical spare parts, and cross-training our technicians so work never grinds to a halt.", arabicTranslation: "من خلال وضع جداول صيانة استباقية، وتخزين قطع الغيار الأساسية، والتدريب التبادلي للفنيين حتى لا تتوقف الأعمال إطلاقاً." },
    ],
    vocabulary: [
      { word: "Credentials", phonetic: "/krɪˈdenʃəlz/", partOfSpeech: "noun", meaning: "المؤهلات والشهادات المهنية", example: "He submitted impressive engineering credentials." },
      { word: "Reinforced Concrete", phonetic: "/ˌriːɪnˈfɔːst ˈkɒŋkriːt/", partOfSpeech: "noun", meaning: "الخرسانة المسلحة", example: "The dam spillway is made of high-grade reinforced concrete." },
      { word: "Hydraulic", phonetic: "/haɪˈdrɒlɪk/", partOfSpeech: "adjective", meaning: "هيدروليكي متعلق بحركة وضغط المياه", example: "Engineers performed hydraulic tests on water flow." },
      { word: "Proactive", phonetic: "/prəʊˈæktɪv/", partOfSpeech: "adjective", meaning: "استباقي ومبادر", example: "Proactive maintenance prevents costly machine breakdowns." },
    ],
  },
  {
    id: "eng-g12-u4-energy",
    lessonId: 924,
    grade: 12,
    unit: "Unit 4: Tables, Diagrams & Renewable Energy",
    title: "Clean Energy Revolution: Photovoltaics in Rural Yemen",
    topic: "Solar panel systems, inverters, deep-cycle batteries, reducing carbon emissions, and agricultural solar pumping.",
    turns: [
      { speaker: "Bilal", avatar: "⚡", text: "Welcome Sheikh Hamad! Look at the control panel of your village's newly commissioned solar water well.", arabicTranslation: "أهلاً بالشيخ حمد! انظر إلى لوحة التحكم لبئر المياه الشمسية التي تم تدشينها حديثاً في قريتكم." },
      { speaker: "Sheikh Hamad", avatar: "🌾", text: "Peace be upon you, Bilal. In the past, diesel generators cost us millions of Rials every month, and fuel shortages left our coffee crops withered.", arabicTranslation: "وعليكم السلام يا بلال. في السابق، كانت مولدات الديزل تكلفنا ملايين الريالات شهرياً، وكان انقطاع الوقود يتسبب في ذبول محاصيل البن." },
      { speaker: "Bilal", avatar: "⚡", text: "Those days are behind us! This array consists of sixty monocrystalline photovoltaic panels generating twenty-four kilowatts of peak power directly from sunlight.", arabicTranslation: "تلك الأيام ولّت بفضل الله! هذه المصفوفة تتكون من 60 لوحاً شمسياً أحادي البلورة تولد 24 كيلوواط من الطاقة القصوى مباشرة من أشعة الشمس." },
      { speaker: "Sheikh Hamad", avatar: "🌾", text: "And does the submersible pump operate automatically without needing manual cranking?", arabicTranslation: "وهل تعمل المضخة الغاطسة تلقائياً دون الحاجة إلى تشغيل يدوي؟" },
      { speaker: "Bilal", avatar: "⚡", text: "Completely automated! The variable frequency inverter senses solar radiation and pumps up to 180 cubic meters of potable water daily straight into the mountain reservoir.", arabicTranslation: "مؤتمتة بالكامل! عاكس التيار متغير التردد يستشعر الإشعاع الشمسي ويضخ ما يصل إلى 180 متراً مكعباً من المياه العذبة يومياً مباشرة إلى الخزان الجبلي." },
    ],
    vocabulary: [
      { word: "Photovoltaic", phonetic: "/ˌfəʊtəʊvɒlˈteɪɪk/", partOfSpeech: "adjective", meaning: "كهروضوئي (تحويل الضوء إلى كهرباء)", example: "Photovoltaic cells harness Yemen's abundant sunlight." },
      { word: "Submersible Pump", phonetic: "/səbˈmɜːsɪbəl pʌmp/", partOfSpeech: "noun", meaning: "مضخة غاطسة في قاع البئر", example: "The solar submersible pump lifts groundwater from 120 meters." },
      { word: "Monocrystalline", phonetic: "/ˌmɒnəʊˈkrɪstəlaɪn/", partOfSpeech: "adjective", meaning: "أحادي البلورة (أعلى كفاءة في الألواح)", example: "Monocrystalline panels achieve greater electrical efficiency." },
      { word: "Potable Water", phonetic: "/ˈpəʊtəbəl ˈwɔːtər/", partOfSpeech: "noun", meaning: "مياه صالحة للشرب", example: "The solar station provides safe potable water for 800 villagers." },
    ],
  },
  {
    id: "eng-g12-u5-deduction",
    lessonId: 933,
    grade: 12,
    unit: "Unit 5: Working Things Out & Deductions",
    title: "The Missing Archaeological Manuscript: Logic & Investigation",
    topic: "Modal verbs of deduction (must be, can't be, might have been), forensic logic, and clues.",
    turns: [
      { speaker: "Inspector Rashid", avatar: "🔍", text: "Examine the library floor carefully, Officer Ammar. The 800-year-old parchment manuscript is missing from its glass display cabinet.", arabicTranslation: "افحص أرضية المكتبة بعناية يا ضابط عمار. المخطوطة الجلدية التاريخية التي يعود عمرها لـ 800 عام مفقودة من خزانة العرض الزجاجية." },
      { speaker: "Officer Ammar", avatar: "👮", text: "Sir, the main doors are locked from the inside and the infrared alarm never tripped! The thief can't have come in through the front entrance.", arabicTranslation: "سيدي، الأبواب الرئيسية مقفلة من الداخل وجهاز الإنذار بالأشعة لم ينطلق! من المستحيل أن يكون السارق دخل من المدخل الأمامي." },
      { speaker: "Inspector Rashid", avatar: "🔍", text: "Look at the high skylight window. The latch has scratches and a shred of navy blue fabric caught on the brass hinge.", arabicTranslation: "انظر إلى نافذة السقف العلوية. القفل به خدوش وقطعة قماش كحلية اللون عالقة في المفصلة النحاسية." },
      { speaker: "Officer Ammar", avatar: "👮", text: "He must have rappelled down using a climbing harness! But why didn't the motion sensors detect him?", arabicTranslation: "لا بد أنه هبط بحبل باستخدام حزام التسلق! ولكن لماذا لم ترصده حساسات الحركة؟" },
      { speaker: "Inspector Rashid", avatar: "🔍", text: "Because the power was intentionally shut off between 2:00 AM and 2:15 AM for grid maintenance. The perpetrator must have possessed insider knowledge of the schedule!", arabicTranslation: "لأن التيار الكهربائي قُطع عمداً بين الساعة الثانية والثانية والربع فجراً لصيانة الشبكة. الفاعل حتماً كان يمتلك معرفة داخلية بهذا الجدول!" },
    ],
    vocabulary: [
      { word: "Deduction", phonetic: "/dɪˈdʌkʃən/", partOfSpeech: "noun", meaning: "استنتاج منطقي من الأدلة", example: "By logical deduction, the detective identified the intruder." },
      { word: "Perpetrator", phonetic: "/ˈpɜːpətreɪtər/", partOfSpeech: "noun", meaning: "مرتكب الجريمة أو الفعل", example: "The perpetrator left undeniable forensic footprints." },
      { word: "Manuscript", phonetic: "/ˈmænjʊskrɪpt/", partOfSpeech: "noun", meaning: "مخطوطة أثرية نادرة", example: "The ancient Quranic manuscript is preserved in the National Museum." },
      { word: "Forensic", phonetic: "/fəˈrensɪk/", partOfSpeech: "adjective", meaning: "جنائي / قائم على الفحص العلمي", example: "Forensic evidence proved the suspect was present." },
    ],
  },
  {
    id: "eng-g12-u6-tourism",
    lessonId: 942,
    grade: 12,
    unit: "Unit 6: Eco-Tourism & Cultural Heritage",
    title: "Socotra Island: The Galapagos of the Indian Ocean",
    topic: "Biodiversity, protecting endangered species, Frankincense trees, and sustainable eco-tourism.",
    turns: [
      { speaker: "Marwan", avatar: "🌴", text: "Welcome to Socotra, Professor Elena. You are looking at the Dixam Plateau, home to the largest concentration of Dragon's Blood Trees in the world.", arabicTranslation: "أهلاً بكِ في سقطرى يا بروفيسورة إيلينا. أنتِ تنظرين الآن إلى هضبة دكسم، موطن أكبر تجمع لأشجار دم الأخوين في العالم." },
      { speaker: "Elena", avatar: "🔬", text: "It is breathtaking! The umbrella-shaped canopy evolved specifically to capture dense sea fog and funnel moisture down to the root system, did it not?", arabicTranslation: "إنه مشهد يحبس الأنفاس! شكل المظلة الكثيفة تطور خصيصاً لالتقاط ضباب البحر الكثيف وتوجيه الرطوبة نحو الجذور، أليس كذلك؟" },
      { speaker: "Marwan", avatar: "🌴", text: "Precisely! Over thirty-seven percent of Socotra's 825 plant species are found nowhere else on planet Earth.", arabicTranslation: "بالتأكيد! أكثر من 37% من أنواع النباتات في سقطرى البالغ عددها 825 نوعاً لا توجد في أي مكان آخر على كوكب الأرض." },
      { speaker: "Elena", avatar: "🔬", text: "How is the local community balancing economic development with strict ecological conservation?", arabicTranslation: "وكيف يوازن المجتمع المحلي هنا بين التنمية الاقتصادية والحفاظ البيئي الصارم؟" },
      { speaker: "Marwan", avatar: "🌴", text: "Through community-led eco-tourism! Visitors stay in traditional stone eco-camps, follow designated trails, and revenue directly funds native tree nurseries and coral reef protection.", arabicTranslation: "من خلال السياحة البيئية المجتمعية! ينزل الزوار في مخيمات بيئية حجرية تقليدية، ويلتزمون بمسارات محددة، وتذهب العائدات مباشرة لتمويل مشاتل الأشجار وحماية الشعاب المرجانية." },
    ],
    vocabulary: [
      { word: "Biodiversity", phonetic: "/ˌbaɪəʊdaɪˈvɜːsɪti/", partOfSpeech: "noun", meaning: "التنوع الحيوي الطبيعي", example: "Socotra boasts extraordinary biodiversity." },
      { word: "Endangered", phonetic: "/ɪnˈdeɪndʒəd/", partOfSpeech: "adjective", meaning: "مُهدد بالانقراض", example: "Conservation programs safeguard endangered marine turtles." },
      { word: "Canopy", phonetic: "/ˈkænəpi/", partOfSpeech: "noun", meaning: "مظلة شجرية علوية", example: "The dense umbrella canopy traps morning dew." },
      { word: "Eco-tourism", phonetic: "/ˈiːkəʊˌtʊərɪzəm/", partOfSpeech: "noun", meaning: "السياحة البيئية المستدامة", example: "Eco-tourism protects habitats while supporting local communities." },
    ],
  },
];
''')

# Arabic Literature Texts
out.append('''// =================================================================
// 3. نصوص وقصائد الأدب العربي (Grade 9 & Grade 12 Yemeni Curriculum)
// =================================================================

export interface ArabicPoemVerse {
  number: number;
  sadr: string; // الصدر (الشطر الأول)
  ajuz: string; // العجز (الشطر الثاني)
  explanation: string;
}

export interface ArabicTextItem {
  id: string;
  lessonId: number;
  grade: 9 | 12;
  title: string;
  poet: string;
  era: string;
  genre: "poetry" | "quranic_text" | "prose";
  objective: string;
  verses: ArabicPoemVerse[];
  vocabulary: Array<{ term: string; meaning: string }>;
}

export const ARABIC_TEXTS: ArabicTextItem[] = [
  // --- نصوص وقصائد الصف التاسع الأساسي ---
  {
    id: "arab-g9-nakhlah",
    lessonId: 381,
    grade: 9,
    title: "قصيدة: النخلة الحمقاء",
    poet: "الشاعر اللبناني: إيليا أبو ماضي",
    era: "مدرسة المهجر (الأدب الحديث)",
    genre: "poetry",
    objective: "إدراك قيمة العطاء والبذل في المجتمع ونبذ الأنانية والشح والغرور.",
    verses: [
      { number: 1, sadr: "أَيَّتُهَا النَّخْلَةُ العَوْجَاءُ مَا لَكِ فِي", ajuz: "مَرَابِعِ الحَقْلِ لَا ظِلٌّ وَلَا ثَمَرُ؟", explanation: "يعاتب الشاعر النخلة التي بخلت بظلها وثمرها عن الناس والطيور." },
      { number: 2, sadr: "قَالَتْ لِأَتْرَابِهَا: إِنِّي مُضَيَّعَةٌ", ajuz: "لَوْ جَادَ جُودِي لِمَنْ يَمْشِي وَمَنْ يَذَرُ", explanation: "تحججت بالأنانية قائلة إنها لا تريد أن يستفيد من خيرها الغادون والرائحون." },
      { number: 3, sadr: "فَلَمْ تُفِقْ مِنْ غُرُورِ النَّفْسِ وَانْتَبَهَتْ", ajuz: "عَلَى هَوَاها، وَلَكِنْ نَالَهَا الحَطَبُ", explanation: "كانت عاقبة شحها أن قطعها الحطاب وجعلها وقوداً للنار لأنها لم تنفع أحداً." },
    ],
    vocabulary: [
      { term: "أَتْرَابِهَا", meaning: "جمع تِرْب، وهي النظيرة والمماثلة في السن" },
      { term: "مَرَابِعِ", meaning: "جمع مَرْبَع، وهي ديار الإقامة ومنازل الخصب والربيع" },
      { term: "الحَطَب", meaning: "الخشب اليابس المعد للوقود، إشارة لنهاية الشحيح" },
    ],
  },
  {
    id: "arab-g9-mawten",
    lessonId: 350,
    grade: 9,
    title: "قصيدة: موطن المجد والأحرار",
    poet: "أبو الأحرار الشاعر اليمني: محمد محمود الزبيري",
    era: "الأدب اليمني المعاصر",
    genre: "poetry",
    objective: "غرس الاعتزاز بالهوية اليمانية الأصيلة وشموخ شعب اليمن عبر التاريخ.",
    verses: [
      { number: 1, sadr: "سَجِّلْ زَمَانِي وَخَلِّدْ فِي الوَرَى وَطَنِي", ajuz: "فَمَوْطِنِي قِبْلَةُ الأَحْرَارِ وَاليَمَنِ", explanation: "يخاطب الشاعر الدهر ليخلد ذكر اليمن وشعبه الصامد الأبي في ذاكرة البشرية." },
      { number: 2, sadr: "أَنَا اليَمَانِيُّ تَاجُ العِزِّ يَسْبِقُنِي", ajuz: "وَمُنْتَهَى الفَخْرِ أَنِّي ابْنُ ذِي يَزَنِ", explanation: "فخر واعتزاز بالانتماء لحضارة سبأ وحمير ومآثر ملوك التبابعة وسيف بن ذي يزن." },
      { number: 3, sadr: "تَأْبَى النُّفُوسُ هَوَانَ الضَّيْمِ عَنْ بَلَدٍ", ajuz: "صَاغَ الرِّسَالَةَ فِي سَهْلٍ وَفِي قُنَنِ", explanation: "شعب اليمن لا يرضى بالظلم، وحمل رسالة النور والإسلام إلى كل سهل وجبل." },
    ],
    vocabulary: [
      { term: "الوَرَى", meaning: "الخَلْق والبشرية جمعاء" },
      { term: "ذِي يَزَنِ", meaning: "الملك الحميري سيف بن ذي يزن محرر اليمن" },
      { term: "الضَّيْم", meaning: "الظلم والمهانة والاستبداد" },
      { term: "قُنَنِ", meaning: "جمع قُنَّة، وهي قمم الجبال الشاهقة" },
    ],
  },
  {
    id: "arab-g9-romna",
    lessonId: 348,
    grade: 9,
    title: "قصيدة: رُمْنَا الفَخَار",
    poet: "شعر يماني تراثي أصيل",
    era: "الأدب العربي القديم",
    genre: "poetry",
    objective: "بيان شجاعة وبسالة الإنسان اليمني والتمسك بالمروءة والكرم وعزة النفس.",
    verses: [
      { number: 1, sadr: "رُمْنَا الفَخَارَ فَنِلْنَا عِزَّ مَوْطِنِنَا", ajuz: "بِالسَّيْفِ وَالعِلْمِ جِئْنَا نَبْتَنِي القِمَمَا", explanation: "طلبنا الشرف والرفعة فنلناها بفضل اجتماع القوة والإيمان والعلم." },
      { number: 2, sadr: "قَوْمٌ إِذَا نَزَلَ الضَّيْفُ الكَرِيمُ بِهِمْ", ajuz: "أَضْحَى لَدَيْهِمْ عَزِيزاً آمِناً نَعِمَا", explanation: "خصال الكرم اليمني المتوارث في إكرام الضيف وتأمينه وحمايته." },
    ],
    vocabulary: [
      { term: "رُمْنَا", meaning: "طلبنا ورجونا وسعينا إليه" },
      { term: "الفَخَار", meaning: "العز والشرف والمجد الرفيع" },
    ],
  },
  {
    id: "arab-g9-ashtar",
    lessonId: 342,
    grade: 9,
    title: "نص: من عهد الإمام علي لمالك الأشتر",
    poet: "الإمام علي بن أبي طالب (كرم الله وجهه)",
    era: "عصر صدر الإسلام",
    genre: "prose",
    objective: "استلهام قيم العدالة والمساواة بين الناس في الإدارة والحكم ورعاية الضعفاء.",
    verses: [
      { number: 1, sadr: "وَأَشْعِرْ قَلْبَكَ الرَّحْمَةَ لِلرَّعِيَّةِ وَالمَحَبَّةَ لَهُمْ", ajuz: "فَإِنَّهُمْ صِنْفَانِ: إِمَّا أَخٌ لَكَ فِي الدِّينِ، أَوْ نَظِيرٌ لَكَ فِي الخَلْقِ", explanation: "وصية خالدة في المعاملة الإنسانية الشاملة والرحمة بجميع البشر دون تمييز." },
      { number: 2, sadr: "وَلَا تَنْصِبَنَّ نَفْسَكَ لِحَرْبِ اللَّهِ", ajuz: "فَإِنَّهُ لَا يَدَ لَكَ بِنِقْمَتِهِ، وَلَا غِنَى بِكَ عَنْ عَفْوِهِ", explanation: "التحذير الشديد من الظلم فإن عاقبة الظالمين وخيمة عند الله تعالى." },
    ],
    vocabulary: [
      { term: "الرَّعِيَّة", meaning: "أفراد الشعب وعامة الناس المشمولين بالرعاية" },
      { term: "نَظِيرٌ", meaning: "مُثَيْل ومُشَابِه ومُسَاوٍ في الإنسانية" },
    ],
  },
  {
    id: "arab-g9-education",
    lessonId: 366,
    grade: 9,
    title: "نص: في سبيل التعليم",
    poet: "نثر أدبي من المنهج اليمني",
    era: "الأدب الحديث",
    genre: "prose",
    objective: "إبراز دور التعليم والمعلم في بناء الأجيال والنهوض بالأوطان.",
    verses: [
      { number: 1, sadr: "العِلْمُ نُورٌ يَبْعَثُ الحَيَاةَ فِي النُّفُوسِ", ajuz: "وَالمُعَلِّمُ هُوَ الرَّائِدُ الَّذِي يُضِيءُ مَسَالِكَ الغَدِ", explanation: "مكانة العلم ورسالته السامية في إخراج العقول من ظلمات الجهل." },
    ],
    vocabulary: [
      { term: "الرَّائِد", meaning: "من يتقدم القوم ليمهد لهم طريق السلامة والنجاح" },
      { term: "مَسَالِك", meaning: "طرق ومناهج وسبل" },
    ],
  },

  // --- نصوص وقصائد الصف الثالث الثانوي (الأدب والنصوص وقضايا النقد) ---
  {
    id: "arab-g12-mokhtar",
    lessonId: 1079,
    grade: 12,
    title: "قصيدة: الشهيد عمر المختار",
    poet: "أمير الشعراء: أحمد شوقي",
    era: "مدرسة الإحياء والبعث (الكلاسيكية الحديثة)",
    genre: "poetry",
    objective: "دراسة خصائص مدرسة الإحياء في الجزالة والوزن الفخم وتخليد بطولات حركات التحرر العربية والإسلامية.",
    verses: [
      { number: 1, sadr: "رَكَزُوا رُفَاتَكَ فِي الرِّمَالِ لِوَاءَ", ajuz: "يَسْتَنْهِضُ الوَادِي صَبَاحَ مَسَاءَ", explanation: "يصور الشاعر مشهد استشهاد عمر المختار وكيف تحول قبره إلى راية جهاد ملهمة للأمة." },
      { number: 2, sadr: "يَا أَيُّهَا السَّيْفُ المُجَرَّدُ فِي الفَلَا", ajuz: "يَزْجِي إِلَى سُوقِ الكِفَاحِ قَضَاءَ", explanation: "يشبه المختار بسيف حق قاطع يواجه المستعمر الغازي بإيمان وتضحية لا تلين." },
      { number: 3, sadr: "بَطَلُ البَدَاوَةِ لَمْ يَكُنْ يَغْزُو عَلَى", ajuz: "أَمَلِ النَّوَالِ، وَلَا يَرَى الإِغْرَاءَ", explanation: "براءته من المطامع الدنيوية، فكان جهاده خالصاً لوجه الله دفاعاً عن وطنه ودينه." },
      { number: 4, sadr: "إِنَّ البُطُولَةَ لَا تُبَاعُ وَتُشْتَرَى", ajuz: "وَالمَجْدُ يُبْنَى بِالدِّمَاءِ بِنَاءَ", explanation: "حقيقة المجد والحرية التي لا تنال إلا بالبذل والتضحية والصمود." },
    ],
    vocabulary: [
      { term: "رُفَاتَكَ", meaning: "ما تبقى من جسد الشهيد الطاهر بعد موته" },
      { term: "الفَلَا", meaning: "الصحراء الواسعة المقفرة" },
      { term: "يَزْجِي", meaning: "يسوق ويدفع ويوجه بقوة" },
      { term: "النَّوَال", meaning: "العطاء أو المكسب المادي الدنيوي" },
    ],
  },
  {
    id: "arab-g12-shabi",
    lessonId: 1082,
    grade: 12,
    title: "قصيدة: الأَمَلُ الجَسُور",
    poet: "الشاعر التونسي الكبير: أبو القاسم الشابي",
    era: "المدرسة الرومانسية (جماعة أبولو)",
    genre: "poetry",
    objective: "تذوق النزعة الوجدانية التفاؤلية والتحليق في فضاء الأمل رغم صعوبات الحياة وآلامها.",
    verses: [
      { number: 1, sadr: "سَأَعِيشُ رَغْمَ الدَّاءِ وَالأَعْدَاءِ", ajuz: "كَالنَّسْرِ فَوْقَ القِمَّةِ الشَّمَّاءِ", explanation: "إصرار الشاعر على التسامي فوق المرض والخصوم والعيش كنسر شامخ على قمم المجد." },
      { number: 2, sadr: "أَرْنُو إِلَى الشَّمْسِ المُضِيئَةِ هَازِئاً", ajuz: "بِالسُّحْبِ وَالأَمْطَارِ وَالأَنْوَاءِ", explanation: "التطلع دائماً إلى النور والخلود والاستهانة بعواصف الزمان وأحزانه العابرة." },
      { number: 3, sadr: "لَا أَلْمَحُ الظِّلَّ الكَئِيبَ وَلَا أَرَى", ajuz: "مَا فِي قَرَارِ الهُوَّةِ السَّوْدَاءِ", explanation: "رفض الانكسار والسقوط في اليأس، والتركيز على البهجة والأمل الروحي المتجدد." },
    ],
    vocabulary: [
      { term: "الشَّمَّاءِ", meaning: "العالية المرتفعة الشامخة في السماء" },
      { term: "الأَنْوَاءِ", meaning: "جمع نَوْء، وهو العاصفة الشديدة والاضطراب الجوي" },
      { term: "الهُوَّة", meaning: "الحفرة العميقة السحيقة" },
    ],
  },
  {
    id: "arab-g12-bardoni",
    lessonId: 1088,
    grade: 12,
    title: "قصيدة: بُشْرَى النُّبُوَّة",
    poet: "شاعر اليمن وفيلسوفها: عبد الله البردوني",
    era: "الأدب اليمني المعاصر (شعر المقاومة والتحرر)",
    genre: "poetry",
    objective: "تحليل الخيال البلاغي المتفرد والعمق الفلسفي والوطني في شعر البردوني الرائد.",
    verses: [
      { number: 1, sadr: "بُشْرَى النُّبُوَّةِ فِي عُيُونِكَ تَلْمَعُ", ajuz: "وَالفَجْرُ مِنْ عَبَقِ الرِّسَالَةِ يَسْطَعُ", explanation: "يستلهم الشاعر إشراقة المولد النبوي الشريف كفجر حرية يبعث الأمل في الأمة." },
      { number: 2, sadr: "يَمَنٌ يُعَانِقُ فِي السَّمَاءِ خُلُودَهُ", ajuz: "وَعَلَى ثَرَاهُ كُلُّ عِزٍّ يَرْكَعُ", explanation: "ربط النبوة والرسالة بتاريخ اليمن الإيماني وحضارته الراسخة في أعماق الزمان." },
      { number: 3, sadr: "مَا هَانَ شَعْبٌ فِي الشَّدَائِدِ عَزْمُهُ", ajuz: "حَتَّى وَإِنْ ظَمِئَ الزَّمَانُ وَجُوِّعُوا", explanation: "صمود الشعب اليمني الأسطوري الذي لا تكسره المحن ولا تثنيه الخطوب." },
    ],
    vocabulary: [
      { term: "عَبَق", meaning: "الرائحة الزكية الطيبة الفواحة" },
      { term: "ثَرَاه", meaning: "تراب الأرض الندي الطاهر" },
      { term: "الشَّدَائِد", meaning: "المصائب الكبرى والظروف القاسية" },
    ],
  },
  {
    id: "arab-g12-zuhair",
    lessonId: 1097,
    grade: 12,
    title: "من معلقة: زُهَيْر بن أبي سُلْمَى",
    poet: "حكيم شعراء الجاهلية: زهير بن أبي سلمى",
    era: "العصر الجاهلي (المعلقات السبع)",
    genre: "poetry",
    objective: "استيعاب حكم الجاهلية الصادقة في مدح السلام وذم أهوال الحروب وضرورة حسن الخلق.",
    verses: [
      { number: 1, sadr: "أَمِنْ أُمِّ أَوْفَى دِمْنَةٌ لَمْ تَكَلَّمِ", ajuz: "بِحَوْمَانَةِ الدَّرَّاجِ فَالْمُتَثَلَّمِ", explanation: "استهلال المعلقة بالوقوف على أطلال ديار أم أوفى واستحضار ذكريات الماضي والوفاء." },
      { number: 2, sadr: "وَمَا الحَرْبُ إِلَّا مَا عَلِمْتُمْ وَذُقْتُمُ", ajuz: "وَمَا هُوَ عَنْهَا بِالحَدِيثِ المُرَجَّمِ", explanation: "ينبه الحكيم زهير قومه إلى ويلات الحرب وبشاعتها التي يعرفونها جلياً بالمعايشة." },
      { number: 3, sadr: "وَمَنْ يَجْعَلِ المَعْرُوفَ مِنْ دُونِ عِرْضِهِ", ajuz: "يَفِرْهُ، وَمَنْ لَا يَتَّقِ الشَّتْمَ يُشْتَمِ", explanation: "حكمة خالدة: من يبذل الإحسان والخير يحمي كرامته وشرفه من ألسنة الناس." },
      { number: 4, sadr: "وَمَنْ يَكُ ذَا فَضْلٍ فَيَبْخَلْ بِفَضْلِهِ", ajuz: "عَلَى قَوْمِهِ، يُسْتَغْنَ عَنْهُ وَيُذْمَمِ", explanation: "عاقبة من ينال المال والجاه ويبخل به عن أهله وقومه فيمقتونه ويستغنون عنه." },
    ],
    vocabulary: [
      { term: "دِمْنَة", meaning: "آثار الديار وما اسودّ منها بعد رحيل أهلها" },
      { term: "المُرَجَّم", meaning: "القول بالظن والحدس بلا دليل قطعي" },
      { term: "عِرْضِه", meaning: "شرفه وكرامته ومكانته الأدبية بين الناس" },
      { term: "يَفِرْهُ", meaning: "يصنه ويحفظه تاماً كاملاً من النقصان" },
    ],
  },
  {
    id: "arab-g12-baroudi",
    lessonId: 1078,
    grade: 12,
    title: "قصيدة: دَمْعٌ وَشَوْق",
    poet: "رب السيف والقلم: محمود سامي البارودي",
    era: "مدرسة الإحياء والبعث",
    genre: "poetry",
    objective: "دراسة مدرسة البعث وإحياء ديباجة الشعر العربي القديم وفصاحته في المنفى.",
    verses: [
      { number: 1, sadr: "رَدُّوا عَلَيَّ الصِّبَا مِنْ عَصْرِيَ الخَالِي", ajuz: "وَهَلْ يَعُودُ سَوَادُ اللِّمَّةِ البَالِي؟", explanation: "يتمنى الشاعر عودة أيام الشباب والنشاط بعد أن أثقله الشيب والمنفى والغربة." },
      { number: 2, sadr: "نَفَى النَّوْمَ عَنْ عَيْنَيَّ خَيَالٌ تَأَوَّبَا", ajuz: "يُعَاوِدُنِي ذِكْرُ الأَحِبَّةِ فِي سَلَى", explanation: "طيف الذكريات يطارده في جزيرة سرنديب (منفاه) فيحرمه لذة النوم شوقاً لوطنه." },
      { number: 3, sadr: "أَبِيتُ أُرَاعِي النَّجْمَ فِي حَوْمَةِ الدُّجَى", ajuz: "كَمَا رَاعَ سِرْبَ الطَّيْرِ لِلْوَكْرِ قَالِ", explanation: "سهر الليالي ومراقبة النجوم من شدة الهم والشوق إلى تراب الوطن." },
    ],
    vocabulary: [
      { term: "اللِّمَّة", meaning: "شعر الرأس الذي ينزل إلى شحمة الأذن" },
      { term: "تَأَوَّبَا", meaning: "أتاه ليلاً وعاد إليه بعد مغيب" },
      { term: "حَوْمَةِ الدُّجَى", meaning: "أشد سواد وظلمة في أعماق الليل" },
    ],
  },
  {
    id: "arab-g12-hilli",
    lessonId: 1074,
    grade: 12,
    title: "قصيدة: وَصْفُ الرَّبِيع",
    poet: "شاعر عصر الدول المتتابعة: صفي الدين الحلي",
    era: "عصر الدول المتتابعة (المملوكي)",
    genre: "poetry",
    objective: "التعرف على المحسنات البديعية والوصف الطبيعي الراقي في أدب العصر المملوكي.",
    verses: [
      { number: 1, sadr: "وَرَدَ الرَّبِيعُ فَمَرْحَبَاً بِوُرُودِهِ", ajuz: "وَبِنُورِ بَهْجَتِهِ وَنَوْرِ وُرُودِهِ", explanation: "ترحيب بديع بمقدم فصل الربيع وجمال أزهاره وضيائه الزاهر." },
      { number: 2, sadr: "وَالأَرْضُ تَلْبَسُ سُنْدُساً فِي عِيدِهَا", ajuz: "فَانْظُرْ إِذَا نَطَقَتْ زُهُورُ حُدُودِهِ", explanation: "تشبيه خضرة الأرض بالحرير الأخضر الفاخر وكأنها ترتدي حلة العيد." },
      { number: 3, sadr: "وَالغَيْثُ يُنْشِدُ فِي الرِّيَاضِ قَصَائِداً", ajuz: "فَتَرَى خَمَائِلَهُ تُصِيخُ لِجُودِهِ", explanation: "صوت هطول المطر يشبه قصائد عذبة تنصت لها الأشجار والحدائق شاكرة نعمته." },
    ],
    vocabulary: [
      { term: "نَوْر", meaning: "بفتح النون: الزهر الأبيض أو زهر الشجر قبل أن يتفتح" },
      { term: "سُنْدُساً", meaning: "ثياب خضراء رقيقة من الديباج والحرير الفاخر" },
      { term: "خَمَائِلَهُ", meaning: "جمع خميل، وهي الأشجار الكثيفة الملتفة في البستان" },
      { term: "تُصِيخُ", meaning: "تصغي وتستمع بانتباه وخشوع" },
    ],
  },
  {
    id: "arab-g12-jawahiri",
    lessonId: 1080,
    grade: 12,
    title: "قصيدة: فِدَاءً لِمَثْوَاك",
    poet: "شاعر العرب الأكبر: محمد مهدي الجواهري",
    era: "الأدب العربي الحديث",
    genre: "poetry",
    objective: "تذوق الفصاحة الكلاسيكية الرنانة والروح النضالية العالية في رثاء الشهداء والتضحية.",
    verses: [
      { number: 1, sadr: "فِدَاءً لِمَثْوَاكَ مِنْ مَضْجَعِ", ajuz: "تَنَوَّرَ بِالأَبْلَجِ الأَرْوَعِ", explanation: "تحية إجلال لمقام الشهيد الذي ينير مضجعه بنور الشجاعة والكرامة." },
      { number: 2, sadr: "وَرَعْياً لِعَهْدِكَ مِنْ عَاهِدٍ", ajuz: "تَلَذَّذَ بِالمَوْتِ لَمْ يَخْشَعِ", explanation: "وفاء لعهد الأبطال الذين يقبلون على الموت في سبيل الحق دون تردد ولا خوف." },
      { number: 3, sadr: "تَعَالَيْتَ مِنْ مُفْزِعٍ لِلْحُتُوفِ", ajuz: "وَبُورِكَ قَبْرُكَ مِنْ مَفْزَعِ", explanation: "الشهيد هو الذي يرعب الموت والظالمين بشجاعته ويتحول مرقده لمزار ملهم للثوار." },
    ],
    vocabulary: [
      { term: "مَثْوَاك", meaning: "مستقرك وقبرك الشريف" },
      { term: "الأَبْلَج", meaning: "المشرق الوجه الأبيض المنير" },
      { term: "الحُتُوف", meaning: "جمع حَتْف، وهو الموت والهلاك" },
    ],
  },
  {
    id: "arab-g12-darwish",
    lessonId: 1084,
    grade: 12,
    title: "نص: كَفْرُ قَاسِم (شعر التفعيلة)",
    poet: "شاعر القضية الفلسطينية: محمود درويش",
    era: "المدرسة الواقعية (شعر التفعيلة والحر)",
    genre: "poetry",
    objective: "دراسة تطور الشعر العربي نحو التفعيلة ومواكبة قضايا الأمة ونكباتها ومقاومة الاحتلال.",
    verses: [
      { number: 1, sadr: "يَا دَمَ الشُّهَدَاءِ عَلَى الرَّابِيَةِ", ajuz: "سَتَظَلُّ قَنَادِيلَ حَيَّةً فِي ذَاكِرَتِنَا", explanation: "تخليد دماء شهداء مجزرة كفر قاسم كنبراس ينير درب العودة والتحرير." },
      { number: 2, sadr: "لَنْ يَمُوتَ الزَّيْتُونُ فِي أَرْضِنَا", ajuz: "وَلَنْ تَنْكَسِرَ سَنَابِلُ القَمْحِ تَحْتَ الجِنْزِيرِ", explanation: "رمزية شجر الزيتون الفلسطيني المتجذر في الأرض في مواجهة آلات الحرب والعدوان." },
    ],
    vocabulary: [
      { term: "الرَّابِيَة", meaning: "التل المرتفع عن الأرض المحيطة به" },
      { term: "قَنَادِيل", meaning: "جمع قنديل، وهو المصباح المشع بالضياء" },
    ],
  },
];
''')

# Hadith texts
out.append('''// =================================================================
// 4. نصوص الأحاديث النبوية الشريفة المقررة (Grade 9 & Grade 12)
// =================================================================

export interface HadithItem {
  id: string;
  lessonId: number;
  grade: 9 | 12;
  title: string;
  narrator: string;
  source: string;
  text: string;
  explanation: string;
  vocabulary: Array<{ term: string; meaning: string }>;
}

export const HADITH_TEXTS: HadithItem[] = [
  // --- أحاديث الصف التاسع الأساسي ---
  {
    id: "hadith-g9-jalees",
    lessonId: 260,
    grade: 9,
    title: "حديث: أثر الجليس في سلوك الإنسان",
    narrator: "عن أبي موسى الأشعري رضي الله عنه",
    source: "صحيح البخاري وصحيح مسلم",
    text: "قال رسول الله صلى الله عليه وسلم: «مَثَلُ الْجَلِيسِ الصَّالِحِ وَالسَّوْءِ كَحَامِلِ الْمِسْكِ وَنَافِخِ الْكِيرِ، فَحَامِلُ الْمِسْكِ إِمَّا أَنْ يُحْذِيَكَ، وَإِمَّا أَنْ تَبْتَاعَ مِنْهُ، وَإِمَّا أَنْ تَجِدَ مِنْهُ رِيحًا طَيِّبَةً، وَنَافِخُ الْكِيرِ إِمَّا أَنْ يُحْرِقَ ثِيَابَكَ، وَإِمَّا أَنْ تَجِدَ رِيحًا خَبِيثَةً».",
    explanation: "ضرب النبي صلى الله عليه وسلم هذا المثل البليغ لتوضيح مدى تأثر الإنسان بأصدقائه وجلسائه، فالصاحب ساحب يورثك الخير أو الشر.",
    vocabulary: [
      { term: "يُحْذِيَكَ", meaning: "يُعطيك ويهديك تفضلاً منه دون مقابل" },
      { term: "تَبْتَاعَ مِنْهُ", meaning: "تشتري منه الطيب والمسك" },
      { term: "الكِير", meaning: "منفاخ الحداد المصنوع من الجلد لإشعال النار وصهر الحديد" },
    ],
  },
  {
    id: "hadith-g9-okhowa",
    lessonId: 262,
    grade: 9,
    title: "حديث: الأخوة الإسلامية والتكافل",
    narrator: "عن عبد الله بن عمر رضي الله عنهما",
    source: "متفق عليه",
    text: "قال رسول الله صلى الله عليه وسلم: «الْمُسْلِمُ أَخُو الْمُسْلِمِ لَا يَظْلِمُهُ وَلَا يُسْلِمُهُ، وَمَنْ كَانَ فِي حَاجَةِ أَخِيهِ كَانَ اللَّهُ فِي حَاجَتِهِ، وَمَنْ فَرَّجَ عَنْ مُسْلِمٍ كُرْبَةً فَرَّجَ اللَّهُ عَنْهُ كُرْبَةً مِنْ كُرُبَاتِ يَوْمِ الْقِيَامَةِ، وَمَنْ سَتَرَ مُسْلِمًا سَتَرَهُ اللَّهُ يَوْمَ الْقِيَامَةِ».",
    explanation: "بيان حقوق الأخوة الإيمانية في نصرة المظلوم وتفريج الهموم وستر العورات والتعاون على البر والتقوى.",
    vocabulary: [
      { term: "لَا يُسْلِمُهُ", meaning: "لا يتركه في الهلاك ولا يتخلى عنه لعدوه" },
      { term: "كُرْبَةً", meaning: "الشدة والغم والضائقة الكبيرة التي تحل بالإنسان" },
    ],
  },

  // --- أحاديث الصف الثالث الثانوي ---
  {
    id: "hadith-g12-akhlak",
    lessonId: 1095,
    grade: 12,
    title: "حديث: أحاسنكم أخلاقاً (مكارم الأخلاق)",
    narrator: "عن عبد الله بن عمرو بن العاص رضي الله عنهما",
    source: "صحيح البخاري وصحيح مسلم (كتاب القراءة والمطالعة)",
    text: "قال رسول الله صلى الله عليه وسلم: «إِنَّ مِنْ خِيَارِكُمْ أَحَاسِنَكُمْ أَخْلَاقاً، وَإِنَّ الصِّدْقَ يَهْدِي إِلَى الْبِرِّ، وَإِنَّ الْبِرَّ يَهْدِي إِلَى الْجَنَّةِ، وَمَا يَزَالُ الرَّجُلُ يَصْدُقُ وَيَتَحَرَّى الصِّدْقَ حَتَّى يُكْتَبَ عِنْدَ اللَّهِ صِدِّيقاً».",
    explanation: "المقرر في الدرس الثاني من كتاب القراءة والمطالعة للصف الثالث الثانوي. يبين أن مقياس الخيار والتفاضل بين المؤمنين هو حسن الخلق والصدق.",
    vocabulary: [
      { term: "أَحَاسِنَكُمْ", meaning: "أفضلكم وأكملكم تعاملاً وطلاقة وجه وبذلاً للخير وكفاً للأذى" },
      { term: "الْبِرِّ", meaning: "اسم جامع لكل خصال الخير والإحسان والطاعة" },
      { term: "يَتَحَرَّى الصِّدْقَ", meaning: "يقصده ويحرص عليه في كل قول وعمل حتى يصير له سجية" },
    ],
  },
  {
    id: "hadith-g12-jasad",
    lessonId: 962,
    grade: 12,
    title: "حديث: مثل المؤمنين في توادهم وتراحمهم",
    narrator: "عن النعمان بن بشير رضي الله عنهما",
    source: "صحيح مسلم",
    text: "قال رسول الله صلى الله عليه وسلم: «مَثَلُ الْمُؤْمِنِينَ فِي تَوَادِّهِمْ وَتَرَاحُمِهِمْ وَتَعَاطُفِهِمْ مَثَلُ الْجَسَدِ إِذَا اشْتَكَى مِنْهُ عُضْوٌ تَدَاعَى لَهُ سَائِرُ الْجَسَدِ بِالسَّهَرِ وَالْحُمَّى».",
    explanation: "تصوير نبوي إعجازي لوحدة الأمة الإسلامية وتكافلها العضوي في السراء والضراء.",
    vocabulary: [
      { term: "تَوَادِّهِمْ", meaning: "محبتهم الصادقة الخالصة لبعضهم البعض" },
      { term: "تَدَاعَى لَهُ", meaning: "أجاب بعضه بعضاً ودعا كل جزء بقية الأعضاء للمؤازرة والمشاركة" },
      { term: "السَّهَرِ وَالحُمَّى", meaning: "الأرق وارتفاع حرارة الجسم دلالة على التفاعل التام مع العضو المتألم" },
    ],
  },
  {
    id: "hadith-g12-hurma",
    lessonId: 961,
    grade: 12,
    title: "حديث: حرمة دم المسلم وماله وعرضه",
    narrator: "عن أبي هريرة رضي الله عنه",
    source: "صحيح مسلم",
    text: "قال رسول الله صلى الله عليه وسلم: «كُلُّ الْمُسْلِمِ عَلَى الْمُسْلِمِ حَرَامٌ: دَمُهُ، وَمَالُهُ، وَعِرْضُهُ. بِحَسْبِ امْرِئٍ مِنَ الشَّرِّ أَنْ يَحْقِرَ أَخَاهُ الْمُسْلِمَ».",
    explanation: "تأصيل الحصانة الشاملة للإنسان المسلم في دمه وماله وكرامته وعرضه، والنهي الحازم عن الاستحقار والكبر.",
    vocabulary: [
      { term: "عِرْضُهُ", meaning: "سمعته وشرفه وكل ما يمدح به أو يذم" },
      { term: "بِحَسْبِ امْرِئٍ", meaning: "يكفيه من الإثم والهلاك أن يحقر غيره" },
    ],
  },
  {
    id: "hadith-g12-birr",
    lessonId: 955,
    grade: 12,
    title: "حديث: البر حسن الخلق والإثم ما حاك في النفس",
    narrator: "عن النواس بن سمعان الأنصاري رضي الله عنه",
    source: "صحيح مسلم",
    text: "قال رسول الله صلى الله عليه وسلم: «الْبِرُّ حُسْنُ الْخُلُقِ، وَالإِثْمُ مَا حَاكَ فِي نَفْسِكَ وَكَرِهْتَ أَنْ يَطَّلِعَ عَلَيْهِ النَّاسُ».",
    explanation: "معيار الضمير والوازع الإيماني الفطري في التمييز بين الحق والباطل، وأن البر يتجلى في المعاملة الطيبة.",
    vocabulary: [
      { term: "مَا حَاكَ فِي نَفْسِكَ", meaning: "ما تردد وتحرك في صدرك وأحدث فيه قلقاً واضطراباً" },
      { term: "وَكَرِهْتَ أَنْ يَطَّلِعَ", meaning: "لأن النفس السوية تستحي من أفعال السوء والريبة" },
    ],
  },
];
''')

# Now Routes implementation
out.append('''// =================================================================
// 5. مسارات الـ API (Quran, English, Arabic Literature, Hadith)
// =================================================================

// 1. قائمة السور المتوفرة وبيانات التلاوة (مع دعم تصفية الصف ?grade=9 أو 12)
audioRouter.get("/quran/surahs", (req: Request, res: Response) => {
  const gradeQuery = req.query.grade ? parseInt(req.query.grade as string, 10) : null;
  let surahs = SURAHS_CATALOG;
  if (gradeQuery === 9 || gradeQuery === 12) {
    surahs = SURAHS_CATALOG.filter((s) => s.grade === gradeQuery);
  }

  res.json({
    grade: gradeQuery,
    surahs,
    reciters: RECITERS,
  });
});

// 2. تفاصيل سورة معينة مع الآيات وروابط الصوتيات لكل قارئ من EveryAyah
audioRouter.get("/quran/surah/:surahNumber", (req: Request, res: Response) => {
  const surahNum = parseInt(req.params.surahNumber, 10);
  const reciterId = (req.query.reciter as string) || "alafasy";

  const surahMeta = SURAHS_CATALOG.find((s) => s.surahNumber === surahNum);
  if (!surahMeta) {
    return res.status(404).json({
      error: `السورة رقم ${surahNum} غير متوفرة في المنهج اليمني (المتوفر: 36 يس، 49 الحجرات، 25 الفرقان، 24 النور، 30 الروم)`,
    });
  }

  const currentReciter = RECITERS.find((r) => r.id === reciterId) || RECITERS[0];

  let rawAyat: Array<{ ayah: number; text: string; lessonId: number; lessonTitle: string }> = [];

  if (surahNum === 36) {
    rawAyat = YASIN_AYAT;
  } else if (surahNum === 49) {
    rawAyat = HUJURAT_AYAT;
  } else if (surahNum === 25) {
    rawAyat = FURQAN_IBAD_AYAT;
  } else if (surahNum === 24) {
    rawAyat = NUR_AYAT;
  } else if (surahNum === 30) {
    rawAyat = RUM_AYAT;
  }

  const ayatWithAudio = rawAyat.map((item) => ({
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

// 3. محادثات ونصوص اللغة الإنجليزية (مع دعم تصفية الصف ?grade=9 أو 12)
audioRouter.get("/english/dialogues", (req: Request, res: Response) => {
  const gradeQuery = req.query.grade ? parseInt(req.query.grade as string, 10) : null;
  let dialogues = ENGLISH_DIALOGUES;
  if (gradeQuery === 9 || gradeQuery === 12) {
    dialogues = ENGLISH_DIALOGUES.filter((d) => d.grade === gradeQuery);
  }

  res.json({
    count: dialogues.length,
    grade: gradeQuery || "all",
    subject: "english",
    dialogues,
  });
});

// 4. نصوص وقصائد الأدب العربي (مع دعم تصفية الصف ?grade=9 أو 12)
audioRouter.get("/arabic/texts", (req: Request, res: Response) => {
  const gradeQuery = req.query.grade ? parseInt(req.query.grade as string, 10) : null;
  let texts = ARABIC_TEXTS;
  if (gradeQuery === 9 || gradeQuery === 12) {
    texts = ARABIC_TEXTS.filter((t) => t.grade === gradeQuery);
  }

  res.json({
    count: texts.length,
    grade: gradeQuery || "all",
    subject: "arabic",
    texts,
  });
});

// 5. الأحاديث النبوية الشريفة (مع دعم تصفية الصف ?grade=9 أو 12)
audioRouter.get("/hadith/texts", (req: Request, res: Response) => {
  const gradeQuery = req.query.grade ? parseInt(req.query.grade as string, 10) : null;
  let hadiths = HADITH_TEXTS;
  if (gradeQuery === 9 || gradeQuery === 12) {
    hadiths = HADITH_TEXTS.filter((h) => h.grade === gradeQuery);
  }

  res.json({
    count: hadiths.length,
    grade: gradeQuery || "all",
    subject: "hadith",
    hadiths,
  });
});

// 6. جلب المحتوى الصوتي المرتبط بدرس معين مباشرة
audioRouter.get("/lesson/:lessonId", (req: Request, res: Response) => {
  const lessonId = parseInt(req.params.lessonId, 10);
  const reciterId = (req.query.reciter as string) || "alafasy";
  const currentReciter = RECITERS.find((r) => r.id === reciterId) || RECITERS[0];

  // 1. فحص سورة يس
  const yasinAyat = YASIN_AYAT.filter((a) => a.lessonId === lessonId);
  if (yasinAyat.length > 0) {
    return res.json({
      type: "quran",
      title: yasinAyat[0].lessonTitle,
      surahName: "سورة يس",
      surahNumber: 36,
      reciter: currentReciter,
      allReciters: RECITERS,
      ayat: yasinAyat.map((a) => ({ ...a, surahNumber: 36, audioUrl: getAyahAudioUrl(36, a.ayah, currentReciter.id) })),
      startAyah: yasinAyat[0].ayah,
      endAyah: yasinAyat[yasinAyat.length - 1].ayah,
    });
  }

  // 2. فحص سورة الحجرات
  const hujuratAyat = HUJURAT_AYAT.filter((a) => a.lessonId === lessonId);
  if (hujuratAyat.length > 0) {
    return res.json({
      type: "quran",
      title: hujuratAyat[0].lessonTitle,
      surahName: "سورة الحجرات",
      surahNumber: 49,
      reciter: currentReciter,
      allReciters: RECITERS,
      ayat: hujuratAyat.map((a) => ({ ...a, surahNumber: 49, audioUrl: getAyahAudioUrl(49, a.ayah, currentReciter.id) })),
      startAyah: hujuratAyat[0].ayah,
      endAyah: hujuratAyat[hujuratAyat.length - 1].ayah,
    });
  }

  // 3. فحص سورة الفرقان (عباد الرحمن)
  const furqanAyat = FURQAN_IBAD_AYAT.filter((a) => a.lessonId === lessonId);
  if (furqanAyat.length > 0) {
    return res.json({
      type: "quran",
      title: furqanAyat[0].lessonTitle,
      surahName: "سورة الفرقان (عباد الرحمن)",
      surahNumber: 25,
      reciter: currentReciter,
      allReciters: RECITERS,
      ayat: furqanAyat.map((a) => ({ ...a, surahNumber: 25, audioUrl: getAyahAudioUrl(25, a.ayah, currentReciter.id) })),
      startAyah: furqanAyat[0].ayah,
      endAyah: furqanAyat[furqanAyat.length - 1].ayah,
    });
  }

  // 4. فحص سورة النور
  const nurAyat = NUR_AYAT.filter((a) => a.lessonId === lessonId);
  if (nurAyat.length > 0) {
    return res.json({
      type: "quran",
      title: nurAyat[0].lessonTitle,
      surahName: "سورة النور",
      surahNumber: 24,
      reciter: currentReciter,
      allReciters: RECITERS,
      ayat: nurAyat.map((a) => ({ ...a, surahNumber: 24, audioUrl: getAyahAudioUrl(24, a.ayah, currentReciter.id) })),
      startAyah: nurAyat[0].ayah,
      endAyah: nurAyat[nurAyat.length - 1].ayah,
    });
  }

  // 5. فحص سورة الروم
  const rumAyat = RUM_AYAT.filter((a) => a.lessonId === lessonId);
  if (rumAyat.length > 0) {
    return res.json({
      type: "quran",
      title: rumAyat[0].lessonTitle,
      surahName: "سورة الروم",
      surahNumber: 30,
      reciter: currentReciter,
      allReciters: RECITERS,
      ayat: rumAyat.map((a) => ({ ...a, surahNumber: 30, audioUrl: getAyahAudioUrl(30, a.ayah, currentReciter.id) })),
      startAyah: rumAyat[0].ayah,
      endAyah: rumAyat[rumAyat.length - 1].ayah,
    });
  }

  // 6. فحص محادثات الإنجليزي
  const engDialogue = ENGLISH_DIALOGUES.find((d) => d.lessonId === lessonId);
  if (engDialogue) {
    return res.json({
      type: "english",
      dialogue: engDialogue,
    });
  }

  // 7. فحص نصوص الأدب العربي
  const arabText = ARABIC_TEXTS.find((t) => t.lessonId === lessonId);
  if (arabText) {
    return res.json({
      type: "arabic",
      text: arabText,
    });
  }

  // 8. فحص الأحاديث النبوية
  const hadith = HADITH_TEXTS.find((h) => h.lessonId === lessonId);
  if (hadith) {
    return res.json({
      type: "hadith",
      hadith,
    });
  }

  return res.status(404).json({
    hasAudio: false,
    message: "لا يتوفر ملف صوتي مخصص لهذا الدرس حالياً.",
  });
});

export default audioRouter;
''')

full_code = "".join(out)
with open("artifacts/api-server/src/routes/audio.ts", "w", encoding="utf-8") as f:
    f.write(full_code)

print("Generated artifacts/api-server/src/routes/audio.ts successfully! Size:", len(full_code), "characters")
