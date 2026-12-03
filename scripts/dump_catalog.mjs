import pg from 'pg';
import fs from 'fs';

const client = new pg.Client({ connectionString: 'postgresql://postgres:123456@localhost:5432/rafiq_ai' });

async function main() {
  await client.connect();
  const res = await client.query(`
    SELECT 
      g.sort_order as grade, 
      s.code as subject_code, 
      s.name as subject_name, 
      p.part_number, 
      p.title as part_title, 
      u.id as unit_id, 
      u.sort_order as unit_order, 
      u.title as unit_title
    FROM units u
    JOIN parts p ON p.id = u.part_id
    JOIN grade_subjects gs ON gs.id = p.grade_subject_id
    JOIN grades g ON g.id = gs.grade_id
    JOIN subjects s ON s.id = gs.subject_id
    ORDER BY g.sort_order, s.sort_order, p.part_number, u.sort_order;
  `);

  console.log(`Fetched ${res.rows.length} units.`);

  const catalog = {};
  for (const row of res.rows) {
    const key = `${row.grade}_${row.subject_code}`;
    const partKey = `part-${row.part_number}`;
    if (!catalog[key]) {
      catalog[key] = {};
    }
    if (!catalog[key][partKey]) {
      catalog[key][partKey] = [];
    }
    catalog[key][partKey].push({
      id: row.unit_id,
      num: String(row.unit_order),
      label: `الوحدة ${row.unit_order}`,
      title: row.unit_title,
    });
  }

  fs.writeFileSync('scripts/catalog_by_grade_subject.json', JSON.stringify(catalog, null, 2), 'utf8');
  console.log('Saved catalog to scripts/catalog_by_grade_subject.json');
  await client.end();
}

main().catch(err => {
  console.error(err);
  process.exit(1);
});
