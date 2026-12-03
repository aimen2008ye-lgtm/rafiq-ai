import pg from 'pg';
const client = new pg.Client({ connectionString: 'postgresql://postgres:123456@localhost:5432/rafiq_ai' });
await client.connect();

const res = await client.query(`
  SELECT g.sort_order as grade, s.code as subject_code, s.name as subject_name, l.id, l.title, u.title as unit_title
  FROM lessons l 
  JOIN units u ON l.unit_id = u.id 
  JOIN parts p ON u.part_id = p.id 
  JOIN grade_subjects gs ON p.grade_subject_id = gs.id 
  JOIN subjects s ON gs.subject_id = s.id 
  JOIN grades g ON gs.grade_id = g.id 
  WHERE s.code IN ('quran', 'adab', 'nosos', 'arabic', 'reading', 'hadith', 'english') 
  ORDER BY g.sort_order, s.code, l.id;
`);

const byGradeAndSub = {};
for (const row of res.rows) {
  const k = `Grade ${row.grade} - ${row.subject_code} (${row.subject_name})`;
  if (!byGradeAndSub[k]) byGradeAndSub[k] = [];
  byGradeAndSub[k].push({ id: row.id, title: row.title, unit: row.unit_title });
}

for (const [k, v] of Object.entries(byGradeAndSub)) {
  console.log(`\n=== ${k} (${v.length} lessons) ===`);
  v.forEach(l => console.log(`  [${l.id}] (${l.unit}) -> ${l.title}`));
}

await client.end();
