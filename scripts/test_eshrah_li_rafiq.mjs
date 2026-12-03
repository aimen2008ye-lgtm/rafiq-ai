import assert from "assert";
import fs from "fs";

const BASE_URL = "http://localhost:3001";

async function testEshrahLiRafiq() {
  console.log("🔍 Testing 'اشرح لي رفيق' Interactive Staged Lesson Feature...\n");
  let passed = 0;
  let failed = 0;

  function pass(msg) {
    passed++;
    console.log(`  ✅ [PASS] ${msg}`);
  }
  function fail(msg, err) {
    failed++;
    console.error(`  ❌ [FAIL] ${msg}:`, err);
  }

  // Test 1: Stage 1 explanation with Socratic pause "هل فهمت أم تريد إعادة الشرح؟"
  try {
    const res = await fetch(`${BASE_URL}/api/ai/chat`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({
        message: "اشرح لي رفيق: قانون أوم والمقاومة الكهربائية",
        mode: "explain",
      }),
    });
    assert.strictEqual(res.status, 200);
    const data = await res.json();
    assert.ok(data.reply.includes("المرحلة الأولى") || data.reply.includes("الأساسيات والمفاهيم"), "Must start with Stage 1 fundamentals");
    assert.ok(data.reply.includes("هل فهمت أم تريد إعادة الشرح؟"), "Must pause and ask 'هل فهمت أم تريد إعادة الشرح؟'");
    assert.ok(data.reply.includes("سؤال قصير لقياس استيعابك") || data.reply.includes("سؤال للتأكد من فهمك"), "Must include formative check question");
    assert.ok(!data.reply.includes("🌟") && !data.reply.includes("🚀"), "Minimalist emojis rule");
    pass("Stage 1 starts from fundamentals, pauses with 'هل فهمت أم تريد إعادة الشرح؟', and asks check question");
  } catch (e) {
    fail("Stage 1 explanation", e);
  }

  // Test 2: Moving to Stage 2 (Formulas & Solved Examples)
  try {
    const res = await fetch(`${BASE_URL}/api/ai/chat`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({
        message: "نعم فهمت المرحلة الأولى، لننتقل إلى المرحلة الثانية",
        mode: "explain",
        conversationHistory: [
          { role: "assistant", content: "المرحلة الأولى: المفاهيم والأساسيات الأولى لقانون أوم. هل فهمت أم تريد إعادة الشرح؟" }
        ],
      }),
    });
    assert.strictEqual(res.status, 200);
    const data = await res.json();
    assert.ok(data.reply.includes("المرحلة الثانية") || data.reply.includes("القوانين والتطبيقات"), "Must advance to Stage 2");
    assert.ok(data.reply.includes("مثال") || data.reply.includes("مسألة"), "Must include worked example");
    assert.ok(data.reply.includes("هل فهمت أم تريد إعادة الشرح؟"), "Must pause with 'هل فهمت أم تريد إعادة الشرح؟'");
    pass("Stage 2 explains laws and worked examples step-by-step and pauses for verification");
  } catch (e) {
    fail("Stage 2 explanation", e);
  }

  // Test 3: Moving to Stage 3 (Advanced Ideas & Ministerial Exam Questions)
  try {
    const res = await fetch(`${BASE_URL}/api/ai/chat`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({
        message: "نعم فهمت المرحلة الثانية، لننتقل إلى المرحلة الثالثة: الأفكار المتقدمة",
        mode: "explain",
        conversationHistory: [
          { role: "assistant", content: "المرحلة الثانية: القوانين والأمثلة المحلولة خطوة بخطوة. هل فهمت أم تريد إعادة الشرح؟" }
        ],
      }),
    });
    assert.strictEqual(res.status, 200);
    const data = await res.json();
    assert.ok(data.reply.includes("المرحلة الثالثة") || data.reply.includes("الأفكار المتقدمة"), "Must advance to Stage 3");
    assert.ok(data.reply.includes("وزار") || data.reply.includes("امتحان") || data.reply.includes("توالي"), "Must cover advanced/ministerial points");
    assert.ok(data.reply.includes("هل فهمت أم تريد إعادة الشرح؟"), "Must pause with 'هل فهمت أم تريد إعادة الشرح؟'");
    pass("Stage 3 covers advanced ministerial exam ideas and pauses for verification");
  } catch (e) {
    fail("Stage 3 explanation", e);
  }

  // Test 4: Handling 'أعد الشرح' or student confusion without advancing
  try {
    const res = await fetch(`${BASE_URL}/api/ai/chat`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({
        message: "أعد الشرح بمثال أبسط، لم أفهم هذه النقطة",
        mode: "explain",
        conversationHistory: [
          { role: "assistant", content: "المرحلة الأولى: عناصر الدائرة الكهربائية وقانون أوم. هل فهمت أم تريد إعادة الشرح؟" }
        ],
      }),
    });
    assert.strictEqual(res.status, 200);
    const data = await res.json();
    assert.ok(data.reply.includes("أنبوب") || data.reply.includes("واقع الحياة") || data.reply.includes("نبسط"), "Must provide simplified analogy");
    assert.ok(!data.reply.includes("المرحلة الثالثة"), "Must NOT skip to next stage when student didn't understand");
    pass("'أعد الشرح' re-explains with everyday analogy and halts progression until mastered");
  } catch (e) {
    fail("Re-explanation on confusion", e);
  }

  // Test 5: Verify Grade 9 Lesson (336) and Grade 12 Lesson (647) via API
  try {
    const res9 = await fetch(`${BASE_URL}/api/lessons/336?preview=1`);
    assert.strictEqual(res9.status, 200);
    const data9 = await res9.json();
    assert.ok(data9.lesson || data9.title, "Grade 9 lesson 336 must exist");

    const res12 = await fetch(`${BASE_URL}/api/lessons/647?preview=1`);
    assert.strictEqual(res12.status, 200);
    const data12 = await res12.json();
    assert.ok(data12.lesson || data12.title, "Grade 12 lesson 647 must exist");

    pass("Both Grade 9 and Grade 12 lessons load accurately from backend database");
  } catch (e) {
    fail("Grade 9 and Grade 12 lesson loading", e);
  }

  // Test 6: Verify Frontend Build includes 'اشرح لي رفيق'
  try {
    const distFiles = fs.readdirSync("artifacts/rafiq-ai/dist/public/assets");
    const jsFile = distFiles.find((f) => f.startsWith("index-") && f.endsWith(".js"));
    assert.ok(jsFile, "Compiled JS bundle exists");
    const jsContent = fs.readFileSync(`artifacts/rafiq-ai/dist/public/assets/${jsFile}`, "utf8");
    assert.ok(jsContent.includes("اشرح لي رفيق"), "Compiled bundle must contain 'اشرح لي رفيق'");
    pass("Frontend compiled bundle contains 'اشرح لي رفيق' button and components");
  } catch (e) {
    fail("Bundle verification", e);
  }

  console.log(`\n======================================================`);
  console.log(`ESHRAH LI RAFIQ SUITE RESULTS: ${passed} passed, ${failed} failed.`);
  console.log(`======================================================\n`);

  if (failed > 0) process.exit(1);
}

testEshrahLiRafiq();
