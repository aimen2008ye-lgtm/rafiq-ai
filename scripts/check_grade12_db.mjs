import pg from 'pg';

const client = new pg.Client({
  connectionString: 'postgresql://postgres:123456@localhost:5432/rafiq_ai'
});

async function main() {
  await client.connect();
  const grades = await client.query('SELECT * FROM grades ORDER BY level');
  console.log('Grades:', grades.rows);
  
  const gs = await client.query(`
    SELECT gs.id, g.name as grade_name, g.level, s.id as subject_id, s.name as subject_name, s.slug, gs.track 
    FROM grade_subjects gs 
    JOIN grades g ON gs.grade_id = g.id 
    JOIN subjects s ON gs.subject_id = s.id 
    WHERE g.level = 12 OR g.id = 12
    ORDER BY gs.track, s.name
  `);
  console.log('Grade 12 Subjects (' + gs.rows.length + '):');
  for (const r of gs.rows) {
    console.log(`  - [ID: ${r.id}] ${r.subject_name} (${r.slug}) | track: ${r.track || 'general'}`);
  }
  
  const stats = await client.query(`
    SELECT 
      count(DISTINCT p.id) as parts_count,
      count(DISTINCT u.id) as units_count,
      count(DISTINCT l.id) as lessons_count,
      count(DISTINCT le.id) as exercises_count
    FROM grade_subjects gs
    JOIN grades g ON gs.grade_id = g.id
    LEFT JOIN parts p ON p.grade_subject_id = gs.id
    LEFT JOIN units u ON u.part_id = p.id
    LEFT JOIN lessons l ON l.unit_id = u.id
    LEFT JOIN lesson_exercises le ON le.lesson_id = l.id
    WHERE g.level = 12 OR g.id = 12
  `);
  console.log('Grade 12 Stats:', stats.rows[0]);

  await client.end();
}

main().catch(err => {
  console.error(err);
  process.exit(1);
});
