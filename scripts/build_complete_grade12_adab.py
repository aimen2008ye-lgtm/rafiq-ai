# -*- coding: utf-8 -*-
"""
Build and Seed Complete Grade 12 Adab, Texts & Criticism Curriculum
Textbook: كتب_الصف_الثالث_الثانوي/adab_12.pdf (128 pages)
4 Units, 21 Lessons, All Sections, Examples, Exercises, and RAG Chunks.
"""

import sys
import os
import json
import subprocess

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from grade12_adab_data import ADAB_12_UNITS

def sql_str(s):
    if s is None:
        return "NULL"
    return "'" + str(s).replace("'", "''") + "'"

def json_str(obj):
    if obj is None:
        return "NULL"
    s = json.dumps(obj, ensure_ascii=False)
    return "'" + s.replace("'", "''") + "'::jsonb"

def generate_and_seed_adab():
    sql_lines = []
    sql_lines.append("-- ============================================================================")
    sql_lines.append("-- COMPLETE GRADE 12 ADAB & TEXTS & CRITICISM SEED (21 Lessons across 4 Units)")
    sql_lines.append("-- Extracted directly from official Yemeni textbook 'adab_12.pdf' (128 pages)")
    sql_lines.append("-- ============================================================================\n")
    sql_lines.append("DO $ADAB12_SEED$")
    sql_lines.append("DECLARE")
    sql_lines.append("    v_grade_id integer;")
    sql_lines.append("    v_subj_id integer;")
    sql_lines.append("    v_gs_id integer;")
    sql_lines.append("    v_part_id integer;")
    sql_lines.append("    v_unit_id integer;")
    sql_lines.append("    v_lesson_id integer;")
    sql_lines.append("    v_doc_id integer;")
    sql_lines.append("BEGIN")
    sql_lines.append("    -- 1. Identify Grade 12 and Subject nosos")
    sql_lines.append("    SELECT id INTO v_grade_id FROM grades WHERE sort_order = 12;")
    sql_lines.append("    IF v_grade_id IS NULL THEN")
    sql_lines.append("        RAISE EXCEPTION 'Grade 12 not found in grades table.';")
    sql_lines.append("    END IF;")
    sql_lines.append("    SELECT id INTO v_subj_id FROM subjects WHERE code = 'nosos';")
    sql_lines.append("    IF v_subj_id IS NULL THEN")
    sql_lines.append("        RAISE EXCEPTION 'Subject nosos not found in subjects table.';")
    sql_lines.append("    END IF;\n")

    sql_lines.append("    -- 2. Upsert grade_subjects")
    sql_lines.append("    INSERT INTO grade_subjects (grade_id, subject_id)")
    sql_lines.append("    VALUES (v_grade_id, v_subj_id)")
    sql_lines.append("    ON CONFLICT (grade_id, subject_id) DO UPDATE SET grade_id = EXCLUDED.grade_id")
    sql_lines.append("    RETURNING id INTO v_gs_id;\n")

    # Clean previous nosos parts to ensure clean match with 4 units
    sql_lines.append("    -- Delete previous parts for clean sync")
    sql_lines.append("    DELETE FROM parts WHERE grade_subject_id = v_gs_id;\n")

    # Single Part: كتاب الأدب والنصوص وقضايا النقد (الصف الثالث الثانوي)
    sql_lines.append("    -- 3. Insert Single Part: كتاب الأدب والنصوص وقضايا النقد (الصف الثالث الثانوي)")
    sql_lines.append("    INSERT INTO parts (grade_subject_id, part_number, title)")
    sql_lines.append("    VALUES (v_gs_id, 1, 'كتاب الأدب والنصوص وقضايا النقد (الصف الثالث الثانوي)')")
    sql_lines.append("    RETURNING id INTO v_part_id;\n")

    # Register document in curriculum_documents
    sql_lines.append("    -- Register PDF document in curriculum_documents")
    sql_lines.append("    SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'كتب_الصف_الثالث_الثانوي/adab_12.pdf';")
    sql_lines.append("    IF v_doc_id IS NULL THEN")
    sql_lines.append("        INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)")
    sql_lines.append("        VALUES (v_grade_id, v_subj_id, v_part_id, 'كتاب الأدب والنصوص وقضايا النقد (الصف الثالث الثانوي)', 'كتب_الصف_الثالث_الثانوي/adab_12.pdf', true)")
    sql_lines.append("        RETURNING id INTO v_doc_id;")
    sql_lines.append("    ELSE")
    sql_lines.append("        UPDATE curriculum_documents SET grade_id = v_grade_id, subject_id = v_subj_id, part_id = v_part_id, title = 'كتاب الأدب والنصوص وقضايا النقد (الصف الثالث الثانوي)', processed = true WHERE id = v_doc_id;")
    sql_lines.append("    END IF;\n")

    # Insert Units and Lessons
    total_lessons = 0
    for unit in ADAB_12_UNITS:
        u_num = unit["unit_number"]
        u_title = sql_str(unit["title"])
        u_desc = sql_str(unit.get("description", ""))

        sql_lines.append(f"    -- ==================================================================")
        sql_lines.append(f"    -- Unit {u_num}: {unit['title']}")
        sql_lines.append(f"    -- ==================================================================")
        sql_lines.append(f"    INSERT INTO units (part_id, title, description, sort_order, is_published)")
        sql_lines.append(f"    VALUES (v_part_id, {u_title}, {u_desc}, {u_num}, true)")
        sql_lines.append(f"    RETURNING id INTO v_unit_id;\n")

        for lesson in unit["lessons"]:
            total_lessons += 1
            l_num = lesson["lesson_number"]
            l_title = sql_str(lesson["title"])
            objectives_text = "\n".join("- " + str(obj) for obj in lesson.get("objectives", []))
            l_obj = sql_str(objectives_text)
            l_content = sql_str(lesson.get("content", ""))

            sql_lines.append(f"    -- Lesson {l_num}: {lesson['title']}")
            sql_lines.append(f"    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)")
            sql_lines.append(f"    VALUES (v_unit_id, {l_title}, {l_obj}, {l_content}, {l_num}, true)")
            sql_lines.append(f"    RETURNING id INTO v_lesson_id;\n")

            # Sections
            s_order = 0
            for sec in lesson.get("sections", []):
                s_order += 1
                sec_type = sql_str(sec.get("type", "concept"))
                sec_title = sql_str(sec.get("title", ""))
                sec_content = sql_str(sec.get("content", ""))
                sql_lines.append(f"    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)")
                sql_lines.append(f"    VALUES (v_lesson_id, {sec_type}, {sec_title}, {sec_content}, {s_order}, true);")

            # Example / Model Analysis
            ex = lesson.get("example")
            if ex:
                ex_title = sql_str(ex.get("title", "تحليل أدبي وتطبيقي نموذجي"))
                ex_prob = sql_str(ex.get("problem", ""))
                ex_sol = sql_str(ex.get("solution", ""))
                ex_expl = sql_str(ex.get("explanation", ""))
                sql_lines.append(f"    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)")
                sql_lines.append(f"    VALUES (v_lesson_id, {ex_title}, {ex_prob}, {ex_sol}, {ex_expl}, 'medium', 1, true);")

            # Exercise
            quiz = lesson.get("exercise")
            if quiz:
                q_text = sql_str(quiz["question"])
                options_dict = {
                    "أ": quiz["option_a"],
                    "ب": quiz["option_b"],
                    "ج": quiz["option_c"],
                    "د": quiz["option_d"]
                }
                opt_json = json_str(options_dict)
                ans_json = json_str(quiz["correct_answer"])
                expl = sql_str(quiz.get("explanation", ""))
                diff = sql_str(quiz.get("difficulty", "medium"))

                sql_lines.append(f"    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)")
                sql_lines.append(f"    VALUES (v_lesson_id, 'multiple_choice', {q_text}, {opt_json}, {ans_json}, {expl}, {diff}, 1, true);")

            # RAG Chunk
            chunk = lesson.get("chunk")
            if chunk:
                c_content = sql_str(chunk.get("content", ""))
                c_keywords = sql_str(chunk.get("keywords", ""))
                c_page = chunk.get("page", 1)
                sql_lines.append(f"    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)")
                sql_lines.append(f"    VALUES (v_doc_id, v_lesson_id, 1, {c_content}, {c_keywords}, {c_page});\n")

    sql_lines.append(f"    RAISE NOTICE 'Successfully seeded Complete Grade 12 Adab with {total_lessons} lessons!';")
    sql_lines.append("END $ADAB12_SEED$;\n")

    sql_file = os.path.join(os.path.dirname(__file__), "seed-complete-grade12-adab.sql")
    with open(sql_file, "w", encoding="utf-8") as f:
        f.write("\n".join(sql_lines))

    print(f"Generated {sql_file} with {total_lessons} lessons.")

    # Execute SQL via psql
    env = os.environ.copy()
    env["PGPASSWORD"] = "123456"
    cmd = [
        r"C:\Program Files\PostgreSQL\18\bin\psql.exe",
        "-U", "postgres",
        "-d", "rafiq_ai",
        "-f", sql_file
    ]
    print("Executing SQL in PostgreSQL...")
    res = subprocess.run(cmd, env=env, capture_output=True, text=True)
    if res.returncode != 0:
        print("Error executing SQL:", res.stderr)
        raise RuntimeError(f"psql failed: {res.stderr}")
    else:
        print("Execution successful!")
        print(res.stdout)

if __name__ == "__main__":
    generate_and_seed_adab()
