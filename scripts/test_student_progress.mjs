// scripts/test_student_progress.mjs
// Verification of Student Progress & Achievements feature

const BASE_URL = 'http://localhost:3001';

async function testStudentProgress() {
  console.log('🧪 Testing Student Progress & Badges Feature...\n');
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

  // 1. Verify GET /progress route serves HTML
  try {
    const res = await fetch(`${BASE_URL}/progress`);
    assert(res.status === 200, 'GET /progress returns 200 OK');
  } catch (err) {
    assert(false, 'GET /progress', String(err));
  }

  // 2. Register/Login test student to test progress API
  const testUsername = `student_${Date.now()}`;
  let token = null;

  try {
    const regRes = await fetch(`${BASE_URL}/api/auth/register`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({
        username: testUsername,
        password: 'password123',
        fullName: 'طالب يمني متفوق',
        gradeId: 9,
      }),
    });
    const regData = await regRes.json();
    token = regData.token;
    assert(regRes.status === 201 && Boolean(token), 'Register test student', `(user: ${testUsername})`);
  } catch (err) {
    assert(false, 'Register test student', String(err));
  }

  // 3. Test GET /api/student/progress with token
  if (token) {
    try {
      const progRes = await fetch(`${BASE_URL}/api/student/progress`, {
        headers: {
          Authorization: `Bearer ${token}`,
        },
      });
      const progData = await progRes.json();

      assert(progRes.status === 200, 'GET /api/student/progress returns 200');
      assert(Array.isArray(progData.badges) && progData.badges.length === 9, 'Returns 9 dynamic badges', `(Found ${progData.badges?.length})`);
      assert(Array.isArray(progData.subjectBreakdown) && progData.subjectBreakdown.length === 9, 'Returns breakdown for all 9 Grade 9 subjects', `(Found ${progData.subjectBreakdown?.length})`);
      assert(typeof progData.accuracy === 'number', 'Calculates accuracy percentage');
      assert(typeof progData.unlockedBadgesCount === 'number', 'Calculates unlocked badges count');

      // 4. Submit an exercise attempt to test badge unlocking
      const subRes = await fetch(`${BASE_URL}/api/student/practice/submit`, {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
          Authorization: `Bearer ${token}`,
        },
        body: JSON.stringify({
          exerciseId: 412,
          answer: '{٢، ٤، ٦}',
        }),
      });
      const subData = await subRes.json();
      assert(subRes.status === 200 && subData.isCorrect === true, 'Submit correct exercise answer');

      // 5. Re-check progress to verify first_step badge is unlocked
      const progRes2 = await fetch(`${BASE_URL}/api/student/progress`, {
        headers: {
          Authorization: `Bearer ${token}`,
        },
      });
      const progData2 = await progRes2.json();
      const firstStepBadge = progData2.badges?.find((b) => b.id === 'first_step');
      assert(firstStepBadge?.isUnlocked === true, 'Badge "خطوة البداية" unlocked after first correct answer');
      assert(progData2.correctExercises >= 1, 'correctExercises updated to >= 1');
      assert(progData2.recentHistory?.length >= 1, 'recentHistory records the attempt');

      // 6. Test PUT /api/student/profile
      const profileRes = await fetch(`${BASE_URL}/api/student/profile`, {
        method: 'PUT',
        headers: {
          'Content-Type': 'application/json',
          Authorization: `Bearer ${token}`,
        },
        body: JSON.stringify({
          fullName: 'طالب متفوق من صنعاء',
        }),
      });
      const profileData = await profileRes.json();
      assert(profileRes.status === 200 && profileData.user?.fullName === 'طالب متفوق من صنعاء', 'PUT /api/student/profile updates full name');
    } catch (err) {
      assert(false, 'Test progress API & badge unlocking', String(err));
    }
  }

  console.log(`\n======================================================`);
  console.log(`PROGRESS SUITE RESULTS: ${passed} passed, ${failed} failed.`);
  console.log(`======================================================`);

  if (failed > 0) process.exit(1);
}

testStudentProgress();
