// scripts/test_practice_feature.mjs
// Verification of Practice Feature & Endpoints for Rafiq AI

const BASE_URL = 'http://localhost:3001';

async function testPractice() {
  console.log('🧪 Testing Practice Page & Unit Exercises Feature...\n');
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

  // 1. Test unit-exercises across diverse Grade 9 subjects
  const sampleUnits = [
    { id: 165, name: 'رياضيات - الوحدة 1', minCount: 5 },
    { id: 166, name: 'رياضيات - الوحدة 2', minCount: 5 },
    { id: 172, name: 'علوم - الوحدة 1', minCount: 3 },
    { id: 179, name: 'لغة عربية - الوحدة 1', minCount: 3 },
    { id: 183, name: 'لغة إنجليزية - الوحدة 1', minCount: 4 },
  ];

  let testExerciseId = null;
  let sampleChoices = null;

  for (const u of sampleUnits) {
    try {
      const res = await fetch(`${BASE_URL}/api/lessons/unit-exercises?unitId=${u.id}`);
      const data = await res.json();
      assert(res.status === 200, `GET /api/lessons/unit-exercises?unitId=${u.id} HTTP 200`, `(${u.name})`);
      assert(Array.isArray(data.exercises) && data.exercises.length >= u.minCount, `Unit exercises returned count >= ${u.minCount}`, `(Found ${data.exercises?.length} exercises)`);

      if (data.exercises && data.exercises.length > 0 && !testExerciseId) {
        testExerciseId = data.exercises[0].id;
        sampleChoices = data.exercises[0].choices;
      }
    } catch (err) {
      assert(false, `Fetch unit-exercises for unit ${u.id}`, String(err));
    }
  }

  // 2. Test Practice Submission Endpoint
  console.log('\n--- Testing Instant Grading & Feedback (/api/student/practice/submit) ---');
  if (testExerciseId) {
    try {
      // Wrong answer test
      const wrongRes = await fetch(`${BASE_URL}/api/student/practice/submit`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          exerciseId: testExerciseId,
          answer: 'إجابة خاطئة للتجربة',
        }),
      });
      const wrongData = await wrongRes.json();
      assert(wrongRes.status === 200, 'Submit wrong answer returned 200');
      assert(wrongData.isCorrect === false, 'isCorrect is false for incorrect answer');
      assert(Boolean(wrongData.correctAnswer), 'correctAnswer is provided for review');
      assert(Boolean(wrongData.explanation), 'explanation is provided from textbook');

      // Correct answer test using the revealed correctAnswer
      const correctRes = await fetch(`${BASE_URL}/api/student/practice/submit`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          exerciseId: testExerciseId,
          answer: wrongData.correctAnswer,
        }),
      });
      const correctData = await correctRes.json();
      assert(correctRes.status === 200, 'Submit correct answer returned 200');
      assert(correctData.isCorrect === true, 'isCorrect is true for matching answer');
      assert(correctData.feedback.includes('أحسنت') || correctData.feedback.includes('صحيحة'), 'Praising feedback returned');
    } catch (err) {
      assert(false, 'Submit answer endpoint test', String(err));
    }
  }

  // 3. Test Static practice route
  console.log('\n--- Testing Frontend Practice Page HTML Serving ---');
  try {
    const pageRes = await fetch(`${BASE_URL}/practice`);
    assert(pageRes.status === 200, 'GET /practice returns 200 OK');
  } catch (err) {
    assert(false, 'GET /practice', String(err));
  }

  console.log(`\n======================================================`);
  console.log(`RESULTS: ${passed} passed, ${failed} failed.`);
  console.log(`======================================================`);

  if (failed > 0) process.exit(1);
}

testPractice();
