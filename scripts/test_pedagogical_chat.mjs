import assert from "assert";

const BASE_URL = "http://localhost:3001";

async function testPedagogy() {
  console.log("🔍 Testing Rafiq Pedagogical & Interactive Upgrade...\n");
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

  // Test 1: Check Question after Explanation (Ohm's Law)
  try {
    const res = await fetch(`${BASE_URL}/api/ai/chat`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ message: "اشرح لي قانون أوم والمقاومة الكهربائية في العلوم" }),
    });
    assert.strictEqual(res.status, 200);
    const data = await res.json();
    assert.ok(data.reply.includes("سؤال للتأكد من فهمك") || data.reply.includes("تأكد من فهمك"), "Must include formative check question");
    assert.ok(!data.reply.includes("🌟") && !data.reply.includes("🚀") && !data.reply.includes("🎉"), "Must not contain excessive decorative emojis");
    pass("Explanation includes a check question and has minimal emojis");
  } catch (e) {
    fail("Check question after explanation", e);
  }

  // Test 2: Handling "لم أفهم" with simplified analogy
  try {
    const res = await fetch(`${BASE_URL}/api/ai/chat`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({
        message: "لم أفهم قانون أوم، الشرح صعب",
        conversationHistory: [
          { role: "assistant", content: "قانون أوم يربط بين المقاومة وفرق الجهد وشدة التيار" }
        ],
      }),
    });
    assert.strictEqual(res.status, 200);
    const data = await res.json();
    assert.ok(data.reply.includes("أنبوب ماء") || data.reply.includes("مضخة") || data.reply.includes("واقع الحياة"), "Must use simple real-world analogy");
    pass("'لم أفهم' triggers simplified real-world analogy");
  } catch (e) {
    fail("Handling 'لم أفهم'", e);
  }

  // Test 3: Evaluating Correct Answer with encouragement
  try {
    const res = await fetch(`${BASE_URL}/api/ai/chat`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({
        message: "الخيار ب هو ١١٠ أوم لأن ٢٢٠ قسمة ٢ يساوي ١١٠",
        conversationHistory: [
          { role: "assistant", content: "سؤال وزاري في قانون أوم: فرق الجهد ٢٢٠ فولت والتيار ٢ أمبير فما المقاومة؟" }
        ],
      }),
    });
    assert.strictEqual(res.status, 200);
    const data = await res.json();
    assert.ok(data.reply.includes("أحسنت") || data.reply.includes("صحيحة"), "Must praise and validate correct answer");
    pass("Correct answer receives positive encouragement and explanation");
  } catch (e) {
    fail("Correct answer evaluation", e);
  }

  // Test 4: Gentle correction for wrong answer
  try {
    const res = await fetch(`${BASE_URL}/api/ai/chat`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({
        message: "الخيار أ ٤٤٠ أوم",
        conversationHistory: [
          { role: "assistant", content: "سؤال وزاري في قانون أوم: فرق الجهد ٢٢٠ فولت والتيار ٢ أمبير فما المقاومة؟" }
        ],
      }),
    });
    assert.strictEqual(res.status, 200);
    const data = await res.json();
    assert.ok(data.reply.includes("موضع الخطأ") || data.reply.includes("ليست دقيقة") || data.reply.includes("محاولة"), "Must gently point out the error");
    pass("Wrong answer receives gentle redirection and points out error location");
  } catch (e) {
    fail("Wrong answer redirection", e);
  }

  // Test 5: Quiz presents exactly ONE question at a time
  try {
    const res = await fetch(`${BASE_URL}/api/ai/chat`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ message: "اختبرني بسؤال وزاري في الرياضيات" }),
    });
    assert.strictEqual(res.status, 200);
    const data = await res.json();
    const countQuestions = (data.reply.match(/نص السؤال/g) || []).length;
    assert.strictEqual(countQuestions, 1, "Must present exactly ONE question at a time");
    pass("Quiz presents exactly one question at a time");
  } catch (e) {
    fail("Single-question quiz", e);
  }

  // Test 6: Suggested actions are clean and without emojis
  try {
    const res = await fetch(`${BASE_URL}/api/ai/chat`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ message: "اشرح لي درس البدل وأنواعه" }),
    });
    assert.strictEqual(res.status, 200);
    const data = await res.json();
    assert.ok(Array.isArray(data.suggestedActions) && data.suggestedActions.length > 0);
    for (const action of data.suggestedActions) {
      assert.ok(!action.label.includes("💡") && !action.label.includes("⚡") && !action.label.includes("✨"), `Action label should not contain emojis: ${action.label}`);
    }
    pass("Suggested actions are academically relevant and emoji-free");
  } catch (e) {
    fail("Emoji-free suggested actions", e);
  }

  console.log(`\n======================================================`);
  console.log(`PEDAGOGICAL SUITE RESULTS: ${passed} passed, ${failed} failed.`);
  console.log(`======================================================\n`);

  if (failed > 0) process.exit(1);
}

testPedagogy();
