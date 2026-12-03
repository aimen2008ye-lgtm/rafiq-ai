// scripts/test_ai_features.mjs
// Verification of Ask Rafiq (AI Tutor & Photo Solver) Features

const BASE_URL = 'http://localhost:3001';

async function testAIFeatures() {
  console.log('🧪 Testing Ask Rafiq AI Features & Endpoints...\n');
  let passed = 0;
  let failed = 0;

  function assert(condition, name, details = '') {
    if (condition) {
      console.log(`  ✅ [PASS] ${name} ${details}`);
      passed++;
    } else {
      console.error(`  ❌ [FAIL] ${name} ${details}`);
      failed++;
    }
  }

  // 1. Check /ask route serving
  try {
    const pageRes = await fetch(`${BASE_URL}/ask`);
    assert(pageRes.status === 200, 'GET /ask returns 200 OK');
  } catch (err) {
    assert(false, 'GET /ask route', String(err));
  }

  // 2. Check /api/ai/config
  try {
    const configRes = await fetch(`${BASE_URL}/api/ai/config`);
    const configData = await configRes.json();
    assert(configRes.status === 200, 'GET /api/ai/config returns 200');
    assert(configData.model === 'gemini-1.5-flash', 'Model is gemini-1.5-flash', JSON.stringify(configData));
    assert(typeof configData.hasApiKey === 'boolean', 'hasApiKey is a boolean');
  } catch (err) {
    assert(false, 'GET /api/ai/config', String(err));
  }

  // 3. Test Text Chat Query with curriculum grounding
  try {
    const chatRes = await fetch(`${BASE_URL}/api/ai/chat`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({
        message: 'اشرح لي طريقة كتابة المجموعة بالصفة المميزة مع مثال خطوة بخطوة',
        mode: 'ask',
      }),
    });
    const chatData = await chatRes.json();
    assert(chatRes.status === 200, 'POST /api/ai/chat returns 200 OK');
    assert(Boolean(chatData.reply && chatData.reply.length > 50), 'Returns comprehensive step-by-step reply', `(${chatData.reply?.slice(0, 80)}...)`);
    assert(Array.isArray(chatData.sources) && chatData.sources.length > 0, 'Includes grounded Yemeni textbook sources', JSON.stringify(chatData.sources));
  } catch (err) {
    assert(false, 'POST /api/ai/chat text query', String(err));
  }

  // 4. Test Image/Photo Solver Payload
  try {
    // 1x1 transparent PNG base64 for testing image payload handling
    const dummyImageBase64 = 'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNk+M9QDwADhgGAWjR9awAAAABJRU5ErkJggg==';
    const photoRes = await fetch(`${BASE_URL}/api/ai/chat`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({
        message: 'حل المسألة في الصورة',
        imageBase64: dummyImageBase64,
        imageMimeType: 'image/png',
        mode: 'ask',
      }),
    });
    const photoData = await photoRes.json();
    assert(photoRes.status === 200, 'POST /api/ai/chat with imageBase64 returns 200 OK');
    assert(Boolean(photoData.reply), 'Photo solver responds with pedagogical guidance');
  } catch (err) {
    assert(false, 'POST /api/ai/chat with imageBase64', String(err));
  }

  // 5. Test Key Validation (invalid key test)
  try {
    const invalidKeyRes = await fetch(`${BASE_URL}/api/ai/config`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({
        apiKey: 'AIzaFakeInvalidKey1234567890',
      }),
    });
    assert(invalidKeyRes.status === 400, 'POST /api/ai/config rejects fake key with HTTP 400');
  } catch (err) {
    assert(false, 'POST /api/ai/config fake key rejection', String(err));
  }

  // 6. Test Key Reset
  try {
    const resetRes = await fetch(`${BASE_URL}/api/ai/config`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({
        apiKey: '',
      }),
    });
    const resetData = await resetRes.json();
    assert(resetRes.status === 200 && resetData.hasApiKey === false, 'POST /api/ai/config resets key cleanly');
  } catch (err) {
    assert(false, 'POST /api/ai/config reset', String(err));
  }

  // 7. Test Interactive Commands & Suggested Actions
  try {
    // Greeting
    const greetRes = await fetch(`${BASE_URL}/api/ai/chat`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ message: 'مرحبا' }),
    });
    const greetData = await greetRes.json();
    assert(greetRes.status === 200, 'POST /api/ai/chat greeting returns 200');
    assert(greetData.reply.includes('أهلاً وسهلاً') || greetData.reply.includes('وعليكم السلام'), 'Warm interactive greeting');
    assert(Array.isArray(greetData.suggestedActions) && greetData.suggestedActions.length >= 3, 'Greeting includes interactive quick action buttons');

    // Quiz Command
    const quizRes = await fetch(`${BASE_URL}/api/ai/chat`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ message: 'اختبرني في العلوم' }),
    });
    const quizData = await quizRes.json();
    assert(quizRes.status === 200, 'POST /api/ai/chat quiz command returns 200');
    assert(quizData.reply.includes('السؤال الوزاري') || quizData.reply.includes('قانون أوم'), 'Returns interactive curriculum exam question');
    assert(Array.isArray(quizData.suggestedActions) && quizData.suggestedActions.length >= 2, 'Quiz includes interactive choice buttons');

    // Science Command
    const scienceRes = await fetch(`${BASE_URL}/api/ai/chat`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ message: 'اشرح لي قانون أوم والمقاومة' }),
    });
    const scienceData = await scienceRes.json();
    assert(scienceRes.status === 200, 'POST /api/ai/chat science command returns 200');
    assert(scienceData.reply.includes('قانون أوم') && scienceData.reply.includes('فرق الجهد'), 'Science response includes Ohm law formula and explanation');

    // Grammar Command
    const grammarRes = await fetch(`${BASE_URL}/api/ai/chat`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ message: 'اشرح لي درس البدل وأنواعه' }),
    });
    const grammarData = await grammarRes.json();
    assert(grammarRes.status === 200, 'POST /api/ai/chat grammar command returns 200');
    assert(grammarData.reply.includes('البدل') && grammarData.reply.includes('مطابق'), 'Arabic response includes Badal types and syntax');

    // English Command
    const englishRes = await fetch(`${BASE_URL}/api/ai/chat`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ message: 'Explain Present Simple vs Present Continuous' }),
    });
    const englishData = await englishRes.json();
    assert(englishRes.status === 200, 'POST /api/ai/chat English command returns 200');
    assert(englishData.reply.includes('Present Simple') && englishData.reply.includes('Continuous'), 'English response provides clear grammar explanation');
  } catch (err) {
    assert(false, 'Interactive commands test', String(err));
  }

  console.log(`\n======================================================`);
  console.log(`AI SUITE RESULTS: ${passed} passed, ${failed} failed.`);
  console.log(`======================================================`);

  if (failed > 0) process.exit(1);
}

testAIFeatures();
