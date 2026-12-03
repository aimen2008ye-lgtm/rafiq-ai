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
    n = len(doc)
    print(f"==================================================")
    print(f"BOOK: {b} (Total Pages: {n})")
    print(f"==================================================")
    
    # Check last 6 pages and first 6 pages for index/toc
    toc_pages = []
    # search last 6 pages
    for page_idx in range(max(0, n - 6), n):
        txt = doc[page_idx].get_text()
        if 'فهرس' in txt or 'المحتويات' in txt or 'الوحدة' in txt or 'CONTENTS' in txt.upper() or 'UNIT' in txt.upper():
            toc_pages.append((page_idx + 1, txt))
            
    # if not found in last 6, search first 6 pages
    if not toc_pages:
        for page_idx in range(min(6, n)):
            txt = doc[page_idx].get_text()
            if 'فهرس' in txt or 'المحتويات' in txt or 'الوحدة' in txt or 'CONTENTS' in txt.upper() or 'UNIT' in txt.upper():
                toc_pages.append((page_idx + 1, txt))

    if toc_pages:
        for pnum, txt in toc_pages:
            print(f"--- Page {pnum} ---")
            lines = [l.strip() for l in txt.split('\n') if l.strip()]
            for l in lines[:25]: # first 25 lines
                print(f"  {l}")
    else:
        print("No explicit index found in first/last 6 pages. Sample text from page 3-4:")
        for p_idx in [2, 3]:
            if p_idx < n:
                print(f"Page {p_idx+1}: {doc[p_idx].get_text()[:200]}")
    doc.close()
