import pg from 'pg';
const { Pool } = pg;

const pool = new Pool({
  connectionString: 'postgresql://postgres:123456@localhost:5432/rafiq_ai',
});

async function run() {
  try {
    const quran = await pool.query(`
      SELECT l.id, l.title, u.title as unit_title, p.title as part_title
      FROM lessons l
      JOIN units u ON l.unit_id = u.id
      JOIN parts p ON u.part_id = p.id
      JOIN grade_subjects gs ON p.grade_subject_id = gs.id
      JOIN subjects s ON gs.subject_id = s.id
      WHERE s.code = 'quran'
      ORDER BY l.id;
    `);
    console.log('--- Quran Lessons (' + quran.rows.length + ') ---');
    console.log(quran.rows.slice(0, 10));

    const english = await pool.query(`
      SELECT l.id, l.title, u.title as unit_title
      FROM lessons l
      JOIN units u ON l.unit_id = u.id
      JOIN parts p ON u.part_id = p.id
      JOIN grade_subjects gs ON p.grade_subject_id = gs.id
      JOIN subjects s ON gs.subject_id = s.id
      WHERE s.code = 'english'
      ORDER BY l.id;
    `);
    console.log('\n--- English Lessons (' + english.rows.length + ') ---');
    console.log(english.rows.slice(0, 6));

    const arabic = await pool.query(`
      SELECT l.id, l.title, u.title as unit_title
      FROM lessons l
      JOIN units u ON l.unit_id = u.id
      JOIN parts p ON u.part_id = p.id
      JOIN grade_subjects gs ON p.grade_subject_id = gs.id
      JOIN subjects s ON gs.subject_id = s.id
      WHERE s.code = 'arabic' AND (l.title LIKE '%نص%' OR l.title LIKE '%شعر%' OR l.title LIKE '%قراءة%' OR l.title LIKE '%محفوظات%' OR l.title LIKE '%عباد الرحمن%')
      ORDER BY l.id;
    `);
    console.log('\n--- Arabic Text/Poetry Lessons (' + arabic.rows.length + ') ---');
    console.log(arabic.rows.slice(0, 8));

  } catch (err) {
    console.error('Error:', err);
  } finally {
    await pool.end();
  }
}

run();
