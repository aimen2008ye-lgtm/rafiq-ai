// scripts/test_platform.mjs
// Comprehensive End-to-End Test Suite for Rafiq AI Platform (Math + Science)

const BASE_URL = 'http://localhost:3001';

async function runTests() {
  console.log('🚀 Starting Rafiq AI Platform Test Suite...\n');
  let passed = 0;
  let failed = 0;

  function assert(condition, testName) {
    if (condition) {
      console.log(`  ✅ [PASS] ${testName}`);
      passed++;
    } else {
      console.error(`  ❌ [FAIL] ${testName}`);
      failed++;
    }
  }

  try {
    // Test 1: Frontend Root Page
    console.log('--- 1. Frontend & Static Assets ---');
    const homeRes = await fetch(`${BASE_URL}/`);
    const homeHtml = await homeRes.text();
    assert(homeRes.status === 200 && homeHtml.includes('Rafiq AI'), 'Frontend root HTML served successfully');

    // Test 2: Mathematics Curriculum (Grade 9 Math)
    console.log('\n--- 2. Mathematics Curriculum Coverage (Grade 9) ---');
    const mathUnits = [
      { id: 1, expectedLessons: 7, name: 'الوحدة 1 (المجموعات والعلاقات)' },
      { id: 2, expectedLessons: 3, name: 'الوحدة 2 (تحليل المقادير الجبرية)' },
      { id: 3, expectedLessons: 2, name: 'الوحدة 3 (المعادلات)' },
      { id: 4, expectedLessons: 1, name: 'الوحدة 4 (حساب المثلثات)' },
      { id: 8, expectedLessons: 2, name: 'الوحدة 5 (الهندسة - الدائرة)' },
      { id: 9, expectedLessons: 2, name: 'الوحدة 6 (الهندسة الإحداثية)' },
      { id: 10, expectedLessons: 1, name: 'الوحدة 7 (الإحصاء)' },
    ];

    let totalMathLessons = 0;
    for (const u of mathUnits) {
      const res = await fetch(`${BASE_URL}/api/lessons?unitId=${u.id}`);
      const data = await res.json();
      const count = data.lessons ? data.lessons.length : 0;
      totalMathLessons += count;
      assert(count === u.expectedLessons, `${u.name}: ${count}/${u.expectedLessons} lessons`);
    }
    assert(totalMathLessons === 18, `All 18 Grade 9 Math lessons verified in DB`);

    // Test 3: Science Curriculum Coverage (Grade 9 Science Books 1 & 2)
    console.log('\n--- 3. Science Curriculum Coverage (Grade 9 Science) ---');
    const scienceUnits = [
      { id: 20, expectedLessons: 2, name: 'الوحدة 1 (المحاليل وطرق تحضيرها)' },
      { id: 21, expectedLessons: 2, name: 'الوحدة 2 (الحموض والقواعد)' },
      { id: 22, expectedLessons: 3, name: 'الوحدة 3 (دور التفاعلات الكيميائية)' },
      { id: 23, expectedLessons: 2, name: 'الوحدة 4 (الإنسان والفضاء الكوني)' },
      { id: 24, expectedLessons: 4, name: 'الوحدة 5 (المغناطيسية والحث الكهرومغناطيسي)' },
      { id: 25, expectedLessons: 4, name: 'الوحدة 6 (الإخراج في الكائنات الحية)' },
      { id: 26, expectedLessons: 2, name: 'الوحدة 7 (التكاثر في الكائنات الحية)' },
      { id: 27, expectedLessons: 3, name: 'الوحدة 8 (أمراض الجهازين البولي والتناسلي)' },
      { id: 28, expectedLessons: 6, name: 'الوحدة 9 (تفاعلات العناصر والمركبات)' },
      { id: 29, expectedLessons: 3, name: 'الوحدة 10 (الهالوجينات)' },
      { id: 30, expectedLessons: 7, name: 'الوحدة 11 (خواص الأجسام)' },
      { id: 31, expectedLessons: 3, name: 'الوحدة 12 (الضغط في المواد الصلبة والموائع)' },
      { id: 32, expectedLessons: 3, name: 'الوحدة 13 (الطاقة الشمسية واستغلالها)' },
      { id: 33, expectedLessons: 2, name: 'الوحدة 14 (استثمار موارد البيئة الحية)' },
      { id: 34, expectedLessons: 3, name: 'الوحدة 15 (رعاية الأمومة والطفولة)' },
      { id: 35, expectedLessons: 4, name: 'الوحدة 16 (الوراثة في الكائنات الحية)' },
    ];

    let totalScienceLessons = 0;
    for (const u of scienceUnits) {
      const res = await fetch(`${BASE_URL}/api/lessons?unitId=${u.id}`);
      const data = await res.json();
      const count = data.lessons ? data.lessons.length : 0;
      totalScienceLessons += count;
      assert(count === u.expectedLessons, `${u.name}: ${count}/${u.expectedLessons} lessons`);
    }
    assert(totalScienceLessons === 53, `All 53 Grade 9 Science lessons verified in DB`);
    assert(totalMathLessons + totalScienceLessons === 71, `Grand Total: 71 published Grade 9 lessons verified`);

    // Test 4: Science Lesson Detail Structure
    console.log('\n--- 4. Science Lesson Content Structure ---');
    const sciLessonRes = await fetch(`${BASE_URL}/api/lessons/40`);
    const sciLessonData = await sciLessonRes.json();
    assert(sciLessonData.lesson && sciLessonData.lesson.title.includes('المحلول'), 'Science Lesson 40 metadata fetched');
    assert(sciLessonData.sections && sciLessonData.sections.length > 0, `Science Lesson 40 has ${sciLessonData.sections?.length} sections`);
    assert(sciLessonData.examples && sciLessonData.examples.length > 0, `Science Lesson 40 has ${sciLessonData.examples?.length} worked examples`);
    assert(sciLessonData.exercises && sciLessonData.exercises.length > 0, `Science Lesson 40 has ${sciLessonData.exercises?.length} interactive exercises`);

    // Test 5: Student Authentication
    console.log('\n--- 5. Authentication (Student) ---');
    const testUsername = `student_sci_${Date.now()}`;
    const regRes = await fetch(`${BASE_URL}/api/auth/register`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({
        username: testUsername,
        password: 'Password123!',
        fullName: 'طالب علوم تجريبي',
        grade: '9',
      }),
    });
    const regData = await regRes.json();
    const cookie = regRes.headers.get('set-cookie');
    assert(regRes.status === 201 && regData.user?.username === testUsername, 'Student registration successful');

    // Login check
    const loginRes = await fetch(`${BASE_URL}/api/auth/login`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({
        username: testUsername,
        password: 'Password123!',
      }),
    });
    const loginCookie = loginRes.headers.get('set-cookie');
    const authHeaders = loginCookie ? { Cookie: loginCookie.split(';')[0] } : {};
    assert(loginRes.status === 200, 'Student login successful');

    // Test 6: Science Practice Submission & Evaluation
    console.log('\n--- 6. Science Interactive Practice Submission ---');
    const practiceExerciseId = sciLessonData.exercises[0].id;
    const submitRes = await fetch(`${BASE_URL}/api/student/practice/submit`, {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        ...authHeaders,
      },
      body: JSON.stringify({
        exerciseId: practiceExerciseId,
        answer: 'أ', // Option A: المذيب (correct answer)
      }),
    });
    const submitData = await submitRes.json();
    assert(submitRes.status === 200 && submitData.isCorrect === true, `Science answer evaluated correctly: isCorrect=${submitData.isCorrect}`);
    assert(!!submitData.explanation, 'Pedagogical explanation returned to student');

    // Test 7: Student Progress Dashboard
    console.log('\n--- 7. Progress Tracking ---');
    const progressRes = await fetch(`${BASE_URL}/api/student/progress`, {
      headers: authHeaders,
    });
    const progressData = await progressRes.json();
    assert(progressRes.status === 200, 'Progress record retrieved');
    assert(progressData.totalExercisesAttempted >= 1, `Recorded exercise attempts: ${progressData.totalExercisesAttempted}`);

    // Test 8: AI Yemeni Assistant (RAG Engine with Science Topic)
    console.log('\n--- 8. AI Yemeni Assistant (RAG Engine - Science) ---');
    const aiRes = await fetch(`${BASE_URL}/api/ai/chat`, {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        ...authHeaders,
      },
      body: JSON.stringify({
        message: 'ما الفرق بين المذيب والمذاب في منهج العلوم للصف التاسع اليمني؟',
      }),
    });
    const aiData = await aiRes.json();
    assert(aiRes.status === 200 && !!aiData.reply, 'AI assistant responded to Science inquiry');
    assert(aiData.reply?.length > 20, `AI response contains detailed explanation (${aiData.reply?.length} chars)`);

    console.log(`\n========================================`);
    console.log(`Results: ${passed} Passed, ${failed} Failed`);
    console.log(`========================================\n`);

    if (failed === 0) {
      console.log('🎉 ALL SYSTEMS, MATHEMATICS AND SCIENCE CURRICULUM VERIFIED SUCCESSFULLY!');
      process.exit(0);
    } else {
      process.exit(1);
    }
  } catch (err) {
    console.error('Fatal test error:', err);
    process.exit(1);
  }
}

runTests();
