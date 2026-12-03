# -*- coding: utf-8 -*-
"""
Generate TypeScript curriculum catalog for Rafiq AI frontend
"""
import json

with open('scripts/catalog.json', 'r', encoding='utf-8') as f:
    cat = json.load(f)

# Aliases
cat['mathematics'] = cat['9_math']
cat['science'] = cat['9_science']

ts = """// Generated Curriculum Catalog for Rafiq AI Platform
export interface UnitItem {
  id: number;
  num: string;
  label: string;
  title: string;
}

export interface SubjectMeta {
  code: string;
  name: string;
  hasTwoParts: boolean;
  badge?: string;
}

export const GRADE_SUBJECTS_MAP: Record<string, SubjectMeta[]> = {
  '9': [
    { code: 'mathematics', name: 'الرياضيات', hasTwoParts: true },
    { code: 'science', name: 'العلوم', hasTwoParts: true },
    { code: 'arabic', name: 'اللغة العربية', hasTwoParts: true },
    { code: 'english', name: 'اللغة الإنجليزية', hasTwoParts: true },
    { code: 'quran', name: 'القرآن الكريم وعلومه', hasTwoParts: false },
    { code: 'islamic', name: 'التربية الإسلامية', hasTwoParts: false },
    { code: 'history', name: 'التاريخ', hasTwoParts: false },
    { code: 'geography', name: 'الجغرافيا', hasTwoParts: false },
    { code: 'national_edu', name: 'التربية الوطنية', hasTwoParts: false },
  ],
  '10': [
    { code: 'quran', name: 'القرآن الكريم وتفسيره', hasTwoParts: false },
    { code: 'eiman', name: 'كتاب الإيمان', hasTwoParts: false },
    { code: 'hadith', name: 'الحديث الشريف والتهذيب', hasTwoParts: false },
    { code: 'sira', name: 'السيرة النبوية', hasTwoParts: false },
  ],
  '11': [
    { code: 'quran', name: 'القرآن الكريم وتفسيره', hasTwoParts: false, badge: 'علمي' },
    { code: 'eiman', name: 'كتاب الإيمان', hasTwoParts: false, badge: 'علمي' },
    { code: 'hadith', name: 'الحديث الشريف والفقه', hasTwoParts: false, badge: 'علمي' },
    { code: 'sira', name: 'السيرة النبوية', hasTwoParts: false, badge: 'علمي' },
    { code: 'nahw', name: 'النحو والصرف', hasTwoParts: false, badge: 'علمي' },
    { code: 'nosos', name: 'الأدب والنصوص', hasTwoParts: false, badge: 'علمي' },
    { code: 'english', name: 'اللغة الإنجليزية (Crescent 5)', hasTwoParts: true, badge: 'علمي' },
  ],
  '12': [
    { code: 'quran', name: 'القرآن الكريم وتفسيره', hasTwoParts: false, badge: 'علمي' },
    { code: 'eiman', name: 'كتاب الإيمان', hasTwoParts: false, badge: 'علمي' },
    { code: 'hadith', name: 'الحديث الشريف والتهذيب', hasTwoParts: false, badge: 'علمي' },
    { code: 'fikh', name: 'كتاب الفقه الإسلامي', hasTwoParts: false, badge: 'علمي' },
    { code: 'sira', name: 'السيرة النبوية', hasTwoParts: false, badge: 'علمي' },
    { code: 'nosos', name: 'الأدب والنصوص', hasTwoParts: false, badge: 'علمي' },
    { code: 'reading', name: 'القراءة والمطالعة', hasTwoParts: false, badge: 'علمي' },
    { code: 'english', name: 'اللغة الإنجليزية (Crescent 6)', hasTwoParts: true, badge: 'علمي' },
  ],
};

export const SUBJECT_UNITS_CATALOG: Record<string, Record<string, UnitItem[]>> = """ + json.dumps(cat, ensure_ascii=False, indent=2) + """;

export function getUnitsForSelection(grade: string, subject: string, part: string): UnitItem[] {
  const specificKey = `${grade}_${subject}`;
  if (SUBJECT_UNITS_CATALOG[specificKey]?.[part]) {
    return SUBJECT_UNITS_CATALOG[specificKey][part];
  }
  if (SUBJECT_UNITS_CATALOG[subject]?.[part]) {
    return SUBJECT_UNITS_CATALOG[subject][part];
  }
  return [];
}
"""

with open('artifacts/rafiq-ai/src/curriculum-catalog.ts', 'w', encoding='utf-8') as f:
    f.write(ts)

print('Generated artifacts/rafiq-ai/src/curriculum-catalog.ts successfully!')
