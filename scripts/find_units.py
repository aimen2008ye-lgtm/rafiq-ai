# -*- coding: utf-8 -*-
import fitz
import os
import re

pdf_dir = 'd:/rafiq-ai-project-clean/كتب_الصف_الثالث_الثانوي'
books = [
    'math_12.pdf',
    'physics_12.pdf',
    'chemistry_12.pdf',
    'biology_12.pdf',
    'pupils_book_12.pdf',
    'work_book_12.pdf',
    'quran_12.pdf',
    'nahw_12.pdf',
    'adab_12.pdf',
    'read_12.pdf',
    'iman_12.pdf',
    'fiqh_12.pdf',
    'hadith_12.pdf',
    'sirah_12.pdf'
]

for b in books:
    p = os.path.join(pdf_dir, b)
    if not os.path.exists(p):
        continue
    doc = fitz.open(p)
    print(f"==================================================")
    print(f"BOOK: {b} ({len(doc)} pages)")
    print(f"==================================================")
    
    found_units = []
    # Search all pages for Unit headers
    for p_idx in range(len(doc)):
        txt = doc[p_idx].get_text()
        for line in txt.split('\n'):
            line_s = line.strip()
            # Match Arabic or English Unit / Chapter headings
            if re.search(r'(الوحدة\s+(الأولى|الثانية|الثالثة|الرابعة|الخامسة|السادسة|السابعة|الثامنة|[0-9]+)|Unit\s+[0-9]+|الفصل\s+(الأول|الثاني|الثالث|الرابع|الخامس|السادس)|الباب\s+(الأول|الثاني|الثالث))', line_s, re.IGNORECASE):
                if len(line_s) < 80:
                    found_units.append((p_idx + 1, line_s))
                    
    # Print distinct / top findings
    if found_units:
        seen = set()
        for pnum, u in found_units:
            if u not in seen:
                seen.add(u)
                print(f"  p.{pnum}: {u}")
                if len(seen) >= 20:
                    break
    else:
        print("  No text matching 'الوحدة' found (might be scanned or styled font).")
        # Check if first page has any text
        sample = doc[0].get_text()[:100] if len(doc) > 0 else ""
        print(f"  Page 1 text sample length: {len(sample)}")
    doc.close()
