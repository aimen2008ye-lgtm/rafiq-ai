import assert from "assert";

const BASE_URL = "http://localhost:3001";

async function testAudioRoutes() {
  console.log("🎧 Testing Upgraded Audio Library (All Grade 9 & 12 Quran + English Semesters 1 & 2, No Poetry/Hadith)...\n");

  // 1. Grade 9 Quran Surahs (must include يس، لقمان، الفرقان عباد الرحمن، الحجرات، يوسف، الرعد، إبراهيم، الحجر، النحل)
  const g9SurahsRes = await fetch(`${BASE_URL}/api/audio/quran/surahs?grade=9`);
  assert.strictEqual(g9SurahsRes.status, 200);
  const g9Surahs = await g9SurahsRes.json();
  console.log("Grade 9 Surahs:", g9Surahs.surahs.map((s) => `${s.name} (${s.ayatCount} آية - ف${s.semester})`));
  assert.strictEqual(g9Surahs.count, 9, "Grade 9 must have all 9 prescribed surahs");

  // 2. Grade 12 Quran Surahs (must include النور 64 آية، التوبة 129 آية، الروم 11 آية)
  const g12SurahsRes = await fetch(`${BASE_URL}/api/audio/quran/surahs?grade=12`);
  assert.strictEqual(g12SurahsRes.status, 200);
  const g12Surahs = await g12SurahsRes.json();
  console.log("Grade 12 Surahs:", g12Surahs.surahs.map((s) => `${s.name} (${s.ayatCount} آية - ف${s.semester})`));
  assert.strictEqual(g12Surahs.count, 3, "Grade 12 must have all 3 prescribed surahs");

  // 3. Verify exact complete ayah counts for key surahs
  const expectedCounts = [
    [36, 83],  // يس كاملة
    [31, 34],  // لقمان كاملة
    [25, 15],  // الفرقان عباد الرحمن (63-77)
    [49, 18],  // الحجرات كاملة
    [12, 111], // يوسف كاملة
    [13, 43],  // الرعد كاملة
    [14, 52],  // إبراهيم كاملة
    [15, 99],  // الحجر كاملة
    [16, 128], // النحل كاملة
    [24, 64],  // النور كاملة (ثالث ثانوي)
    [9, 129],  // التوبة كاملة (ثالث ثانوي)
    [30, 11],  // الروم آيات التفكر (17-27)
  ];

  for (const [surahNum, count] of expectedCounts) {
    const r = await fetch(`${BASE_URL}/api/audio/quran/surah/${surahNum}?reciter=alafasy`);
    assert.strictEqual(r.status, 200, `Surah ${surahNum} must return 200`);
    const d = await r.json();
    assert.strictEqual(d.totalAyat, count, `Surah ${surahNum} must have ${count} ayat, got ${d.totalAyat}`);
    assert.ok(d.ayat[0].audioUrl.startsWith("https://everyayah.com/data/"), "Audio URL must point to EveryAyah CDN");
  }
  console.log("✅ All 12 prescribed Quran surahs (787 authentic Uthmani ayat total) verified!");

  // 4. Grade 9 English Dialogues across BOTH Semesters (4 in Sem 1 + 4 in Sem 2 = 8)
  const g9EngAll = await (await fetch(`${BASE_URL}/api/audio/english/dialogues?grade=9`)).json();
  const g9EngS1 = await (await fetch(`${BASE_URL}/api/audio/english/dialogues?grade=9&semester=1`)).json();
  const g9EngS2 = await (await fetch(`${BASE_URL}/api/audio/english/dialogues?grade=9&semester=2`)).json();
  assert.strictEqual(g9EngAll.count, 8, "Grade 9 must have 8 dialogues covering Units 1-8");
  assert.strictEqual(g9EngS1.count, 4, "Grade 9 Semester 1 must have 4 dialogues");
  assert.strictEqual(g9EngS2.count, 4, "Grade 9 Semester 2 must have 4 dialogues");
  console.log("✅ Grade 9 English Dialogues (Sem 1: 4, Sem 2: 4, Total: 8) verified!");

  // 5. Grade 12 English Dialogues across BOTH Semesters (6 in Sem 1 + 6 in Sem 2 = 12)
  const g12EngAll = await (await fetch(`${BASE_URL}/api/audio/english/dialogues?grade=12`)).json();
  const g12EngS1 = await (await fetch(`${BASE_URL}/api/audio/english/dialogues?grade=12&semester=1`)).json();
  const g12EngS2 = await (await fetch(`${BASE_URL}/api/audio/english/dialogues?grade=12&semester=2`)).json();
  assert.strictEqual(g12EngAll.count, 12, "Grade 12 must have 12 dialogues covering PB + WB Units 1-6");
  assert.strictEqual(g12EngS1.count, 6, "Grade 12 Semester 1 must have 6 dialogues");
  assert.strictEqual(g12EngS2.count, 6, "Grade 12 Semester 2 must have 6 dialogues");
  console.log("✅ Grade 12 English Dialogues (Sem 1: 6, Sem 2: 6, Total: 12) verified!");

  // 6. Verify Poetry and Hadith routes are removed (404)
  const arabRes = await fetch(`${BASE_URL}/api/audio/arabic/texts`);
  const hadithRes = await fetch(`${BASE_URL}/api/audio/hadith/texts`);
  assert.strictEqual(arabRes.status, 404, "Arabic poetry route must be removed");
  assert.strictEqual(hadithRes.status, 404, "Hadith route must be removed");
  console.log("✅ Arabic poetry and Hadith routes confirmed removed!");

  console.log("\n🎉 ALL AUDIO LIBRARY ENDPOINTS VERIFIED AND PASSING 100%!");
}

testAudioRoutes().catch((e) => {
  console.error("❌ Audio test failed:", e);
  process.exit(1);
});
