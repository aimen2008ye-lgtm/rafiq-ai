// scripts/test_all_grade12_platform.mjs
// Comprehensive Verification Suite for Grade 12 (Third Secondary) Curriculum Integration
// Covers all 14 official textbooks, PostgreSQL records, API endpoints, and platform features.

import http from 'http';
import fs from 'fs';
import path from 'path';
import { execSync } from 'child_process';

const BASE_URL = 'http://localhost:3001';
let passed = 0;
let failed = 0;

function assert(condition, message) {
  if (condition) {
    passed++;
    console.log(`  ✅ [PASS] ${message}`);
  } else {
    failed++;
    console.error(`  ❌ [FAIL] ${message}`);
  }
}

function fetchJson(url, options = {}) {
  return new Promise((resolve, reject) => {
    const parsed = new URL(url);
    const req = http.request(
      {
        hostname: parsed.hostname,
        port: parsed.port,
        path: parsed.pathname + parsed.search,
        method: options.method || 'GET',
        headers: {
          'Content-Type': 'application/json',
          ...(options.headers || {}),
        },
      },
      (res) => {
        let data = '';
        res.on('data', (chunk) => (data += chunk));
        res.on('end', () => {
          try {
            resolve({
              status: res.statusCode,
              headers: res.headers,
              body: data ? JSON.parse(data) : null,
              raw: data,
            });
          } catch (e) {
            resolve({
              status: res.statusCode,
              headers: res.headers,
              body: null,
              raw: data,
            });
          }
        });
      }
    );
    req.on('error', reject);
    if (options.body) {
      req.write(JSON.stringify(options.body));
    }
    req.end();
  });
}

async function run() {
  console.log('\n===============================================================');
  console.log('🧪 RAFIQ AI - GRADE 12 (THIRD SECONDARY) PLATFORM TEST SUITE');
  console.log('===============================================================\n');

  // --------------------------------------------------------------------------
  // Group 1: Verify All 14 Official Grade 12 Books in Project Directory
  // --------------------------------------------------------------------------
  console.log('📁 Group 1: Verifying 14 Official Grade 12 Textbook PDFs:');
  const booksDir = 'كتب_الصف_الثالث_الثانوي';
  const expectedBooks = [
    'adab_12.pdf',
    'biology_12.pdf',
    'chemistry_12.pdf',
    'fiqh_12.pdf',
    'hadith_12.pdf',
    'iman_12.pdf',
    'math_12.pdf',
    'nahw_12.pdf',
    'physics_12.pdf',
    'pupils_book_12.pdf',
    'quran_12.pdf',
    'read_12.pdf',
    'sirah_12.pdf',
    'work_book_12.pdf',
  ];

  assert(fs.existsSync(booksDir), `Directory ${booksDir} exists`);
  for (const b of expectedBooks) {
    const full = path.join(booksDir, b);
    const exists = fs.existsSync(full);
    const sz = exists ? fs.statSync(full).size : 0;
    assert(exists && sz > 1000000, `Book '${b}' exists (${(sz / 1024 / 1024).toFixed(1)} MB)`);
  }

  // --------------------------------------------------------------------------
  // Group 2: PostgreSQL Database Records Verification
  // --------------------------------------------------------------------------
  console.log('\n🗄️  Group 2: PostgreSQL Database Verification for Grade 12:');
  const psqlEnv = { ...process.env, PGPASSWORD: '123456' };
  const psqlQuery = (sql) => {
    return execSync(
      `psql -U postgres -d rafiq_ai -t -A -c "${sql.replace(/"/g, '\\"')}"`,
      { env: psqlEnv, encoding: 'utf-8' }
    ).trim();
  };

  const subjCount = Number(
    psqlQuery(
      'SELECT count(*) FROM grade_subjects gs JOIN grades g ON gs.grade_id = g.id WHERE g.sort_order = 12;'
    )
  );
  assert(subjCount >= 13, `Grade 12 subjects count in DB is ${subjCount} (expected >= 13)`);

  const partsCount = Number(
    psqlQuery(
      'SELECT count(*) FROM parts p JOIN grade_subjects gs ON p.grade_subject_id = gs.id JOIN grades g ON gs.grade_id = g.id WHERE g.sort_order = 12;'
    )
  );
  assert(partsCount >= 17, `Grade 12 parts count in DB is ${partsCount} (expected >= 17)`);

  const unitsCount = Number(
    psqlQuery(
      'SELECT count(DISTINCT u.id) FROM units u JOIN parts p ON u.part_id = p.id JOIN grade_subjects gs ON p.grade_subject_id = gs.id JOIN grades g ON gs.grade_id = g.id WHERE g.sort_order = 12;'
    )
  );
  assert(unitsCount >= 29, `Grade 12 units count in DB is ${unitsCount} (expected >= 29)`);

  const lessonsCount = Number(
    psqlQuery(
      'SELECT count(DISTINCT l.id) FROM lessons l JOIN units u ON l.unit_id = u.id JOIN parts p ON u.part_id = p.id JOIN grade_subjects gs ON p.grade_subject_id = gs.id JOIN grades g ON gs.grade_id = g.id WHERE g.sort_order = 12;'
    )
  );
  assert(lessonsCount >= 49, `Grade 12 lessons count in DB is ${lessonsCount} (expected >= 49)`);

  const exercisesCount = Number(
    psqlQuery(
      'SELECT count(DISTINCT lx.id) FROM lesson_exercises lx JOIN lessons l ON lx.lesson_id = l.id JOIN units u ON l.unit_id = u.id JOIN parts p ON u.part_id = p.id JOIN grade_subjects gs ON p.grade_subject_id = gs.id JOIN grades g ON gs.grade_id = g.id WHERE g.sort_order = 12;'
    )
  );
  assert(exercisesCount >= 49, `Grade 12 automated exercises count in DB is ${exercisesCount} (expected >= 49)`);

  const docsCount = Number(
    psqlQuery(
      'SELECT count(*) FROM curriculum_documents cd JOIN grades g ON cd.grade_id = g.id WHERE g.sort_order = 12;'
    )
  );
  assert(docsCount >= 14, `Grade 12 curriculum documents registered: ${docsCount} (expected >= 14)`);

  // --------------------------------------------------------------------------
  // Group 3: Backend API Endpoints for Grade 12 Self-Test & Practice
  // --------------------------------------------------------------------------
  console.log('\n🌐 Group 3: Backend API Endpoints (localhost:3001):');

  // Health Check
  const healthRes = await fetchJson(`${BASE_URL}/api/healthz`);
  assert(healthRes.status === 200 && healthRes.body?.status === 'ok', 'GET /api/healthz returned 200 OK');

  // Math subject exercises for Grade 12 (اختبر نفسك)
  const mathRes = await fetchJson(`${BASE_URL}/api/lessons/subject-exercises?subjectCode=mathematics&grade=12&limit=5`);
  assert(
    mathRes.status === 200 &&
    mathRes.body?.exercises?.length > 0 &&
    mathRes.body?.grade === 12,
    `GET /api/lessons/subject-exercises?subjectCode=mathematics&grade=12 returned ${mathRes.body?.exercises?.length} questions`
  );

  // Physics subject exercises for Grade 12
  const physRes = await fetchJson(`${BASE_URL}/api/lessons/subject-exercises?subjectCode=physics&grade=12&limit=5`);
  assert(
    physRes.status === 200 &&
    physRes.body?.exercises?.length > 0 &&
    physRes.body?.subject?.name === 'الفيزياء',
    `GET /api/lessons/subject-exercises?subjectCode=physics&grade=12 returned ${physRes.body?.exercises?.length} questions`
  );

  // Chemistry subject exercises for Grade 12
  const chemRes = await fetchJson(`${BASE_URL}/api/lessons/subject-exercises?subjectCode=chemistry&grade=12&limit=5`);
  assert(
    chemRes.status === 200 &&
    chemRes.body?.exercises?.length > 0 &&
    chemRes.body?.subject?.name === 'الكيمياء',
    `GET /api/lessons/subject-exercises?subjectCode=chemistry&grade=12 returned ${chemRes.body?.exercises?.length} questions`
  );

  // Biology subject exercises for Grade 12
  const bioRes = await fetchJson(`${BASE_URL}/api/lessons/subject-exercises?subjectCode=biology&grade=12&limit=5`);
  assert(
    bioRes.status === 200 &&
    bioRes.body?.exercises?.length > 0 &&
    bioRes.body?.subject?.name === 'الأحياء',
    `GET /api/lessons/subject-exercises?subjectCode=biology&grade=12 returned ${bioRes.body?.exercises?.length} questions`
  );

  // English subject exercises for Grade 12
  const engRes = await fetchJson(`${BASE_URL}/api/lessons/subject-exercises?subjectCode=english&grade=12&limit=5`);
  assert(
    engRes.status === 200 &&
    engRes.body?.exercises?.length > 0,
    `GET /api/lessons/subject-exercises?subjectCode=english&grade=12 returned ${engRes.body?.exercises?.length} questions`
  );

  // Quran subject exercises for Grade 12
  const quranRes = await fetchJson(`${BASE_URL}/api/lessons/subject-exercises?subjectCode=quran&grade=12&limit=5`);
  assert(
    quranRes.status === 200 &&
    quranRes.body?.exercises?.length > 0 &&
    quranRes.body?.subject?.name === 'القرآن الكريم وعلومه',
    `GET /api/lessons/subject-exercises?subjectCode=quran&grade=12 returned ${quranRes.body?.exercises?.length} questions`
  );

  const quranUnitsCount = Number(
    psqlQuery(
      'SELECT count(DISTINCT u.id) FROM units u JOIN parts p ON u.part_id = p.id JOIN grade_subjects gs ON p.grade_subject_id = gs.id JOIN subjects s ON gs.subject_id = s.id JOIN grades g ON gs.grade_id = g.id WHERE g.sort_order = 12 AND s.code = \'quran\';'
    )
  );
  assert(quranUnitsCount === 4, `Grade 12 Quran units in DB is ${quranUnitsCount} (expected exactly 4 units)`);

  const quranLessonsCount = Number(
    psqlQuery(
      'SELECT count(DISTINCT l.id) FROM lessons l JOIN units u ON l.unit_id = u.id JOIN parts p ON u.part_id = p.id JOIN grade_subjects gs ON p.grade_subject_id = gs.id JOIN subjects s ON gs.subject_id = s.id JOIN grades g ON gs.grade_id = g.id WHERE g.sort_order = 12 AND s.code = \'quran\';'
    )
  );
  assert(quranLessonsCount === 28, `Grade 12 Quran lessons in DB is ${quranLessonsCount} (expected exactly 28 lessons)`);

  // Eiman subject exercises for Grade 12
  const eimanRes = await fetchJson(`${BASE_URL}/api/lessons/subject-exercises?subjectCode=eiman&grade=12&limit=5`);
  assert(
    eimanRes.status === 200 &&
    eimanRes.body?.exercises?.length > 0 &&
    eimanRes.body?.subject?.name === 'الإيمان',
    `GET /api/lessons/subject-exercises?subjectCode=eiman&grade=12 returned ${eimanRes.body?.exercises?.length} questions`
  );

  const eimanUnitsCount = Number(
    psqlQuery(
      'SELECT count(DISTINCT u.id) FROM units u JOIN parts p ON u.part_id = p.id JOIN grade_subjects gs ON p.grade_subject_id = gs.id JOIN subjects s ON gs.subject_id = s.id JOIN grades g ON gs.grade_id = g.id WHERE g.sort_order = 12 AND s.code = \'eiman\';'
    )
  );
  assert(eimanUnitsCount === 2, `Grade 12 Eiman units in DB is ${eimanUnitsCount} (expected exactly 2 units)`);

  const eimanLessonsCount = Number(
    psqlQuery(
      'SELECT count(DISTINCT l.id) FROM lessons l JOIN units u ON l.unit_id = u.id JOIN parts p ON u.part_id = p.id JOIN grade_subjects gs ON p.grade_subject_id = gs.id JOIN subjects s ON gs.subject_id = s.id JOIN grades g ON gs.grade_id = g.id WHERE g.sort_order = 12 AND s.code = \'eiman\';'
    )
  );
  assert(eimanLessonsCount === 10, `Grade 12 Eiman lessons in DB is ${eimanLessonsCount} (expected exactly 10 lessons)`);

  // Fiqh subject exercises for Grade 12
  const fikhRes = await fetchJson(`${BASE_URL}/api/lessons/subject-exercises?subjectCode=fikh&grade=12&limit=5`);
  assert(
    fikhRes.status === 200 &&
    fikhRes.body?.exercises?.length > 0 &&
    fikhRes.body?.subject?.name === 'الفقه الإسلامي',
    `GET /api/lessons/subject-exercises?subjectCode=fikh&grade=12 returned ${fikhRes.body?.exercises?.length} questions`
  );

  const fikhUnitsCount = Number(
    psqlQuery(
      'SELECT count(DISTINCT u.id) FROM units u JOIN parts p ON u.part_id = p.id JOIN grade_subjects gs ON p.grade_subject_id = gs.id JOIN subjects s ON gs.subject_id = s.id JOIN grades g ON gs.grade_id = g.id WHERE g.sort_order = 12 AND s.code = \'fikh\';'
    )
  );
  assert(fikhUnitsCount === 3, `Grade 12 Fiqh units in DB is ${fikhUnitsCount} (expected exactly 3 units)`);

  const fikhLessonsCount = Number(
    psqlQuery(
      'SELECT count(DISTINCT l.id) FROM lessons l JOIN units u ON l.unit_id = u.id JOIN parts p ON u.part_id = p.id JOIN grade_subjects gs ON p.grade_subject_id = gs.id JOIN subjects s ON gs.subject_id = s.id JOIN grades g ON gs.grade_id = g.id WHERE g.sort_order = 12 AND s.code = \'fikh\';'
    )
  );
  assert(fikhLessonsCount === 13, `Grade 12 Fiqh lessons in DB is ${fikhLessonsCount} (expected exactly 13 lessons)`);

  // Hadith subject exercises for Grade 12
  const hadithRes = await fetchJson(`${BASE_URL}/api/lessons/subject-exercises?subjectCode=hadith&grade=12&limit=5`);
  assert(
    hadithRes.status === 200 &&
    hadithRes.body?.exercises?.length > 0 &&
    hadithRes.body?.subject?.name === 'الحديث الشريف',
    `GET /api/lessons/subject-exercises?subjectCode=hadith&grade=12 returned ${hadithRes.body?.exercises?.length} questions`
  );

  const hadithUnitsCount = Number(
    psqlQuery(
      'SELECT count(DISTINCT u.id) FROM units u JOIN parts p ON u.part_id = p.id JOIN grade_subjects gs ON p.grade_subject_id = gs.id JOIN subjects s ON gs.subject_id = s.id JOIN grades g ON gs.grade_id = g.id WHERE g.sort_order = 12 AND s.code = \'hadith\';'
    )
  );
  assert(hadithUnitsCount === 2, `Grade 12 Hadith units in DB is ${hadithUnitsCount} (expected exactly 2 units)`);

  const hadithLessonsCount = Number(
    psqlQuery(
      'SELECT count(DISTINCT l.id) FROM lessons l JOIN units u ON l.unit_id = u.id JOIN parts p ON u.part_id = p.id JOIN grade_subjects gs ON p.grade_subject_id = gs.id JOIN subjects s ON gs.subject_id = s.id JOIN grades g ON gs.grade_id = g.id WHERE g.sort_order = 12 AND s.code = \'hadith\';'
    )
  );
  assert(hadithLessonsCount === 10, `Grade 12 Hadith lessons in DB is ${hadithLessonsCount} (expected exactly 10 lessons)`);

  // Sirah subject exercises for Grade 12
  const siraRes = await fetchJson(`${BASE_URL}/api/lessons/subject-exercises?subjectCode=sira&grade=12&limit=5`);
  assert(
    siraRes.status === 200 &&
    siraRes.body?.exercises?.length > 0 &&
    siraRes.body?.subject?.name === 'السيرة النبوية',
    `GET /api/lessons/subject-exercises?subjectCode=sira&grade=12 returned ${siraRes.body?.exercises?.length} questions`
  );

  const siraUnitsCount = Number(
    psqlQuery(
      'SELECT count(DISTINCT u.id) FROM units u JOIN parts p ON u.part_id = p.id JOIN grade_subjects gs ON p.grade_subject_id = gs.id JOIN subjects s ON gs.subject_id = s.id JOIN grades g ON gs.grade_id = g.id WHERE g.sort_order = 12 AND s.code = \'sira\';'
    )
  );
  assert(siraUnitsCount === 2, `Grade 12 Sirah units in DB is ${siraUnitsCount} (expected exactly 2 units)`);

  const siraLessonsCount = Number(
    psqlQuery(
      'SELECT count(DISTINCT l.id) FROM lessons l JOIN units u ON l.unit_id = u.id JOIN parts p ON u.part_id = p.id JOIN grade_subjects gs ON p.grade_subject_id = gs.id JOIN subjects s ON gs.subject_id = s.id JOIN grades g ON gs.grade_id = g.id WHERE g.sort_order = 12 AND s.code = \'sira\';'
    )
  );
  assert(siraLessonsCount === 12, `Grade 12 Sirah lessons in DB is ${siraLessonsCount} (expected exactly 12 lessons)`);

  // Nahw subject exercises for Grade 12
  const nahwRes = await fetchJson(`${BASE_URL}/api/lessons/subject-exercises?subjectCode=nahw&grade=12&limit=5`);
  assert(
    nahwRes.status === 200 &&
    nahwRes.body?.exercises?.length > 0 &&
    nahwRes.body?.subject?.name === 'النحو والصرف',
    `GET /api/lessons/subject-exercises?subjectCode=nahw&grade=12 returned ${nahwRes.body?.exercises?.length} questions`
  );

  const nahwUnitsCount = Number(
    psqlQuery(
      'SELECT count(DISTINCT u.id) FROM units u JOIN parts p ON u.part_id = p.id JOIN grade_subjects gs ON p.grade_subject_id = gs.id JOIN subjects s ON gs.subject_id = s.id JOIN grades g ON gs.grade_id = g.id WHERE g.sort_order = 12 AND s.code = \'nahw\';'
    )
  );
  assert(nahwUnitsCount === 4, `Grade 12 Nahw units in DB is ${nahwUnitsCount} (expected exactly 4 units)`);

  const nahwLessonsCount = Number(
    psqlQuery(
      'SELECT count(DISTINCT l.id) FROM lessons l JOIN units u ON l.unit_id = u.id JOIN parts p ON u.part_id = p.id JOIN grade_subjects gs ON p.grade_subject_id = gs.id JOIN subjects s ON gs.subject_id = s.id JOIN grades g ON gs.grade_id = g.id WHERE g.sort_order = 12 AND s.code = \'nahw\';'
    )
  );
  assert(nahwLessonsCount === 18, `Grade 12 Nahw lessons in DB is ${nahwLessonsCount} (expected exactly 18 lessons)`);

  // Adab & Criticism subject exercises for Grade 12
  const adabRes = await fetchJson(`${BASE_URL}/api/lessons/subject-exercises?subjectCode=nosos&grade=12&limit=5`);
  assert(
    adabRes.status === 200 &&
    adabRes.body?.exercises?.length > 0 &&
    adabRes.body?.subject?.name === 'الأدب والنصوص',
    `GET /api/lessons/subject-exercises?subjectCode=nosos&grade=12 returned ${adabRes.body?.exercises?.length} questions`
  );

  const adabUnitsCount = Number(
    psqlQuery(
      'SELECT count(DISTINCT u.id) FROM units u JOIN parts p ON u.part_id = p.id JOIN grade_subjects gs ON p.grade_subject_id = gs.id JOIN subjects s ON gs.subject_id = s.id JOIN grades g ON gs.grade_id = g.id WHERE g.sort_order = 12 AND s.code = \'nosos\';'
    )
  );
  assert(adabUnitsCount === 4, `Grade 12 Adab units in DB is ${adabUnitsCount} (expected exactly 4 units)`);

  const adabLessonsCount = Number(
    psqlQuery(
      'SELECT count(DISTINCT l.id) FROM lessons l JOIN units u ON l.unit_id = u.id JOIN parts p ON u.part_id = p.id JOIN grade_subjects gs ON p.grade_subject_id = gs.id JOIN subjects s ON gs.subject_id = s.id JOIN grades g ON gs.grade_id = g.id WHERE g.sort_order = 12 AND s.code = \'nosos\';'
    )
  );
  assert(adabLessonsCount === 21, `Grade 12 Adab lessons in DB is ${adabLessonsCount} (expected exactly 21 lessons)`);

  // Reading subject exercises for Grade 12
  const readingRes = await fetchJson(`${BASE_URL}/api/lessons/subject-exercises?subjectCode=reading&grade=12&limit=5`);
  assert(
    readingRes.status === 200 &&
    readingRes.body?.exercises?.length > 0 &&
    readingRes.body?.subject?.name === 'القراءة والمطالعة',
    `GET /api/lessons/subject-exercises?subjectCode=reading&grade=12 returned ${readingRes.body?.exercises?.length} questions`
  );

  const readingUnitsCount = Number(
    psqlQuery(
      'SELECT count(DISTINCT u.id) FROM units u JOIN parts p ON u.part_id = p.id JOIN grade_subjects gs ON p.grade_subject_id = gs.id JOIN subjects s ON gs.subject_id = s.id JOIN grades g ON gs.grade_id = g.id WHERE g.sort_order = 12 AND s.code = \'reading\';'
    )
  );
  assert(readingUnitsCount === 3, `Grade 12 Reading units in DB is ${readingUnitsCount} (expected exactly 3 units)`);

  const readingLessonsCount = Number(
    psqlQuery(
      'SELECT count(DISTINCT l.id) FROM lessons l JOIN units u ON l.unit_id = u.id JOIN parts p ON u.part_id = p.id JOIN grade_subjects gs ON p.grade_subject_id = gs.id JOIN subjects s ON gs.subject_id = s.id JOIN grades g ON gs.grade_id = g.id WHERE g.sort_order = 12 AND s.code = \'reading\';'
    )
  );
  assert(readingLessonsCount === 9, `Grade 12 Reading lessons in DB is ${readingLessonsCount} (expected exactly 9 lessons)`);

  // Unit exercises for Grade 12 (تدرب)
  const firstUnitId = Number(
    psqlQuery(
      'SELECT u.id FROM units u JOIN parts p ON u.part_id = p.id JOIN grade_subjects gs ON p.grade_subject_id = gs.id JOIN grades g ON gs.grade_id = g.id WHERE g.sort_order = 12 ORDER BY u.id LIMIT 1;'
    )
  );
  assert(firstUnitId > 0, `Retrieved first Grade 12 Unit ID: ${firstUnitId}`);

  const unitExRes = await fetchJson(`${BASE_URL}/api/lessons/unit-exercises?unitId=${firstUnitId}`);
  assert(
    unitExRes.status === 200 &&
    unitExRes.body?.exercises?.length > 0,
    `GET /api/lessons/unit-exercises?unitId=${firstUnitId} returned ${unitExRes.body?.exercises?.length} exercises`
  );

  // Lesson details for Grade 12
  const firstLessonId = Number(
    psqlQuery(
      'SELECT l.id FROM lessons l JOIN units u ON l.unit_id = u.id JOIN parts p ON u.part_id = p.id JOIN grade_subjects gs ON p.grade_subject_id = gs.id JOIN grades g ON gs.grade_id = g.id WHERE g.sort_order = 12 ORDER BY l.id LIMIT 1;'
    )
  );
  assert(firstLessonId > 0, `Retrieved first Grade 12 Lesson ID: ${firstLessonId}`);

  const lessonRes = await fetchJson(`${BASE_URL}/api/lessons/${firstLessonId}`);
  assert(
    lessonRes.status === 200 &&
    lessonRes.body?.lesson?.title?.length > 0 &&
    lessonRes.body?.sections?.length > 0 &&
    lessonRes.body?.examples?.length > 0 &&
    lessonRes.body?.exercises?.length > 0,
    `GET /api/lessons/${firstLessonId} returned full lesson with sections, examples, and exercises`
  );

  // --------------------------------------------------------------------------
  // Group 4: Frontend Catalog and Build Verification
  // --------------------------------------------------------------------------
  console.log('\n🎨 Group 4: Frontend Catalog & Build Artifacts:');
  const catalogTxt = fs.readFileSync('artifacts/rafiq-ai/src/curriculum-catalog.ts', 'utf8');
  assert(catalogTxt.includes("'12': ["), "curriculum-catalog.ts contains '12' in GRADE_SUBJECTS_MAP");
  assert(catalogTxt.includes('12_physics'), 'curriculum-catalog.ts contains 12_physics in SUBJECT_UNITS_CATALOG');
  assert(catalogTxt.includes('12_chemistry'), 'curriculum-catalog.ts contains 12_chemistry in SUBJECT_UNITS_CATALOG');
  assert(catalogTxt.includes('12_biology'), 'curriculum-catalog.ts contains 12_biology in SUBJECT_UNITS_CATALOG');
  assert(catalogTxt.includes('12_math'), 'curriculum-catalog.ts contains 12_math in SUBJECT_UNITS_CATALOG');
  assert(catalogTxt.includes('12_english'), 'curriculum-catalog.ts contains 12_english in SUBJECT_UNITS_CATALOG');
  assert(catalogTxt.includes('12_quran'), 'curriculum-catalog.ts contains 12_quran in SUBJECT_UNITS_CATALOG');
  assert(catalogTxt.includes('12_eiman'), 'curriculum-catalog.ts contains 12_eiman in SUBJECT_UNITS_CATALOG');
  assert(catalogTxt.includes('12_fikh'), 'curriculum-catalog.ts contains 12_fikh in SUBJECT_UNITS_CATALOG');
  assert(catalogTxt.includes('12_hadith'), 'curriculum-catalog.ts contains 12_hadith in SUBJECT_UNITS_CATALOG');
  assert(catalogTxt.includes('12_sira'), 'curriculum-catalog.ts contains 12_sira in SUBJECT_UNITS_CATALOG');
  assert(catalogTxt.includes('12_nahw'), 'curriculum-catalog.ts contains 12_nahw in SUBJECT_UNITS_CATALOG');
  assert(catalogTxt.includes('12_nosos'), 'curriculum-catalog.ts contains 12_nosos in SUBJECT_UNITS_CATALOG');
  assert(catalogTxt.includes('12_reading'), 'curriculum-catalog.ts contains 12_reading in SUBJECT_UNITS_CATALOG');

  const practicePageTxt = fs.readFileSync('artifacts/rafiq-ai/src/pages/practice-page.tsx', 'utf8');
  assert(practicePageTxt.includes("id: '12'"), "practice-page.tsx has id: '12'");
  assert(practicePageTxt.includes('badge: \'مكتمل ومتاح\''), "practice-page.tsx has Grade 12 marked 'مكتمل ومتاح'");

  const selfTestPageTxt = fs.readFileSync('artifacts/rafiq-ai/src/pages/self-test-page.tsx', 'utf8');
  assert(selfTestPageTxt.includes('تم تفعيل بنك الاختبارات الشاملة للصف الثالث الثانوي'), 'self-test-page.tsx has Grade 12 active banner');

  // Static index.html in dist
  const distHtml = fs.readFileSync('artifacts/rafiq-ai/dist/public/index.html', 'utf8');
  assert(distHtml.length > 500, 'Frontend build index.html exists and is valid');

  console.log('\n===============================================================');
  console.log(`📊 FINAL RESULT: ${passed} PASSED | ${failed} FAILED`);
  console.log('===============================================================\n');

  if (failed > 0) {
    process.exit(1);
  }
}

run().catch((err) => {
  console.error('Fatal test error:', err);
  process.exit(1);
});
