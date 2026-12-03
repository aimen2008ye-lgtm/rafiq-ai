// scripts/test_all_grade9_platform.mjs
// Comprehensive Verification Suite for Rafiq AI Platform - All 9 Grade 9 Subjects

import fs from 'fs';

const BASE_URL = 'http://localhost:3001';

async function main() {
  console.log('🚀 Starting Rafiq AI Platform - Complete Grade 9 Verification Suite...\n');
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

  // 1. Health check & Frontend root
  console.log('--- 1. API Health & Frontend Static Assets ---');
  try {
    const healthRes = await fetch(`${BASE_URL}/api/healthz`);
    const healthData = await healthRes.json();
    assert(healthRes.status === 200 && healthData.status === 'ok', 'API /api/healthz is operational', JSON.stringify(healthData));
  } catch (err) {
    assert(false, 'API /api/healthz is operational', String(err));
  }

  try {
    const homeRes = await fetch(`${BASE_URL}/`);
    const homeHtml = await homeRes.text();
    assert(homeRes.status === 200 && homeHtml.includes('Rafiq AI'), 'Frontend root HTML served successfully');
  } catch (err) {
    assert(false, 'Frontend root HTML served successfully', String(err));
  }

  // 2. Read catalog from curriculum-catalog.ts
  console.log('\n--- 2. Grade 9 Subject Breakdown & Curriculum Verification ---');

  const subjectsToCheck = [
    { code: 'mathematics', name: 'الرياضيات', minLessons: 15 },
    { code: 'science', name: 'العلوم', minLessons: 50 },
    { code: 'arabic', name: 'اللغة العربية', minLessons: 12 },
    { code: 'english', name: 'اللغة الإنجليزية', minLessons: 62 },
    { code: 'quran', name: 'القرآن الكريم وعلومه', minLessons: 4 },
    { code: 'islamic', name: 'التربية الإسلامية', minLessons: 6 },
    { code: 'history', name: 'التاريخ', minLessons: 25 },
    { code: 'geography', name: 'الجغرافيا', minLessons: 22 },
    { code: 'national_edu', name: 'التربية الوطنية', minLessons: 18 },
  ];

  const catalogText = fs.readFileSync('artifacts/rafiq-ai/src/curriculum-catalog.ts', 'utf8');
  const catMarker = 'export const SUBJECT_UNITS_CATALOG';
  const startIdx = catalogText.indexOf('{', catalogText.indexOf(catMarker));
  const funcMarker = 'export function getUnitsForSelection';
  const endIdx = catalogText.indexOf(funcMarker);
  const jsonStr = catalogText.slice(startIdx, catalogText.lastIndexOf('};', endIdx) + 1);
  const catalog = JSON.parse(jsonStr);

  let totalLessonsFound = 0;
  let totalSectionsFound = 0;
  let totalExamplesFound = 0;
  let totalExercisesFound = 0;

  for (const s of subjectsToCheck) {
    console.log(`\nChecking [${s.name} - ${s.code}]...`);
    const part1Units = catalog[`9_${s.code}`]?.['part-1'] || catalog[s.code]?.['part-1'] || [];
    const part2Units = catalog[`9_${s.code}`]?.['part-2'] || catalog[s.code]?.['part-2'] || [];

    assert(part1Units.length > 0, `Part 1 units registered`, `(Found ${part1Units.length} units)`);
    assert(part2Units.length > 0, `Part 2 units registered`, `(Found ${part2Units.length} units)`);

    let subjLessons = 0;
    const allUnits = [...part1Units, ...part2Units];

    for (const u of allUnits) {
      const lessonsRes = await fetch(`${BASE_URL}/api/lessons?unitId=${u.id}`);
      const lessonsData = await lessonsRes.json();
      const lessons = lessonsData.lessons || [];
      subjLessons += lessons.length;
    }

    totalLessonsFound += subjLessons;
    assert(subjLessons >= s.minLessons, `Lessons count >= ${s.minLessons}`, `(Found ${subjLessons} lessons)`);

    // Verify first lesson full detail (sections, examples, exercises)
    if (allUnits.length > 0) {
      const firstUnit = allUnits[0];
      const lessonsRes = await fetch(`${BASE_URL}/api/lessons?unitId=${firstUnit.id}`);
      const lessonsData = await lessonsRes.json();
      if (lessonsData.lessons && lessonsData.lessons.length > 0) {
        const firstLesson = lessonsData.lessons[0];
        const detailRes = await fetch(`${BASE_URL}/api/lessons/${firstLesson.id}`);
        const detailData = await detailRes.json();
        
        const hasLesson = Boolean(detailData.lesson && detailData.lesson.title);
        const hasContent = Boolean(detailData.lesson?.content && detailData.lesson.content.length > 50);
        const secCount = detailData.sections ? detailData.sections.length : 0;
        const exCount = detailData.examples ? detailData.examples.length : 0;
        const qCount = detailData.exercises ? detailData.exercises.length : 0;

        totalSectionsFound += secCount;
        totalExamplesFound += exCount;
        totalExercisesFound += qCount;

        assert(hasLesson && hasContent, `Lesson detail & Markdown content for "${firstLesson.title}"`, `(${detailData.lesson?.content?.length || 0} chars)`);
        assert(secCount > 0 || exCount > 0 || qCount > 0, `Pedagogical content (sections: ${secCount}, examples: ${exCount}, exercises: ${qCount})`);
      }
    }
  }

  console.log('\n======================================================');
  console.log(`SUMMARY: ${passed} passed, ${failed} failed across all test assertions.`);
  console.log(`Total Grade 9 lessons verified: ${totalLessonsFound}`);
  console.log(`Sample verified sections: ${totalSectionsFound}, examples: ${totalExamplesFound}, exercises: ${totalExercisesFound}`);
  console.log('======================================================');

  if (failed > 0) {
    process.exit(1);
  }
}

main().catch(err => {
  console.error('Fatal test error:', err);
  process.exit(1);
});
