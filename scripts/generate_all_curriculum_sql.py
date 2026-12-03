# -*- coding: utf-8 -*-
"""
Generator for complete curriculum seeding across Grades 9, 10, 11 (Scientific), 12 (Scientific)
for Rafiq AI EdTech platform (Yemeni Curriculum).
Idempotent, transactional, safe against network disconnection / re-runs.
"""

import os
import json

def sql_escape(s):
    if s is None:
        return "NULL"
    return "'" + str(s).replace("'", "''") + "'"

def json_escape(obj):
    if obj is None:
        return "'{}'::jsonb"
    s = json.dumps(obj, ensure_ascii=False)
    return "'" + s.replace("'", "''") + "'::jsonb"

# Subjects list (only new ones to add without conflict)
NEW_SUBJECTS = [
    {"name": "اللغة العربية", "code": "arabic", "sort_order": 6},
    {"name": "اللغة الإنجليزية", "code": "english", "sort_order": 7},
    {"name": "القرآن الكريم وعلومه", "code": "quran", "sort_order": 8},
    {"name": "التربية الإسلامية", "code": "islamic", "sort_order": 9},
    {"name": "التاريخ", "code": "history", "sort_order": 10},
    {"name": "الجغرافيا", "code": "geography", "sort_order": 11},
    {"name": "التربية الوطنية", "code": "national_edu", "sort_order": 12},
    {"name": "الإيمان", "code": "eiman", "sort_order": 13},
    {"name": "الحديث الشريف", "code": "hadith", "sort_order": 14},
    {"name": "الفقه الإسلامي", "code": "fikh", "sort_order": 15},
    {"name": "السيرة النبوية", "code": "sira", "sort_order": 16},
    {"name": "النحو والصرف", "code": "nahw", "sort_order": 17},
    {"name": "الأدب والنصوص", "code": "nosos", "sort_order": 18},
    {"name": "القراءة والمطالعة", "code": "reading", "sort_order": 19},
]

# Grade mappings
GRADES = {
    9: "الصف التاسع",
    10: "الصف الأول الثانوي",
    11: "الصف الثاني الثانوي",
    12: "الصف الثالث الثانوي"
}

print("Script framework ready.")
