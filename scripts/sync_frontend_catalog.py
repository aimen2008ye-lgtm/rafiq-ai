# -*- coding: utf-8 -*-
"""
Fetch units from PostgreSQL and generate artifacts/rafiq-ai/src/curriculum-catalog.ts
Strictly isolated by grade so no cross-grade bleed can ever occur.
Supports both Grade 9 (الصف التاسع) and Grade 12 (الصف الثالث الثانوي).
"""
import subprocess
import json
import os

psql_cmd = [
    r"C:\Program Files\PostgreSQL\18\bin\psql.exe",
    "-h", "localhost",
    "-U", "postgres",
    "-d", "rafiq_ai",
    "-t", "-A",
    "-c", """
    SELECT json_agg(u_data) FROM (
      SELECT 
        g.sort_order as grade, 
        s.code as subject_code, 
        s.name as subject_name, 
        p.part_number, 
        u.id as unit_id, 
        u.sort_order as unit_order, 
        u.title as unit_title
      FROM units u
      JOIN parts p ON p.id = u.part_id
      JOIN grade_subjects gs ON gs.id = p.grade_subject_id
      JOIN grades g ON g.id = gs.grade_id
      JOIN subjects s ON s.id = gs.subject_id
      WHERE g.sort_order IN (9, 12)
      ORDER BY g.sort_order, s.sort_order, p.part_number, u.sort_order
    ) u_data;
    """
]

env = os.environ.copy()
env["PGPASSWORD"] = "123456"

raw_json = subprocess.check_output(psql_cmd, env=env, encoding="utf-8").strip()
rows = json.loads(raw_json)

catalog = {}
for r in rows:
    grade = str(r["grade"])
    subj = r["subject_code"]
    pnum = r["part_number"]
    
    # Strictly grade-prefixed keys only: "9_math", "12_math", etc.
    keys = [f"{grade}_{subj}"]
    if subj == "math":
        keys.append(f"{grade}_mathematics")
        
    part_key = f"part-{pnum}"
    
    for k in keys:
        if k not in catalog:
            catalog[k] = {}
        if part_key not in catalog[k]:
            catalog[k][part_key] = []
        catalog[k][part_key].append({
            "id": r["unit_id"],
            "num": str(r["unit_order"]),
            "label": f"الوحدة {r['unit_order']}",
            "title": r["unit_title"]
        })

ts_content = f"""// Generated Curriculum Catalog for Rafiq AI Platform
// Generated automatically from PostgreSQL database for Yemeni Curriculum 2026
// Strictly isolated by grade (Grade 9 & Grade 12 active)

export interface UnitItem {{
  id: number;
  num: string;
  label: string;
  title: string;
}}

export interface SubjectMeta {{
  code: string;
  name: string;
  hasTwoParts: boolean;
  badge?: string;
  part1Label?: string;
  part2Label?: string;
}}

export const GRADE_SUBJECTS_MAP: Record<string, SubjectMeta[]> = {{
  '9': [
    {{ code: 'mathematics', name: 'الرياضيات', hasTwoParts: true }},
    {{ code: 'science', name: 'العلوم', hasTwoParts: true }},
    {{ code: 'arabic', name: 'اللغة العربية', hasTwoParts: true }},
    {{ code: 'english', name: 'اللغة الإنجليزية', hasTwoParts: true, part1Label: 'الجزء الأول والثاني', part2Label: '(Work Book)' }},
    {{ code: 'quran', name: 'القرآن الكريم وعلومه', hasTwoParts: true }},
    {{ code: 'islamic', name: 'التربية الإسلامية', hasTwoParts: true }},
    {{ code: 'history', name: 'التاريخ', hasTwoParts: true }},
    {{ code: 'geography', name: 'الجغرافيا', hasTwoParts: true }},
    {{ code: 'national_edu', name: 'التربية الوطنية', hasTwoParts: true }},
  ],
  '12': [
    {{ code: 'mathematics', name: 'الرياضيات', hasTwoParts: true }},
    {{ code: 'physics', name: 'الفيزياء', hasTwoParts: true }},
    {{ code: 'chemistry', name: 'الكيمياء', hasTwoParts: true }},
    {{ code: 'biology', name: 'الأحياء', hasTwoParts: true }},
    {{ code: 'english', name: 'اللغة الإنجليزية', hasTwoParts: true, part1Label: 'الجزء الأول والثاني', part2Label: '(Work Book)' }},
    {{ code: 'quran', name: 'القرآن الكريم وعلومه', hasTwoParts: false }},
    {{ code: 'nahw', name: 'النحو والصرف', hasTwoParts: false }},
    {{ code: 'nosos', name: 'الأدب والنصوص', hasTwoParts: false }},
    {{ code: 'reading', name: 'القراءة والمطالعة', hasTwoParts: false }},
    {{ code: 'fikh', name: 'الفقه الإسلامي', hasTwoParts: false }},
    {{ code: 'eiman', name: 'الإيمان والعقيدة', hasTwoParts: false }},
    {{ code: 'hadith', name: 'الحديث الشريف', hasTwoParts: false }},
    {{ code: 'sira', name: 'السيرة النبوية', hasTwoParts: false }},
  ],
}};

export const SUBJECT_UNITS_CATALOG: Record<string, Record<string, UnitItem[]>> = {json.dumps(catalog, ensure_ascii=False, indent=2)};

export function getUnitsForSelection(grade: string, subject: string, part: string): UnitItem[] {{
  // Strict matching only by grade and subject - no fallback to prevent cross-grade leakage!
  const specificKey = `${{grade}}_${{subject}}`;
  if (SUBJECT_UNITS_CATALOG[specificKey]?.[part]) {{
    return SUBJECT_UNITS_CATALOG[specificKey][part];
  }}
  return [];
}}
"""

target_path = r"artifacts\rafiq-ai\src\curriculum-catalog.ts"
with open(target_path, "w", encoding="utf-8") as f:
    f.write(ts_content)

print(f"Updated {target_path} successfully. Total catalog keys: {len(catalog)}")
