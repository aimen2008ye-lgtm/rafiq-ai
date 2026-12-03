# -*- coding: utf-8 -*-
"""
مولد ملف SQL المعتمد لإدخال وبناء المنهج الكامل لكتابي الرياضيات للصف التاسع الأساسي (الجزء الأول والجزء الثاني)
الجمهورية اليمنية - وزارة التربية والتعليم
"""

import json

# هيكل الوحدات والدروس المأخوذة من الفهرس الرسمي للكتابين
from populate_grade9_curriculum import CURRICULUM

def generate_sql():
    sql_lines = [
        "\\encoding UTF8",
        "BEGIN;",
        "",
        "-- جلب grade_subject_id للصف التاسع مادة الرياضيات",
        "DO $$",
        "DECLARE",
        "    v_grade_subject_id integer;",
        "    v_part1_id integer;",
        "    v_part2_id integer;",
        "    v_unit_id integer;",
        "    v_lesson_id integer;",
        "BEGIN",
        "    SELECT gs.id INTO v_grade_subject_id",
        "    FROM grade_subjects gs",
        "    JOIN grades g ON g.id = gs.grade_id",
        "    JOIN subjects s ON s.id = gs.subject_id",
        "    WHERE g.sort_order = 9 AND s.code = 'math';",
        "",
        "    SELECT id INTO v_part1_id FROM parts WHERE grade_subject_id = v_grade_subject_id AND part_number = 1;",
        "    SELECT id INTO v_part2_id FROM parts WHERE grade_subject_id = v_grade_subject_id AND part_number = 2;",
        ""
    ]

    for unit in CURRICULUM:
        part_var = "v_part1_id" if unit["part_number"] == 1 else "v_part2_id"
        u_title = unit["unit_title"].replace("'", "''")
        u_desc = unit["unit_desc"].replace("'", "''")
        u_order = unit["unit_order"]

        sql_lines.append(f"    -- ==========================================")
        sql_lines.append(f"    -- الوحدة: {u_title}")
        sql_lines.append(f"    -- ==========================================")
        sql_lines.append(f"    SELECT id INTO v_unit_id FROM units WHERE part_id = {part_var} AND sort_order = {u_order};")
        sql_lines.append(f"    IF v_unit_id IS NULL THEN")
        sql_lines.append(f"        INSERT INTO units (part_id, title, description, sort_order, is_published)")
        sql_lines.append(f"        VALUES ({part_var}, '{u_title}', '{u_desc}', {u_order}, true)")
        sql_lines.append(f"        RETURNING id INTO v_unit_id;")
        sql_lines.append(f"    ELSE")
        sql_lines.append(f"        UPDATE units SET title = '{u_title}', description = '{u_desc}', is_published = true WHERE id = v_unit_id;")
        sql_lines.append(f"    END IF;")
        sql_lines.append("")

        for lesson in unit["lessons"]:
            l_order = lesson["sort_order"]
            l_title = lesson["title"].replace("'", "''")
            l_obj = lesson["objectives"].replace("'", "''")
            l_content = lesson["content"].replace("'", "''")

            sql_lines.append(f"    -- الدرس: {l_title}")
            sql_lines.append(f"    SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = {l_order};")
            sql_lines.append(f"    IF v_lesson_id IS NULL THEN")
            sql_lines.append(f"        INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)")
            sql_lines.append(f"        VALUES (v_unit_id, '{l_title}', '{l_obj}', '{l_content}', {l_order}, true)")
            sql_lines.append(f"        RETURNING id INTO v_lesson_id;")
            sql_lines.append(f"    ELSE")
            sql_lines.append(f"        UPDATE lessons SET title = '{l_title}', learning_objectives = '{l_obj}', content = '{l_content}', is_published = true WHERE id = v_lesson_id;")
            sql_lines.append(f"    END IF;")
            sql_lines.append("")

            # Sections
            sql_lines.append(f"    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;")
            for sec in lesson.get("sections", []):
                s_type = sec["type"].replace("'", "''")
                s_title = sec["title"].replace("'", "''")
                s_content = sec["content"].replace("'", "''")
                s_order = sec["order"]
                sql_lines.append(f"    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, '{s_type}', '{s_title}', '{s_content}', {s_order}, true);")

            # Examples
            sql_lines.append(f"    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;")
            for ex in lesson.get("examples", []):
                e_title = ex["title"].replace("'", "''")
                e_prob = ex["problem"].replace("'", "''")
                e_sol = ex["solution"].replace("'", "''")
                e_exp = (ex.get("explanation") or "").replace("'", "''")
                e_diff = ex.get("difficulty", "medium")
                e_order = ex["order"]
                sql_lines.append(f"    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, '{e_title}', '{e_prob}', '{e_sol}', '{e_exp}', '{e_diff}', {e_order}, true);")

            # Exercises
            sql_lines.append(f"    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;")
            for exe in lesson.get("exercises", []):
                x_type = exe["type"]
                x_q = exe["question"].replace("'", "''")
                x_choices = ("'" + json.dumps(exe["choices"], ensure_ascii=False).replace("'", "''") + "'") if exe.get("choices") else "NULL"
                x_ans = "'" + json.dumps(exe["correct_answer"], ensure_ascii=False).replace("'", "''") + "'"
                x_exp = (exe.get("explanation") or "").replace("'", "''")
                x_diff = exe.get("difficulty", "medium")
                x_order = exe["order"]
                sql_lines.append(f"    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, '{x_type}', '{x_q}', {x_choices}, {x_ans}, '{x_exp}', '{x_diff}', {x_order}, true);")

            # Curriculum RAG chunk
            sql_lines.append(f"    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;")
            rag_chunk = f"الدرس: {l_title}\\nالأهداف: {l_obj}\\nالمحتوى: {l_content[:1000]}".replace("'", "''")
            sql_lines.append(f"    INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, '{rag_chunk}', '{l_title}');")
            sql_lines.append("")

    sql_lines.append("END $$;")
    sql_lines.append("COMMIT;")

    out_file = "scripts/seed-complete-grade9.sql"
    with open(out_file, "w", encoding="utf-8") as f:
        f.write("\n".join(sql_lines))
    print(f"Successfully generated {out_file} ({len(sql_lines)} lines).")

if __name__ == "__main__":
    generate_sql()
