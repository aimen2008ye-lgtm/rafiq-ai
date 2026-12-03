import assert from "assert";

const BASE_URL = "http://localhost:3001";

async function ask(body) {
  const res = await fetch(`${BASE_URL}/api/ai/chat`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({ mode: "ask", ...body }),
  });
  assert.strictEqual(res.status, 200);
  return res.json();
}

async function testAskRafiqPersona() {
  console.log("🔍 Testing 'اسأل رفيق' Full Command Coverage & Witty Q&A Persona...\n");
  let passed = 0;
  let failed = 0;

  async function check(name, fn) {
    try {
      await fn();
      passed++;
      console.log(`  ✅ [PASS] ${name}`);
    } catch (e) {
      failed++;
      console.error(`  ❌ [FAIL] ${name}:`, e.message || e);
    }
  }

  await check("Fuzzy greeting ('هلا يا رفيق')", async () => {
    const d = await ask({ message: "هلا يا رفيق" });
    assert.ok(d.reply.includes("اسأل رفيق") && d.reply.includes("اشرح لي رفيق"));
  });

  await check("Full lesson request redirects playfully to 'اشرح لي رفيق'", async () => {
    const d = await ask({ message: "اشرح لي الدرس كامل" });
    assert.ok(d.reply.includes("اشرح لي رفيق"));
  });

  await check("Empathy when student is stressed/tired", async () => {
    const d = await ask({ message: "تعبان ومليت من المذاكرة وخايف من الامتحان" });
    assert.ok(d.reply.includes("أفهمك") || d.reply.includes("حاسس فيك"));
  });

  await check("Study humor / joke command", async () => {
    const d = await ask({ message: "احكِ لي نكتة دراسية" });
    assert.ok(d.reply.includes("قانون أوم"));
  });

  await check("Thanks / praise response", async () => {
    const d = await ask({ message: "شكراً لك أنت رهيب" });
    assert.ok(d.reply.includes("العفو"));
  });

  await check("Linear equation solver ('حل المعادلة 2س + 4 = 10')", async () => {
    const d = await ask({ message: "حل المعادلة 2س + 4 = 10" });
    assert.ok(d.reply.includes("٣") || d.reply.includes("3"), `Expected 3 in: ${d.reply}`);
  });

  await check("Arithmetic solver ('احسب 15 × 4')", async () => {
    const d = await ask({ message: "احسب 15 × 4" });
    assert.ok(d.reply.includes("٦٠") || d.reply.includes("60"), `Expected 60 in: ${d.reply}`);
  });

  await check("Dynamic Ohm's law numeric solver ('فرق الجهد 220 فولت والتيار 4 أمبير احسب المقاومة')", async () => {
    const d = await ask({ message: "فرق الجهد 220 فولت والتيار 4 أمبير احسب المقاومة" });
    assert.ok(d.reply.includes("٥٥") || d.reply.includes("55"), `Expected 55 in: ${d.reply}`);
  });

  await check("Arabic grammar puzzle button ('أعطني لغزاً إعرابياً ذكياً في النحو العربي')", async () => {
    const d = await ask({ message: "أعطني لغزاً إعرابياً ذكياً في النحو العربي" });
    assert.ok(d.reply.includes("نص السؤال") && d.reply.includes("عمر"));
  });

  await check("English challenge button ('Give me a tricky quiz question in English grammar')", async () => {
    const d = await ask({ message: "Give me a tricky quiz question in English grammar" });
    assert.ok(d.reply.includes("English Grammar Challenge") && d.reply.includes("نص السؤال"));
  });

  await check("Ohm's law challenge button ('أعطني مسألة ذكية وتحدي في قانون أوم والمقاومة لنحلها سوا')", async () => {
    const d = await ask({ message: "أعطني مسألة ذكية وتحدي في قانون أوم والمقاومة لنحلها سوا" });
    assert.ok(d.reply.includes("قانون أوم") && d.reply.includes("نص السؤال"));
  });

  await check("Grade 12 Physics DB quiz ('اختبرني بسؤال وزاري في الفيزياء للصف الثالث الثانوي')", async () => {
    const d = await ask({ message: "اختبرني بسؤال وزاري في الفيزياء للصف الثالث الثانوي" });
    assert.ok(d.reply.includes("نص السؤال") && d.reply.includes("الفيزياء"));
  });

  await check("Context-aware hint ('أعطني تلميحاً إضافياً للمساعدة')", async () => {
    const d = await ask({
      message: "أعطني تلميحاً إضافياً للمساعدة",
      conversationHistory: [{ role: "assistant", content: "سؤال وزاري في المجموعات والصفة المميزة" }],
    });
    assert.ok(d.reply.includes("تلميح") && d.reply.includes("٩"));
  });

  await check("Parsing command ('أعرب لي جملة: انتصر القائد صلاح الدين في معركة حطين')", async () => {
    const d = await ask({ message: "أعرب لي جملة: انتصر القائد صلاح الدين في معركة حطين" });
    assert.ok(d.reply.includes("بدل مطابق") && d.reply.includes("فاعل"));
  });

  await check("Golden formulas button ('ما هي أهم القوانين التي تركز عليها الامتحانات الوزارية في العلوم والرياضيات؟')", async () => {
    const d = await ask({ message: "ما هي أهم القوانين التي تركز عليها الامتحانات الوزارية في العلوم والرياضيات؟" });
    assert.ok(d.reply.includes("قانون أوم") && d.reply.includes("التكافؤ"));
  });

  await check("Image upload guidance in local mode", async () => {
    const d = await ask({
      message: "حل هذه الصورة",
      imageBase64: "iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNk+M9QDwADhgGAWjR9awAAAABJRU5ErkJggg==",
      imageMimeType: "image/png",
    });
    assert.ok(d.reply.includes("صورتك") && d.reply.includes("Gemini"));
  });

  await check("Natural reaction 'صدق' does NOT match random Islamic lesson", async () => {
    const d = await ask({ message: "صدق" });
    assert.ok(d.reply.includes("إي والله صدق") && !d.reply.includes("الإيمان قول وعمل"));
  });

  await check("Natural reply 'لا' responds conversationally (not generic fallback)", async () => {
    const d = await ask({ message: "لا" });
    assert.ok(d.reply.includes("ولا يهمك") && !d.reply.includes("سؤالك لافت"));
  });

  await check("Natural phrase 'افهمني اول' gets attentive response (not Surah Al-Rad)", async () => {
    const d = await ask({ message: "افهمني اول" });
    assert.ok(d.reply.includes("حقك عليّ") && !d.reply.includes("الرعد"));
  });

  await check("Natural phrase 'لدي مسالة رياضيات' invites typing the problem", async () => {
    const d = await ask({ message: "لدي مسالة رياضيات" });
    assert.ok(d.reply.includes("هات المسألة") && !d.reply.includes("معرفة الله"));
  });

  await check("Natural phrase 'وين السؤال' immediately gives a real question", async () => {
    const d = await ask({ message: "وين السؤال" });
    assert.ok(d.reply.includes("نص السؤال"));
  });

  await check("Explain Rafiq real DB lesson starts Stage 1 on 'ابدأ بالشرح' & re-explains on 'أعد شرح هذه المرحلة بمثال أبسط'", async () => {
    const d1 = await ask({ mode: "explain", lessonId: 647, message: "ابدأ بالشرح" });
    assert.ok(d1.reply.includes("المرحلة الأولى") && d1.reply.includes("هل فهمت أم تريد إعادة الشرح؟"));

    const dRe = await ask({
      mode: "explain",
      lessonId: 647,
      message: "أعد شرح هذه المرحلة بمثال أبسط",
      conversationHistory: [{ role: "assistant", content: d1.reply }],
    });
    assert.ok(dRe.reply.includes("نعيد شرح") && dRe.reply.includes("هل فهمت أم تريد إعادة الشرح؟"));

    const d2 = await ask({
      mode: "explain",
      lessonId: 647,
      message: "نعم فهمت المرحلة الأولى، لننتقل إلى المرحلة الثانية",
      conversationHistory: [{ role: "assistant", content: d1.reply }],
    });
    assert.ok(d2.reply.includes("المرحلة الثانية") && d2.reply.includes("مثال"));

    const dConfusedQ = await ask({
      mode: "explain",
      lessonId: 647,
      message: "مافهمت السؤال",
      conversationHistory: [{ role: "assistant", content: d2.reply }],
    });
    assert.ok(!dConfusedQ.reply.includes("المرحلة الثالثة"), "Must NOT jump to Stage 3 on 'مافهمت السؤال'");
    assert.ok(dConfusedQ.reply.includes("أوضّح لك السؤال") || dConfusedQ.reply.includes("نعيد شرح"));

    const d3 = await ask({
      mode: "explain",
      lessonId: 647,
      message: "نعم فهمت المرحلة الثانية، لننتقل إلى المرحلة الثالثة",
      conversationHistory: [{ role: "assistant", content: d2.reply }],
    });
    assert.ok(d3.reply.includes("المرحلة الثالثة") && !d3.reply.includes("undefined"), "Stage 3 choices must never be undefined");

    // Test Stage 3 grading by letter & text (never jumping back to Stage 1!)
    const d3ReplyA = await ask({
      mode: "explain",
      lessonId: 647,
      message: "أ",
      conversationHistory: [{ role: "assistant", content: d3.reply }],
    });
    assert.ok(!d3ReplyA.reply.includes("المرحلة الأولى"), "Answering Stage 3 must NEVER restart Stage 1");
    assert.ok(d3ReplyA.reply.includes("إجابة صحيحة") || d3ReplyA.reply.includes("محاولة طيبة"), `Expected grading response, got: ${d3ReplyA.reply}`);

    // Test Stage 3 grading by clicking a choice button text
    const firstChoicePrompt = d3.suggestedActions?.[0]?.prompt || "ب";
    const d3ReplyChoice = await ask({
      mode: "explain",
      lessonId: 647,
      message: firstChoicePrompt,
      conversationHistory: [{ role: "assistant", content: d3.reply }],
    });
    assert.ok(!d3ReplyChoice.reply.includes("المرحلة الأولى"), "Clicking Stage 3 choice must NEVER restart Stage 1");
    assert.ok(d3ReplyChoice.reply.includes("إجابة صحيحة") || d3ReplyChoice.reply.includes("محاولة طيبة"));

    // Test Explain commands ('لا', 'أعطني مثالاً إضافياً', 'لخص لي الدرس')
    const dNo = await ask({
      mode: "explain",
      lessonId: 647,
      message: "لا",
      conversationHistory: [{ role: "assistant", content: d1.reply }],
    });
    assert.ok(dNo.reply.includes("لن ننتقل") && !dNo.reply.includes("المرحلة الثانية"));

    const dSum = await ask({
      mode: "explain",
      lessonId: 647,
      message: "لخص لي الدرس",
      conversationHistory: [{ role: "assistant", content: d2.reply }],
    });
    assert.ok(dSum.reply.includes("خلاصة"));
  });

  await check("Casual Gulf/Yemeni word 'انزين' gets crisp natural reply", async () => {
    const d = await ask({ message: "انزين" });
    assert.ok(d.reply.includes("تمام") && d.reply.length < 250);
  });

  await check("Explain Rafiq targeted confusion ('ما فهمت ...' / 'يعني إيش ...') explains that exact point", async () => {
    const d1 = await ask({ mode: "explain", lessonId: 647, message: "ابدأ بالشرح" });
    const dTarget = await ask({
      mode: "explain",
      lessonId: 647,
      message: "ما فهمت مستوى أرجاند",
      conversationHistory: [{ role: "assistant", content: d1.reply }],
    });
    assert.ok(
      dTarget.reply.includes("حدّدت النقطة") && (dTarget.reply.includes("أرجاند") || dTarget.reply.includes("العدد المركب")),
      `Expected targeted point explanation, got: ${dTarget.reply}`
    );
    assert.ok(!dTarget.reply.includes("المرحلة الثانية"), "Must stay on current stage while clarifying a point");
  });

  await check("Ask Rafiq Grade 12 + Physics scoped Q&A retrieves Grade 12 Physics curriculum", async () => {
    const d = await ask({
      message: "ما هي كمية التحرك الخطي؟",
      gradeId: 12,
      gradeName: "الصف الثالث الثانوي",
      subjectCode: "physics",
      subjectName: "الفيزياء",
    });
    assert.ok(d.reply.includes("الفيزياء") || d.reply.includes("التحرك") || d.reply.includes("كمية"), `Unexpected reply: ${d.reply}`);
  });

  await check("Ask Rafiq Grade 12 + Biology generic 'اختبرني' uses selected Grade & Subject", async () => {
    const d = await ask({
      message: "اختبرني",
      gradeId: 12,
      gradeName: "الصف الثالث الثانوي",
      subjectCode: "biology",
      subjectName: "الأحياء",
    });
    assert.ok(d.reply.includes("نص السؤال") && d.reply.includes("الأحياء"), `Expected Grade 12 Biology DB quiz, got: ${d.reply}`);
  });

  await check("Ask Rafiq Grade 9 + History generic 'اختبرني' uses selected Grade & Subject", async () => {
    const d = await ask({
      message: "اختبرني",
      gradeId: 9,
      gradeName: "الصف التاسع الأساسي",
      subjectCode: "history",
      subjectName: "التاريخ",
    });
    assert.ok(d.reply.includes("نص السؤال") && d.reply.includes("التاريخ"), `Expected Grade 9 History DB quiz, got: ${d.reply}`);
  });

  await check("Ask Rafiq algebraic expression simplifier ('سؤالي هو س+3س' => 4س)", async () => {
    const d = await ask({ message: "سؤالي هو س+3س" });
    assert.ok(d.reply.includes("٤س") || d.reply.includes("4س"), `Expected 4س, got: ${d.reply}`);
  });

  await check("Ask Rafiq capability question ('هل تحل الفيزياء') does NOT match Hajj lesson", async () => {
    const d = await ask({ message: "هل تحل الفيزياء" });
    assert.ok(d.reply.includes("أكيد") && !d.reply.includes("الحج"), `Unexpected reply: ${d.reply}`);
  });

  await check("Explain Rafiq real student flow on Lesson 500: 'لا ليست واضحه' stays on Stage 2, 'سقطلرى' fuzzy-matches, 'هل اجابتي صح' NEVER restarts Stage 1", async () => {
    const history = [];
    const s1 = await ask({ mode: "explain", lessonId: 500, message: "ابدأ بالشرح", conversationHistory: history });
    assert.ok(s1.reply.includes("المرحلة الأولى"));
    history.push({ role: "user", content: "ابدأ بالشرح" }, { role: "assistant", content: s1.reply });

    const s2 = await ask({ mode: "explain", lessonId: 500, message: "نعم", conversationHistory: history });
    assert.ok(s2.reply.includes("المرحلة الثانية"));
    history.push({ role: "user", content: "نعم" }, { role: "assistant", content: s2.reply });

    // Student says 'لا ليست واضحه' — MUST NOT jump to Stage 3!
    const sNotClear = await ask({ mode: "explain", lessonId: 500, message: "لا ليست واضحه", conversationHistory: history });
    assert.ok(!sNotClear.reply.includes("المرحلة الثالثة"), `Must NOT jump to Stage 3 on 'لا ليست واضحه', got: ${sNotClear.reply}`);
    assert.ok(sNotClear.reply.includes("المرحلة الثانية") || sNotClear.reply.includes("نعيد شرح"));
    history.push({ role: "user", content: "لا ليست واضحه" }, { role: "assistant", content: sNotClear.reply });

    const s3 = await ask({ mode: "explain", lessonId: 500, message: "نعم", conversationHistory: history });
    assert.ok(s3.reply.includes("المرحلة الثالثة"));
    history.push({ role: "user", content: "نعم" }, { role: "assistant", content: s3.reply });

    // Student types 'سقطلرى' (1-letter typo for سقطرى) — fuzzy matches choice 'سقطرى' and grades it accurately!
    const sAns = await ask({ mode: "explain", lessonId: 500, message: "سقطلرى", conversationHistory: history });
    assert.ok(!sAns.reply.includes("المرحلة الأولى"), "Must never restart Stage 1");
    assert.ok(sAns.reply.includes("سقطرى") && (sAns.reply.includes("صحيحة") || sAns.reply.includes("محاولة طيبة")), `Expected fuzzy grading for سقطرى, got: ${sAns.reply}`);
    history.push({ role: "user", content: "سقطلرى" }, { role: "assistant", content: sAns.reply });

    // Student asks 'هل اجابتي صح' — MUST evaluate previous answer & NEVER restart Stage 1!
    const sCheck = await ask({ mode: "explain", lessonId: 500, message: "هل اجابتي صح", conversationHistory: history });
    assert.ok(!sCheck.reply.includes("المرحلة الأولى"), `Must NEVER restart Stage 1 on 'هل اجابتي صح', got: ${sCheck.reply}`);
    assert.ok(sCheck.reply.includes("سقطرى") || sCheck.reply.includes("صحيحة") || sCheck.reply.includes("تعديل"), `Expected direct verdict, got: ${sCheck.reply}`);
  });

  console.log(`\n======================================================`);
  console.log(`ASK RAFIQ FULL COMMANDS RESULTS: ${passed} passed, ${failed} failed.`);
  console.log(`======================================================\n`);
  if (failed > 0) process.exit(1);
}

testAskRafiqPersona();
