# -*- coding: utf-8 -*-
"""
Build and Seed Complete Grade 12 Chemistry (كيمياء ثالث ثانوي كاملة)
Directly from official textbook 'chemistry_12.pdf' (192 pages)
9 Units, 55 Lessons, All Sections, Solved Examples, Automated Exam Exercises, and RAG Chunks.
"""

import sys
import os
import json
import subprocess

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from grade12_chemistry_part1_data import CHEMISTRY_12_PART1_UNITS
from grade12_chemistry_part2_data import CHEMISTRY_12_PART2_UNITS

def sql_str(s):
    if s is None:
        return "NULL"
    return "'" + str(s).replace("'", "''") + "'"

def json_str(obj):
    if obj is None:
        return "NULL"
    s = json.dumps(obj, ensure_ascii=False)
    return "'" + s.replace("'", "''") + "'::jsonb"

def generate_and_seed_chemistry():
    sql_lines = []
    sql_lines.append("-- ============================================================================")
    sql_lines.append("-- COMPLETE GRADE 12 CHEMISTRY SEED (55 Lessons across 9 Units)")
    sql_lines.append("-- Extracted directly from official Yemeni textbook 'chemistry_12.pdf'")
    sql_lines.append("-- ============================================================================\n")
    sql_lines.append("DO $CHEM12_SEED$")
    sql_lines.append("DECLARE")
    sql_lines.append("    v_grade_id integer;")
    sql_lines.append("    v_subj_id integer;")
    sql_lines.append("    v_gs_id integer;")
    sql_lines.append("    v_part1_id integer;")
    sql_lines.append("    v_part2_id integer;")
    sql_lines.append("    v_unit_id integer;")
    sql_lines.append("    v_lesson_id integer;")
    sql_lines.append("    v_doc1_id integer;")
    sql_lines.append("    v_doc2_id integer;")
    sql_lines.append("BEGIN")
    sql_lines.append("    -- 1. Identify Grade 12 and Subject chemistry")
    sql_lines.append("    SELECT id INTO v_grade_id FROM grades WHERE sort_order = 12;")
    sql_lines.append("    IF v_grade_id IS NULL THEN")
    sql_lines.append("        RAISE EXCEPTION 'Grade 12 not found in grades table.';")
    sql_lines.append("    END IF;")
    sql_lines.append("    SELECT id INTO v_subj_id FROM subjects WHERE code = 'chemistry';")
    sql_lines.append("    IF v_subj_id IS NULL THEN")
    sql_lines.append("        RAISE EXCEPTION 'Subject chemistry not found in subjects table.';")
    sql_lines.append("    END IF;\n")

    sql_lines.append("    -- 2. Upsert grade_subjects")
    sql_lines.append("    INSERT INTO grade_subjects (grade_id, subject_id)")
    sql_lines.append("    VALUES (v_grade_id, v_subj_id)")
    sql_lines.append("    ON CONFLICT (grade_id, subject_id) DO UPDATE SET grade_id = EXCLUDED.grade_id")
    sql_lines.append("    RETURNING id INTO v_gs_id;\n")

    # Clean previous Chemistry parts to ensure clean match with 9 units
    sql_lines.append("    -- Delete previous parts for clean sync")
    sql_lines.append("    DELETE FROM parts WHERE grade_subject_id = v_gs_id;\n")

    # Part 1: Units 1 to 4 (29 lessons)
    sql_lines.append("    -- 3. Insert Part 1: العناصر الانتقالية، الكيمياء الحرارية، الكيمياء الكهربية، والكيمياء النووية")
    sql_lines.append("    INSERT INTO parts (grade_subject_id, part_number, title)")
    sql_lines.append("    VALUES (v_gs_id, 1, 'الجزء الأول: العناصر الانتقالية، الكيمياء الحرارية، الكيمياء الكهربية، والكيمياء النووية')")
    sql_lines.append("    RETURNING id INTO v_part1_id;\n")

    sql_lines.append("    -- Register document for Part 1")
    sql_lines.append("    SELECT id INTO v_doc1_id FROM curriculum_documents WHERE file_url = 'كتب_الصف_الثالث_الثانوي/chemistry_12.pdf' AND part_id = v_part1_id;")
    sql_lines.append("    IF v_doc1_id IS NULL THEN")
    sql_lines.append("        INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)")
    sql_lines.append("        VALUES (v_grade_id, v_subj_id, v_part1_id, 'كتاب الكيمياء - الجزء الأول (الانتقالية والحرارية والكهربية والنووية)', 'كتب_الصف_الثالث_الثانوي/chemistry_12.pdf', true)")
    sql_lines.append("        RETURNING id INTO v_doc1_id;")
    sql_lines.append("    END IF;\n")

    total_lessons = 0

    for u in CHEMISTRY_12_PART1_UNITS:
        u_order = u["unit_order"]
        u_title = u["title"]
        u_desc = u.get("description", "")
        sql_lines.append(f"    -- Unit {u_order}: {u_title}")
        sql_lines.append(f"    INSERT INTO units (part_id, title, description, sort_order, is_published)")
        sql_lines.append(f"    VALUES (v_part1_id, {sql_str(u_title)}, {sql_str(u_desc)}, {u_order}, true)")
        sql_lines.append(f"    RETURNING id INTO v_unit_id;\n")

        for l in u.get("lessons", []):
            total_lessons += 1
            l_order = l["sort_order"]
            l_title = l["title"]
            l_obj = l.get("objectives", "")
            l_content = l.get("content", "")
            rag_kw = l.get("rag_keywords", f"الكيمياء, الثالث الثانوي, {l_title}")

            sql_lines.append(f"    -- Lesson {l_order}: {l_title}")
            sql_lines.append(f"    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)")
            sql_lines.append(f"    VALUES (v_unit_id, {sql_str(l_title)}, {sql_str(l_obj)}, {sql_str(l_content)}, {l_order}, true)")
            sql_lines.append(f"    RETURNING id INTO v_lesson_id;\n")

            for s in l.get("sections", []):
                sql_lines.append(f"    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)")
                sql_lines.append(f"    VALUES (v_lesson_id, {sql_str(s.get('type', 'concept'))}, {sql_str(s.get('title', ''))}, {sql_str(s.get('content', ''))}, {s.get('order', 1)}, true);")

            for ex in l.get("examples", []):
                sql_lines.append(f"    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)")
                sql_lines.append(f"    VALUES (v_lesson_id, {sql_str(ex.get('title', 'مثال محلول'))}, {sql_str(ex.get('problem', ''))}, {sql_str(ex.get('solution', ''))}, {sql_str(ex.get('explanation', ''))}, {sql_str(ex.get('difficulty', 'medium'))}, {ex.get('order', 1)}, true);")

            for q in l.get("exercises", []):
                sql_lines.append(f"    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)")
                sql_lines.append(f"    VALUES (v_lesson_id, {sql_str(q.get('type', 'multiple_choice'))}, {sql_str(q.get('question', ''))}, {json_str(q.get('choices'))}, {json_str(q.get('correct_answer'))}, {sql_str(q.get('explanation', ''))}, {sql_str(q.get('difficulty', 'medium'))}, {q.get('order', 1)}, true);")

            sql_lines.append(f"    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)")
            sql_lines.append(f"    VALUES (v_doc1_id, v_lesson_id, 1, {sql_str(l_content[:1500])}, {sql_str(rag_kw)}, 1);\n")

    # Part 2: Units 5 to 9 (26 lessons)
    sql_lines.append("    -- 4. Insert Part 2: مركبات النيتروجين العضوية، الكيمياء الحيوية، النفط، الصناعات الكيميائية، والكيمياء والبيئة")
    sql_lines.append("    INSERT INTO parts (grade_subject_id, part_number, title)")
    sql_lines.append("    VALUES (v_gs_id, 2, 'الجزء الثاني: مركبات النيتروجين العضوية، الكيمياء الحيوية، النفط، الصناعات الكيميائية، والكيمياء والبيئة')")
    sql_lines.append("    RETURNING id INTO v_part2_id;\n")

    sql_lines.append("    -- Register document for Part 2")
    sql_lines.append("    SELECT id INTO v_doc2_id FROM curriculum_documents WHERE file_url = 'كتب_الصف_الثالث_الثانوي/chemistry_12.pdf' AND part_id = v_part2_id;")
    sql_lines.append("    IF v_doc2_id IS NULL THEN")
    sql_lines.append("        INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)")
    sql_lines.append("        VALUES (v_grade_id, v_subj_id, v_part2_id, 'كتاب الكيمياء - الجزء الثاني (العضوية والحيوية والنفط والصناعة والبيئة)', 'كتب_الصف_الثالث_الثانوي/chemistry_12.pdf', true)")
    sql_lines.append("        RETURNING id INTO v_doc2_id;")
    sql_lines.append("    END IF;\n")

    for u in CHEMISTRY_12_PART2_UNITS:
        u_order = u["unit_order"]
        u_title = u["title"]
        u_desc = u.get("description", "")
        sql_lines.append(f"    -- Unit {u_order}: {u_title}")
        sql_lines.append(f"    INSERT INTO units (part_id, title, description, sort_order, is_published)")
        sql_lines.append(f"    VALUES (v_part2_id, {sql_str(u_title)}, {sql_str(u_desc)}, {u_order}, true)")
        sql_lines.append(f"    RETURNING id INTO v_unit_id;\n")

        for l in u.get("lessons", []):
            total_lessons += 1
            l_order = l["sort_order"]
            l_title = l["title"]
            l_obj = l.get("objectives", "")
            l_content = l.get("content", "")
            rag_kw = l.get("rag_keywords", f"الكيمياء, الثالث الثانوي, {l_title}")

            sql_lines.append(f"    -- Lesson {l_order}: {l_title}")
            sql_lines.append(f"    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)")
            sql_lines.append(f"    VALUES (v_unit_id, {sql_str(l_title)}, {sql_str(l_obj)}, {sql_str(l_content)}, {l_order}, true)")
            sql_lines.append(f"    RETURNING id INTO v_lesson_id;\n")

            for s in l.get("sections", []):
                sql_lines.append(f"    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)")
                sql_lines.append(f"    VALUES (v_lesson_id, {sql_str(s.get('type', 'concept'))}, {sql_str(s.get('title', ''))}, {sql_str(s.get('content', ''))}, {s.get('order', 1)}, true);")

            for ex in l.get("examples", []):
                sql_lines.append(f"    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)")
                sql_lines.append(f"    VALUES (v_lesson_id, {sql_str(ex.get('title', 'مثال محلول'))}, {sql_str(ex.get('problem', ''))}, {sql_str(ex.get('solution', ''))}, {sql_str(ex.get('explanation', ''))}, {sql_str(ex.get('difficulty', 'medium'))}, {ex.get('order', 1)}, true);")

            for q in l.get("exercises", []):
                sql_lines.append(f"    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)")
                sql_lines.append(f"    VALUES (v_lesson_id, {sql_str(q.get('type', 'multiple_choice'))}, {sql_str(q.get('question', ''))}, {json_str(q.get('choices'))}, {json_str(q.get('correct_answer'))}, {sql_str(q.get('explanation', ''))}, {sql_str(q.get('difficulty', 'medium'))}, {q.get('order', 1)}, true);")

            sql_lines.append(f"    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)")
            sql_lines.append(f"    VALUES (v_doc2_id, v_lesson_id, 1, {sql_str(l_content[:1500])}, {sql_str(rag_kw)}, 1);\n")

    sql_lines.append(f"    RAISE NOTICE 'Complete Grade 12 Chemistry ingestion ({total_lessons} lessons across 9 units) finished successfully!';")
    sql_lines.append("END $CHEM12_SEED$;")

    out_file = os.path.join(os.path.dirname(os.path.abspath(__file__)), "seed-complete-grade12-chemistry.sql")
    with open(out_file, "w", encoding="utf-8") as f:
        f.write("\n".join(sql_lines))

    print(f"Generated {out_file} successfully. Total lessons: {total_lessons}")

    # Now execute with psql
    print("Executing SQL seed via psql...")
    env = os.environ.copy()
    env["PGPASSWORD"] = "123456"
    res = subprocess.run(["psql", "-U", "postgres", "-d", "rafiq_ai", "-f", out_file], env=env, capture_output=True, text=True)
    print("STDOUT:", res.stdout)
    if res.stderr:
        print("STDERR:", res.stderr)
    if res.returncode == 0:
        print("Chemistry Database Seeding Completed Successfully!")
    else:
        print(f"Error seeding database: exit code {res.returncode}")
        sys.exit(1)

if __name__ == "__main__":
    generate_and_seed_chemistry()
