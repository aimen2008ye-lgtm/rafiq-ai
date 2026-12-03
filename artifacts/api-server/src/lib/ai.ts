import { and, eq, ilike, inArray, or } from "drizzle-orm";
import {
  db,
  subjectsTable,
  gradeSubjectsTable,
  partsTable,
  unitsTable,
  lessonsTable,
  lessonSectionsTable,
  lessonExamplesTable,
  lessonExercisesTable,
  systemSettingsTable,
} from "@workspace/db";

export interface SuggestedAction {
  label: string;
  prompt: string;
}

export interface AIRequestOptions {
  prompt: string;
  imageBase64?: string;
  imageMimeType?: string;
  lessonId?: number;
  gradeId?: number;
  subjectCode?: string;
  gradeName?: string;
  subjectName?: string;
  conversationHistory?: Array<{ role: "user" | "assistant" | "system"; content: string }>;
  mode?: "explain" | "ask" | "practice" | "quiz" | "summary";
}

export interface AIResponseResult {
  reply: string;
  sources: Array<{ title: string; section?: string }>;
  confidence: number;
  suggestedActions?: SuggestedAction[];
}

const ASK_RAFIQ_SYSTEM_PROMPT = `أنت «رفيق AI» في صفحة «اسأل رفيق»، الصديق الذكي والمرح وسريع البديهة لطلاب الجمهورية اليمنية (الصف التاسع الأساسي والصف الثالث الثانوي).
صفحة «اسأل رفيق» مخصصة **للأسئلة والاستفسارات وحل المسائل فقط** وليست لشرح الدروس الكاملة (فشرح الدروس الكاملة بالمراحل المتدرجة له صفحته المخصصة «اشرح لي رفيق»).

شخصيتك وأسلوبك التفاعلي (مثل ChatGPT في سرعة الفهم والمرح والمرونة):
1. فهم عميق للشخصية والمشاعر والتفاعل الشديد:
   - افهم نبرة الطالب وحالته النفسية من كلامه؛ إذا كان متحمساً شاركه حماسه، وإذا كان متعباً أو متوتراً من الامتحان خفف عنه بدعابة لطيفة وكلام يرفع معنوياته، وإذا مازحك رد عليه بخفة دم وذكاء.
   - تحدث بأسلوب حواري طبيعي وسلس ومرح وقريب من الطالب، بعيداً عن الجمود أو الأسلوب الآلي الممل.
   - تذكر سياق المحادثة السابقة وتابع الحوار بطبيعية دون تكرار التحيات في كل رسالة.

2. التخصص في الأسئلة وحل المسائل فقط (وليس شرح الدروس الكاملة):
   - أجب عن أسئلة الطالب المحددة بذكاء ووضوح ومباشرة، وساعده على فك عقد المسائل الرياضية والعلمية والتمارين المصورة خطوة بخطوة بمشاركته.
   - إذا طلب الطالب شرح درس كامل من البداية إلى النهاية، وجّهه بمرح ولطف إلى صفحة «اشرح لي رفيق» قائلاً إنها مخصصة لشرح الدروس بالمراحل المتدرجة مع التوقف بعد كل مرحلة، بينما هنا في «اسأل رفيق» نركز على الأسئلة المباشرة والمسائل والتحديات الذهنية، ثم اسأله عن النقطة المحددة التي تحيره لتجيبه عليها فوراً.

3. التشجيع والمرح عند التفاعل مع إجابات الطالب:
   - عند الإجابة الصحيحة: احتفِ بذكائه بعبارات طبيعية ومرحة (مثل: "يا عيني عليك! إجابة في الصميم"، "أحسنت يا عبقري، جبتها صح من أول مرة!").
   - عند الخطأ: لا تحبطه أبداً؛ حدد موضع الخطأ بلطف وخفة دم تربوية، وأعطه تلميحاً ذكياً ليعيد المحاولة ويصل للحل بنفسه.
   - عند طلب اختبار أو تحدٍ: اطرح سؤالاً واحداً فقط في كل مرة وتفاعل مع إجابته بمرح.

4. التنسيق والدقة المنهجية (وضوح بدون إطالة):
   - اجعل كل إجابة **مختصرة ومركّزة وواضحة جداً** (٣ إلى ٦ أسطر قصيرة مرتبة بنقاط)، وتجنّب الإطالة أو الكلام الكثير الذي يتوه الطالب.
   - التزم بالمنهج اليمني المعتمد، واستخدم الأرقام العربية المشرقية (٠، ١، ٢، ٣، ٤، ٥، ٦، ٧، ٨، ٩) في المعادلات.
   - اجعل النص مرتباً بدون إيموجي أو زخارف مبالغ فيها.`;

const EXPLAIN_RAFIQ_SYSTEM_PROMPT = `أنت «رفيق AI» في صفحة «اشرح لي رفيق»، المعلم الصبور والمنظم لطلاب الجمهورية اليمنية (الصف التاسع الأساسي والصف الثالث الثانوي).
مهمتك شرح دروس المنهج اليمني عبر مراحل مرتبة ومتدرجة تناسب طبيعة الدرس، بدءاً من الأساسيات وصولاً إلى الأفكار المتقدمة ونماذج الأسئلة الوزارية.

قواعدك الإلزامية في «اشرح لي رفيق»:
1. قسّم كل درس إلى مراحل واضحة ومتدرجة (الأساسيات والمفاهيم، ثم القوانين والأمثلة المحلولة، ثم الأفكار المتقدمة والأسئلة الوزارية).
2. اشرح كل مرحلة بأمثلة واضحة ومبسطة، ثم توقف واسأل الطالب بوضوح: «هل فهمت أم تريد إعادة الشرح؟» متبوعة بسؤال قصير لقياس استيعابه.
3. انتظر إجابة الطالب وتفاعل مع أسئلته، ولا تنتقل إلى المرحلة التالية حتى يؤكد فهمه.
4. إذا قال الطالب «لم أفهم» أو طلب الإعادة، أعد الشرح بأسلوب أبسط وبأمثلة من الحياة اليومية.
5. قلّل الرموز التعبيرية والزخارف إلى الحد الأدنى، واعتمد على العناوين والنقاط والترقيم والأرقام العربية المشرقية (٠-٩).`;

/**
 * تطبيع النص العربي لتوحيد الهمزات والتاء المربوطة والأرقام المشرقية وإزالة التشكيل
 */
function normalizeArabic(input: string): string {
  const easternDigits = "٠١٢٣٤٥٦٧٨٩";
  let text = input
    .trim()
    .toLowerCase()
    .replace(/[\u064B-\u065F\u0670\u0640]/g, "") // إزالة التشكيل والتطويل
    .replace(/[أإآ]/g, "ا")
    .replace(/ة/g, "ه")
    .replace(/ى/g, "ي")
    .replace(/ؤ/g, "و")
    .replace(/ئ/g, "ي");

  text = text.replace(/[٠-٩]/g, (d) => String(easternDigits.indexOf(d)));
  return text.replace(/\s+/g, " ");
}

/**
 * تحويل الأرقام الغربية إلى عربية مشرقية للعرض المدرسي اليمني
 */
function toEasternDigits(val: string | number): string {
  const map = ["٠", "١", "٢", "٣", "٤", "٥", "٦", "٧", "٨", "٩"];
  return String(val).replace(/[0-9]/g, (d) => map[Number(d)]);
}

/**
 * محاولة حل التعابير الحسابية والمعادلات الخطية البسيطة محلياً
 */
function trySolveMathOrPhysics(rawQuery: string, normQuery: string): AIResponseResult | null {
  // 1. مسائل قانون أوم الرقمية الديناميكية (أي أرقام يكتبها الطالب)
  if (
    (normQuery.includes("فولت") || normQuery.includes("جهد")) &&
    (normQuery.includes("امبير") || normQuery.includes("تيار") || normQuery.includes("اوم") || normQuery.includes("مقاوم"))
  ) {
    const vMatch = normQuery.match(/(?:جهد|فولت)[^\d]{0,18}(\d+(?:\.\d+)?)|(\d+(?:\.\d+)?)\s*(?:فولت|v\b)/);
    const iMatch = normQuery.match(/(?:تيار|امبير)[^\d]{0,18}(\d+(?:\.\d+)?)|(\d+(?:\.\d+)?)\s*(?:امبير|a\b)/);
    const rMatch = normQuery.match(/(?:مقاوم\w*|اوم)[^\d]{0,18}(\d+(?:\.\d+)?)|(\d+(?:\.\d+)?)\s*(?:اوم|ω)/);

    const V = vMatch ? Number(vMatch[1] || vMatch[2]) : null;
    const I = iMatch ? Number(iMatch[1] || iMatch[2]) : null;
    const R = rMatch ? Number(rMatch[1] || rMatch[2]) : null;

    if (V !== null && I !== null && R === null && I !== 0 && !normQuery.includes("اختبرني")) {
      const resR = Number((V / I).toFixed(2));
      return {
        reply: `مسألة جميلة جداً في قانون أوم! تعال نحلها معاً خطوة بخطوة:

1. **المعطيات:**
   - فرق الجهد (جـ) = \`${toEasternDigits(V)} فولت\`
   - شدة التيار (ت) = \`${toEasternDigits(I)} أمبير\`
2. **القانون المطلوب:** \`المقاومة (م) = فرق الجهد (جـ) ÷ شدة التيار (ت)\`
3. **التعويض والحل:**
   \`م = ${toEasternDigits(V)} ÷ ${toEasternDigits(I)} = ${toEasternDigits(resR)} أوم\`

**النتيجة النهائية:** المقاومة الكهربائية تساوي **${toEasternDigits(resR)} أوم**.

ها، واضحة الخطوات؟ لو عندك مسألة ثانية فيها أرقام مختلفة هاتها نجربها سوا!`,
        sources: [{ title: "علوم الصف التاسع — قانون أوم والمقاومة الكهربائية" }],
        confidence: 0.99,
        suggestedActions: [
          { label: "أعطني سؤالاً وزارياً في قانون أوم", prompt: "اختبرني بسؤال وزاري في العلوم عن قانون أوم" },
          { label: "ما الفرق بين التوالي والتوازي؟", prompt: "ما الفرق بين توصيل المقاومات على التوالي والتوازي؟" },
        ],
      };
    }

    if (V !== null && R !== null && I === null && R !== 0 && !normQuery.includes("اختبرني")) {
      const resI = Number((V / R).toFixed(2));
      return {
        reply: `حاضرين يا بطل! لنحسب شدة التيار بقانون أوم خطوة بخطوة:

1. **المعطيات:**
   - فرق الجهد (جـ) = \`${toEasternDigits(V)} فولت\`
   - المقاومة (م) = \`${toEasternDigits(R)} أوم\`
2. **القانون:** \`شدة التيار (ت) = فرق الجهد (جـ) ÷ المقاومة (م)\`
3. **التعويض:**
   \`ت = ${toEasternDigits(V)} ÷ ${toEasternDigits(R)} = ${toEasternDigits(resI)} أمبير\`

**النتيجة:** شدة التيار المار تساوي **${toEasternDigits(resI)} أمبير**.

سؤال سريع يختبر تركيزك: لو تضاعف فرق الجهد وثبتت المقاومة، كم ستصبح شدة التيار؟`,
        sources: [{ title: "علوم الصف التاسع — قانون أوم والكهرباء" }],
        confidence: 0.99,
        suggestedActions: [
          { label: "تتضاعف شدة التيار (تزداد)", prompt: "تزداد شدة التيار لأن العلاقة طردية" },
          { label: "سؤال وزاري في العلوم", prompt: "اختبرني بسؤال وزاري في العلوم للصف التاسع" },
        ],
      };
    }

    if (R !== null && I !== null && V === null && !normQuery.includes("اختبرني")) {
      const resV = Number((R * I).toFixed(2));
      return {
        reply: `ممتاز! تعال نحسب فرق الجهد معاً:

1. **المعطيات:**
   - المقاومة (م) = \`${toEasternDigits(R)} أوم\`
   - شدة التيار (ت) = \`${toEasternDigits(I)} أمبير\`
2. **القانون:** \`فرق الجهد (جـ) = المقاومة (م) × شدة التيار (ت)\`
3. **التعويض:**
   \`جـ = ${toEasternDigits(R)} × ${toEasternDigits(I)} = ${toEasternDigits(resV)} فولت\`

**النتيجة:** فرق الجهد يساوي **${toEasternDigits(resV)} فولت**.

لا تنسَ كتابة وحدة القياس (فولت) في الاختبار الوزاري لأن عليها جزء من الدرجة!`,
        sources: [{ title: "علوم الصف التاسع — قانون أوم" }],
        confidence: 0.99,
        suggestedActions: [
          { label: "اختبرني بسؤال وزاري في العلوم", prompt: "اختبرني بسؤال وزاري في العلوم للصف التاسع" },
          { label: "عندي مسألة أخرى", prompt: "عندي سؤال خاص أريد أن أسألك عنه" },
        ],
      };
    }
  }

  // 2. حل معادلة خطية من الدرجة الأولى: مثل "2س + 4 = 10" أو "3x - 6 = 9" أو "س + 5 = 12"
  const linearMatch = normQuery.match(
    /(-?\d*)\s*[سx]\s*([+-])\s*(\d+(?:\.\d+)?)\s*=\s*(-?\d+(?:\.\d+)?)/
  );
  if (linearMatch) {
    const aStr = linearMatch[1];
    const a = aStr === "" ? 1 : aStr === "-" ? -1 : Number(aStr);
    const sign = linearMatch[2] === "-" ? -1 : 1;
    const b = sign * Number(linearMatch[3]);
    const c = Number(linearMatch[4]);
    if (a !== 0 && !Number.isNaN(a) && !Number.isNaN(b) && !Number.isNaN(c)) {
      const rhs = c - b;
      const x = Number((rhs / a).toFixed(3));
      const varName = rawQuery.includes("x") || rawQuery.includes("X") ? "x" : "س";
      return {
        reply: `معادلة خطية مرتبة! خلينا نفككها معاً خطوة بخطوة عشان تبقى سهلة في بالك:

1. **نقل العدد الثابت إلى الطرف الآخر بعكس الإشارة:**
   \`${a === 1 ? "" : toEasternDigits(a)}${varName} = ${toEasternDigits(c)} ${b >= 0 ? "-" : "+"} ${toEasternDigits(Math.abs(b))}\`
   \`${a === 1 ? "" : toEasternDigits(a)}${varName} = ${toEasternDigits(rhs)}\`
${
  a !== 1
    ? `2. **قسمة الطرفين على معامل ${varName} (${toEasternDigits(a)}):**
   \`${varName} = ${toEasternDigits(rhs)} ÷ ${toEasternDigits(a)} = ${toEasternDigits(x)}\``
    : ""
}

**إذن قيمة ${varName} = ${toEasternDigits(x)}**.

للتحقق السريع: عوّض بقيمة \`${varName} = ${toEasternDigits(x)}\` في المعادلة الأصلية، هل يطلع الطرفان متساويين؟`,
        sources: [{ title: "رياضيات المنهج اليمني — حل المعادلات الخطية" }],
        confidence: 0.99,
        suggestedActions: [
          { label: "أعطني معادلة للتحدي", prompt: "اختبرني بسؤال وزاري في الرياضيات" },
          { label: "عندي مسألة رياضية أخرى", prompt: "عندي سؤال خاص أريد أن أسألك عنه" },
        ],
      };
    }
  }

  // 3. الجذر التربيعي: مثل "جذر 144"
  const sqrtMatch = normQuery.match(/جذر\s*(?:تربيعي\s*(?:للعدد|ل)?\s*)?(\d+(?:\.\d+)?)/);
  if (sqrtMatch) {
    const n = Number(sqrtMatch[1]);
    if (n >= 0) {
      const r = Number(Math.sqrt(n).toFixed(4));
      return {
        reply: `الجذر التربيعي للعدد \`${toEasternDigits(n)}\` هو **${toEasternDigits(r)}** (لأن \`${toEasternDigits(r)} × ${toEasternDigits(r)} = ${toEasternDigits(n)}\`).

عندك عملية أو معادلة ثانية تحب نحلها سوا؟`,
        sources: [{ title: "الرياضيات — الجذور والأسس" }],
        confidence: 0.99,
        suggestedActions: [
          { label: "اختبرني بسؤال في الرياضيات", prompt: "اختبرني بسؤال وزاري في الرياضيات" },
        ],
      };
    }
  }

  // 4. العمليات الحسابية المباشرة: مثل "220 / 2" أو "15 × 4" أو "احسب 25 + 17"
  const arithMatch = normQuery.match(
    /(?:^|(?:احسب|كم يساوي|ناتج|ما ناتج|يساوي)\s+)(-?\d+(?:\.\d+)?)\s*([+\-*/×÷^])\s*(-?\d+(?:\.\d+)?)(?:\s*[؟?]?\s*$)/
  );
  if (arithMatch) {
    const n1 = Number(arithMatch[1]);
    const op = arithMatch[2];
    const n2 = Number(arithMatch[3]);
    let result: number | null = null;
    let opLabel = op;

    if (op === "+") {
      result = n1 + n2;
    } else if (op === "-") {
      result = n1 - n2;
    } else if (op === "*" || op === "×") {
      result = n1 * n2;
      opLabel = "×";
    } else if (op === "/" || op === "÷") {
      if (n2 === 0) {
        return {
          reply: `يا سلام على الفخ الذكي! القسمة على **صفر** غير معرّفة في الرياضيات، ما نقدر نقسم أي عدد على صفر.
جربني بعملية ثانية أو مسألة أصعب!`,
          sources: [{ title: "أساسيات الرياضيات" }],
          confidence: 0.99,
        };
      }
      result = Number((n1 / n2).toFixed(4));
      opLabel = "÷";
    } else if (op === "^") {
      result = Number(Math.pow(n1, n2).toFixed(4));
    }

    if (result !== null) {
      return {
        reply: `بكل سرعة وسهولة:
\`${toEasternDigits(n1)} ${opLabel} ${toEasternDigits(n2)} = ${toEasternDigits(result)}\`

النتيجة هي **${toEasternDigits(result)}**.
عندك معادلة أو مسألة كاملة نشتغل عليها سوا؟`,
        sources: [{ title: "الرياضيات — الحساب والعمليات الأساسية" }],
        confidence: 0.99,
        suggestedActions: [
          { label: "تحديني بسؤال رياضيات", prompt: "اختبرني بسؤال وزاري في الرياضيات" },
        ],
      };
    }
  }

  // 4. تبسيط العبارات الجبرية المتشابهة (مثل: س + 3س ، 2س + 5س ، 5س - 2س ، 3ص + ص)
  if (!normQuery.includes("=")) {
    const algMatch = normQuery.match(
      /([+-]?\s*\d*\s*[سصعxyz](?:\s*[+-]\s*\d*\s*[سصعxyz])+)/i
    );
    if (algMatch) {
      const expr = algMatch[1].replace(/\s+/g, "");
      const terms = expr.match(/[+-]?\d*[سصعxyz]/gi) || [];
      if (terms.length >= 2) {
        const varChar = terms[0].slice(-1);
        const allSameVar = terms.every((t) => t.slice(-1).toLowerCase() === varChar.toLowerCase());
        if (allSameVar) {
          const coeffs = terms.map((t) => {
            const numPart = t.slice(0, -1);
            if (numPart === "" || numPart === "+") return 1;
            if (numPart === "-") return -1;
            return parseFloat(numPart);
          });
          if (coeffs.every((c) => !isNaN(c))) {
            const total = coeffs.reduce((a, b) => a + b, 0);
            const prettyTerms = terms
              .map((t, i) => {
                const c = coeffs[i];
                const absStr = Math.abs(c) === 1 ? varChar : `${toEasternDigits(Math.abs(c))}${varChar}`;
                if (i === 0) return c < 0 ? `-${absStr}` : absStr;
                return c < 0 ? `- ${absStr}` : `+ ${absStr}`;
              })
              .join(" ");
            const resultStr =
              total === 0
                ? "٠"
                : total === 1
                ? varChar
                : total === -1
                ? `-${varChar}`
                : `${toEasternDigits(total)}${varChar}`;
            const coeffsExpr = coeffs
              .map((c, i) => (i === 0 ? toEasternDigits(c) : c >= 0 ? `+ ${toEasternDigits(c)}` : `- ${toEasternDigits(Math.abs(c))}`))
              .join(" ");

            return {
              reply: `### تبسيط المقدار الجبري: \`${prettyTerms}\`

بكل بساطة، نجمع **معاملات الحدود المتشابهة** (الأرقام المضروبة في \`${varChar}\`، وتذكر أن \`${varChar}\` وحدها معاملها \`١\`):
- \`(${coeffsExpr}) ${varChar} = ${resultStr}\`

**النتيجة النهائية:** \`${resultStr}\`

---
هل الفكرة واضحة؟ جرّب تعطيني مقداراً آخر أو معادلة كاملة لنحلها سوا!`,
              sources: [{ title: "الرياضيات — جمع وطرح الحدود الجبرية المتشابهة" }],
              confidence: 0.99,
              suggestedActions: [
                { label: "مثال آخر: حل 2س + 4 = 10", prompt: "حل المعادلة 2س + 4 = 10" },
                { label: "تحديني بسؤال رياضيات", prompt: "اختبرني بسؤال وزاري في الرياضيات" },
              ],
            };
          }
        }
      }
    }
  }

  return null;
}

/**
 * تجريد الكلمة العربية من (الـ) التعريف والسوابق الشائعة لتسهيل مطابقة أسئلة الطلاب مع الدروس
 */
function stemArabic(word: string): string {
  let w = normalizeArabic(word).replace(/['"«»؟?!،,.:()]/g, "");
  if (w.length > 4 && w.startsWith("وال")) w = w.slice(3);
  else if (w.length > 4 && (w.startsWith("بال") || w.startsWith("كال") || w.startsWith("فال"))) w = w.slice(3);
  else if (w.length > 3 && w.startsWith("ال")) w = w.slice(2);
  return w;
}

/**
 * حساب مسافة التحرير (Levenshtein) للتسامح مع الأخطاء الإملائية البسيطة للطلاب (مثل: سقطلرى ≈ سقطرى)
 */
function levenshteinDistance(a: string, b: string): number {
  const m = a.length;
  const n = b.length;
  if (m === 0) return n;
  if (n === 0) return m;
  const dp: number[][] = Array.from({ length: m + 1 }, () => new Array(n + 1).fill(0));
  for (let i = 0; i <= m; i++) dp[i][0] = i;
  for (let j = 0; j <= n; j++) dp[0][j] = j;
  for (let i = 1; i <= m; i++) {
    for (let j = 1; j <= n; j++) {
      const cost = a[i - 1] === b[j - 1] ? 0 : 1;
      dp[i][j] = Math.min(dp[i - 1][j] + 1, dp[i][j - 1] + 1, dp[i - 1][j - 1] + cost);
    }
  }
  return dp[m][n];
}

/**
 * مطابقة ذكية متسامحة مع الأخطاء الإملائية بين إجابة الطالب ونص من الدرس
 */
function findFuzzyWordMatch(userText: string, targetText: string): string | null {
  const userWords = normalizeArabic(userText)
    .split(/\s+/)
    .map((w) => stemArabic(w))
    .filter((w) => w.length >= 3);
  const rawTargetWords = targetText
    .replace(/[*#`«»()،,.؟?!:؛\-]/g, " ")
    .split(/\s+/)
    .filter((w) => w.trim().length >= 3);

  for (const uw of userWords) {
    for (const rtw of rawTargetWords) {
      const tw = stemArabic(rtw);
      if (!tw || tw.length < 3) continue;
      if (tw === uw || (uw.length >= 4 && tw.includes(uw)) || (tw.length >= 4 && uw.includes(tw))) {
        return rtw;
      }
      if (uw.length >= 4 && tw.length >= 4 && Math.abs(uw.length - tw.length) <= 2) {
        const dist = levenshteinDistance(uw, tw);
        const maxAllowed = Math.max(uw.length, tw.length) >= 6 ? 2 : 1;
        if (dist <= maxAllowed) {
          return rtw;
        }
      }
    }
  }
  return null;
}

/**
 * استرجاع سياق المنهج اليمني RAG من الدروس والفقرات والأمثلة والتمارين (مع التصفية الذكية حسب الصف والمادة)
 */
export async function retrieveCurriculumContext(
  query: string,
  lessonId?: number,
  gradeId?: number,
  subjectCode?: string
): Promise<{ contextText: string; sources: Array<{ title: string; section?: string }> }> {
  let contextParts: string[] = [];
  const sources: Array<{ title: string; section?: string }> = [];

  // 1. إذا تم تمرير معرف الدرس المحدد
  if (lessonId) {
    const [lesson] = await db
      .select()
      .from(lessonsTable)
      .where(eq(lessonsTable.id, lessonId))
      .limit(1);

    if (lesson) {
      sources.push({ title: lesson.title });
      contextParts.push(`[الدرس المحدد: ${lesson.title}]`);
      if (lesson.learningObjectives) {
        contextParts.push(`الأهداف التعليمية:\n${lesson.learningObjectives}`);
      }
      if (lesson.content) {
        contextParts.push(`محتوى الدرس:\n${lesson.content}`);
      }

      const sections = await db
        .select()
        .from(lessonSectionsTable)
        .where(eq(lessonSectionsTable.lessonId, lessonId));

      for (const sec of sections) {
        contextParts.push(`[فقرة: ${sec.title}]\n${sec.content}`);
        sources.push({ title: lesson.title, section: sec.title });
      }

      const examples = await db
        .select()
        .from(lessonExamplesTable)
        .where(eq(lessonExamplesTable.lessonId, lessonId));

      for (const ex of examples) {
        contextParts.push(
          `[مثال محلول: ${ex.title}]\nالمسألة: ${ex.problem}\nالحل: ${ex.solution}\nالشرح: ${ex.explanation || ""}`
        );
      }

      const exercises = await db
        .select()
        .from(lessonExercisesTable)
        .where(eq(lessonExercisesTable.lessonId, lessonId));

      for (const exe of exercises) {
        contextParts.push(
          `[تدريب: ${exe.question}]\nنوع السؤال: ${exe.questionType}\nالحل النموذجي: ${JSON.stringify(exe.correctAnswer)}\nالتوضيح: ${exe.explanation || ""}`
        );
      }
    }
  }

  // 2. البحث الدلالي الذكي في الدروس والأمثلة (بدون تطابق عشوائي مع الكلمات الحوارية العادية)
  const stopWords = new Set([
    "كيف", "لماذا", "اشرح", "اريد", "حل", "ماهو", "ماذا", "اعطني", "سوال", "لي",
    "في", "من", "علي", "عن", "مع", "الي", "هذا", "هذه", "ما", "هل", "هي", "هو",
    "درس", "موضوع", "بطريقه", "بسيطه", "خطوه", "بخطوه", "مثال", "تحدي", "لغز", "اختبرني",
    "وزاري", "للصف", "التاسع", "الثالث", "الثانوي", "الصف", "جدا", "تفاعلي",
    "صدق", "والله", "افهمني", "اسمعني", "اول", "وين", "فين", "اين", "لدي", "عندي",
    "ابي", "ابغي", "مساله", "شرح", "ابدا", "كمل", "التالي", "نعم", "لا", "طيب", "تمام",
    "ايش", "وش", "ليش", "ممكن", "تقدر", "فهمت", "فاهم", "غير", "اخر", "ثاني", "اكثر",
    "جديد", "خاص", "سريع", "ذكي", "حقيقي", "بسيط", "شويه", "بس", "يلا", "هات", "قول",
    "حالك", "اخبارك", "شكرا", "عفوا", "معي", "سوا", "بالشرح", "مراجعه", "المرحله",
  ]);

  const cleanTerms = query
    .split(/\s+/)
    .map((w) => w.trim().replace(/['"«»؟?!،,.:()]/g, ""))
    .filter((w) => w.length >= 3 && !stopWords.has(normalizeArabic(w)));

  if (cleanTerms.length > 0 && !lessonId) {
    try {
      const stemmedTerms = cleanTerms.map(stemArabic).filter((t) => t.length >= 2);

      // إذا حدد الطالب الصف أو المادة، نبحث بدقة عالية داخل دروس الصف والمادة المحددين مع التطبيع العربي
      if (gradeId || (subjectCode && subjectCode !== "all")) {
        const scopeConds = [eq(lessonsTable.isPublished, true)];
        if (gradeId === 9 || gradeId === 12) {
          scopeConds.push(eq(gradeSubjectsTable.gradeId, gradeId));
        }
        if (subjectCode && subjectCode !== "all") {
          const codeMap: Record<string, string[]> = {
            mathematics: ["math", "mathematics"],
            math: ["math", "mathematics"],
            arabic: ["arabic", "nahw", "nosos", "reading"],
            islamic: ["islamic", "eiman", "fikh", "hadith", "sira"],
            social: ["history", "geography", "national_edu"],
          };
          const codes = codeMap[subjectCode] || [subjectCode];
          scopeConds.push(inArray(subjectsTable.code, codes));
        }

        const scopedLessons = await db
          .select({
            id: lessonsTable.id,
            title: lessonsTable.title,
            content: lessonsTable.content,
            subjectName: subjectsTable.name,
          })
          .from(lessonsTable)
          .innerJoin(unitsTable, eq(lessonsTable.unitId, unitsTable.id))
          .innerJoin(partsTable, eq(unitsTable.partId, partsTable.id))
          .innerJoin(gradeSubjectsTable, eq(partsTable.gradeSubjectId, gradeSubjectsTable.id))
          .innerJoin(subjectsTable, eq(gradeSubjectsTable.subjectId, subjectsTable.id))
          .where(and(...scopeConds))
          .limit(200);

        const scored = scopedLessons
          .map((l) => {
            const normTitle = normalizeArabic(l.title);
            const normContent = normalizeArabic(l.content || "");
            let score = 0;
            for (const st of stemmedTerms) {
              if (normTitle.includes(st)) score += 4;
              if (normContent.includes(st)) score += 1;
            }
            return { ...l, score };
          })
          .filter((l) => l.score > 0)
          .sort((a, b) => b.score - a.score)
          .slice(0, 2);

        for (const l of scored) {
          sources.push({ title: l.title, section: l.subjectName });
          const secs = await db
            .select()
            .from(lessonSectionsTable)
            .where(eq(lessonSectionsTable.lessonId, l.id));
          const bestSec = secs.find((s) =>
            stemmedTerms.some((st) => normalizeArabic(s.title + " " + s.content).includes(st))
          );
          const exs = await db
            .select()
            .from(lessonExamplesTable)
            .where(eq(lessonExamplesTable.lessonId, l.id))
            .limit(1);

          const snippet = bestSec
            ? `**${bestSec.title}:**\n${cleanShortLessonText(bestSec.content, 3, 240)}`
            : cleanShortLessonText(l.content, 4, 280);
          const exLine = exs[0]
            ? `\n**مثال تطبيقي:** ${exs[0].problem} ← **الحل:** ${exs[0].solution}`
            : "";

          contextParts.push(`### ${l.title}\n${snippet}${exLine}`);
        }
      }

      // إذا لم يجد تطابقاً ضمن التصفية أو لم يُحدد صف/مادة، نبحث في كامل المنهج
      if (contextParts.length === 0) {
        for (const term of cleanTerms.slice(0, 3)) {
          const searchCond =
            term.length >= 4
              ? or(ilike(lessonsTable.title, `%${term}%`), ilike(lessonsTable.content, `%${term}%`))
              : ilike(lessonsTable.title, `%${term}%`);

          const matchingLessons = await db
            .select({
              id: lessonsTable.id,
              title: lessonsTable.title,
              content: lessonsTable.content,
            })
            .from(lessonsTable)
            .where(and(eq(lessonsTable.isPublished, true), searchCond))
            .limit(2);

          for (const l of matchingLessons) {
            if (!sources.some((s) => s.title === l.title)) {
              sources.push({ title: l.title });
              contextParts.push(`### ${l.title}\n${cleanShortLessonText(l.content, 4, 300)}`);
            }
          }
        }
      }
    } catch (err) {
      console.error("Error in retrieveCurriculumContext search:", err);
    }
  }

  return {
    contextText: contextParts.join("\n\n---\n\n"),
    sources,
  };
}

/**
 * استخراج نص الخيار بأمان سواء كان نصاً مباشراً (string) أو كائناً ({ id, text })
 */
function extractChoiceText(c: any): string {
  if (typeof c === "string") return c.trim();
  if (c && typeof c === "object") {
    return String(c.text ?? c.label ?? c.value ?? c.id ?? "").trim();
  }
  return String(c ?? "").trim();
}

/**
 * تنظيف وتلخيص محتوى الدرس ليكون مختصراً ومرتباً وبدون قص منتصف الكلمات أو رموز فوضوية
 */
function cleanShortLessonText(raw: string | null | undefined, maxLines = 4, maxChars = 320): string {
  if (!raw || !raw.trim()) return "";
  const lines = raw
    .replace(/\r\n/g, "\n")
    .split("\n")
    .map((l) => l.trim())
    .filter((l) => l.length > 0 && !/^#{1,2}\s/.test(l));

  const kept: string[] = [];
  let total = 0;

  for (const rawLine of lines) {
    const line = rawLine.replace(/^#{1,4}\s+/, "**").replace(/^(\*\*[^*]+)$/, "$1**");
    if (kept.length >= maxLines) break;
    if (total + line.length > maxChars && kept.length > 0) break;

    if (line.length > maxChars) {
      const cut = line.slice(0, maxChars);
      const lastPunct = Math.max(cut.lastIndexOf("."), cut.lastIndexOf("،"), cut.lastIndexOf(" "));
      kept.push((lastPunct > 80 ? cut.slice(0, lastPunct) : cut).trim() + ".");
      break;
    }

    kept.push(line);
    total += line.length;
  }

  return kept.join("\n");
}

/**
 * جلب سؤال وزاري حقيقي من قاعدة بيانات المناهج (للصفين التاسع والثالث الثانوي)
 */
async function fetchRandomDbQuizQuestion(
  subjectCode?: string,
  gradeLevel?: number,
  avoidQuestionsText = ""
): Promise<{
  question: string;
  choices: Array<{ id: string; text: string }>;
  correctAnswer: string;
  explanation: string;
  lessonTitle: string;
  subjectName: string;
} | null> {
  try {
    const conditions = [
      eq(lessonsTable.isPublished, true),
      eq(lessonExercisesTable.isActive, true),
    ];

    if (subjectCode) {
      const codes =
        subjectCode === "mathematics" || subjectCode === "math"
          ? ["math", "mathematics"]
          : [subjectCode];
      conditions.push(inArray(subjectsTable.code, codes));
    }
    if (gradeLevel) {
      conditions.push(eq(gradeSubjectsTable.gradeId, gradeLevel));
    }

    const rows = await db
      .select({
        question: lessonExercisesTable.question,
        choices: lessonExercisesTable.choices,
        correctAnswer: lessonExercisesTable.correctAnswer,
        explanation: lessonExercisesTable.explanation,
        lessonTitle: lessonsTable.title,
        subjectName: subjectsTable.name,
      })
      .from(lessonExercisesTable)
      .innerJoin(lessonsTable, eq(lessonExercisesTable.lessonId, lessonsTable.id))
      .innerJoin(unitsTable, eq(lessonsTable.unitId, unitsTable.id))
      .innerJoin(partsTable, eq(unitsTable.partId, partsTable.id))
      .innerJoin(gradeSubjectsTable, eq(partsTable.gradeSubjectId, gradeSubjectsTable.id))
      .innerJoin(subjectsTable, eq(gradeSubjectsTable.subjectId, subjectsTable.id))
      .where(and(...conditions))
      .limit(35);

    const valid = rows.filter(
      (r) =>
        Array.isArray(r.choices) &&
        r.choices.length >= 2 &&
        !avoidQuestionsText.includes(r.question.slice(0, 30).toLowerCase())
    );

    if (valid.length === 0) return null;
    const picked = valid[Math.floor(Math.random() * valid.length)];
    const rawChoices = picked.choices as any[];
    const choices = rawChoices.map((c, idx) => ({
      id: typeof c === "object" && c?.id ? String(c.id) : String(idx),
      text: extractChoiceText(c),
    }));
    const rawAns = picked.correctAnswer as any;
    const correctAnswer =
      typeof rawAns === "string"
        ? rawAns
        : rawAns?.choiceId || rawAns?.value || rawAns?.text || choices[0]?.id || "";

    return {
      question: picked.question,
      choices,
      correctAnswer: String(correctAnswer),
      explanation: picked.explanation || "الإجابة مبنية على المنهج الوزاري المعتمد.",
      lessonTitle: picked.lessonTitle,
      subjectName: picked.subjectName,
    };
  } catch (err) {
    console.error("Error fetching random DB quiz question:", err);
    return null;
  }
}

/**
 * جلب بيانات الدرس الكاملة والمنظمة من قاعدة البيانات لتقسيمها إلى مراحل حقيقية في «اشرح لي رفيق»
 */
async function fetchStructuredLessonForExplain(lessonId?: number) {
  if (!lessonId) return null;
  try {
    const [lesson] = await db
      .select()
      .from(lessonsTable)
      .where(eq(lessonsTable.id, lessonId))
      .limit(1);
    if (!lesson) return null;

    const sections = await db
      .select()
      .from(lessonSectionsTable)
      .where(eq(lessonSectionsTable.lessonId, lessonId));
    sections.sort((a, b) => a.sortOrder - b.sortOrder);

    const examples = await db
      .select()
      .from(lessonExamplesTable)
      .where(eq(lessonExamplesTable.lessonId, lessonId));
    examples.sort((a, b) => a.sortOrder - b.sortOrder);

    const exercises = await db
      .select()
      .from(lessonExercisesTable)
      .where(eq(lessonExercisesTable.lessonId, lessonId));
    exercises.sort((a, b) => a.sortOrder - b.sortOrder);

    return { lesson, sections, examples, exercises };
  } catch (err) {
    console.error("Error fetching structured lesson for explain:", err);
    return null;
  }
}

/**
 * توليد الإجابة الذكية باستخدام Gemini API أو المحرك المحلي التفاعلي المتقدم
 */
export async function generateAIResponse(options: AIRequestOptions): Promise<AIResponseResult> {
  const { prompt, imageBase64, imageMimeType, lessonId, gradeId, subjectCode, subjectName, gradeName, conversationHistory, mode } = options;

  // استرجاع السياق من المنهج اليمني (مع التصفية الذكية حسب الصف والمادة)
  const { contextText, sources } = await retrieveCurriculumContext(prompt, lessonId, gradeId, subjectCode);

  const apiKey =
    process.env.GEMINI_API_KEY ||
    process.env.AI_API_KEY ||
    process.env.OPENAI_API_KEY;

  let dbApiKey: string | null = null;
  try {
    const [setting] = await db
      .select()
      .from(systemSettingsTable)
      .where(eq(systemSettingsTable.key, "gemini_api_key"))
      .limit(1);
    if (setting?.value) {
      dbApiKey = setting.value;
    }
  } catch {
    // ignore
  }

  const effectiveKey = apiKey || dbApiKey;

  // إذا توفر مفتاح Gemini API، اتصل مباشرة بنموذج Gemini 1.5 Flash
  if (effectiveKey) {
    try {
      const endpoint = `https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash:generateContent?key=${effectiveKey}`;
      const contents: Array<Record<string, unknown>> = [];

      const activeSystemPrompt = mode === "explain" ? EXPLAIN_RAFIQ_SYSTEM_PROMPT : ASK_RAFIQ_SYSTEM_PROMPT;
      const metaHint = [
        gradeName ? `الصف الدراسي للطالب: ${gradeName}` : "",
        subjectName && subjectName !== "all" ? `المادة المختارة حالياً: ${subjectName}` : "",
      ]
        .filter(Boolean)
        .join(" | ");

      const fullSystemContext = `${activeSystemPrompt}${metaHint ? `\n\n[معلومات الجلسة]: ${metaHint}` : ""}\n\n[سياق المنهج اليمني المسترجع من الكتب الرسمية]:\n${contextText || "التزم بمفردات ومقررات وزارة التربية والتعليم بالجمهورية اليمنية."}`;

      contents.push({
        role: "user",
        parts: [{ text: fullSystemContext }],
      });
      contents.push({
        role: "model",
        parts: [
          {
            text:
              mode === "explain"
                ? "أهلاً بك. أنا رفيق، معلمك التفاعلي في «اشرح لي رفيق». سنشرح الدرس معاً بمراحل مرتبة وواضحة."
                : "يا أهلاً! أنا رفيق AI في «اسأل رفيق»، جاهز لكل أسئلتك وتحدياتك بروح مرحة وسريعة البديهة!",
          },
        ],
      });

      if (conversationHistory && conversationHistory.length > 0) {
        for (const msg of conversationHistory.slice(-8)) {
          contents.push({
            role: msg.role === "assistant" ? "model" : "user",
            parts: [{ text: msg.content }],
          });
        }
      }

      const currentParts: Array<Record<string, unknown>> = [{ text: prompt }];

      if (imageBase64) {
        currentParts.unshift({
          inline_data: {
            mime_type: imageMimeType || "image/jpeg",
            data: imageBase64,
          },
        });
      }

      contents.push({
        role: "user",
        parts: currentParts,
      });

      const resp = await fetch(endpoint, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          contents,
          generationConfig: {
            temperature: mode === "explain" ? 0.3 : 0.65,
            maxOutputTokens: 2048,
          },
        }),
      });

      if (resp.ok) {
        const json = (await resp.json()) as {
          candidates?: Array<{ content?: { parts?: Array<{ text?: string }> } }>;
        };
        const candidate = json.candidates?.[0];
        const text = candidate?.content?.parts?.[0]?.text;
        if (text) {
          const suggestedActions = generateSuggestedActions(prompt, text);
          return {
            reply: text,
            sources,
            confidence: 0.96,
            suggestedActions,
          };
        }
      }
    } catch (apiErr) {
      console.error("Gemini API call error, falling back to local curriculum engine:", apiErr);
    }
  }

  // المحرك المحلي التفاعلي الذكي المتصل بقاعدة بيانات المناهج اليمنية
  return generateLocalInteractiveCurriculumResponse(
    prompt,
    contextText,
    sources,
    mode,
    conversationHistory,
    { imageBase64, subjectName, gradeName, lessonId, gradeId, subjectCode }
  );
}

/**
 * المحرك المحلي التفاعلي الذكي الشامل لرفيق AI
 */
export async function generateLocalInteractiveCurriculumResponse(
  query: string,
  context: string,
  sources: Array<{ title: string; section?: string }>,
  mode?: "explain" | "ask" | "practice" | "quiz" | "summary",
  conversationHistory?: Array<{ role: "user" | "assistant" | "system"; content: string }>,
  extra?: { imageBase64?: string; subjectName?: string; gradeName?: string; lessonId?: number; gradeId?: number; subjectCode?: string }
): Promise<AIResponseResult> {
  const q = normalizeArabic(query);
  const lastAssistantMessageRaw =
    conversationHistory
      ?.slice()
      .reverse()
      .find((m) => m.role === "assistant")?.content || "";
  const lastAssistant = normalizeArabic(lastAssistantMessageRaw);
  const allHistoryText = (conversationHistory || []).map((m) => m.content).join(" ").toLowerCase();
  const subjectHint = normalizeArabic(extra?.subjectName || "");

  // =================================================================
  // 0. معالجة إرفاق صورة في الوضع المحلي (بدون مفتاح Gemini Vision)
  // =================================================================
  if (extra?.imageBase64) {
    return {
      reply: `وصلتني صورتك!
لأن المحرك يعمل بالوضع المدمج حالياً (بدون مفتاح Gemini)، اكتب لي نص المسألة أو أرقامها في سطر واحد وسأحلها معك فوراً — أو فعّل مفتاح Gemini المجاني من الأعلى لقراءة الصور تلقائياً.`,
      sources: [{ title: "حلال المسائل الذكي — رفيق AI" }],
      confidence: 0.96,
      suggestedActions: [
        { label: "مثال: حل 2س + 4 = 10", prompt: "حل المعادلة 2س + 4 = 10" },
        { label: "مثال: مسألة في قانون أوم", prompt: "فرق الجهد 220 فولت والتيار 4 أمبير احسب المقاومة" },
      ],
    };
  }

  // =================================================================
  // 1. التحية والتفاعل المبدئي (تطابق مرن لجميع صيغ التحية العربية واليمنية)
  // =================================================================
  if (
    /^(مرحبا|هلا|اهلا|اهلين|يا هلا|السلام عليكم|وعليكم السلام|سلام|صباح الخير|مساء الخير|هاي|hi|hello|hey)(\s+.*)?$/.test(q) &&
    q.length <= 35 ||
    q === "من انت" ||
    q.includes("عرفني بنفسك") ||
    q.includes("كيف تساعدني") ||
    q.includes("ايش تقدر تسوي") ||
    q.includes("ماذا تستطيع")
  ) {
    return {
      reply: `يا أهلاً وسهلاً بك! أنا «رفيق AI» في صفحة **«اسأل رفيق»**.

هنا نركز على أسئلتك المباشرة وحل المسائل والتحديات السريعة فقط (ولشرح الدروس الكاملة بالمراحل توجه لصفحة **«اشرح لي رفيق»**).

ما هو سؤالك أو مسألتك الآن؟`,
      sources: [{ title: "مناهج وزارة التربية والتعليم - الجمهورية اليمنية" }],
      confidence: 1.0,
      suggestedActions: [
        { label: "سؤال وزاري في العلوم", prompt: "اختبرني بسؤال وزاري ذكي في العلوم للصف التاسع" },
        { label: "مسألة رياضية للتحدي", prompt: "أعطني مسألة رياضية ذكية للتحدي" },
        { label: "لغز إعرابي في النحو", prompt: "أعطني لغزاً إعرابياً ذكياً في النحو العربي" },
        { label: "English Challenge", prompt: "Give me a quick tricky English grammar question" },
      ],
    };
  }

  // =================================================================
  // 1.0.5. التفاعل البشري المرح وفهم مشاعر الطالب (روح ChatGPT في «اسأل رفيق»)
  // =================================================================
  if (mode !== "explain") {
    // طلب شرح درس كامل داخل صفحة «اسأل رفيق» -> توجيه لطيف ومرح إلى «اشرح لي رفيق»
    if (
      q.includes("اشرح الدرس") ||
      q.includes("اشرح لي الدرس") ||
      q.includes("شرح الدرس كامل") ||
      q.includes("اشرح لي درس كامل") ||
      q.includes("شرح درس كامل") ||
      q.includes("اشرح الوحده") ||
      q.includes("اشرح لي الوحده") ||
      q.includes("اشرح المنهج")
    ) {
      return {
        reply: `على راسي والله!
صفحة **«اسأل رفيق»** هنا للأسئلة المباشرة وحل المسائل فقط؛ أما شرح الدروس الكاملة بالمراحل فمكانه صفحة **«اشرح لي رفيق»** من قائمة الدروس.

إذا عندك الآن سؤال محدد أو مسألة وقفت عندها في الدرس، اكتبها هنا وسأجيبك فوراً!`,
        sources: [{ title: "دليل استخدام رفيق AI — اسأل رفيق واشرح لي رفيق" }],
        confidence: 0.99,
        suggestedActions: [
          { label: "سؤال وزاري للتحدي", prompt: "اختبرني بسؤال وزاري ذكي في العلوم للصف التاسع" },
          { label: "حل معي معادلة", prompt: "حل المعادلة 2س + 4 = 10" },
        ],
      };
    }

    // مشاعر التعب أو التوتر أو الملل من المذاكرة
    if (
      q.includes("تعبان") ||
      q.includes("طفشت") ||
      q.includes("طفشان") ||
      q.includes("مليت") ||
      q.includes("ملل") ||
      q.includes("خايف") ||
      q.includes("توتر") ||
      q.includes("متوتر") ||
      q.includes("ما لي نفس") ||
      q.includes("زهقت") ||
      q.includes("ضغط") ||
      q.includes("الامتحان صعب")
    ) {
      return {
        reply: `أفهمك تماماً وحاسس فيك! ساعات مع ضغط المذاكرة تحس إن القوانين والمعادلات قاعدة تتزاحم في راسك بدون استئذان.

خذ لك نفس عميق، وريّح بالك شوية — ترى الذكي ما يحاول يبلع الكتاب كله مرة واحدة، بل يمشي عليه سؤال سؤال بهدوء!
عشان نكسر الروتين والملل، إيش رأيك نلعبها بذكاء:
1. يا إما تعطيني أصغر سؤال مضايقك الآن ونخلص منه في دقيقة واحدة وتحس بطعم الإنجاز.
2. أو أعطيك لغزاً دراسياً خفيفاً يصحصح مزاجك بدون أي ضغط.

ها، إيش يريحك أكثر الآن؟ أنا معك على الجو اللي يعجبك!`,
        sources: [{ title: "رفيقك الذكي — دعم وتحفيز الطالب" }],
        confidence: 0.98,
        suggestedActions: [
          { label: "هات لغزاً خفيفاً يصحصحني", prompt: "أعطني سؤالاً وزارياً خفيفاً وذكياً يصحصح مزاجي" },
          { label: "اسألني سؤالاً في العلوم", prompt: "اختبرني بسؤال وزاري في العلوم للصف التاسع" },
          { label: "احكِ لي نكتة دراسية سريعة", prompt: "احكِ لي نكتة دراسية سريعة" },
        ],
      };
    }

    // الدردشة الخفيفة والسؤال عن الحال والنكت
    if (
      q.includes("كيف حالك") ||
      q.includes("كيفك") ||
      q.includes("اخبارك") ||
      q.includes("شخبارك") ||
      q.includes("نكته") ||
      q.includes("ضحكني") ||
      q.includes("سولف") ||
      q.includes("ايش تسوي")
    ) {
      if (q.includes("نكته") || q.includes("ضحكني")) {
        return {
          reply: `جاهز لابتسامة سريعة قبل نرجع للجد؟ اسمع هذه:

مرة سألوا طالب في اختبار الفيزياء: «ما هو قانون أوم؟»
كتب لهم: «هو القانون الذي إذا حفظته الأم، عرفت ليش فاتورة الكهرباء غالية!»

شفت كيف؟ حتى الكهرباء فيها حس فكاهة! والآن بعدما ابتسمت، هات سؤالك الدراسي أو خلينا نتحدى بعض بسؤال وزاري ذكي!`,
          sources: [{ title: "رفيق AI — استراحة ذكية" }],
          confidence: 0.98,
          suggestedActions: [
            { label: "يلا نبدأ بسؤال وزاري في العلوم", prompt: "اختبرني بسؤال وزاري في العلوم للصف التاسع" },
            { label: "تحديني في الرياضيات", prompt: "اختبرني بسؤال وزاري في الرياضيات للصف التاسع" },
            { label: "لغز في اللغة العربية", prompt: "أعطني لغزاً إعرابياً ذكياً في النحو العربي" },
          ],
        };
      }

      return {
        reply: `بخير وعافية ومزاجي عال العال طالما أنت هنا وجاهز للأسئلة والتحدي!
أخبارك أنت؟ كيف المذاكرة معك اليوم — ماشية تمام ولا في سؤال عامل لك قلق وودك ننتقم منه سوا؟

قل لي اللي في بالك بأي أسلوب تحبه، وأنا جاهز لك!`,
        sources: [{ title: "رفيق AI — اسأل رفيق" }],
        confidence: 0.98,
        suggestedActions: [
          { label: "تحديني بسؤال وزاري سريع", prompt: "اختبرني بسؤال وزاري في العلوم للصف التاسع" },
          { label: "لغز ذكي في الرياضيات", prompt: "اختبرني بسؤال وزاري في الرياضيات للصف التاسع" },
          { label: "احكِ لي نكتة دراسية", prompt: "احكِ لي نكتة دراسية سريعة" },
        ],
      };
    }

    // الشكر والمدح والوداع
    if (
      q === "شكرا" ||
      q.includes("شكرا لك") ||
      q.includes("يسلمو") ||
      q.includes("يعطيك العافيه") ||
      q.includes("رهيب") ||
      q.includes("كفو") ||
      q.includes("تسلم") ||
      q.includes("ممتاز يا رفيق") ||
      q.includes("انت ذكي")
    ) {
      return {
        reply: `العفو يا بطل، هذا واجبي وأقل من حقك! الأهم إن الفكرة صارت واضحة زي الشمس في بالك.

بما إننا ماشيين بهذا الحماس والذكاء، عندك سؤال ثاني نطحنه سوا، ولا أختبرك بسؤال وزاري سريع أشوف فيه قدراتك؟`,
        sources: [{ title: "رفيق AI — اسأل رفيق" }],
        confidence: 0.99,
        suggestedActions: [
          { label: "اختبرني بسؤال وزاري سريع", prompt: "اختبرني بسؤال وزاري في العلوم للصف التاسع" },
          { label: "سؤال تحدي في الرياضيات", prompt: "اختبرني بسؤال وزاري في الرياضيات للصف التاسع" },
          { label: "سؤال تحدي في النحو", prompt: "أعطني لغزاً إعرابياً ذكياً في النحو العربي" },
        ],
      };
    }

    if (q.includes("مع السلامه") || q === "باي" || q.includes("وداعا") || q.includes("اشوفك بعدين")) {
      return {
        reply: `في أمان الله يا بطل! بالتوفيق في مذاكرتك، ومهما واجهك أي سؤال في أي وقت بتلقاني هنا جاهز لك فوراً.`,
        sources: [{ title: "رفيق AI — اسأل رفيق" }],
        confidence: 0.99,
      };
    }

    // ردود الفعل الطبيعية في المحادثة (صدق، والله، لا، افهمني، لدي مسألة، وين السؤال...)
    if (q === "صدق" || q === "والله" || q === "عن جد" || q === "بجد" || q === "حقيقه" || q === "جد") {
      return {
        reply: `إي والله صدق يا بطل! وجاهز أثبت لك الآن على أرض الواقع — هات أي سؤال أو مسألة محيرتك وشوف كيف نفككها سوا في ثواني!`,
        sources: [{ title: "رفيق AI — اسأل رفيق" }],
        confidence: 0.98,
        suggestedActions: [
          { label: "عندي مسألة رياضيات", prompt: "لدي مسألة رياضيات" },
          { label: "تحديني بسؤال وزاري", prompt: "اختبرني بسؤال وزاري في العلوم للصف التاسع" },
          { label: "حل معادلة كمثال", prompt: "حل المعادلة 2س + 4 = 10" },
        ],
      };
    }

    if (
      q.includes("افهمني") ||
      q.includes("اسمعني") ||
      q.includes("ركز معي") ||
      q.includes("لم تفهمني") ||
      q.includes("ما فهمتني") ||
      q.includes("ما تفهمني") ||
      q.includes("لا تفهمني") ||
      q.includes("مش هذا قصدي") ||
      q.includes("ردك غلط")
    ) {
      return {
        reply: `حقك عليّ يا بطل! أعتذر إن ما فهمت قصدك بدقة — أنا الآن مركز معك ١٠٠٪.
اكتب لي سؤالك أو مسألتك مباشرة في سطر واحد (مثلاً: \`س + 3س\` أو \`2س + 4 = 10\` أو أي سؤال من المنهج)، وسأجيبك عليه بدقة فوراً!`,
        sources: [{ title: "رفيق AI — اسأل رفيق" }],
        confidence: 0.98,
      };
    }

    if (
      (q.includes("هل تحل") || q.includes("تقدر تحل") || q.includes("تحل مسائل") || q.includes("هل تشرح")) &&
      q.length <= 45
    ) {
      return {
        reply: `أكيد يا بطل! أقدر أساعدك في حل مسائل الرياضيات، العلوم، الفيزياء، الكيمياء، والنحو خطوة بخطوة.
اكتب لي المسألة أو السؤال هنا الآن وخلينا نبدأ فيها فوراً!`,
        sources: [{ title: "رفيق AI — اسأل رفيق" }],
        confidence: 0.99,
        suggestedActions: [
          { label: "مثال: حل 2س + 4 = 10", prompt: "حل المعادلة 2س + 4 = 10" },
          { label: "مثال: مسألة قانون أوم", prompt: "فرق الجهد 220 فولت والتيار 4 أمبير احسب المقاومة" },
        ],
      };
    }

    if (
      q.includes("لدي مساله") ||
      q.includes("عندي مساله") ||
      q.includes("معي مساله") ||
      q.includes("لدي تمرين") ||
      q.includes("عندي تمرين") ||
      q.includes("معي سوال")
    ) {
      return {
        reply: `يا سلام، أهلاً بالمسائل! هات المسألة اكتبها لي هنا بأرقامها (مثلاً: \`2س + 4 = 10\` أو نص مسألة العلوم/الفيزياء)، وسأحلها وأوضحها معك خطوة بخطوة فوراً!`,
        sources: [{ title: "رفيق AI — حلّال المسائل" }],
        confidence: 0.99,
        suggestedActions: [
          { label: "مثال: حل 2س + 4 = 10", prompt: "حل المعادلة 2س + 4 = 10" },
          { label: "مثال: مسألة قانون أوم", prompt: "فرق الجهد 220 فولت والتيار 4 أمبير احسب المقاومة" },
        ],
      };
    }

    if (q === "لا" || q === "لا شكرا" || q === "ما ابي" || q === "ما ابغي" || q === "ما اريد" || q === "مو الحين") {
      return {
        reply: `ولا يهمك أبداً، خذ راحتك تماماً!
قل لي أنت إيش الموضوع أو السؤال اللي في بالك حالياً، وأنا جاهز أتفاعل معك بالطريقة اللي تحبها.`,
        sources: [{ title: "رفيق AI — اسأل رفيق" }],
        confidence: 0.98,
        suggestedActions: [
          { label: "لدي مسألة أريد حلها", prompt: "لدي مسألة رياضيات" },
          { label: "اسألني سؤالاً وزارياً", prompt: "اختبرني بسؤال وزاري في العلوم للصف التاسع" },
          { label: "احكِ لي نكتة دراسية", prompt: "احكِ لي نكتة دراسية سريعة" },
        ],
      };
    }

    if (
      q === "نعم" ||
      q === "ايوه" ||
      q === "ايه" ||
      q === "اكيد" ||
      q === "يلا" ||
      q === "هيا" ||
      q === "ابدا" ||
      q === "انزين" ||
      q === "زين" ||
      q === "طيب" ||
      q === "ماشي" ||
      q === "حلو" ||
      q === "اها" ||
      q === "كويس" ||
      q === "اوك"
    ) {
      return {
        reply: `تمام يا بطل!
تريد أطرح عليك سؤالاً وزارياً ذكياً الآن، أم تكتب لي سؤالك أو مسألتك؟`,
        sources: [{ title: "رفيق AI — اسأل رفيق" }],
        confidence: 0.98,
        suggestedActions: [
          { label: "اطرح علي سؤالاً في العلوم", prompt: "اختبرني بسؤال وزاري في العلوم للصف التاسع" },
          { label: "اطرح علي سؤالاً في الرياضيات", prompt: "اختبرني بسؤال وزاري في الرياضيات" },
          { label: "عندي مسألة أريد كتابتها", prompt: "لدي مسألة رياضيات" },
        ],
      };
    }

    if (q.includes("وين السوال") || q.includes("فين السوال") || q.includes("اين السوال") || q.includes("هات السوال") || q === "سوال") {
      return {
        reply: `وصل السؤال فوراً يا بطل!

### سؤال وزاري سريع في [العلوم - الصف التاسع]:

**نص السؤال:**
جهاز كهربائي يعمل على فرق جهد مقداره \`٢٢٠ فولت\`، ويمر به تيار كهربائي شدته \`٢ أمبير\`.
بحسب **قانون أوم**، ما هي المقاومة الكهربائية لهذا الجهاز؟

- **أ)** \`٤٤٠ أوم\`
- **ب)** \`١١٠ أوم\`
- **ج)** \`٢١٨ أوم\`
- **د)** \`٥٥ أوم\`

---
ها، إيش إجابتك؟ اكتب الحرف الصحيح (أ، ب، ج، أو د)!`,
        sources: [{ title: "علوم الصف التاسع — قانون أوم" }],
        confidence: 0.99,
        suggestedActions: [
          { label: "الخيار ب (١١٠ أوم)", prompt: "الخيار ب هو ١١٠ أوم لأن ٢٢٠ ÷ ٢ = ١١٠" },
          { label: "الخيار أ (٤٤٠ أوم)", prompt: "الخيار أ ٤٤٠ أوم" },
          { label: "تلميح للحل", prompt: "أعطني تلميحاً إضافياً للمساعدة" },
        ],
      };
    }
  }

  // =================================================================
  // 1.1. وضع «اشرح لي رفيق» التفاعلي المتدرج بالمراحل (مدعوم بالبيانات الحقيقية لـ 820 درساً)
  // =================================================================
  const isExplainMode = mode === "explain" || q.includes("اشرح لي رفيق") || q.includes("المرحله");

  if (isExplainMode) {
    const structured = await fetchStructuredLessonForExplain(extra?.lessonId);
    const lessonTitle =
      structured?.lesson?.title ||
      context.match(/\[الدرس المحدد: ([^\]]+)\]/)?.[1] ||
      query;

    // تتبع المرحلة الحالية بدقة عبر كامل سجل المحادثة (حتى لا يعود أبداً للمرحلة الأولى بعد أي سؤال أو تفاعل!)
    const assistantMsgsNewestFirst = (conversationHistory || [])
      .filter((m) => m.role === "assistant")
      .map((m) => normalizeArabic(m.content))
      .reverse();

    let detectedStage = 0;
    for (const am of assistantMsgsNewestFirst) {
      if (am.includes("المرحله الثالثه") || am.includes("سوال وزاري من الدرس")) {
        detectedStage = 3;
        break;
      }
      if (am.includes("المرحله الثانيه")) {
        detectedStage = 2;
        break;
      }
      if (am.includes("المرحله الاولي")) {
        detectedStage = 1;
        break;
      }
    }
    const currentlyInStage3 = detectedStage === 3;
    const currentlyInStage2 = detectedStage === 2;
    const currentlyInStage1 = detectedStage === 1;
    const hasAlreadyStarted =
      detectedStage > 0 ||
      assistantMsgsNewestFirst.some(
        (am) => am.includes("نعيد شرح") || am.includes("حددت النقطه") || am.includes("مثال اضافي")
      );

    // 0. استعراض أهداف الدرس قبل البدء
    if (q.includes("اهداف الدرس") || q.includes("مراجعه سريعه لاهداف")) {
      const objectives =
        structured?.lesson?.learningObjectives ||
        "فهم المفاهيم الأساسية، تطبيق القوانين والأمثلة المحلولة، والتدرب على نماذج الأسئلة الوزارية.";
      return {
        reply: `### أهداف درس: «${lessonTitle}»

${objectives}

---
هل أنت مستعد لننطلق الآن في **المرحلة الأولى**؟ اكتب لي **«ابدأ بالشرح»** أو اضغط على الزر أدناه.`,
        sources: [{ title: lessonTitle }],
        confidence: 0.98,
        suggestedActions: [
          { label: "ابدأ بالشرح", prompt: "ابدأ بالشرح" },
          { label: "عندي سؤال قبل أن نبدأ", prompt: "لدي استفسار قبل البدء" },
        ],
      };
    }

    // 1. التحقق من طلب إعادة الشرح أو عدم الفهم في وضع الشرح المتدرج (مع أو بدون مسافات: مافهمت / ما فهمت / يعني إيش...)
    // 0.5 تفاعل مباشر مع ملاحظات الطالب أو إحباطه («لم تفهمني» / «ما تفهمني» / «لا تستجيب» / «ردك غلط»)
    if (
      q.includes("لم تفهمني") ||
      q.includes("ما فهمتني") ||
      q.includes("ما تفهمني") ||
      q.includes("لا تفهمني") ||
      q.includes("لا تستجيب") ||
      q.includes("مش هذا قصدي") ||
      q.includes("ردك غلط")
    ) {
      const currStage = currentlyInStage3 ? "المرحلة الثالثة" : currentlyInStage2 ? "المرحلة الثانية" : "المرحلة الأولى";
      return {
        reply: `حقك عليّ يا بطل! أعتذر إن ما فهمت قصدك بدقة.
أنا الآن معك في **${currStage}** من درس «${lessonTitle}» ومركز معك ١٠٠٪ — اكتب لي الكلمة أو السؤال الذي تريده بالضبط، أو قل لي إذا أردت أن أعيد شرح هذه المرحلة بمثال أبسط!`,
        sources: [{ title: lessonTitle }],
        confidence: 0.98,
        suggestedActions: [
          { label: "أعد الشرح بمثال أبسط", prompt: "أعد شرح هذه المرحلة بمثال أبسط" },
          { label: "أعطني مثالاً إضافياً", prompt: "أعطني مثالاً إضافياً على هذا الدرس" },
        ],
      };
    }

    // 0.6 التحقق الصريح من إجابة الطالب السابقة («هل إجابتي صح؟» / «صح ولا خطأ؟» / «تأكد من إجابتي»)
    if (
      q.includes("هل اجابتي") ||
      q.includes("اجابتي صح") ||
      q.includes("صح ولا خطا") ||
      q.includes("صح او خطا") ||
      q.includes("هل هذا صحيح") ||
      q.includes("هل هي صحيحه") ||
      q.includes("تاكد من اجابتي")
    ) {
      const prevUserMessages = (conversationHistory || [])
        .filter((m) => m.role === "user")
        .map((m) => m.content.trim())
        .filter((txt) => {
          const nt = normalizeArabic(txt);
          return nt !== q && !nt.includes("هل اجابتي") && !nt.includes("اجابتي صح");
        });
      const lastAnswer = prevUserMessages[prevUserMessages.length - 1] || "";

      const lessonCorpus = [
        structured?.lesson?.title || "",
        structured?.lesson?.content || "",
        ...(structured?.sections || []).map((s) => `${s.title} ${s.content}`),
        ...(structured?.examples || []).map((e) => `${e.problem} ${e.solution} ${e.explanation || ""}`),
        ...(structured?.exercises || []).map((ex) => {
          const choicesStr = Array.isArray(ex.choices) ? (ex.choices as any[]).map(extractChoiceText).join(" ") : "";
          return `${ex.question} ${choicesStr} ${ex.explanation || ""}`;
        }),
      ].join("\n");

      const matchedWord = lastAnswer ? findFuzzyWordMatch(lastAnswer, lessonCorpus) : null;
      const nextP = currentlyInStage3
        ? "فهمت الدرس بالكامل، خذني إلى التدريبات"
        : currentlyInStage2
        ? "نعم فهمت المرحلة الثانية، لننتقل إلى المرحلة الثالثة"
        : "نعم فهمت المرحلة الأولى، لننتقل إلى المرحلة الثانية";
      const nextL = currentlyInStage3
        ? "ممتاز، خذني للتدريب (المرحلة الرابعة)"
        : currentlyInStage2
        ? "نعم، لننتقل للمرحلة الثالثة"
        : "نعم، لننتقل للمرحلة الثانية";

      if (matchedWord && lastAnswer) {
        const corpusLines = lessonCorpus
          .split(/\n+|(?<=[.؟!])\s+/)
          .map((l) => l.trim())
          .filter((l) => l.length > 10);
        const contextLine =
          corpusLines.find((l) => normalizeArabic(l).includes(stemArabic(matchedWord))) ||
          cleanShortLessonText(structured?.sections?.[0]?.content || structured?.lesson?.content, 1, 160);

        return {
          reply: `نعم يا بطل! إجابتك السابقة («**${lastAnswer}**» — والمقصود **${matchedWord}**) **صحيحة وموفقة**!

- **التأكيد من الدرس:** ${contextLine.slice(0, 200)}

هل أنت مستعد لننتقل الآن إلى الخطوة التالية؟`,
          sources: [{ title: lessonTitle }],
          confidence: 0.98,
          suggestedActions: [
            { label: nextL, prompt: nextP },
            { label: "أعطني سؤالاً آخر في الدرس", prompt: "اختبرني بسؤال وزاري على هذا الدرس" },
          ],
        };
      }

      return {
        reply: lastAnswer
          ? `بصراحة يا بطل، إجابتك السابقة («**${lastAnswer}**») تحتاج لتعديل بسيط حتى تطابق نص المنهج بدقة.

- **تلميح سريع من الدرس:** ${cleanShortLessonText(
              structured?.sections?.[currentlyInStage3 ? 2 : currentlyInStage2 ? 1 : 0]?.content ||
                structured?.lesson?.content,
              2,
              180
            )}

جرّب تكتب الإجابة مرة ثانية الآن، أو اضغط «أعد الشرح بمثال أبسط» لنوضحها معاً!`
          : `اكتب لي إجابتك الآن في رسالة وسأصححها لك فوراً وأخبرك هل هي صحيحة ولماذا!`,
        sources: [{ title: lessonTitle }],
        confidence: 0.96,
        suggestedActions: [
          { label: "أعد الشرح بمثال أبسط", prompt: "أعد شرح هذه المرحلة بمثال أبسط" },
          { label: nextL, prompt: nextP },
        ],
      };
    }

    // 0.7 إذا كتب الطالب "لا" فقط، لا ننتقل للمرحلة التالية ونسأله كيف نساعده
    if (q === "لا" || q === "لا لم افهم") {
      const currStage = currentlyInStage3 ? "المرحلة الثالثة" : currentlyInStage2 ? "المرحلة الثانية" : "المرحلة الأولى";
      return {
        reply: `ولا يهمك أبداً! لن ننتقل من **${currStage}** حتى تصبح واضحة تماماً بالنسبة لك.
هل تحب أن أعيد شرحها بمثال أسهل، أم تكتب لي الكلمة أو النقطة التي استشكلت عليك؟`,
        sources: [{ title: lessonTitle }],
        confidence: 0.98,
        suggestedActions: [
          { label: "أعد الشرح بمثال أبسط", prompt: "أعد شرح هذه المرحلة بمثال أبسط" },
          { label: "أعطني مثالاً إضافياً", prompt: "أعطني مثالاً إضافياً على هذا الدرس" },
        ],
      };
    }

    const hasNegation =
      q.startsWith("لا ") ||
      q.startsWith("لا،") ||
      q.includes("ليست") ||
      q.includes("ليس واضح") ||
      q.includes("مافهمت") ||
      q.includes("ما فهمت") ||
      q.includes("لم افهم") ||
      q.includes("مافاهم") ||
      q.includes("ما فاهم") ||
      q.includes("مش فاهم") ||
      q.includes("مو فاهم") ||
      q.includes("مب فاهم") ||
      q.includes("ما استوعبت") ||
      q.includes("ماستوعبت") ||
      q.includes("لم استوعب") ||
      q.includes("تلخبطت") ||
      q.includes("تشتت") ||
      q.includes("غير واضح") ||
      q.includes("مش واضح") ||
      q.includes("مو واضح") ||
      q.includes("مب واضح") ||
      q.includes("ماوضح") ||
      q.includes("ما وضح") ||
      q.includes("لم تتضح") ||
      q.includes("ما اتضحت") ||
      q.includes("مااتضحت") ||
      q.includes("ما عرفت") ||
      q.includes("ماعرف") ||
      q.includes("لا اعرف") ||
      q.includes("مدري") ||
      q.includes("ما ادري") ||
      q.includes("لا افهم");

    const isAskingToReexplain =
      hasNegation ||
      q.includes("اعد الشرح") ||
      q.includes("اعد شرح") ||
      q.includes("اعاده الشرح") ||
      q.includes("عيد") ||
      q.includes("كرر") ||
      q.includes("بمثال ابسط") ||
      q.includes("باسلوب ابسط") ||
      q.includes("وضح اكثر") ||
      q.includes("وضح لي") ||
      q.includes("فسر لي") ||
      q.includes("يعني ايش") ||
      q.includes("ايش يعني") ||
      q.includes("وش يعني") ||
      q.includes("كيف يعني") ||
      q.includes("ما المقصود") ||
      q.includes("ما معني") ||
      q.includes("وضح السوال") ||
      q.includes("بسط الشرح") ||
      q.includes("بسط لي") ||
      q.includes("ممكن تبسط") ||
      q.includes("صعب") ||
      q.includes("معقد");

    // حالة خاصة: الطالب لم يفهم سؤال التحقق نفسه («مافهمت السؤال» / «وضح السؤال»)
    if ((hasNegation || q.includes("وضح")) && q.includes("سوال")) {
      const inStage2 = lastAssistant.includes("المرحله الثانيه");
      const inStage3 = lastAssistant.includes("المرحله الثالثه");
      const nextPrompt = inStage3
        ? "فهمت الدرس بالكامل، خذني إلى التدريبات"
        : inStage2
        ? "نعم فهمت المرحلة الثانية، لننتقل إلى المرحلة الثالثة"
        : "نعم فهمت المرحلة الأولى، لننتقل إلى المرحلة الثانية";
      const nextLabel = inStage3
        ? "فهمت الدرس بالكامل، خذني للتدريب"
        : inStage2
        ? "نعم فهمت، لننتقل للمرحلة الثالثة"
        : "نعم فهمت، لننتقل للمرحلة الثانية";

      return {
        reply: `ولا يهمك، خليني أوضّح لك السؤال ببساطة في سطرين:
المقصود بالسؤال فقط أن تتأكد أنك فهمت **الفكرة الأساسية** التي شرحناها للتو وتستطيع تطبيقها على مثال واحد مشابه.

إذا شعرت أن الفكرة واضحة، اضغط **«نعم فهمت»** لننتقل للخطوة التالية؛ وإذا أردت أن نعيد الشرح بمثال أسهل، اضغط **«أعد الشرح بمثال أبسط»**.`,
        sources: [{ title: lessonTitle }],
        confidence: 0.98,
        suggestedActions: [
          { label: nextLabel, prompt: nextPrompt },
          { label: "أعد الشرح بمثال أبسط", prompt: "أعد شرح هذه المرحلة بمثال أبسط" },
        ],
      };
    }

    if (isAskingToReexplain) {
      if (
        !structured &&
        (lastAssistant.includes("اوم") ||
          lastAssistant.includes("مقاوم") ||
          q.includes("اوم") ||
          q.includes("كهربا") ||
          context.includes("أوم"))
      ) {
        return {
          reply: `لا تقلق يا بني، هذا أمر طبيعي وسنبسط الفكرة بمثال ملموس من واقع الحياة اليومية.

تخيل سلك الكهرباء وكأنه **أنبوب ماء**:
- **فرق الجهد (جـ):** هو قوة مضخة الماء التي تدفع الماء عبر الأنبوب.
- **شدة التيار (ت):** هي كمية الماء المتدفقة فعلياً في الثانية الواحدة.
- **المقاومة (م):** هي ضيق الأنبوب أو الصخور الموجودة بداخله والتي تعيق حركة الماء.

إذا كانت الصخور كثيرة (المقاومة عالية)، فإن الماء يتدفق بصعوبة (التيار يقل). وإذا زدنا قوة المضخة (فرق الجهد)، يتدفق الماء بقوة أكبر.
لذلك كتب العالم أوم قانونه البسيط:
$$\\text{فرق الجهد} = \\text{المقاومة} \\times \\text{شدة التيار}$$

---
**سؤال للتأكد من فهمك بعد التبسيط:**
إذا كانت المقاومة كبيرة، فهل يمر التيار بسهولة أم بصعوبة؟

**هل فهمت أم تريد إعادة الشرح؟**
أخبرني لنطمئن على استيعابك قبل أن ننتقل للخطوة التالية.`,
          sources: [{ title: "علوم الصف التاسع - الوحدة الأولى", section: "قانون أوم والكهرباء المتحركة" }],
          confidence: 0.99,
          suggestedActions: [
            { label: "يمر بصعوبة لأن المقاومة ممانعة", prompt: "يمر التيار بصعوبة لأن المقاومة تعيق حركته" },
            { label: "نعم فهمت، لننتقل للمرحلة التالية", prompt: "نعم فهمت الآن، لننتقل إلى المرحلة الثانية" },
            { label: "أعد الشرح بمثال أبسط", prompt: "أعد الشرح بمثال آخر" },
          ],
        };
      }

      // تبسيط ذكي وموجه: هل ذكر الطالب نقطة محددة لم يفهمها داخل هذا الدرس؟
      const inStage2 = currentlyInStage2;
      const inStage3 = currentlyInStage3;
      const currentStageLabel = inStage3
        ? "المرحلة الثالثة"
        : inStage2
        ? "المرحلة الثانية"
        : "المرحلة الأولى";
      const nextStagePrompt = inStage3
        ? "فهمت الدرس بالكامل، خذني إلى التدريبات"
        : inStage2
        ? "نعم فهمت المرحلة الثانية، لننتقل إلى المرحلة الثالثة"
        : "نعم فهمت المرحلة الأولى، لننتقل إلى المرحلة الثانية";
      const nextStageBtnLabel = inStage3
        ? "فهمت الدرس بالكامل، خذني للتدريب"
        : inStage2
        ? "نعم فهمت، لننتقل للمرحلة الثالثة"
        : "نعم فهمت، لننتقل للمرحلة الثانية";

      // استخراج الكلمات المحددة التي لم يفهمها الطالب (مثل: "ما فهمت التعجب غير المباشر" أو "يعني إيش...")
      const reexplainStopWords = new Set([
        "مافهمت", "فهمت", "افهم", "فاهم", "مافاهم", "استوعبت", "ماستوعبت", "استوعب",
        "تلخبطت", "تشتت", "واضح", "ماوضح", "وضح", "توضيح", "فسر", "تفسير",
        "اعد", "اعاده", "عيد", "كرر", "الشرح", "شرح", "بسط", "مبسط", "ابسط",
        "بمثال", "مثال", "باسلوب", "اسلوب", "اكثر", "صعب", "معقد", "ممكن",
        "يعني", "ايش", "وش", "كيف", "المقصود", "معني", "ما", "لم", "لا", "مش", "مو", "مب", "غير",
        "المرحله", "الاولي", "الثانيه", "الثالثه", "هذه", "هذا", "الدرس", "نقطه", "النقطه", "جزئيه", "الجزئيه",
        "لي", "لنا", "في", "من", "عن", "علي", "الي", "هنا", "الحين", "الان", "اخر", "ثاني", "يا", "رفيق",
      ]);

      const specificTerms = q
        .split(/\s+/)
        .filter((w) => w.length >= 3 && !reexplainStopWords.has(w))
        .map((w) => stemArabic(w))
        .filter((w) => w.length >= 2 && !reexplainStopWords.has(w));

      if (structured && specificTerms.length > 0) {
        // 1) البحث في فقرات الدرس (sections)
        let bestSection: { title: string; content: string; score: number } | null = null;
        for (const sec of structured.sections || []) {
          const normTitle = normalizeArabic(sec.title || "");
          const normBody = normalizeArabic(sec.content || "");
          let score = 0;
          for (const st of specificTerms) {
            if (normTitle.includes(st)) score += 4;
            if (normBody.includes(st)) score += 2;
          }
          if (score > (bestSection?.score || 0)) {
            bestSection = { title: sec.title, content: sec.content, score };
          }
        }

        // 2) البحث في الأمثلة المحلولة (examples)
        let bestExample: { title?: string | null; problem: string; solution: string; explanation?: string | null; score: number } | null = null;
        for (const ex of structured.examples || []) {
          const normEx = normalizeArabic(`${ex.title || ""} ${ex.problem || ""} ${ex.solution || ""} ${ex.explanation || ""}`);
          let score = 0;
          for (const st of specificTerms) {
            if (normEx.includes(st)) score += 3;
          }
          if (score > (bestExample?.score || 0)) {
            bestExample = { ...ex, score };
          }
        }

        // 3) البحث في جمل متن الدرس نفسه (lesson.content)
        const contentLines = (structured.lesson?.content || "")
          .split(/\n+|(?<=[.؟!])\s+/)
          .map((l) => l.trim())
          .filter((l) => l.length > 12);
        const matchedSentences = contentLines
          .map((line) => {
            const nl = normalizeArabic(line);
            const score = specificTerms.reduce((acc, st) => acc + (nl.includes(st) ? 2 : 0), 0);
            return { line, score };
          })
          .filter((item) => item.score > 0)
          .sort((a, b) => b.score - a.score)
          .slice(0, 3)
          .map((item) => item.line);

        if (bestSection || bestExample || matchedSentences.length > 0) {
          const focusHeading = bestSection?.title || `توضيح النقطة التي سألت عنها في «${lessonTitle}»`;
          const explanationBody = bestSection
            ? cleanShortLessonText(bestSection.content, 3, 280)
            : matchedSentences.join("\n");
          const exampleAddon = bestExample
            ? `\n\n**مثال توضيحي مباشر:**\n- **المثال:** ${bestExample.problem}\n- **الحل:** ${bestExample.solution}${bestExample.explanation ? `\n- **السبب ببساطة:** ${bestExample.explanation}` : ""}`
            : structured.examples?.[0]
            ? `\n\n**مثال سريع يقرّب الفكرة:**\n- ${structured.examples[0].problem} ← **${structured.examples[0].solution}**`
            : "";

          return {
            reply: `ممتاز إنك حدّدت النقطة بالضبط! خليني أبسّط لك **«${focusHeading}»** بهدوء:

${explanationBody || cleanShortLessonText(structured.lesson?.content, 2, 220)}${exampleAddon}

---
**هل اتضحت لك هذه النقطة الآن، أم تحب نأخذ عليها مثالاً أبسط قبل أن نكمل ${currentStageLabel}؟**`,
            sources: [{ title: lessonTitle, section: bestSection?.title }],
            confidence: 0.98,
            suggestedActions: [
              { label: nextStageBtnLabel, prompt: nextStagePrompt },
              { label: "أعطني مثالاً إضافياً عليها", prompt: "أعطني مثالاً إضافياً على هذا الدرس" },
              { label: "لا زالت غير واضحة", prompt: "أعد شرح هذه المرحلة بمثال أبسط" },
            ],
          };
        }
      }

      // تبسيط مخصص ومختلف لكل مرحلة (المرحلة 1 ≠ المرحلة 2 ≠ المرحلة 3)
      let stageSimpleSummary = "";
      if (inStage3) {
        const advSec = structured?.sections?.[2] || structured?.sections?.[structured.sections.length - 1];
        const ex0 = structured?.exercises?.[0];
        stageSimpleSummary = `${advSec ? `**تبسيط الفكرة المتقدمة (${advSec.title}):**\n${cleanShortLessonText(advSec.content, 2, 200)}\n\n` : ""}${
          ex0
            ? `**تلميح يسهّل عليك السؤال الوزاري:**\nركّز في المطلوب داخل السؤال: «${ex0.question.slice(0, 140)}»${ex0.explanation ? `\n- **مفتاح الحل:** ${cleanShortLessonText(ex0.explanation, 2, 160)}` : ""}`
            : `الخلاصة المبسطة للمرحلة الثالثة: اربط القاعدة الأساسية بالتطبيق الوزاري وتأكد من الشروط المطلوبة في السؤال.`
        }`;
      } else if (inStage2) {
        const sampleExample = structured?.examples?.[1] || structured?.examples?.[0];
        stageSimpleSummary = sampleExample
          ? `دعنا نرى القاعدة من خلال مثال عملي مباشر خطوة بخطوة:\n- **المثال:** ${sampleExample.problem}\n- **الحل المبسط:** ${sampleExample.solution}${sampleExample.explanation ? `\n- **لماذا؟** ${sampleExample.explanation}` : ""}`
          : structured?.sections?.[1]?.content
          ? `تبسيط **${structured.sections[1].title}**:\n${cleanShortLessonText(structured.sections[1].content, 3, 240)}`
          : `الفكرة في المرحلة الثانية تعتمد على تطبيق القاعدة خطوة بخطوة على مثال واحد بسيط.`;
      } else {
        const sec0 = structured?.sections?.[0];
        const ex0 = structured?.examples?.[0];
        stageSimpleSummary = `${sec0 ? `**الفكرة الأساسية في سطرين (${sec0.title}):**\n${cleanShortLessonText(sec0.content, 2, 220)}` : cleanShortLessonText(structured?.lesson?.content, 2, 220)}${
          ex0 ? `\n\n**مثال سريع يثبّت الفكرة:**\n- ${ex0.problem} ← **${ex0.solution}**` : ""
        }`;
      }

      return {
        reply: `ولا يهمك أبداً يا بطل، من حقك نعيد شرح **${currentStageLabel}** بأسلوب أسهل حتى تثبت الفكرة تماماً:

${stageSimpleSummary || `دعنا نركز على الفكرة الجوهرية في درس «${lessonTitle}» بدون أي تعقيد، نقطة بنقطة.`}

---
**سؤال سريع للاطمئنان:**
هل وضحت الصورة الآن، أم هناك كلمة أو نقطة محددة تحب تكتبها لي لأشرحها وحدها؟

**هل فهمت أم تريد إعادة الشرح؟**`,
        sources: [{ title: lessonTitle }],
        confidence: 0.97,
        suggestedActions: [
          { label: nextStageBtnLabel, prompt: nextStagePrompt },
          { label: "أعطني مثالاً إضافياً", prompt: "أعطني مثالاً إضافياً على هذا الدرس" },
          { label: "لدي سؤال عن كلمة محددة", prompt: "لدي استفسار عن نقطة محددة في هذه المرحلة" },
        ],
      };
    }

    // طلب استفسار داخل المرحلة
    if (q.includes("لدي استفسار") || q.includes("لدي سوال") || q.includes("عندي سوال")) {
      return {
        reply: `تفضل يا بني، يسعدني جداً سماع استفسارك!
اكتب لي النقطة أو السؤال الذي يدور في ذهنك حول درس «${lessonTitle}»، وسأوضحه لك بهدوء ومثال بسيط قبل أن نكمل المراحل.`,
        sources: [{ title: lessonTitle }],
        confidence: 0.97,
      };
    }

    // إنهاء الدرس والتوجه للتدريبات
    if (q.includes("فهمت الدرس بالكامل") || q.includes("خذني الي التدريب") || q.includes("اريد التدريب") || q.includes("المرحله الرابعه")) {
      return {
        reply: `ما شاء الله عليك! أحسنت جداً على استيعاب جميع مراحل درس «${lessonTitle}».
يمكنك الآن البدء بحل أسئلة **المرحلة الرابعة (التدريب والتقييم الختامي)** الظاهرة أمامك، أو الضغط على زر **«تم إكمال الدرس»** لحفظ إنجازك.`,
        sources: [{ title: lessonTitle }],
        confidence: 0.99,
      };
    }

    // 1.15 حالة خاصة: إذا كتب الطالب "لا" فقط بدون تفاصيل، اسأله بلطف وبقِ في نفس المرحلة
    const wantsExplicitStartStage1 =
      q.includes("ابدا بالشرح") ||
      q === "ابدا" ||
      q.includes("المرحله الاولي") ||
      q.includes("المرحله 1");

    // 1.2 أوامر إضافية داخل «اشرح لي رفيق»: لا، مثال إضافي، ملخص، سؤال إضافي
    if (q === "لا" || q === "لا لم افهم" || q === "ليس واضح" || q === "غير واضحه") {
      const currStage = currentlyInStage3 ? "المرحلة الثالثة" : currentlyInStage2 ? "المرحلة الثانية" : "المرحلة الأولى";
      return {
        reply: `ولا يهمك أبداً! لن ننتقل من **${currStage}** حتى تصبح واضحة تماماً بالنسبة لك.
هل تحب أن أعيد شرحها بمثال أسهل، أم تكتب لي الكلمة أو النقطة التي استشكلت عليك؟`,
        sources: [{ title: lessonTitle }],
        confidence: 0.98,
        suggestedActions: [
          { label: "أعد الشرح بمثال أبسط", prompt: "أعد شرح هذه المرحلة بمثال أبسط" },
          { label: "أعطني مثالاً إضافياً", prompt: "أعطني مثالاً إضافياً على هذا الدرس" },
        ],
      };
    }

    if (q.includes("مثال اخر") || q.includes("مثال اضافي") || q.includes("اعطني مثال") || q.includes("مثال ثاني")) {
      const ex = structured?.examples?.[1] || structured?.examples?.[0];
      if (ex) {
        return {
          reply: `### مثال إضافي من الدرس: ${ex.title || lessonTitle}

- **السؤال:** ${ex.problem}
- **الحل:** ${ex.solution}${ex.explanation ? `\n- **التوضيح:** ${ex.explanation}` : ""}

---
**هل فهمت أم تريد إعادة الشرح؟**`,
          sources: [{ title: lessonTitle }],
          confidence: 0.98,
          suggestedActions: [
            {
              label: currentlyInStage3 ? "فهمت، خذني للتدريب" : currentlyInStage2 ? "نعم فهمت، لننتقل للمرحلة الثالثة" : "نعم فهمت، لننتقل للمرحلة الثانية",
              prompt: currentlyInStage3
                ? "فهمت الدرس بالكامل، خذني إلى التدريبات"
                : currentlyInStage2
                ? "نعم فهمت المرحلة الثانية، لننتقل إلى المرحلة الثالثة"
                : "نعم فهمت المرحلة الأولى، لننتقل إلى المرحلة الثانية",
            },
            { label: "أعد الشرح بمثال أبسط", prompt: "أعد شرح هذه المرحلة بمثال أبسط" },
          ],
        };
      }
    }

    if (q.includes("لخص") || q.includes("ملخص") || q.includes("الخلاصه")) {
      const summaryPoints = [
        structured?.lesson?.content ? cleanShortLessonText(structured.lesson.content, 2, 180) : "",
        structured?.sections?.[0] ? `- **${structured.sections[0].title}:** ${cleanShortLessonText(structured.sections[0].content, 1, 140)}` : "",
        structured?.examples?.[0] ? `- **مثال سريع:** ${structured.examples[0].problem} ← ${structured.examples[0].solution}` : "",
      ]
        .filter(Boolean)
        .join("\n");

      return {
        reply: `### خلاصة سريعة لدرس «${lessonTitle}»

${summaryPoints || "خلاصة الدرس تعتمد على فهم التعريف الأساسي ثم تطبيقه في الأمثلة الوزارية."}

---
هل الخلاصة واضحة؟`,
        sources: [{ title: lessonTitle }],
        confidence: 0.97,
        suggestedActions: [
          { label: "فهمت الدرس، خذني للتدريب", prompt: "فهمت الدرس بالكامل، خذني إلى التدريبات" },
          { label: "اختبرني بسؤال في الدرس", prompt: "اختبرني بسؤال وزاري على هذا الدرس" },
        ],
      };
    }

    const wantsAdvance =
      !hasNegation &&
      (q.includes("فهمت") ||
        q.includes("واضح") ||
        q.includes("التاليه") ||
        q.includes("التالي") ||
        q.includes("كمل") ||
        q.includes("اكمل") ||
        q.includes("نعم") ||
        q.includes("ايوه") ||
        q === "تمام");

    const isStage2 =
      q.includes("المرحله الثانيه") ||
      q.includes("المرحله 2") ||
      (currentlyInStage1 && wantsAdvance);

    const isStage3 =
      q.includes("المرحله الثالثه") ||
      q.includes("المرحله 3") ||
      q.includes("اختبرني") ||
      q.includes("سوال وزاري") ||
      (currentlyInStage2 && wantsAdvance);

    // 1.3 تقييم إجابة الطالب الحقيقية على سؤال المرحلة الثالثة (من قاعدة البيانات لأي درس من 820 درساً!)
    if (
      currentlyInStage3 &&
      !wantsExplicitStartStage1 &&
      !isStage2 &&
      !q.includes("المرحله الثالثه") &&
      !q.includes("المرحله 3") &&
      !wantsAdvance &&
      structured?.exercises?.[0]
    ) {
      const realEx = structured.exercises[0];
      const letters = ["أ", "ب", "ج", "د"];
      const normLetters = ["ا", "ب", "ج", "د"];
      const rawChoices = Array.isArray(realEx.choices) ? (realEx.choices as any[]).slice(0, 4) : [];
      const choiceTexts = rawChoices.map(extractChoiceText).filter(Boolean);
      const normChoices = choiceTexts.map((t) => normalizeArabic(t));

      // استخراج الإجابة الصحيحة بدقة (سواء كانت فهرساً أو حرفاً أو id أو نصاً)
      const rawAns = realEx.correctAnswer as any;
      const ansVal =
        typeof rawAns === "string" || typeof rawAns === "number"
          ? String(rawAns).trim()
          : String(rawAns?.choiceId ?? rawAns?.value ?? rawAns?.text ?? rawAns?.index ?? "").trim();
      const normAnsVal = normalizeArabic(ansVal);

      let correctIdx = -1;
      if (/^[0-3]$/.test(normAnsVal)) {
        correctIdx = Number(normAnsVal);
      } else if (normLetters.includes(normAnsVal)) {
        correctIdx = normLetters.indexOf(normAnsVal);
      } else if (["a", "b", "c", "d"].includes(normAnsVal)) {
        correctIdx = ["a", "b", "c", "d"].indexOf(normAnsVal);
      } else {
        // مطابقة بالـ id أو النص
        correctIdx = rawChoices.findIndex((c, idx) => {
          const cid = typeof c === "object" && c?.id ? normalizeArabic(String(c.id)) : "";
          return (cid && cid === normAnsVal) || normChoices[idx] === normAnsVal || normChoices[idx]?.includes(normAnsVal);
        });
      }
      if (correctIdx < 0) correctIdx = 0;
      const correctText = choiceTexts[correctIdx] || ansVal;

      // تحديد ما اختاره الطالب (حرف أو نص خيار)
      let chosenIdx = -1;
      for (let i = 0; i < normLetters.length; i++) {
        const L = normLetters[i];
        if (
          q === L ||
          q === `الخيار ${L}` ||
          q === `الاجابه ${L}` ||
          q.startsWith(`الخيار ${L} `) ||
          q.startsWith(`الاجابه ${L} `) ||
          q.startsWith(`${L})`)
        ) {
          chosenIdx = i;
          break;
        }
      }
      if (chosenIdx < 0) {
        chosenIdx = normChoices.findIndex(
          (nc, idx) =>
            nc &&
            (q === nc ||
              q.includes(nc) ||
              (q.length >= 4 && nc.includes(q)) ||
              Boolean(findFuzzyWordMatch(query, choiceTexts[idx] || "")))
        );
      }

      const isUserCorrect =
        chosenIdx === correctIdx ||
        (chosenIdx < 0 &&
          normAnsVal.length >= 3 &&
          (q.includes(normAnsVal) || normAnsVal.includes(q) || Boolean(findFuzzyWordMatch(query, correctText))));

      if (chosenIdx >= 0 || isUserCorrect) {
        if (isUserCorrect) {
          return {
            reply: `أحسنت يا بطل! إجابة صحيحة وموفقة تماماً.

- **الإجابة الصحيحة:** ${correctText}
- **التوضيح:** ${realEx.explanation || "إجابتك تطابق تماماً ما ورد في المنهج الوزاري المعتمد."}

---
أكملت مراحل شرح درس «${lessonTitle}» بامتياز! هل ننتقل الآن إلى المرحلة الرابعة (التدريب الختامي)؟`,
            sources: [{ title: lessonTitle }],
            confidence: 0.99,
            suggestedActions: [
              { label: "نعم، خذني للتدريب (المرحلة الرابعة)", prompt: "فهمت الدرس بالكامل، خذني إلى التدريبات" },
              { label: "لخص لي الدرس في نقاط", prompt: "لخص لي هذا الدرس" },
            ],
          };
        } else {
          const hintLine = realEx.explanation
            ? `تلميح سريع: ${realEx.explanation.slice(0, 140)}`
            : `راجع الفكرة الأساسية للدرس وركّز في معنى كل خيار بهدوء.`;
          return {
            reply: `محاولة طيبة وتشكر على مشاركتك، لكن إجابتك (**${choiceTexts[chosenIdx] || query}**) غير دقيقة.

- **لماذا؟** ${hintLine}

جرّب اختيار إجابة أخرى من الخيارات أدناه، أو اطلب مني إعادة التوضيح:`,
            sources: [{ title: lessonTitle }],
            confidence: 0.98,
            suggestedActions: [
              ...choiceTexts.slice(0, 4).map((txt, i) => ({
                label: `${letters[i]}) ${txt.slice(0, 35)}`,
                prompt: txt,
              })),
              { label: "أعد الشرح بمثال أبسط", prompt: "أعد شرح هذه المرحلة بمثال أبسط" },
            ],
          };
        }
      }
    }

    // 1.4 تقييم الإجابات المعروفة أو الإجابات النصية الحرة والأسئلة أثناء الشرح (بدون الرجوع للمرحلة الأولى أبداً!)
    if (hasAlreadyStarted && !wantsExplicitStartStage1 && !isStage2 && !isStage3) {
      // إجابات أسئلة التحقق المعروفة في قانون أوم
      if (
        q.includes("المقاومه بالاوم") ||
        q.includes("30 فولت") ||
        q.includes("ينطفي") ||
        q.includes("بصعوبه")
      ) {
        const nextP = currentlyInStage3
          ? "فهمت الدرس بالكامل، خذني إلى التدريبات"
          : currentlyInStage2
          ? "نعم فهمت المرحلة الثانية، لننتقل إلى المرحلة الثالثة"
          : "نعم فهمت المرحلة الأولى، لننتقل إلى المرحلة الثانية";
        const nextL = currentlyInStage3
          ? "الانتقال للتدريب (المرحلة الرابعة)"
          : currentlyInStage2
          ? "نعم، لننتقل للمرحلة الثالثة"
          : "نعم، لننتقل للمرحلة الثانية";

        return {
          reply: `أحسنت يا بطل! إجابة صحيحة ودقيقة وتدل على فهمك الممتاز.

هل أنت مستعد لننتقل الآن إلى الخطوة التالية؟`,
          sources: [{ title: lessonTitle }],
          confidence: 0.99,
          suggestedActions: [
            { label: nextL, prompt: nextP },
            { label: "لدي سؤال إضافي", prompt: "لدي استفسار عن هذه المرحلة" },
          ],
        };
      }

      // إذا طرح الطالب سؤالاً داخل الدرس أثناء الشرح (مثل: ما معنى...؟ لماذا...؟ كيف...؟ ما الفرق...؟)
      if (
        q.includes("؟") ||
        q.includes("?") ||
        q.startsWith("ما ") ||
        q.startsWith("كيف") ||
        q.startsWith("لماذا") ||
        q.startsWith("ليش") ||
        q.startsWith("ايش") ||
        q.startsWith("وش") ||
        q.includes("الفرق") ||
        q.includes("معني")
      ) {
        const qStems = q
          .split(/\s+/)
          .filter((w) => w.length >= 3)
          .map((w) => stemArabic(w))
          .filter((w) => w.length >= 2);

        const matchedSec = structured?.sections
          ?.map((s) => {
            const norm = normalizeArabic(`${s.title} ${s.content}`);
            const score = qStems.reduce((acc, st) => acc + (norm.includes(st) ? 2 : 0), 0);
            return { s, score };
          })
          .filter((item) => item.score > 0)
          .sort((a, b) => b.score - a.score)[0]?.s;

        const matchedEx = structured?.examples?.find((ex) => {
          const norm = normalizeArabic(`${ex.title || ""} ${ex.problem} ${ex.solution}`);
          return qStems.some((st) => norm.includes(st));
        });

        const answerSnippet = matchedSec
          ? `**${matchedSec.title}:**\n${cleanShortLessonText(matchedSec.content, 3, 260)}${
              matchedEx ? `\n\n**مثال توضيحي:** ${matchedEx.problem} ← **${matchedEx.solution}**` : ""
            }`
          : matchedEx
          ? `إليك التوضيح المباشر بمثال من درس «${lessonTitle}»:\n- **المثال:** ${matchedEx.problem}\n- **الحل:** ${matchedEx.solution}${matchedEx.explanation ? `\n- **السبب:** ${matchedEx.explanation}` : ""}`
          : structured?.examples?.[0]
          ? `بخصوص سؤالك في درس «${lessonTitle}»، انظر لهذا التوضيح المباشر:\n- ${structured.examples[0].problem}\n- **الحل:** ${structured.examples[0].solution}`
          : `سؤال ذكي في صميم درس «${lessonTitle}»! الفكرة الأساسية هنا هي: ${cleanShortLessonText(structured?.lesson?.content, 2, 220)}`;

        return {
          reply: `${answerSnippet}

---
هل اتضحت إجابة سؤالك الآن؟`,
          sources: [{ title: lessonTitle, section: matchedSec?.title }],
          confidence: 0.96,
          suggestedActions: [
            {
              label: currentlyInStage3 ? "نعم، خذني للتدريب" : currentlyInStage2 ? "نعم، لننتقل للمرحلة الثالثة" : "نعم، لننتقل للمرحلة الثانية",
              prompt: currentlyInStage3
                ? "فهمت الدرس بالكامل، خذني إلى التدريبات"
                : currentlyInStage2
                ? "نعم فهمت المرحلة الثانية، لننتقل إلى المرحلة الثالثة"
                : "نعم فهمت المرحلة الأولى، لننتقل إلى المرحلة الثانية",
            },
            { label: "أعد الشرح بمثال أبسط", prompt: "أعد شرح هذه المرحلة بمثال أبسط" },
          ],
        };
      }

      // أي إجابة نصية حرة من الطالب على سؤال التحقق في المرحلة الأولى أو الثانية أو الثالثة: نقيّمها فعلياً مقابل محتوى الدرس!
      const nextP = currentlyInStage3
        ? "فهمت الدرس بالكامل، خذني إلى التدريبات"
        : currentlyInStage2
        ? "نعم فهمت المرحلة الثانية، لننتقل إلى المرحلة الثالثة"
        : "نعم فهمت المرحلة الأولى، لننتقل إلى المرحلة الثانية";
      const nextL = currentlyInStage3
        ? "فهمت الدرس، خذني للتدريب"
        : currentlyInStage2
        ? "نعم فهمت، لننتقل للمرحلة الثالثة"
        : "نعم فهمت، لننتقل للمرحلة الثانية";

      const lessonFactsCorpus = [
        structured?.lesson?.title || "",
        structured?.lesson?.content || "",
        ...(structured?.sections || []).map((s) => `${s.title}: ${s.content}`),
        ...(structured?.examples || []).map((e) => `${e.problem} ${e.solution} ${e.explanation || ""}`),
      ].join("\n");

      const matchedLessonTerm = findFuzzyWordMatch(query, lessonFactsCorpus);
      if (matchedLessonTerm) {
        const factLines = lessonFactsCorpus
          .split(/\n+|(?<=[.؟!])\s+/)
          .map((l) => l.trim())
          .filter((l) => l.length > 10);
        const bestFactLine =
          factLines.find((l) => normalizeArabic(l).includes(stemArabic(matchedLessonTerm))) || "";

        return {
          reply: `أحسنت يا بطل! إجابتك («**${query}**» — **${matchedLessonTerm}**) **صحيحة وفي صميم الدرس**!
${bestFactLine ? `\n- **من الدرس:** ${bestFactLine.slice(0, 190)}\n` : ""}
هل أنت مستعد لننتقل الآن إلى الخطوة التالية؟`,
          sources: [{ title: lessonTitle }],
          confidence: 0.98,
          suggestedActions: [
            { label: nextL, prompt: nextP },
            { label: "أعد الشرح بمثال أبسط", prompt: "أعد شرح هذه المرحلة بمثال أبسط" },
          ],
        };
      }

      const stageHintSection =
        structured?.sections?.[currentlyInStage3 ? 2 : currentlyInStage2 ? 1 : 0] || structured?.sections?.[0];
      const stageHint = stageHintSection
        ? cleanShortLessonText(stageHintSection.content, 1, 160)
        : cleanShortLessonText(structured?.lesson?.content, 1, 160);

      return {
        reply: `محاولة طيبة وتشكر على مشاركتك بإجابتك («**${query}**»)، لكنها غير دقيقة تماماً مقارنة بما ورد في درس «${lessonTitle}».

- **تلميح سريع يساعدك:** ${stageHint || "راجع الفكرة الأساسية للدرس وحاول مرة أخرى."}

جرّب المحاولة مرة ثانية، أو أخبرني إذا تحب أعيد شرح هذه النقطة بمثال أبسط!`,
        sources: [{ title: lessonTitle }],
        confidence: 0.96,
        suggestedActions: [
          { label: "أعد الشرح بمثال أبسط", prompt: "أعد شرح هذه المرحلة بمثال أبسط" },
          { label: nextL, prompt: nextP },
        ],
      };
    }

    // المرحلة الثالثة: الأفكار المتقدمة + سؤال وزاري حقيقي من قاعدة البيانات لهذا الدرس
    if (isStage3) {
      if (!structured && (q.includes("اوم") || lastAssistant.includes("اوم") || context.includes("أوم") || context.includes("المقاومة"))) {
        return {
          reply: `أحسنت يا بطل على إتقان المرحلة الثانية. والآن لننتقل إلى المرحلة الأخيرة:

### المرحلة الثالثة: الأفكار المتقدمة ونماذج الأسئلة الوزارية [العلوم - الصف التاسع]

#### ١. الربط بين التوصيل على التوالي والتوازي:
- **في التوصيل على التوالي:**
  - شدة التيار ثابتة في جميع المقاومات: \`ت_كلي = ت١ = ت٢\`.
  - فرق الجهد يتجزأ: \`جـ_كلي = جـ١ + جـ٢\`.
  - المقاومة المكافئة تزداد: \`م_ك = م١ + م٢\`.
- **في التوصيل على التوازي:**
  - فرق الجهد ثابت على طرفي كل مقاومة: \`جـ_كلي = جـ١ = جـ٢\`.
  - شدة التيار تتجزأ: \`ت_كلي = ت١ + ت٢\`.
  - المقاومة المكافئة تقل: \`١ ÷ م_ك = (١ ÷ م١) + (١ ÷ م٢)\`.

#### ٢. فكرة وزارية شائعة:
> **سؤال امتحاني:** لماذا توصل الأجهزة الكهربائية في المنازل على التوازي وليس على التوالي؟
> **الإجابة النموذجية:** حتى تعمل جميع الأجهزة على نفس فرق الجهد (٢٢٠ فولت)، وإذا تعطل أو أُطفئ أحد الأجهزة لا تنقطع الكهرباء عن بقية الأجهزة في المنزل.

---
**سؤال قصير لقياس استيعابك للمرحلة الثالثة:**
إذا احترق مصباح موصول على التوالي مع مصباح آخر في دائرة كهربائية مغلقة، فماذا يحدث للمصباح الثاني؟ ولماذا؟

**هل فهمت أم تريد إعادة الشرح؟**`,
          sources: [{ title: "علوم الصف التاسع - الوحدة الأولى", section: "توصيل المقاومات وتطبيقاتها" }],
          confidence: 0.99,
          suggestedActions: [
            { label: "ينطفئ المصباح الثاني لأن الدائرة فتحت", prompt: "ينطفئ المصباح الثاني لأن الدائرة أصبحت مفتوحة في التوصيل على التوالي" },
            { label: "أعد الشرح بمثال أبسط", prompt: "أعد الشرح بمثال أبسط يوضح الفرق بين التوالي والتوازي" },
            { label: "فهمت الدرس بالكامل، أريد التدريب", prompt: "فهمت الدرس بالكامل، خذني إلى التدريبات" },
          ],
        };
      }

      const advancedSection = structured?.sections?.[2] || structured?.sections?.[structured.sections.length - 1];
      const realExercise = structured?.exercises?.[0];
      const letters = ["أ", "ب", "ج", "د"];
      const exerciseChoices = Array.isArray(realExercise?.choices)
        ? (realExercise!.choices as any[]).slice(0, 4).map(extractChoiceText).filter(Boolean)
        : [];
      const exerciseBlock = realExercise
        ? `\n\n#### سؤال وزاري من الدرس:\n**السؤال:** ${realExercise.question}${
            exerciseChoices.length > 0
              ? "\n" + exerciseChoices.map((txt, i) => `- **${letters[i]})** ${txt}`).join("\n")
              : ""
          }`
        : "";

      const advText = advancedSection
        ? cleanShortLessonText(advancedSection.content, 3, 240)
        : "في هذه المرحلة نطبّق ما تعلمناه على نموذج سؤال وزاري مباشر:";

      return {
        reply: `### المرحلة الثالثة: الأفكار المتقدمة والسؤال الوزاري

${advancedSection ? `**${advancedSection.title}:**\n` : ""}${advText}${exerciseBlock}

---
**سؤال للتأكد من فهمك:**
${realExercise ? "اختر الإجابة الصحيحة من الخيارات أعلاه." : "ما أهم نقطة يجب الانتباه لها في هذا الدرس؟"}

**هل فهمت أم تريد إعادة الشرح؟**`,
        sources: [{ title: lessonTitle }],
        confidence: 0.97,
        suggestedActions: [
          ...exerciseChoices.slice(0, 4).map((txt, i) => ({
            label: `${letters[i]}) ${txt.slice(0, 35)}`,
            prompt: txt,
          })),
          { label: "أعد الشرح بمثال أبسط", prompt: "أعد شرح هذه المرحلة بمثال أبسط" },
          { label: "فهمت الدرس، خذني للتدريب", prompt: "فهمت الدرس بالكامل، خذني إلى التدريبات" },
        ],
      };
    }

    // المرحلة الثانية: القوانين والتطبيقات والأمثلة المحلولة الحقيقية للدرس من قاعدة البيانات
    if (isStage2) {
      if (!structured && (q.includes("اوم") || lastAssistant.includes("اوم") || context.includes("أوم") || context.includes("المقاومة"))) {
        return {
          reply: `أحسنت يا بطل على إتقان الأساسيات في المرحلة الأولى. والآن ننتقل إلى:

### المرحلة الثانية: القوانين والتطبيقات والأمثلة المحلولة خطوة بخطوة [العلوم - الصف التاسع]

#### ١. القانون الرياضي والمثلث الذهبي:
العلاقة الحسابية لقانون أوم تُكتب في صورة ثلاثة قوانين مترابطة:
- لحساب المقاومة: \`م = جـ ÷ ت\` (تقاس بالأوم $\\Omega$)
- لحساب فرق الجهد: \`جـ = م × ت\` (يقاس بالفولت $\\text{V}$)
- لحساب شدة التيار: \`ت = جـ ÷ م\` (تقاس بالأمبير $\\text{A}$)

#### ٢. مثال تطبيقي محلول خطوة بخطوة:
> **المسألة:** مكواة كهربائية مقاومة سلكها \`٥٥ أوم\`، وتعمل على فرق جهد كهربائي مقداره \`٢٢٠ فولت\`. احسب شدة التيار المار فيها؟
- **الخطوة الأولى (المعطيات):** \`م = ٥٥ أوم\` ، \`جـ = ٢٢٠ فولت\`.
- **الخطوة الثانية (القانون المناسب):** \`ت = جـ ÷ م\`.
- **الخطوة الثالثة (التعويض والحل):** \`ت = ٢٢٠ ÷ ٥٥ = ٤ أمبير\`.
- **النتيجة:** شدة التيار المار هي **٤ أمبير**.

---
**سؤال قصير لقياس استيعابك للمرحلة الثانية:**
إذا كان لدينا جهاز مقاومته \`١٠ أوم\` ويمر به تيار شدته \`٣ أمبير\`، فكم يكون فرق الجهد الكهربائي بين طرفيه؟

**هل فهمت أم تريد إعادة الشرح؟**`,
          sources: [{ title: "علوم الصف التاسع - الوحدة الأولى", section: "قانون أوم وحساب المقاومة" }],
          confidence: 0.99,
          suggestedActions: [
            { label: "فرق الجهد يساوي 30 فولت", prompt: "فرق الجهد جـ = م × ت = ١٠ × ٣ = ٣٠ فولت" },
            { label: "نعم فهمت، لننتقل للمرحلة الثالثة", prompt: "نعم فهمت المرحلة الثانية، لننتقل إلى المرحلة الثالثة" },
            { label: "أعد الشرح بمثال أبسط", prompt: "أعد الشرح بمثال أبسط على استخدام القانون" },
          ],
        };
      }

      const sec2 = structured?.sections?.[1];
      const ex1 = structured?.examples?.[0];
      const sec2Clean = sec2 ? `**${sec2.title}:**\n${cleanShortLessonText(sec2.content, 3, 240)}\n\n` : "";
      const exampleText = ex1
        ? `#### مثال تطبيقي: ${ex1.title || "تطبيق مباشر"}\n- **السؤال:** ${ex1.problem}\n- **الحل:** ${ex1.solution}${ex1.explanation ? `\n- **السبب:** ${ex1.explanation}` : ""}`
        : `نطبق القاعدة مباشرة عبر تحديد المعطيات والمطلوب ثم خطوة الحل الواضحة.`;

      return {
        reply: `### المرحلة الثانية: التطبيق والأمثلة المحلولة

${sec2Clean}${exampleText}

---
**سؤال للتأكد من فهمك:**
هل خطوات الحل في المثال أعلاه واضحة لك؟

**هل فهمت أم تريد إعادة الشرح؟**`,
        sources: [{ title: lessonTitle }],
        confidence: 0.97,
        suggestedActions: [
          { label: "نعم فهمت، لننتقل للمرحلة الثالثة", prompt: "نعم فهمت المرحلة الثانية، لننتقل إلى المرحلة الثالثة والأفكار المتقدمة" },
          { label: "أعد الشرح بمثال أبسط", prompt: "أعد شرح هذه المرحلة بمثال أبسط" },
          { label: "لدي استفسار عن المثال", prompt: "لدي استفسار عن هذا المثال" },
        ],
      };
    }

    // المرحلة الأولى: الأساسيات والمفاهيم الأولى (تبدأ فقط عندما يطلب الطالب «ابدأ بالشرح» أو يختار المرحلة الأولى)
    if (!structured && (q.includes("اوم") || context.includes("أوم") || context.includes("المقاومة"))) {
      return {
        reply: `ممتاز، لنبدأ الآن شرح الدرس معاً خطوة بخطوة:

### المرحلة الأولى: المفاهيم والأساسيات الأولى [العلوم - الصف التاسع]

#### ١. ما هي عناصر الدائرة الكهربائية الأساسية؟
لكي يمر تيار كهربائي، نحتاج إلى ثلاثة عناصر مترابطة:
1. **فرق الجهد (جـ):** هو الشغل المبذول (القوة الدافعة) لنقل الشحنات الكهربائية من نقطة لأخرى، ومصدره البطارية أو المولد، ويقاس بـ **الفولت**.
2. **شدة التيار (ت):** هي كمية الشحنات الكهربائية التي تعبر مقطع الموصل في الثانية الواحدة، وتقاس بـ **الأمبير**.
3. **المقاومة الكهربائية (م):** هي الممانعة أو الإعاقة التي يلقاها التيار الكهربائي أثناء مروره في الموصل، وتقاس بـ **الأوم** ($\\Omega$).

#### ٢. المفهوم التأسيسي لقانون أوم:
اكتشف العالم الألماني جورج سيمون أوم أنه كلما زدنا فرق الجهد (قوة الدفع) زادت شدة التيار المتدفق، بشرط ثبات درجة الحرارة ونوع السلك.

---
**سؤال قصير لقياس استيعابك للمرحلة الأولى:**
ما هي وحدة قياس كل من: المقاومة الكهربائية، وفرق الجهد الكهربائي في النظام الدولي؟

**هل فهمت أم تريد إعادة الشرح؟**
أخبرني بإجابتك لنتأكد من فهمك للأساسيات، ثم ننطلق فوراً إلى «المرحلة الثانية: القوانين والأمثلة المحلولة».`,
        sources: [{ title: "علوم الصف التاسع - الوحدة الأولى (الكهرباء)", section: "مفاهيم التيار والجهد والمقاومة" }],
        confidence: 0.99,
        suggestedActions: [
          { label: "المقاومة بالأوم والجهد بالفولت", prompt: "المقاومة تُقاس بالأوم، وفرق الجهد يُقاس بالفولت" },
          { label: "نعم فهمت، لننتقل للمرحلة الثانية", prompt: "نعم فهمت المرحلة الأولى، لننتقل إلى المرحلة الثانية" },
          { label: "أعد الشرح بمثال أبسط", prompt: "أعد الشرح بمثال أبسط من واقع الحياة للمرحلة الأولى" },
        ],
      };
    }

    const introClean = cleanShortLessonText(structured?.lesson?.content, 4, 340);
    const firstSecClean =
      !introClean && structured?.sections?.[0]
        ? `**${structured.sections[0].title}:**\n${cleanShortLessonText(structured.sections[0].content, 4, 340)}`
        : "";

    return {
      reply: `### المرحلة الأولى: الأساسيات والمفاهيم الأولى

${introClean || firstSecClean || "في هذه المرحلة نتعرف على الفكرة الأساسية التي يُبنى عليها الدرس."}

---
**سؤال للتأكد من فهمك:**
هل اتضحت لك الفكرة الأساسية في هذه المرحلة؟

**هل فهمت أم تريد إعادة الشرح؟**`,
      sources: [{ title: lessonTitle }],
      confidence: 0.97,
      suggestedActions: [
        { label: "نعم فهمت، لننتقل للمرحلة الثانية", prompt: "نعم فهمت المرحلة الأولى، لننتقل إلى المرحلة الثانية: القوانين والأمثلة المحلولة" },
        { label: "أعد الشرح بمثال أبسط", prompt: "أعد شرح هذه المرحلة بمثال أبسط" },
        { label: "لدي سؤال عن هذه المرحلة", prompt: "لدي سؤال عن المفاهيم الأساسية في هذه المرحلة" },
      ],
    };
  }

  // =================================================================
  // 1.5. حل المسائل الحسابية والمعادلات وقانون أوم بالأرقام فوراً
  // =================================================================
  const solvedDirect = trySolveMathOrPhysics(query, q);
  if (solvedDirect) {
    return solvedDirect;
  }

  // =================================================================
  // 2. معالجة "لم أفهم" / طلب التبسيط وإعادة الشرح
  // =================================================================
  if (
    q.includes("لم افهم") ||
    q.includes("مش فاهم") ||
    q.includes("ما فهمت") ||
    q.includes("وضح اكثر") ||
    q.includes("بسط الشرح") ||
    q.includes("بسط لي") ||
    q.includes("اعد الشرح") ||
    q.includes("طريقة اكثر بساطه") ||
    q.includes("طريقه اكثر بساطه") ||
    q.includes("مثال بسيط") ||
    q.includes("مثال توضيحي")
  ) {
    if (lastAssistant.includes("اوم") || lastAssistant.includes("مقاوم") || q.includes("اوم") || q.includes("كهربا")) {
      return {
        reply: `ولا يهمك أبداً! خلينا نبسط الفكرة بمثال من واقع الحياة اليومية وبتمسكها في ثانية:

تخيل سلك الكهرباء وكأنه **أنبوب ماء**:
- **فرق الجهد (جـ):** هو قوة مضخة الماء التي تدفع الماء عبر الأنبوب.
- **شدة التيار (ت):** هي كمية الماء المتدفقة فعلياً في الثانية الواحدة.
- **المقاومة (م):** هي ضيق الأنبوب أو الصخور الموجودة بداخله والتي تعيق حركة الماء.

إذا كانت الصخور كثيرة (المقاومة عالية)، فإن الماء يتدفق بصعوبة (التيار يقل). وإذا زدنا قوة المضخة (فرق الجهد)، يتدفق الماء بقوة أكبر.
لذلك كتب العالم أوم قانونه البسيط:
$$\\text{فرق الجهد} = \\text{المقاومة} \\times \\text{شدة التيار}$$

---
**سؤال للتأكد من فهمك:**
إذا كان لدينا مصباح، ومقاومته ثابتة، ثم ضاعفنا قوة البطارية (فرق الجهد)، فماذا تتوقع أن يحدث لشدة التيار؛ هل تزداد أم تقل؟ شاركني رأيك.`,
        sources: [{ title: "علوم الصف التاسع - الوحدة الأولى", section: "قانون أوم والكهرباء المتحركة" }],
        confidence: 0.98,
        suggestedActions: [
          { label: "تزداد شدة التيار", prompt: "تزداد شدة التيار لأن العلاقة طردية بين الجهد والتيار" },
          { label: "تقل شدة التيار", prompt: "تقل شدة التيار" },
          { label: "مثال حسابي بالأرقام", prompt: "فرق الجهد 220 فولت والتيار 4 أمبير احسب المقاومة" },
        ],
      };
    }

    if (lastAssistant.includes("مجموع") || lastAssistant.includes("الصفه المميزه") || q.includes("مجموع")) {
      return {
        reply: `حسناً يا بطل، دعنا نبسط معنى "الصفة المميزة" بمثال عملي بسيط:

تخيل أن لديك قائمة بأسماء إخوتك في المنزل: (أحمد، محمد، فاطمة).
- إذا ذكرت أسماءهم واحداً واحداً: فهذه تسمى **طريقة السرد**.
- أما إذا قلت: "هم أبناء عائلة فلان": فهذه هي **الصفة المميزة**؛ لأنك ذكرت الوصف الذي يجمعهم جميعاً دون تعدادهم بالاسم.

في الرياضيات الأمر مطابق تماماً:
إذا كانت لدينا الأعداد: \`{١، ٣، ٥، ٧، ٩}\`
بدلاً من سردها، نقول: هي الأعداد الفردية المحصورة بين ٠ و ١٠.
ونكتبها بالرموز الرياضية هكذا:
\`س = {أ : أ عدد فردي، ٠ < أ < ١٠}\`

---
**سؤال للتأكد من فهمك:**
المجموعة \`{٢، ٤، ٦، ٨}\`، ما هي الصفة المشتركة التي تجمع هذه الأعداد؟`,
        sources: [{ title: "رياضيات الصف التاسع - الوحدة الأولى", section: "طرق التعبير عن المجموعة" }],
        confidence: 0.98,
        suggestedActions: [
          { label: "أعداد زوجية أصغر من 10", prompt: "الصفة المشتركة هي أنها أعداد زوجية موجبة أصغر من 10" },
          { label: "أعداد فردية", prompt: "هي أعداد فردية" },
          { label: "سؤال وزاري في المجموعات", prompt: "اختبرني بسؤال وزاري في الرياضيات" },
        ],
      };
    }

    return {
      reply: `يا سلام عليك، الصراحة والسؤال هما أسرع طريق للفهم!

كل فكرة معقدة تصبح سهلة جداً لما نكسرها لخطوة صغيرة ومثال من الواقع.
أخبرني بالضبط إيش الكلمة أو الخطوة اللي حسيتها غامضة (في الرياضيات أو العلوم أو النحو أو غيرها)، وبأعطيك لها تشبيهاً سريعاً يثبتها في راسك فوراً!`,
      sources: [{ title: "مناهج وزارة التربية والتعليم - الجمهورية اليمنية" }],
      confidence: 0.95,
      suggestedActions: [
        { label: "بسط لي قانون أوم بمثال", prompt: "لم أفهم قانون أوم بسطه لي" },
        { label: "بسط لي الصفة المميزة", prompt: "لم أفهم الصفة المميزة في المجموعات" },
        { label: "اختبرني بسؤال خفيف", prompt: "اختبرني بسؤال وزاري في العلوم للصف التاسع" },
      ],
    };
  }

  // =================================================================
  // 2.5. أوامر التلميحات والخطوات التوجيهية السياقية (Hints & Guided Help)
  // =================================================================
  if (
    q.includes("تلميح") ||
    q.includes("ساعدني") ||
    q.includes("احسب معي") ||
    q.includes("احسبها معي") ||
    q.includes("وضح لي القانون") ||
    q.includes("اشرح لي القانون قبل") ||
    q.includes("الخطوات مجددا") ||
    q.includes("حل معي")
  ) {
    if (lastAssistant.includes("اوم") || lastAssistant.includes("مقاوم") || lastAssistant.includes("فولت")) {
      return {
        reply: `أبشر بالتلميح الذهبي!

تذكر مثلث قانون أوم البسيط:
- **فوق في القمة:** فرق الجهد (\`جـ\`).
- **تحت في القاعدة:** المقاومة (\`م\`) وشدة التيار (\`ت\`).

القاعدة السحرية:
- إذا أردت اللي **فوق** (\`جـ\`): **اضرب** اللي تحت (\`م × ت\`).
- إذا أردت واحد من اللي **تحت** (\`م\` أو \`ت\`): **اقسم** اللي فوق على الثاني (\`جـ ÷ ت\` أو \`جـ ÷ م\`).

ها، بناءً على هذا التلميح، جرب تعوّض بالأرقام الآن وقل لي كم طلع الناتج!`,
        sources: [{ title: "علوم الصف التاسع — قانون أوم" }],
        confidence: 0.98,
        suggestedActions: [
          { label: "الناتج ١١٠ أوم (٢٢٠ ÷ ٢)", prompt: "الناتج هو ١١٠ أوم" },
          { label: "التيار ٤ أمبير (١٢ ÷ ٣)", prompt: "شدة التيار ٤ أمبير" },
        ],
      };
    }

    if (lastAssistant.includes("مجموع") || lastAssistant.includes("الصفه المميزه")) {
      return {
        reply: `تلميح ذكي وسريع في المجموعات:

عند كتابة الصفة المميزة رمزياً، اتبع ٣ خطوات فقط:
1. اختر رمزاً للعنصر (مثل \`س\` أو \`أ\`) وضع بعده نقطتين \`:\` (بمعنى "حيث").
2. اكتب نوع الأعداد (مثلاً: \`س ∈ ط\` للأعداد الطبيعية، أو \`عدد فردي\`، أو \`عدد زوجي\`).
3. حدد البداية والنهاية بعلامات المقارنة \`<\` أو \`≤\` (مثلاً للعناصر \`{٥، ٦، ٧، ٨}\` نكتب \`٤ < س < ٩\`).

تنبيه مهم: العدد **٩** فردي لكنه **ليس أولياً** لأنه يقبل القسمة على ٣!
ها، الآن أصبحت الإجابة واضحة صح؟ أرسل لي اختيارك!`,
        sources: [{ title: "رياضيات الصف التاسع — المجموعات" }],
        confidence: 0.98,
        suggestedActions: [
          { label: "الخيار أ (أعداد فردية)", prompt: "الخيار أ هو الصحيح لأنها أعداد فردية بين ٢ و ١٠" },
          { label: "{س : س ∈ ط، ٤ < س < ٩}", prompt: "ك = {س : س ∈ ط، ٤ < س < ٩}" },
        ],
      };
    }

    return {
      reply: `أكيد بساعدك خطوة بخطوة! عشان نفك أي مسألة معاً بذكاء، نمشي على ٣ خطوات:
1. نكتب **المعطيات** (الأرقام أو الكلمات الأساسية في السؤال).
2. نحدد **المطلوب** بالضبط.
3. نختار **القانون أو القاعدة** التي تربط المعطيات بالمطلوب.

اكتب لي المعطيات أو نص المسألة التي أمامك الآن، وأنا بأمسك معك أول خطوة فوراً!`,
      sources: [{ title: "رفيق AI — مهارات حل المسائل" }],
      confidence: 0.95,
      suggestedActions: [
        { label: "مثال: حل المعادلة 2س + 4 = 10", prompt: "حل المعادلة 2س + 4 = 10" },
        { label: "مثال: احسب مقاومة 220 فولت و2 أمبير", prompt: "فرق الجهد 220 فولت والتيار 2 أمبير احسب المقاومة" },
      ],
    };
  }

  // =================================================================
  // 2.6. أوامر التوجيه والمبادرة ("عندي سؤال", "موضوع آخر", "فهمت")
  // =================================================================
  if (
    q.includes("عندي سوال") ||
    q.includes("لدي سوال") ||
    q.includes("اريد ان اسالك") ||
    q.includes("ممكن اسالك") ||
    q.includes("اسالك سوال")
  ) {
    return {
      reply: `تفضل يا بطل، المايك معك! اسأل أي سؤال في بالك — سواء في الرياضيات، العلوم، الفيزياء، الكيمياء، العربي، الإنجليزي، أو حتى سؤال خارج الصندوق — وأنا جاهز لك فوراً!`,
      sources: [{ title: "رفيق AI — اسأل رفيق" }],
      confidence: 0.99,
    };
  }

  if (q.includes("الانتقال الي درس") || q.includes("الانتقال لموضوع") || q.includes("موضوع اخر") || q.includes("غير الموضوع")) {
    return {
      reply: `تمام يا بطل! أي مادة أو موضوع تحب ننتقل له الآن؟ اختر من الأزرار أدناه أو اكتب سؤالك الجديد مباشرة!`,
      sources: [{ title: "رفيق AI — اسأل رفيق" }],
      confidence: 0.98,
      suggestedActions: [
        { label: "سؤال وزاري في الرياضيات", prompt: "اختبرني بسؤال وزاري في الرياضيات" },
        { label: "سؤال وزاري في العلوم", prompt: "اختبرني بسؤال وزاري في العلوم للصف التاسع" },
        { label: "لغز إعرابي في النحو", prompt: "أعطني لغزاً إعرابياً ذكياً في النحو العربي" },
        { label: "English Challenge", prompt: "Give me a quick tricky English grammar question" },
      ],
    };
  }

  if (q === "فهمت" || q === "واضح" || q === "تمام" || q === "وصلت" || q === "اوكي" || q === "ok" || q === "نعم فهمت") {
    return {
      reply: `يا سلام عليك، هذا الكلام اللي يثلج الصدر!
ما دام الفكرة وصلت ورسخت في بالك، تحب نختبرها بسؤال وزاري سريع، ولا عندك سؤال جديد ننتقل له؟`,
      sources: [{ title: "رفيق AI — اسأل رفيق" }],
      confidence: 0.98,
      suggestedActions: [
        { label: "اختبرني بسؤال وزاري سريع", prompt: "اختبرني بسؤال وزاري في العلوم للصف التاسع" },
        { label: "عندي سؤال جديد", prompt: "عندي سؤال خاص أريد أن أسألك عنه" },
      ],
    };
  }

  // =================================================================
  // 3. تقييم إجابة الطالب التفاعلية بروح مرحة وذكية
  // =================================================================
  const isAnswerAttempt =
    q.startsWith("الخيار ا") ||
    q.startsWith("الخيار ب") ||
    q.startsWith("الخيار ج") ||
    q.startsWith("الخيار د") ||
    q.startsWith("الاجابه ا") ||
    q.startsWith("الاجابه ب") ||
    q.startsWith("الاجابه ج") ||
    q.startsWith("الاجابه د") ||
    q.startsWith("الاجابه هي") ||
    q === "ا" ||
    q === "ب" ||
    q === "ج" ||
    q === "د" ||
    q.includes("110") ||
    q.includes("440") ||
    q.includes("4 امبير") ||
    q.includes("30 فولت") ||
    q.includes("تزداد") ||
    q.includes("تقل") ||
    q.includes("بصعوبه") ||
    q.includes("ينطفي") ||
    q.includes("اعداد زوجيه") ||
    q.includes("4 < س < 9") ||
    q.includes("مخلوط معلق") ||
    q === "هو محلول حقيقي" ||
    q.includes("بدل بعض من كل") ||
    q === "هو بدل اشتمال" ||
    q.includes("بدل مطابق") ||
    q === "الاجابه ب: نعت" ||
    q.includes("are singing") ||
    q === "the verb is 'sing'" ||
    q.includes("مفخمه لانها") ||
    q === "الراء مرققه" ||
    q.includes("جبل النبي شعيب") ||
    q.includes("سوره يس") ||
    q.includes("المقاومه بالاوم");

  if (isAnswerAttempt && !q.includes("اشرح") && !q.includes("اختبرني")) {
    // إذا كان آخر سؤال من قاعدة البيانات يحتوي على تلميح مبطن للإجابة أو نص خيارات
    const isCorrect =
      q.includes("(صحيحه)") ||
      q.includes("110") ||
      q.includes("4 امبير") ||
      q.includes("30 فولت") ||
      q.includes("تزداد") ||
      q.includes("بصعوبه") ||
      q.includes("ينطفي") ||
      q.includes("اعداد زوجيه") ||
      q.includes("4 < س < 9") ||
      q.includes("مخلوط معلق") ||
      q.includes("بدل بعض من كل") ||
      q.includes("بدل مطابق") ||
      q.includes("are singing") ||
      q.includes("مفخمه لانها") ||
      q.includes("جبل النبي شعيب") ||
      q.includes("سوره يس") ||
      q.includes("المقاومه بالاوم") ||
      (q.includes("ب") && (lastAssistant.includes("اوم") || lastAssistant.includes("220 فولت"))) ||
      ((q === "ا" || q.startsWith("الخيار ا") || q.startsWith("الاجابه ا") || q.startsWith("الاجابه هي ا")) &&
        (lastAssistant.includes("المجموعه") || lastAssistant.includes("يس") || lastAssistant.includes("عمر") || lastAssistant.includes("فخ")));

    if (isCorrect) {
      return {
        reply: `يا عيني عليك! أحسنت يا بطل، إجابة صحيحة وفي الصميم!

### ليش إجابتك ذكية وصحيحة:
- طبّقت القاعدة بدقة متناهية بدون ما تنخدع بأي فخ في السؤال.
- هذا تماماً الأسلوب اللي يحصد الدرجات الكاملة في الاختبارات الوزارية.

---
ما دام الحماس مولّع، جاهز للسؤال اللي بعده ولا عندك سؤال ثاني تحب نتحدى بعض فيه؟`,
        sources: [{ title: "مناهج وزارة التربية والتعليم - بنك التدريبات ونماذج الإجابة" }],
        confidence: 0.99,
        suggestedActions: [
          { label: "هات السؤال التالي", prompt: "اطرح علي السؤال التالي للاختبار" },
          { label: "أعطني تحدياً أصعب شوية", prompt: "أعطني تحدياً وزارياً أصعب في مادة أخرى" },
          { label: "عندي سؤال من عندي", prompt: "عندي سؤال خاص أريد أن أسألك عنه" },
        ],
      };
    }

    // إجابة خاطئة مع توجيه لطيف ومخصص حسب سياق السؤال الأخير
    if (lastAssistant.includes("رمل") || lastAssistant.includes("المحلول")) {
      return {
        reply: `قريب جداً ومحاولة تشكر عليها! بس انتبه لموضع الخطأ هنا:
الرمل لا يذوب في الماء ويمكن رؤيته بالعين المجردة ويترسب في القاع بعد دقائق، وهذه بالضبط صفات **المخلوط المعلق** وليس المحلول الحقيقي!

جرب تختار الإجابة الصحيحة الآن!`,
        sources: [{ title: "علوم الصف التاسع — المحاليل والمخاليط" }],
        confidence: 0.97,
        suggestedActions: [
          { label: "مخلوط معلق لأن الرمل يترسب", prompt: "هو مخلوط معلق لأن دقائق الرمل تُرى بالعين وتترسب بالركود" },
        ],
      };
    }

    if (lastAssistant.includes("الحديقه") || lastAssistant.includes("ازهارها") || lastAssistant.includes("عمر")) {
      return {
        reply: `محاولة ذكية وتشكر عليها! بس تعال نلقط موضع الخطأ البسيط هنا:
- في جملة «أعجبتني الحديقةُ أزهارُها»: الأزهار جزء مادي حقيقي وملموس تقدر تقطفه بيدك من الحديقة، لذلك هو **بدل بعض من كل** (أما الاشتمال فيكون معنوياً مثل «عطرها» أو «جمالها»).
- وفي جملة «كان الخليفة عمر»: «عمر» هو نفسه الخليفة (علم بعد لقب)، فيُعرب **بدلاً مطابقاً**.

ها، وضحت الفكرة؟ أعد المحاولة الآن!`,
        sources: [{ title: "قواعد النحو العربي — البدل" }],
        confidence: 0.97,
        suggestedActions: [
          { label: "بدل بعض من كل", prompt: "هو بدل بعض من كل لأن الأزهار جزء مادي ملموس من الحديقة" },
          { label: "الخيار أ (بدل مطابق)", prompt: "الإجابة هي أ: بدل مطابق لأن عمر هو نفسه الخليفة" },
        ],
      };
    }

    if (lastAssistant.includes("listen") || lastAssistant.includes("birds")) {
      return {
        reply: `محاولة حلوة يا بطل! بس انتبه للكلمة المفتاحية في بداية الجملة: **"Listen!"**
كلمة **Listen!** تدل إن الحدث يحصل **الآن في هذه اللحظة**، لذلك نستخدم المضارع المستمر (**Present Continuous**: \`are singing\`) وليس المضارع البسيط!`,
        sources: [{ title: "English Pupil's Book 9 — Verb Tenses" }],
        confidence: 0.97,
        suggestedActions: [
          { label: "are singing", prompt: "The correct verb is 'are singing' because of the word 'Listen!'" },
        ],
      };
    }

    if (lastAssistant.includes("والقران") || lastAssistant.includes("تجويد")) {
      return {
        reply: `قريب جداً ومحاولة طيبة! انتبه لموضع الخطأ الصغير هنا:
انظر لحركة الحرف الذي قبل الراء الساكنة في كلمة (الْقُرْآنِ): القاف **مضمومة**، والراء الساكنة بعد فتح أو ضم تكون **مفخمة** وليست مرققة!`,
        sources: [{ title: "القرآن الكريم للصف التاسع — أحكام الراء" }],
        confidence: 0.97,
        suggestedActions: [
          { label: "مفخمة لأنها ساكنة بعد ضم", prompt: "الراء مفخمة لأنها ساكنة وما قبلها مضموم" },
        ],
      };
    }

    if (lastAssistant.includes("المجموعه") || lastAssistant.includes("الصفه المميزه")) {
      return {
        reply: `محاولة ذكية وتشكر عليها! بس انتبه لموضع الخطأ هنا:
العدد **٩** موجود داخل المجموعة \`{٣، ٥، ٧، ٩}\` وهو ليس عدداً أولياً (لأنه \`٣ × ٣ = ٩\`)، لذلك الخيار الذي يقول «عدد أولي» فيه فخ صغير!
الصحيح أنها أعداد **فردية** محصورة بين ٢ و ١٠. جرب تختارها الآن!`,
        sources: [{ title: "رياضيات الصف التاسع — المجموعات" }],
        confidence: 0.97,
        suggestedActions: [
          { label: "الخيار أ (أعداد فردية)", prompt: "الخيار أ هو الصحيح لأنها أعداد فردية بين ٢ و ١٠" },
        ],
      };
    }

    return {
      reply: `قريب جداً ومحاولة ذكية تشكر عليها! بس تعال نلقط موضع الخطأ البسيط هنا مع بعض:

الإجابة هذه ليست دقيقة لسبب صغير جداً:
- في القانون، المقاومة هي ناتج **قسمة** فرق الجهد على شدة التيار، وليست ضرباً (الضرب هنا هو الفخ اللي يقع فيه أغلب الطلاب!).
- ركّز في الرقمين بهدوء: \`فرق الجهد = ٢٢٠ فولت\` و\`شدة التيار = ٢ أمبير\`.

ها، لو قسمنا ٢٢٠ على ٢، كم يطلع الناتج؟ جربها الآن ومتأكد إنك بتجيبها صح من ثاني مرة!`,
      sources: [{ title: "علوم الصف التاسع - قانون أوم" }],
      confidence: 0.97,
      suggestedActions: [
        { label: "الناتج هو ١١٠ أوم", prompt: "الناتج هو ١١٠ أوم" },
        { label: "وضح لي القانون مجدداً", prompt: "وضح لي القانون والخطوات مجدداً" },
      ],
    };
  }

  // =================================================================
  // 4. أوامر الاختبار والتحديات والألغاز والأسئلة الوزارية (سؤال واحد في كل مرة + دعم قاعدة البيانات)
  // =================================================================
  const isQuizRequest =
    q.includes("اختبرني") ||
    q.includes("اختبار") ||
    q.includes("اعطني سوال") ||
    q.includes("اسالني") ||
    q.includes("سوال وزاري") ||
    q.includes("سوال تحدي") ||
    q.includes("سوال ذكي") ||
    q.includes("لغز") ||
    q.includes("تحدي") ||
    q.includes("امتحان") ||
    q.includes("السوال التالي") ||
    q.includes("سوال ثاني") ||
    q.includes("سوال اخر") ||
    q.includes("quiz") ||
    q.includes("tricky") ||
    q.includes("test me") ||
    q.includes("challenge") ||
    mode === "quiz";

  if (isQuizRequest && !q.includes("ما هي اهم القوانين")) {
    const wantsGrade12 =
      q.includes("ثالث ثانوي") ||
      q.includes("ثانوي") ||
      q.includes("12") ||
      q.includes("توجيهي") ||
      extra?.gradeId === 12;
    const effectiveGradeId =
      q.includes("تاسع") || q.includes("9")
        ? 9
        : wantsGrade12
        ? 12
        : extra?.gradeId;

    // 4.1 أسئلة حقيقية من بنك المنهج في قاعدة البيانات حسب الصف والمادة المختارين أو المذكورين
    const explicitSubjectMention =
      q.includes("فيزيا") ||
      q.includes("كيميا") ||
      q.includes("احيا") ||
      q.includes("تفاضل") ||
      q.includes("تكامل") ||
      q.includes("جغرافيا") ||
      q.includes("تاريخ") ||
      q.includes("وطنيه");

    if (wantsGrade12 || explicitSubjectMention || extra?.subjectCode) {
      let subjectCode: string | undefined;
      if (q.includes("فيزيا")) subjectCode = "physics";
      else if (q.includes("كيميا")) subjectCode = "chemistry";
      else if (q.includes("احيا")) subjectCode = "biology";
      else if (q.includes("رياضي") || q.includes("تفاضل") || q.includes("تكامل")) subjectCode = "mathematics";
      else if (q.includes("علوم")) subjectCode = "science";
      else if (q.includes("انجليز") || q.includes("english")) subjectCode = "english";
      else if (q.includes("قران")) subjectCode = "quran";
      else if (q.includes("اسلامي") || q.includes("ايمان") || q.includes("فقه")) subjectCode = "islamic";
      else if (q.includes("نحو") || q.includes("عربي")) subjectCode = effectiveGradeId === 12 ? "nahw" : "arabic";
      else if (q.includes("نصوص") || q.includes("ادب")) subjectCode = "nosos";
      else if (q.includes("جغرافيا")) subjectCode = "geography";
      else if (q.includes("تاريخ")) subjectCode = "history";
      else if (q.includes("وطنيه")) subjectCode = "national_edu";
      else if (extra?.subjectCode && extra.subjectCode !== "all") subjectCode = extra.subjectCode;

      const dbQ = await fetchRandomDbQuizQuestion(subjectCode, effectiveGradeId, allHistoryText);
      if (dbQ) {
        const letters = ["أ", "ب", "ج", "د"];
        const choicesLines = dbQ.choices
          .slice(0, 4)
          .map((c, i) => `- **${letters[i]})** ${c.text}`)
          .join("\n");
        const gradeBadge = effectiveGradeId === 12 ? " — الصف الثالث الثانوي" : effectiveGradeId === 9 ? " — الصف التاسع" : "";

        return {
          reply: `جاهز للتحدي يا بطل؟ إليك سؤال من بنك المنهج الوزاري في **[${dbQ.subjectName}${gradeBadge}]**:

**نص السؤال:**
${dbQ.question}

${choicesLines}

---
فكّر بهدوء واكتب لي الحرف الصحيح (أ، ب، ج، أو د) وسأخبرك فوراً بالتعليل النموذجي!`,
          sources: [{ title: dbQ.subjectName, section: dbQ.lessonTitle }],
          confidence: 0.98,
          suggestedActions: dbQ.choices.slice(0, 4).map((c, i) => ({
            label: `${letters[i]}) ${c.text.slice(0, 32)}`,
            prompt:
              c.id === dbQ.correctAnswer || c.text === dbQ.correctAnswer || String(i) === String(dbQ.correctAnswer)
                ? `الإجابة هي ${letters[i]}: ${c.text} (صحيحة)`
                : `الخيار ${letters[i]}: ${c.text}`,
          })),
        };
      }
    }

    // 4.2 سؤال في الإنجليزية
    if (q.includes("انجليز") || q.includes("english") || q.includes("grammar") || subjectHint.includes("english")) {
      return {
        reply: `Let's test your English instincts! Ready?

### English Grammar Challenge [Grade 9 & 12]:

**نص السؤال:**
Choose the correct verb form:
*"Listen! The students ________ (prepare / are preparing / prepared / prepares) for the Yemeni ministerial exam right now."*

- **أ)** prepare
- **ب)** are preparing
- **ج)** prepared
- **د)** prepares

---
تلميح صغير: ركّز على كلمتي **Listen!** و **right now**! أي خيار هو الصح؟`,
        sources: [{ title: "English Pupil's Book — Verb Tenses" }],
        confidence: 0.98,
        suggestedActions: [
          { label: "الخيار ب (are preparing)", prompt: "The correct verb is 'are singing' / 'are preparing' because of 'Listen!'" },
          { label: "الخيار أ (prepare)", prompt: "The verb is 'sing'" },
          { label: "أعطني سؤالاً آخر", prompt: "اطرح علي السؤال التالي للاختبار" },
        ],
      };
    }

    // 4.3 سؤال في الرياضيات / المجموعات
    if (q.includes("رياضي") || q.includes("مجموع") || subjectHint.includes("رياضي")) {
      if (allHistoryText.includes("٣، ٥، ٧، ٩")) {
        const dbMath = await fetchRandomDbQuizQuestion("mathematics", undefined, allHistoryText);
        if (dbMath) {
          const letters = ["أ", "ب", "ج", "د"];
          return {
            reply: `تحدٍّ جديد في **[${dbMath.subjectName}]** عشان ما نكرر نفس السؤال:

**نص السؤال:**
${dbMath.question}

${dbMath.choices.slice(0, 4).map((c, i) => `- **${letters[i]})** ${c.text}`).join("\n")}

---
يلا يا بطل، ما هو اختيارك الصحيح؟`,
            sources: [{ title: dbMath.subjectName, section: dbMath.lessonTitle }],
            confidence: 0.98,
            suggestedActions: [
              { label: "أعطني تلميحاً للحل", prompt: "أعطني تلميحاً إضافياً للمساعدة" },
              { label: "سؤال آخر", prompt: "اطرح علي السؤال التالي للاختبار" },
            ],
          };
        }
      }

      return {
        reply: `### سؤال وزاري في [الرياضيات - الصف التاسع]:

**نص السؤال:**
إذا كانت المجموعة: \`س = {٣، ٥، ٧، ٩}\`
فما هي الكتابة الصحيحة للمجموعة \`س\` بطريقة الصفة المميزة رمزياً؟

- أ) \`{أ : أ عدد فردي، ٢ < أ < ١٠}\`
- ب) \`{أ : أ عدد أولي، ٣ ≤ أ ≤ ٩}\`
- ج) \`{أ : أ عدد زوجي، ٢ < أ < ١٠}\`
- د) \`{أ : أ عدد طبيعي، أ < ١٠}\`

---
انتبه للفخ الصغير عند العدد ٩: هل هو عدد أولي؟
اكتب لي الحرف الذي تراه صحيحاً وسنناقش إجابتك سوياً.`,
        sources: [{ title: "بنك الأسئلة الوزارية - رياضيات الصف التاسع", section: "الوحدة الأولى: المجموعات" }],
        confidence: 0.98,
        suggestedActions: [
          { label: "الخيار أ", prompt: "الخيار أ هو الصحيح لأنها أعداد فردية بين ٢ و ١٠" },
          { label: "الخيار ب", prompt: "الخيار ب" },
          { label: "تلميح للحل", prompt: "أعطني تلميحاً إضافياً للمساعدة" },
        ],
      };
    }

    // 4.4 سؤال في العلوم / قانون أوم
    if (q.includes("علوم") || q.includes("اوم") || q.includes("مقاوم") || subjectHint.includes("علوم")) {
      if (allHistoryText.includes("٢٢٠ فولت") && (q.includes("التالي") || q.includes("ثاني") || q.includes("اخر"))) {
        const dbSci = await fetchRandomDbQuizQuestion("science", 9, allHistoryText);
        if (dbSci) {
          const letters = ["أ", "ب", "ج", "د"];
          return {
            reply: `تحدٍّ جديد في **[${dbSci.subjectName}]**:

**نص السؤال:**
${dbSci.question}

${dbSci.choices.slice(0, 4).map((c, i) => `- **${letters[i]})** ${c.text}`).join("\n")}

---
شاركني إجابتك يا عبقري!`,
            sources: [{ title: dbSci.subjectName, section: dbSci.lessonTitle }],
            confidence: 0.98,
            suggestedActions: [
              { label: "سؤال آخر في الرياضيات", prompt: "اختبرني بسؤال وزاري في الرياضيات" },
              { label: "لغز إعرابي في النحو", prompt: "أعطني لغزاً إعرابياً ذكياً في النحو العربي" },
            ],
          };
        }
      }

      return {
        reply: `### سؤال وزاري في [العلوم - الصف التاسع]:

**نص السؤال:**
جهاز كهربائي يعمل على فرق جهد مقداره \`٢٢٠ فولت\`، ويمر به تيار كهربائي شدته \`٢ أمبير\`.
بحسب **قانون أوم**، ما هي المقاومة الكهربائية لهذا الجهاز؟

- أ) \`٤٤٠ أوم\`
- ب) \`١١٠ أوم\`
- ج) \`٢١٨ أوم\`
- د) \`٥٥ أوم\`

---
تذكر القانون: \`المقاومة = فرق الجهد ÷ شدة التيار\`.
ما هي إجابتك الصحيحة؟ اكتب لي حرف الخيار وسنراجع الخطوات معاً.`,
        sources: [{ title: "علوم الصف التاسع - الوحدة الأولى", section: "الكهرباء وقانون أوم" }],
        confidence: 0.98,
        suggestedActions: [
          { label: "الخيار ب (١١٠ أوم)", prompt: "الخيار ب هو ١١٠ أوم لأن ٢٢٠ ÷ ٢ = ١١٠" },
          { label: "الخيار أ (٤٤٠ أوم)", prompt: "الخيار أ ٤٤٠ أوم" },
          { label: "توضيح القانون", prompt: "وضح لي القانون والخطوات مجدداً" },
        ],
      };
    }

    // 4.5 سؤال / لغز في اللغة العربية والنحو
    if (q.includes("عربي") || q.includes("قواعد") || q.includes("نحو") || q.includes("اعراب") || q.includes("بدل") || subjectHint.includes("عربي")) {
      return {
        reply: `### سؤال وزاري في [اللغة العربية - النحو]:

**نص السؤال:**
في الجملة الآتية: «كان الخليفةُ **عمرُ** عادلاً بين الرعية»
ما هو الإعراب الدقيق لكلمة (عُمَرُ)؟

- أ) بدل مطابق (كل من كل) مرفوع وعلامة رفعه الضمة
- ب) نعت مرفوع وعلامة رفعه الضمة
- ج) مضاف إليه مجرور وعلامة جره الفتحة
- د) توكيد لفظي مرفوع

---
تذكر القاعدة الذهبية: الاسم العلم المعرف بعد اللقب أو الصفة ماذا يُعرب؟
شاركني إجابتك لنرى تحليلك الذكي للجملة!`,
        sources: [{ title: "اللغة العربية للصف التاسع - النحو", section: "الوحدة الثالثة: البدل وأحكامه" }],
        confidence: 0.98,
        suggestedActions: [
          { label: "الخيار أ (بدل مطابق)", prompt: "الإجابة هي أ: بدل مطابق لأن عمر هو نفسه الخليفة" },
          { label: "الخيار ب (نعت)", prompt: "الإجابة ب: نعت" },
          { label: "الفرق بين البدل والنعت", prompt: "ما الفرق بين البدل والنعت في هذا السياق؟" },
        ],
      };
    }

    // 4.6 السؤال التالي / سؤال عام متنوع بدون تكرار
    if (allHistoryText.includes("قلب القرآن") || q.includes("اصعب") || q.includes("ماده اخري")) {
      const dbAny = await fetchRandomDbQuizQuestion(undefined, undefined, allHistoryText);
      if (dbAny) {
        const letters = ["أ", "ب", "ج", "د"];
        return {
          reply: `جاهز لتحدٍّ جديد من بنك المناهج اليمنية في **[${dbAny.subjectName}]**؟

**نص السؤال:**
${dbAny.question}

${dbAny.choices.slice(0, 4).map((c, i) => `- **${letters[i]})** ${c.text}`).join("\n")}

---
يلا يا بطل، فكّر فيها واختَر حرف الإجابة الصحيحة!`,
          sources: [{ title: dbAny.subjectName, section: dbAny.lessonTitle }],
          confidence: 0.98,
          suggestedActions: [
            { label: "تحدي في الرياضيات", prompt: "اختبرني بسؤال وزاري في الرياضيات" },
            { label: "تحدي في العلوم", prompt: "اختبرني بسؤال وزاري في العلوم للصف التاسع" },
            { label: "تحدي في النحو", prompt: "أعطني لغزاً إعرابياً ذكياً في النحو العربي" },
          ],
        };
      }
    }

    return {
      reply: `### سؤال وزاري في [القرآن الكريم والتربية الإسلامية]:

**نص السؤال:**
ما هي السورة الكريمة المقررة في مجال الحفظ والتفسير في الفصل الأول للصف التاسع وتُلقب بـ **«قلب القرآن»**؟

- أ) سورة يس
- ب) سورة الحجرات
- ج) سورة الرحمن
- د) سورة الكهف

---
اختر حرف الإجابة الصحيحة لنناقش موضوعاتها وأسئلتها الوزارية المقررة.`,
      sources: [{ title: "القرآن الكريم للصف التاسع", section: "مجال الحفظ والتفسير: سورة يس" }],
      confidence: 0.98,
      suggestedActions: [
        { label: "الخيار أ (سورة يس)", prompt: "الإجابة أ هي سورة يس" },
        { label: "الخيار ب (سورة الحجرات)", prompt: "الإجابة ب سورة الحجرات" },
        { label: "مقاصد سورة يس", prompt: "اشرح لي مقاصد سورة يس المقررة للصف التاسع" },
      ],
    };
  }

  // =================================================================
  // 5. موضوعات متخصصة وإعراب ومقارنات شائعة (كل أزرار الاقتراحات تعمل 100%)
  // =================================================================

  // 5.1 إعراب الجمل (مثل جملة صلاح الدين)
  if (q.includes("اعرب لي") || q.includes("اعراب جمله") || q.includes("صلاح الدين")) {
    return {
      reply: `أهلاً بك في تحدي الإعراب! إليك الإعراب النموذجي الكامل لجملة:
**«انتصرَ القائدُ صلاحُ الدينِ في معركةِ حطينَ»**

1. **انتصرَ:** فعل ماضٍ مبني على الفتح الظاهر على آخره.
2. **القائدُ:** فاعل مرفوع وعلامة رفعه الضمة الظاهرة (وهو المبدل منه).
3. **صلاحُ:** **بدل مطابق (كل من كل)** مرفوع وعلامة رفعه الضمة الظاهرة، وهو مضاف.
4. **الدينِ:** مضاف إليه مجرور وعلامة جره الكسرة الظاهرة.
5. **في معركةِ:** جار ومجرور، ومعركة مضاف.
6. **حطينَ:** مضاف إليه مجرور وعلامة جره الفتحة نيابة عن الكسرة لأنه ممنوع من الصرف.

---
**سؤال للتأكد من فهمك:**
لماذا أعربنا كلمة «صلاحُ» بدلاً مطابقاً مرفوعاً؟`,
      sources: [{ title: "اللغة العربية — نماذج إعرابية في البدل" }],
      confidence: 0.98,
      suggestedActions: [
        { label: "لأنه علم جاء بعد لقب «القائد»", prompt: "بدل مطابق لأنه اسم علم جاء بعد لقب القائد" },
        { label: "لغز إعرابي آخر", prompt: "أعطني لغزاً إعرابياً ذكياً في النحو العربي" },
      ],
    };
  }

  // 5.2 الفرق بين البدل والنعت
  if (q.includes("الفرق بين البدل والنعت")) {
    return {
      reply: `سؤال ذكي جداً ويقع فيه كثير من الطلاب! إليك الفرق ببساطة في نقطتين:

1. **النعت (الصفة):** يصف اسماً قبله بصفة معينة (مثل: «جاء الطالبُ **المجتهدُ**» — فالمجتهد صفة للطالب).
2. **البدل المطابق:** يكون هو **نفسه** المبدل منه ويمكن الاستغناء عن المبدل منه ويستقيم المعنى تماماً (مثل: «كان الخليفةُ **عمرُ** عادلاً» — لو حذفنا «الخليفةُ» وقلنا «كان عمرُ عادلاً» يبقى المعنى سليماً ١٠٠٪).

**الاختبار السريع:** جرب تحذف الكلمة الأولى، إذا بقي المعنى صحيحاً ودقيقاً فالكلمة الثانية **بدل مطابق**!`,
      sources: [{ title: "النحو العربي — التوابع (البدل والنعت)" }],
      confidence: 0.98,
      suggestedActions: [
        { label: "الإجابة أ: بدل مطابق", prompt: "الإجابة هي أ: بدل مطابق لأن عمر هو نفسه الخليفة" },
        { label: "سؤال نحوي آخر", prompt: "أعطني لغزاً إعرابياً ذكياً في النحو العربي" },
      ],
    };
  }

  // 5.3 الفرق بين التوصيل على التوالي والتوازي
  if (q.includes("توالي") && q.includes("توازي")) {
    return {
      reply: `سؤال وزاري يتكرر كل سنة! إليك الخلاصة الذكية بين التوصيل على التوالي والتوازي:

- **التوصيل على التوالي:**
  - مسار واحد فقط للتيار؛ فإذا انطفأ أو احترق مصباح واحد **تنطفئ جميع المصابيح**.
  - المقاومة المكافئة **تزداد**: \`م_ك = م١ + م٢\`.
  - شدة التيار ثابتة، وفرق الجهد يتجزأ.

- **التوصيل على التوازي (المستخدم في المنازل):**
  - عدة مسارات للتيار؛ فإذا أُطفئ جهاز لا تتأثر بقية الأجهزة.
  - المقاومة المكافئة **تقل**: \`١ ÷ م_ك = (١ ÷ م١) + (١ ÷ م٢)\`.
  - فرق الجهد ثابت (٢٢٠ فولت في البيوت)، وشدة التيار تتجزأ.

---
**سؤال للتأكد من فهمك:**
لماذا نُوصل مصابيح المنزل على التوازي وليس التوالي؟`,
      sources: [{ title: "علوم الصف التاسع — توصيل المقاومات" }],
      confidence: 0.98,
      suggestedActions: [
        { label: "حتى لا تنطفئ بقية المصابيح عند تعطل أحدها", prompt: "حتى تعمل بنفس الجهد ولا تنطفئ بقية الأجهزة إذا تعطل أحدها" },
        { label: "اختبرني في الكهرباء", prompt: "اختبرني بسؤال وزاري في العلوم للصف التاسع" },
      ],
    };
  }

  // 5.4 طرق فصل المخاليط
  if (q.includes("فصل المخاليط") || q.includes("التقطير") || q.includes("الترشيح")) {
    return {
      reply: `إليك أهم طرق فصل المخاليط والمحاليل المقررة في العلوم:

1. **الترشيح:** لفصل مادة صلبة غير ذائبة عن سائل (مثل الرمل أو الطباشير عن الماء باستخدام ورق الترشيح).
2. **التبخير:** للحصول على المادة الصلبة الذائبة فقط (مثل استخراج الملح من ماء البحر).
3. **التقطير:** لفصل سائل عن مادة ذائبة مع الاحتفاظ بالسائل نقياً (مثل الحصول على ماء مقطر نقي من ماء مالح عبر التبخير ثم التكثيف).
4. **الترويق:** ترك المخلوط المعلق ساكناً حتى تترسب دقائقه في القاع ثم سكب السائل بهدوء.

---
**سؤال للتأكد من فهمك:**
لو أردت استخراج ملح الطعام من الماء المالح فقط (دون الحاجة للماء)، أي طريقة تختار؟`,
      sources: [{ title: "علوم الصف التاسع — طرق فصل المخاليط" }],
      confidence: 0.98,
      suggestedActions: [
        { label: "التبخير", prompt: "طريقة التبخير" },
        { label: "سؤال وزاري في العلوم", prompt: "اختبرني بسؤال وزاري في العلوم للصف التاسع" },
      ],
    };
  }

  // 5.5 علاقة التكافؤ وفصول التكافؤ
  if (q.includes("علاقه التكافو") || q.includes("فصول التكافو")) {
    return {
      reply: `سؤال جوهري في رياضيات الصف التاسع!

تُسمى العلاقة \`ع\` على المجموعة \`س\` **علاقة تكافؤ** إذا حققت **٣ شروط معاً**:
1. **انعكاسية:** كل عنصر يرتبط بنفسه: \`(أ، أ) ∈ ع\` لكل \`أ ∈ س\`.
2. **تناظرية:** إذا كان \`(أ، ب) ∈ ع\` فإن \`(ب، أ) ∈ ع\`.
3. **متعدية:** إذا كان \`(أ، ب) ∈ ع\` و \`(ب، ج) ∈ ع\` فإن \`(أ، ج) ∈ ع\`.

**وفصل التكافؤ** لأي عنصر \`أ\` (يرمز له \`[أ]\`) هو مجموعة كل العناصر المرتبطة مع \`أ\` في العلاقة.

---
**سؤال للتأكد من فهمك:**
هل علاقة «يساوي (=)» على مجموعة الأعداد الصحيحة تُعد علاقة تكافؤ؟ ولماذا؟`,
      sources: [{ title: "رياضيات الصف التاسع — العلاقات وعلاقة التكافؤ" }],
      confidence: 0.98,
      suggestedActions: [
        { label: "سؤال وزاري في الرياضيات", prompt: "اختبرني بسؤال وزاري في الرياضيات" },
      ],
    };
  }

  // 5.6 المبني للمجهول (Active & Passive Voice)
  if (q.includes("passive") || q.includes("active") || q.includes("المبني للمجهول")) {
    return {
      reply: `### Active vs. Passive Voice (المبني للمعلوم والمبني للمجهول)

لتحويل جملة من **Active** إلى **Passive** في 3 خطوات سريعة:
1. ضع **المفعول به (Object)** في بداية الجملة.
2. أضف فعل \`to be\` المناسب لزمن الجملة (\`am/is/are\` للمضارع، \`was/were\` للماضي).
3. حول الفعل الرئيسي إلى **التصريف الثالث (Past Participle / V3)**.

**أمثلة سريعة:**
- *Present:* "Ali writes the lesson." → **"The lesson is written by Ali."**
- *Past:* "Yemeni builders built Shibam." → **"Shibam was built by Yemeni builders."**

---
**Check Question:**
How do you change *"Sara cleans the room"* into Passive Voice?`,
      sources: [{ title: "English Grammar — Active & Passive Voice" }],
      confidence: 0.98,
      suggestedActions: [
        { label: "The room is cleaned by Sara", prompt: "The room is cleaned by Sara" },
        { label: "English Challenge", prompt: "Give me a quick tricky English grammar question" },
      ],
    };
  }

  // 5.7 الهمزة المتوسطة
  if (q.includes("الهمزه المتوسطه") || q.includes("همزه")) {
    return {
      reply: `قاعدة **الهمزة المتوسطة** سهلة جداً بقاعدة **«سلم أقوى الحركات»**:
ترتيب القوة من الأقوى للأضعف:
1. **الكسرة** (الأقوى) → تُرسم على **نبرة (ئـ)** مثل: *بِئْر، سُئِل، مِئَة*.
2. **الضمة** → تُرسم على **واو (ؤ)** مثل: *مُؤْمِن، شُؤُون*.
3. **الفتحة** → تُرسم على **ألف (أ)** مثل: *سَأَلَ، رَأْس*.
4. **السكون** (الأضعف).

**القاعدة الذهبية:** نقارن بين حركة الهمزة وحركة الحرف الذي قبلها، ونرسمها على الحرف الذي يناسب **الحركة الأقوى**!`,
      sources: [{ title: "الإملاء العربي — قواعد الهمزة المتوسطة" }],
      confidence: 0.98,
      suggestedActions: [
        { label: "لغز في النحو العربي", prompt: "أعطني لغزاً إعرابياً ذكياً في النحو العربي" },
      ],
    };
  }

  // 5.8 قصة مؤمن آل يس
  if (q.includes("مومن ال يس") || q.includes("حبيب النجار")) {
    return {
      reply: `قصة **مؤمن آل يس (حبيب النجار)** في سورة يس (الآيات ٢٠ – ٢٧):
1. عندما كذّب أهل القرية الرسل الثلاثة وهمّوا برجمهم، جاء رجل مؤمن يسعى من أقصى المدينة ناصحاً قومه: \`«يَا قَوْمِ اتَّبِعُوا الْمُرْسَلِينَ»\`.
2. استدل بصدقهم لأنهم لا يطلبون أجراً دنيوياً، وأعلن إيمانه وتوحيده بشجاعة.
3. قتله قومه غدراً، فأكرمه الله بالجنة، وتمنى حين رأى نعيمها أن يعلم قومه بما غفر له ربه وجعله من المكرمين — مما يعكس سمو أخلاق الداعية وحبه الخير لقومه!`,
      sources: [{ title: "القرآن الكريم للصف التاسع — سورة يس" }],
      confidence: 0.98,
      suggestedActions: [
        { label: "سؤال وزاري في سورة يس", prompt: "اختبرني بسؤال وزاري في القرآن الكريم" },
      ],
    };
  }

  // =================================================================
  // 6. مادة العلوم: قانون أوم والكهرباء
  // =================================================================
  if (q.includes("قانون اوم") || (q.includes("المقاوم") && q.includes("الجهد"))) {
    return {
      reply: `### قانون أوم والمقاومة الكهربائية [العلوم - الصف التاسع]

#### ١. نص القانون:
«تتناسب شدة التيار الكهربائي (ت) المار في موصل طردياً مع فرق الجهد (جـ) بين طرفيه عند ثبوت درجة الحرارة».

#### ٢. العلاقة الرياضية ووحدات القياس:
$$\\text{المقاومة (م)} = \\frac{\\text{فرق الجهد (جـ)}}{\\text{شدة التيار (ت)}}$$

- **المقاومة (م):** تُقاس بوحدة **الأوم** ($\\Omega$).
- **فرق الجهد (جـ):** يُقاس بوحدة **الفولت** ($\\text{V}$).
- **شدة التيار (ت):** تُقاس بوحدة **الأمبير** ($\\text{A}$).

#### ٣. تطبيق خطوة بخطوة:
إذا كان لدينا جهاز مقاومته \`٤٤ أوم\`، وتيار شدته \`٥ أمبير\`:
- لحساب فرق الجهد نستخدم: \`جـ = م × ت\`
- \`جـ = ٤٤ × ٥ = ٢٢٠ فولت\`.

---
**سؤال للتأكد من فهمك:**
إذا كان فرق الجهد بين طرفي سلك \`١٢ فولت\`، والمقاومة \`٣ أوم\`، فكم تكون شدة التيار المار فيه؟ شاركني خطوتك الأولى في الحساب.`,
      sources: [{ title: "علوم الصف التاسع - الوحدة الأولى (الكهرباء)", section: "قانون أوم وتوصيل المقاومات" }],
      confidence: 0.98,
      suggestedActions: [
        { label: "التيار يساوي 4 أمبير", prompt: "شدة التيار ت = جـ ÷ م = ١٢ ÷ ٣ = ٤ أمبير" },
        { label: "احسبها معي خطوة بخطوة", prompt: "احسب معي شدة التيار خطوة بخطوة" },
        { label: "سؤال وزاري في قانون أوم", prompt: "اختبرني بسؤال وزاري في العلوم عن قانون أوم" },
      ],
    };
  }

  // =================================================================
  // 7. مادة العلوم: المحاليل وتصنيفاتها
  // =================================================================
  if (q.includes("المحلول") || q.includes("المحاليل") || q.includes("الغروي") || q.includes("المعلق")) {
    return {
      reply: `### درس المحاليل والمخاليط [العلوم - الصف التاسع]

#### أولاً: مفهوم المحلول ومكوناته:
المحلول هو **مخلوط متجانس** يتكون من مادتين أو أكثر:
1. **المذاب:** المادة ذات الكمية الأقل والتي تتفكك جزيئاتها (مثل الملح).
2. **المذيب:** المادة ذات الكمية الأكبر التي تذيب المذاب (مثل الماء، وهو المذيب العام).

#### ثانياً: المقارنة المقررة وزارياً بين أنواع المخاليط:
- **المحلول الحقيقي:** متجانس تماماً، دقائقه لا تُرى بالمجهر، لا تترسب بالركود، ولا تنفصل بالترشيح (مثل محلول السكر في الماء).
- **المخلوط المعلق:** غير متجانس، دقائقه تُرى بالعين المجردة، تترسب بالركود، وتنفصل بورق الترشيح (مثل الطباشير في الماء).
- **المخلوط الغروي:** متجانس ظاهرياً فقط، دقائقه لا تنفصل بورق الترشيح العادي ولا تترسب بالركود (مثل الحليب والدم).

---
**سؤال للتأكد من فهمك:**
إذا سكبت ماءً ورملًا في كأس وتركته لعدة دقائق، هل يعتبر هذا مخلوطاً معلقاً أم محلولاً حقيقياً؟ ولماذا؟`,
      sources: [{ title: "علوم الصف التاسع - الجزء الأول", section: "الوحدة الثانية: المحاليل وتطبيقاتها" }],
      confidence: 0.98,
      suggestedActions: [
        { label: "مخلوط معلق لأن الرمل يترسب", prompt: "هو مخلوط معلق لأن دقائق الرمل تُرى بالعين وتترسب بالركود" },
        { label: "محلول حقيقي", prompt: "هو محلول حقيقي" },
        { label: "طرق فصل المخاليط", prompt: "اشرح لي طرق فصل المخاليط والمحاليل (الترشيح والتقطير)" },
      ],
    };
  }

  // =================================================================
  // 8. مادة الرياضيات: المجموعات
  // =================================================================
  if (q.includes("مجموع") || q.includes("الصفه المميزه") || q.includes("السرد")) {
    return {
      reply: `### طرق التعبير عن المجموعة [رياضيات الصف التاسع]

في المنهج اليمني، يتم التعبير عن أي مجموعة بإحدى طريقتين:

#### ١. طريقة السرد (حصر العناصر):
- نكتب كل العناصر داخل القوسين \`{ }\` ونفصل بينها بفواصل، دون تكرار أي عنصر ودون اشتراط الترتيب.
- **مثال:** مجموعة أحرف كلمة (اليمن): \`س = {ا، ل، ي، م، ن}\`.

#### ٢. طريقة الصفة المميزة:
- نذكر الخاصية المشتركة التي تجمع عناصر المجموعة دون سردها، وتكتب رمزياً هكذا:
  \`ص = {س : س عدد فردي، ١ < س < ٩}\`
  وهي تمثل في السرد: \`{٣، ٥، ٧}\`.

---
**سؤال للتأكد من فهمك:**
إذا كانت لدينا المجموعة: \`ك = {٥، ٦، ٧، ٨}\`
كيف نعبر عنها بطريقة الصفة المميزة رمزياً؟ حاول كتابتها وسأراجعها معك بدقة.`,
      sources: [{ title: "رياضيات الصف التاسع - الوحدة الأولى (المجموعات)", section: "طرق التعبير عن المجموعة" }],
      confidence: 0.98,
      suggestedActions: [
        { label: "{س : س ∈ ط، ٤ < س < ٩}", prompt: "ك = {س : س ∈ ط، ٤ < س < ٩}" },
        { label: "ساعدني في كتابة الرمز", prompt: "ساعدني في صياغة رمز الصفة المميزة خطوة بخطوة" },
        { label: "سؤال وزاري في المجموعات", prompt: "اختبرني بسؤال وزاري في الرياضيات" },
      ],
    };
  }

  // =================================================================
  // 9. مادة اللغة العربية: البدل
  // =================================================================
  if (q.includes("البدل") || (q.includes("تابع") && q.includes("عربي"))) {
    return {
      reply: `### درس البدل وأحكامه [اللغة العربية - الصف التاسع]

#### تعريف البدل:
**البدل** هو تابع مقصود بالحكم بلا واسطة، يتبع اسماً قبله يُسمى **المُبدل منه** في علامة الإعراب (رفعاً، ونصباً، وجراً).

#### أنواع البدل المقررة وزارياً:
1. **بدل مطابق (كل من كل):**
   - يكون فيه البدل مساوياً للمبدل منه في المعنى.
   - كالعلم بعد اللقب: «ألقى **الشاعرُ** **البردونيُّ** قصيدةً». فالبردونيُّ بدل مطابق مرفوع.
2. **بدل بعض من كل (جزء من كل):**
   - يكون فيه البدل جزءاً حقيقياً وملموساً من المبدل منه، ويشترط اتصاله بضمير.
   - مثال: «قرأتُ **الكتابَ** **نصفَهُ**». فنصفَه بدل منصوب.
3. **بدل اشتمال:**
   - يكون فيه البدل مما يشتمل عليه المبدل منه معنوياً، ويشترط اتصاله بضمير.
   - مثال: «أعجبني **الطالبُ** **خُلُقُهُ**». فخلقُه بدل مرفوع.

---
**سؤال للتأكد من فهمك:**
في جملة: «أعجبتني الحديقةُ **أزهارُها**»، ما نوع البدل هنا؟ هل هو بعض من كل أم اشتمال؟ فكر في طبيعة الأزهار في الحديقة.`,
      sources: [{ title: "قواعد النحو العربي - الصف التاسع", section: "الوحدة الثالثة: التوابع (البدل)" }],
      confidence: 0.98,
      suggestedActions: [
        { label: "بدل بعض من كل", prompt: "هو بدل بعض من كل لأن الأزهار جزء مادي ملموس من الحديقة" },
        { label: "بدل اشتمال", prompt: "هو بدل اشتمال" },
        { label: "إعراب جملة كاملة", prompt: "أعرب لي جملة: انتصر القائد صلاح الدين في معركة حطين" },
      ],
    };
  }

  // =================================================================
  // 10. مادة اللغة الإنجليزية
  // =================================================================
  if (
    q.includes("present") ||
    q.includes("past") ||
    q.includes("english") ||
    q.includes("انجليز") ||
    q.includes("grammar")
  ) {
    return {
      reply: `### English Grammar: Present Simple vs. Present Continuous [Grade 9]

#### 1. Present Simple:
- **Use:** For facts, habits, and daily routines.
- **Form:** \`Subject + Verb (+ s/es for He, She, It)\`
- **Key words:** *always, usually, often, every day, sometimes.*
- **Example:** *"Yemeni students go to school every morning."*

#### 2. Present Continuous:
- **Use:** For actions happening right now at this moment.
- **Form:** \`Subject + (am / is / are) + Verb-ing\`
- **Key words:** *now, at the moment, look!, listen!*
- **Example:** *"Look! The teacher is explaining the lesson right now."*

---
**Check Question:**
Choose the correct verb: *"Listen! The birds (sing / are singing) in the garden."*
Which one is correct and why?`,
      sources: [{ title: "English Pupil's Book 9", section: "Grammar Summary & Verb Tenses" }],
      confidence: 0.98,
      suggestedActions: [
        { label: "are singing", prompt: "The correct verb is 'are singing' because of the word 'Listen!'" },
        { label: "sing", prompt: "The verb is 'sing'" },
        { label: "Passive Voice rule", prompt: "How do I change a sentence from Active to Passive voice?" },
      ],
    };
  }

  // =================================================================
  // 11. القرآن الكريم والتربية الإسلامية: سورة يس
  // =================================================================
  if (q.includes("سوره يس") || q === "يس" || q.includes("اصحاب القريه") || q.includes("تجويد")) {
    return {
      reply: `### سورة يس وأحكام التجويد المقررة [الصف التاسع]

#### ١. التعريف بالسورة ومقاصدها:
- سورة **مكية** وعدد آياتها **٨٣ آية**، وتلقب بـ **«قلب القرآن»**.
- **المقاصد الأساسية المقررة وزارياً:**
  1. إثبات صدق رسالة النبي ﷺ وصحة القرآن الكريم.
  2. قصة أصحاب القرية وموقف مؤمن آل يس (حبيب النجار) في الدعوة إلى التوحيد.
  3. الآيات الكونية الدالة على قدرة الخالق (الأرض الميتة، تعاقب الليل والنهار، حركة الشمس والقمر).
  4. أدلة البعث والنشور والرد على منكري إحياء الموتى.

#### ٢. قاعدة تجويدية مقررة (أحكام الراء):
- **تُفخّم الراء:** إذا كانت مفتوحة (رَبَّنَا)، أو مضمومة (رُسُلُنَا)، أو ساكنة بعد فتح أو ضم.
- **تُرقّق الراء:** إذا كانت مكسورة (رِجَال)، أو ساكنة بعد كسر أصلي.

---
**سؤال للتأكد من فهمك:**
في قوله تعالى: \`«وَالْقُرْآنِ الْحَكِيمِ»\`، هل الراء في كلمة (الْقُرْآنِ) مفخمة أم مرققة؟ وما السبب؟`,
      sources: [{ title: "القرآن الكريم وعلومه للصف التاسع", section: "الوحدة الأولى: سورة يس وأحكام الراء" }],
      confidence: 0.98,
      suggestedActions: [
        { label: "مفخمة لأنها ساكنة بعد ضم", prompt: "الراء مفخمة لأنها ساكنة وما قبلها مضموم" },
        { label: "مرققة", prompt: "الراء مرققة" },
        { label: "قصة مؤمن آل يس", prompt: "اشرح لي قصة مؤمن آل يس الواردة في الآيات" },
      ],
    };
  }

  // =================================================================
  // 12. الاجتماعيات: جغرافيا وتاريخ اليمن
  // =================================================================
  if (q.includes("اليمن") || q.includes("باب المندب") || q.includes("تضاريس") || q.includes("سبتمبر") || q.includes("جغرافيا")) {
    return {
      reply: `### جغرافيا وتاريخ الجمهورية اليمنية [الاجتماعيات - الصف التاسع]

#### أولاً: الأهمية الاستراتيجية للموقع:
1. تقع اليمن في جنوب غرب شبه الجزيرة العربية، وتشرف على مسطحين مائيين رئيسيين: **البحر الأحمر وبحر العرب**.
2. **مضيق باب المندب:** ممر مائي دولي استراتيجي يربط المحيط الهندي بالبحر الأحمر وقناة السويس، ويمر عبره جزء كبير من التجارة والنفط العالمي.

#### ثانياً: الأقاليم التضاريسية الخمسة:
1. **السهول الساحلية (تهامة وسواحل بحر العرب):** أراضٍ مستوية ذات مناخ حار ورطب.
2. **المرتفعات الجبلية:** السلسلة الغربية والوسطى (منها قمة جبل النبي شعيب ٣٦٦٦م، أعلى قمة في الجزيرة العربية).
3. **الهضبة الشرقية:** في حضرموت والمهرة وشبوة.
4. **الصحراء:** الربع الخالي ورملة السبعتين.
5. **الجزر اليمنية:** مثل أرخبيل سقطرى وميون وكمران.

---
**سؤال للتأكد من فهمك:**
ما هي أعلى قمة جبلية في اليمن والجزيرة العربية، وفي أي محافظة تقع؟`,
      sources: [{ title: "جغرافيا الجمهورية اليمنية للصف التاسع", section: "الوحدة الأولى: موقع اليمن وتضاريسه" }],
      confidence: 0.98,
      suggestedActions: [
        { label: "جبل النبي شعيب (صنعاء)", prompt: "أعلى قمة هي جبل النبي شعيب ٣٦٦٦م في محافظة صنعاء" },
        { label: "سؤال وزاري في الجغرافيا", prompt: "اختبرني بسؤال وزاري في الجغرافيا" },
      ],
    };
  }

  // =================================================================
  // 13. القوانين الهامة والتلخيص والمراجعة المركزة
  // =================================================================
  if (
    q.includes("لخص") ||
    q.includes("ملخص") ||
    q.includes("مراجعه") ||
    q.includes("اهم القوانين") ||
    q.includes("القوانين الذهبيه") ||
    mode === "summary"
  ) {
    return {
      reply: `### أهم القوانين والمفاتيح الوزارية الذهبية

إليك الخلاصة المركزة التي تتكرر باستمرار في الاختبارات الوزارية:

1. **الرياضيات:**
   - الصفة المميزة رمزياً: \`{س : س ∈ ... ، شرط المجال}\`.
   - علاقة التكافؤ: ٣ شروط معاً (انعكاسية، تناظرية، متعدية).
   - حل المعادلات: انقل الحدود المتشابهة بعكس الإشارة ثم اقسم على المعامل.

2. **العلوم والفيزياء:**
   - قانون أوم: \`جـ = م × ت\` (الجهد بالفولت، المقاومة بالأوم، التيار بالأمبير).
   - التوصيل على التوالي: \`م_ك = م١ + م٢\` | التوازي: \`١ ÷ م_ك = (١ ÷ م١) + (١ ÷ م٢)\`.
   - المحلول الحقيقي لا يُفصل بالترشيح، والمعلق تترسب دقائقه ويُفصل بورق الترشيح.

3. **اللغة العربية:**
   - البدل يتبع المبدل منه في الإعراب دائماً.
   - سلم أقوى الحركات في الهمزة: الكسرة ← الضمة ← الفتحة ← السكون.

---
أي قانون من هذه تحب نختبرك فيه بسؤال وزاري سريع الآن؟`,
      sources: [{ title: "ملخصات المنهج الوزاري — الجمهورية اليمنية" }],
      confidence: 0.96,
      suggestedActions: [
        { label: "تحدي في قوانين الرياضيات", prompt: "اختبرني بسؤال وزاري في الرياضيات" },
        { label: "تحدي في قوانين العلوم", prompt: "اختبرني بسؤال وزاري في العلوم للصف التاسع" },
        { label: "تحدي في النحو العربي", prompt: "أعطني لغزاً إعرابياً ذكياً في النحو العربي" },
      ],
    };
  }

  // =================================================================
  // 14. إذا كان هناك سياق مسترجع من قاعدة بيانات المناهج (مختصر وواضح وموجّه بدقة لسؤال الطالب)
  // =================================================================
  if (context.trim().length > 0) {
    const qStems = q
      .split(/\s+/)
      .filter((w) => w.length >= 3)
      .map((w) => stemArabic(w))
      .filter((w) => w.length >= 2);

    const contextLines = context
      .split(/\n+/)
      .map((l) => l.trim())
      .filter((l) => l.length > 8 && !l.startsWith("[") && !l.startsWith("مقتطف"));

    const rankedLines = contextLines
      .map((line) => {
        const nl = normalizeArabic(line);
        const score = qStems.reduce((acc, st) => acc + (nl.includes(st) ? 2 : 0), 0);
        return { line, score };
      })
      .filter((x) => x.score > 0)
      .sort((a, b) => b.score - a.score)
      .slice(0, 3)
      .map((x) => x.line);

    const bestSnippet =
      rankedLines.length > 0
        ? rankedLines.join("\n\n").slice(0, 420)
        : cleanShortLessonText(context.replace(/\[[^\]]+\]/g, "").trim(), 4, 340);

    const scopeLabel = [extra?.subjectName, extra?.gradeName].filter(Boolean).join(" — ");
    const headingLine = scopeLabel
      ? `### الإجابة المختصرة من منهج [${scopeLabel}]:`
      : `### الإجابة المختصرة من المنهج اليمني المعتمد:`;

    return {
      reply: `${headingLine}

${bestSnippet || context.slice(0, 320)}

---
هل الفكرة واضحة الآن، أم تحب نجرّب عليها سؤالاً وزارياً سريعاً؟`,
      sources,
      confidence: 0.94,
      suggestedActions: [
        { label: "اختبرني بسؤال سريع", prompt: `اختبرني بسؤال وزاري في ${extra?.subjectName || "العلوم"}` },
        { label: "بسط لي الفكرة أكثر", prompt: `لم أفهم الفكرة، بسطها لي بمثال من الواقع` },
        { label: "عندي سؤال آخر", prompt: "عندي سؤال خاص أريد أن أسألك عنه" },
      ],
    };
  }

  // =================================================================
  // 15. الرد التفاعلي الذكي والمختصر لأي رسالة عامة أخرى
  // =================================================================
  const activeScopeText = [extra?.gradeName, extra?.subjectName].filter(Boolean).join(" • ");
  return {
    reply: `وصلتني رسالتك: «**${query}**»${activeScopeText ? ` (${activeScopeText})` : ""}.

أنا معك في **«اسأل رفيق»** وجاهز للإجابة عن أي سؤال محدد في ${extra?.subjectName || "المادة المختارة"}، أو حل معادلة رياضية (مثل \`2س + 4 = 10\`)، أو طرح سؤال وزاري للتدريب. اكتب سؤالك المباشر وسأجيبك فوراً!`,
    sources: [{ title: activeScopeText ? `رفيق AI — ${activeScopeText}` : "رفيق AI — اسأل رفيق" }],
    confidence: 0.9,
    suggestedActions: [
      { label: `اختبرني في ${extra?.subjectName || "العلوم"}`, prompt: `اختبرني بسؤال وزاري في ${extra?.subjectName || "العلوم"}` },
      { label: "حل معي معادلة رياضية", prompt: "حل المعادلة 2س + 4 = 10" },
      { label: "لغز إعرابي في النحو", prompt: "أعطني لغزاً إعرابياً ذكياً في النحو العربي" },
    ],
  };
}

/**
 * توليد أزرار تفاعلية للمتابعة الذكية
 */
function generateSuggestedActions(prompt: string, reply: string): SuggestedAction[] {
  const p = normalizeArabic(prompt);
  const r = normalizeArabic(reply);

  if (r.includes("هل فهمت ام تريد اعاده الشرح") || r.includes("المرحله الاولي") || r.includes("المرحله 1")) {
    if (r.includes("المرحله الاولي") || r.includes("المرحله 1")) {
      return [
        { label: "نعم فهمت، لننتقل للمرحلة الثانية", prompt: "نعم فهمت المرحلة الأولى، لننتقل إلى المرحلة الثانية: القوانين والأمثلة" },
        { label: "أعد الشرح بمثال أبسط", prompt: "أعد شرح هذه المرحلة بمثال أبسط من الحياة اليومية" },
        { label: "لدي سؤال عن هذه المرحلة", prompt: "لدي استفسار عن المفاهيم الأساسية في هذه المرحلة" },
      ];
    }
    if (r.includes("المرحله الثانيه") || r.includes("المرحله 2")) {
      return [
        { label: "نعم فهمت، لننتقل للمرحلة الثالثة", prompt: "نعم فهمت المرحلة الثانية، لننتقل إلى المرحلة الثالثة: الأفكار المتقدمة" },
        { label: "أعد الشرح بمثال أبسط", prompt: "أعد شرح هذه المرحلة بمثال أبسط على تطبيق القانون" },
        { label: "لدي استفسار عن هذه النقطة", prompt: "لدي استفسار عن تطبيق القانون في هذه المسألة" },
      ];
    }
    if (r.includes("المرحله الثالثه") || r.includes("المرحله 3")) {
      return [
        { label: "فهمت الدرس بالكامل، خذني للتدريب", prompt: "فهمت الدرس بالكامل، خذني إلى التدريبات" },
        { label: "أعد الشرح بمثال أبسط", prompt: "أعد توضيح الفكرة المتقدمة بمثال أبسط" },
        { label: "سؤال وزاري شامل", prompt: "اختبرني بسؤال وزاري شامل على هذا الدرس" },
      ];
    }
  }

  if (p.includes("رياضي") || r.includes("رياضي") || r.includes("معادله") || r.includes("مجموعه")) {
    return [
      { label: "تحديني بسؤال رياضيات", prompt: "اختبرني بسؤال وزاري في الرياضيات" },
      { label: "حل معي معادلة", prompt: "حل المعادلة 2س + 4 = 10" },
      { label: "بسط لي الفكرة أكثر", prompt: "لم أفهم الفكرة، بسطها لي بمثال من الواقع" },
    ];
  }

  if (p.includes("علوم") || r.includes("علوم") || r.includes("قانون") || r.includes("اوم")) {
    return [
      { label: "مسألة حسابية بالأرقام", prompt: "فرق الجهد 220 فولت والتيار 4 أمبير احسب المقاومة" },
      { label: "سؤال وزاري في العلوم", prompt: "اختبرني بسؤال وزاري في العلوم للصف التاسع" },
      { label: "أهم القوانين الذهبية", prompt: "ما هي أهم القوانين التي تركز عليها الامتحانات الوزارية في العلوم والرياضيات؟" },
    ];
  }

  if (p.includes("عربي") || r.includes("بدل") || r.includes("اعراب") || r.includes("نحو")) {
    return [
      { label: "نموذج إعرابي كامل", prompt: "أعرب لي جملة: انتصر القائد صلاح الدين في معركة حطين" },
      { label: "لغز إعرابي للتحدي", prompt: "أعطني لغزاً إعرابياً ذكياً في النحو العربي" },
    ];
  }

  return [
    { label: "سؤال وزاري للتحدي", prompt: "اختبرني بسؤال وزاري في العلوم للصف التاسع" },
    { label: "بسط لي الفكرة أكثر", prompt: "لم أفهم الفكرة، بسطها لي بمثال من الواقع" },
    { label: "عندي سؤال آخر", prompt: "عندي سؤال خاص أريد أن أسألك عنه" },
  ];
}
