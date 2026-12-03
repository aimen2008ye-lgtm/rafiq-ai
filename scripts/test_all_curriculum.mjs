// scripts/test_all_curriculum.mjs
// Verification of all newly loaded curriculum materials across Grades 9, 10, 11 (Scientific), and 12 (Scientific)

const BASE_URL = 'http://localhost:3001';

async function runTests() {
  console.log('🚀 Starting Verification of All Uploaded Curriculum Materials...\n');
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
    // 1. Grade 9 Additional Subjects
    console.log('--- 1. Grade 9 Remaining Subjects Verification ---');
    const grade9Checks = [
      { unitId: 36, expectedMin: 2, name: 'Grade 9 Arabic Part 1 (الوحدة 1: قضايا وطنية)' },
      { unitId: 40, expectedMin: 2, name: 'Grade 9 Arabic Part 2 (الوحدة 5: أدب الطبيعة)' },
      { unitId: 43, expectedMin: 1, name: 'Grade 9 English (Unit 1: Revision & Holidays)' },
      { unitId: 47, expectedMin: 1, name: 'Grade 9 Quran (الوحدة 1: أحكام الميم الساكنة)' },
      { unitId: 49, expectedMin: 1, name: 'Grade 9 Islamic Studies (الوحدة 1: الإيمان باليوم الآخر)' },
      { unitId: 51, expectedMin: 2, name: 'Grade 9 History (الوحدة 1: الدويلات المستقلة)' },
      { unitId: 53, expectedMin: 2, name: 'Grade 9 Geography (الوحدة 1: تضاريس اليمن وسقطرى)' },
      { unitId: 54, expectedMin: 2, name: 'Grade 9 National Education (الوحدة 1: الشباب ومكافحة الفساد)' },
    ];

    for (const c of grade9Checks) {
      const res = await fetch(`${BASE_URL}/api/lessons?unitId=${c.unitId}`);
      assert(res.status === 200, `HTTP 200 for ${c.name}`);
      const data = await res.json();
      assert(data.lessons && data.lessons.length >= c.expectedMin, `${c.name}: ${data.lessons?.length} lessons found`);
    }

    // 2. Grade 10 Islamic Materials
    console.log('\n--- 2. Grade 10 Materials Verification ---');
    const grade10Checks = [
      { unitId: 55, name: 'Grade 10 Quran (سورة الكهف)' },
      { unitId: 56, name: 'Grade 10 Eiman (أقسام التوحيد)' },
      { unitId: 57, name: 'Grade 10 Hadith (إنما الأعمال بالنيات)' },
      { unitId: 58, name: 'Grade 10 Sira (أركان بناء الدولة في المدينة)' },
    ];
    for (const c of grade10Checks) {
      const res = await fetch(`${BASE_URL}/api/lessons?unitId=${c.unitId}`);
      assert(res.status === 200, `HTTP 200 for ${c.name}`);
      const data = await res.json();
      assert(data.lessons && data.lessons.length >= 1, `${c.name}: verified`);
    }

    // 3. Grade 11 Scientific Materials
    console.log('\n--- 3. Grade 11 Scientific Materials Verification ---');
    const grade11Checks = [
      { unitId: 59, name: 'Grade 11 Quran (سورة الأنعام والبرهان العقلي)' },
      { unitId: 67, name: 'Grade 11 Eiman (شعب الإيمان)' },
      { unitId: 68, name: 'Grade 11 Hadith & Fikh (البيعان بالخيار)' },
      { unitId: 69, name: 'Grade 11 Sira (صلح الحديبية)' },
      { unitId: 60, name: 'Grade 11 Nahw (المبتدأ والخبر)' },
      { unitId: 61, name: 'Grade 11 Literature & Texts (معلقة زهير بن أبي سلمى)' },
      { unitId: 62, name: 'Grade 11 English Crescent 5 (Renewable Energy & Passive)' },
    ];
    for (const c of grade11Checks) {
      const res = await fetch(`${BASE_URL}/api/lessons?unitId=${c.unitId}`);
      assert(res.status === 200, `HTTP 200 for ${c.name}`);
      const data = await res.json();
      assert(data.lessons && data.lessons.length >= 1, `${c.name}: verified`);
    }

    // 4. Grade 12 Scientific Materials
    console.log('\n--- 4. Grade 12 Scientific Materials Verification ---');
    const grade12Checks = [
      { unitId: 63, name: 'Grade 12 Quran (سورة يوسف والتمكين)' },
      { unitId: 70, name: 'Grade 12 Eiman (القضاء والقدر والأخذ بالأسباب)' },
      { unitId: 71, name: 'Grade 12 Hadith (حديث كلكم راع)' },
      { unitId: 64, name: 'Grade 12 Fikh (فقه المواريث والفرائض)' },
      { unitId: 72, name: 'Grade 12 Sira (العدالة والشورى في عهد الخلفاء الراشدين)' },
      { unitId: 65, name: 'Grade 12 Literature (أبو الأحرار محمد محمود الزبيري)' },
      { unitId: 73, name: 'Grade 12 Reading (التفكير العلمي والذكاء الاصطناعي)' },
      { unitId: 66, name: 'Grade 12 English Crescent 6 (Conditionals Type 2 & 3)' },
    ];
    for (const c of grade12Checks) {
      const res = await fetch(`${BASE_URL}/api/lessons?unitId=${c.unitId}`);
      assert(res.status === 200, `HTTP 200 for ${c.name}`);
      const data = await res.json();
      assert(data.lessons && data.lessons.length >= 1, `${c.name}: verified`);
    }

    // 5. Deep Inspection of Sample Lessons
    console.log('\n--- 5. Deep Educational Structure Verification ---');
    // Test lesson 72 (Arabic: المعرب والمبني), lesson 74 (English: Presents from London), lesson 100 (Grade 12 Fikh)
    const sampleRes = await fetch(`${BASE_URL}/api/lessons?unitId=64`);
    const sampleData = await sampleRes.json();
    const fikhLessonId = sampleData.lessons[0].id;
    const lessonDetailRes = await fetch(`${BASE_URL}/api/lessons/${fikhLessonId}`);
    const lessonDetail = await lessonDetailRes.json();
    
    assert(lessonDetail.lesson && lessonDetail.lesson.title.includes('الفرائض'), 'Lesson title verified');
    assert(lessonDetail.sections && lessonDetail.sections.length > 0, `Sections count: ${lessonDetail.sections.length}`);
    assert(lessonDetail.examples && lessonDetail.examples.length > 0, `Worked examples count: ${lessonDetail.examples.length}`);
    assert(lessonDetail.exercises && lessonDetail.exercises.length > 0, `Interactive practice exercises count: ${lessonDetail.exercises.length}`);

    console.log('\n========================================');
    console.log(`Results: ${passed} Passed, ${failed} Failed`);
    console.log('========================================');

    if (failed === 0) {
      console.log('🎉 ALL CURRICULUM MATERIALS ACROSS ALL TARGETED GRADES FULLY VERIFIED!');
    }
  } catch (err) {
    console.error('Test suite runtime error:', err);
  }
}

runTests();
