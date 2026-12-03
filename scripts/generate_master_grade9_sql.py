# -*- coding: utf-8 -*-
"""
Master Builder script to generate seed-complete-grade9-all.sql
Covering all 9 subjects of Grade 9, both parts (الجزء الأول والجزء الثاني),
and all 15 PDF textbooks in 'كتب_الصف_التاسع/'.
"""

import sys
import os
import json

# Ensure scripts dir is on sys.path
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

import populate_grade9_science as sci_module
import populate_grade9_curriculum as math_module
import curriculum_definitions_all_g9 as other_modules

# Import Arabic from previous definition
from build_complete_grade9_curriculum import ARABIC_CURRICULUM

def sql_str(s):
    if s is None:
        return "NULL"
    return "'" + str(s).replace("'", "''") + "'"

def json_str(obj):
    if obj is None:
        return "NULL"
    s = json.dumps(obj, ensure_ascii=False)
    return "'" + s.replace("'", "''") + "'::jsonb"

# -----------------------------------------------------------------------------
# 1. Format Math Curriculum
# -----------------------------------------------------------------------------
# Math Lesson 1 to prepend if missing from Unit 1
MATH_LESSON_1 = {
    "sort_order": 1,
    "title": "طرق التعبير عن المجموعة (السرد والصفة المميزة)",
    "objectives": "أن يتعرف الطالب على مفهوم المجموعة، وطرق التعبير عنها: طريقة السرد، وطريقة الصفة المميزة (لفظياً ورمزياً).",
    "content": "# طرق التعبير عن المجموعة\n\n## 1. مفهوم المجموعة:\nالمجموعة هي تجمع من الأشياء المعرفة جيداً، ولها صفة مشتركة تميزها تماماً، وتسمى هذه الأشياء عناصر المجموعة.\n\n## 2. طرق التعبير عن المجموعة:\n### أ) طريقة السرد (حصر العناصر):\nكتابة جميع عناصر المجموعة داخل قوسين معقوفين { } مع الفصل بينها بفواصل دون تكرار العنصر، وبأي ترتيب.\n- مثال: س = {٢، ٤، ٦، ٨}.\n\n### ب) طريقة الصفة المميزة:\nوصف الخاصية المشتركة التي تميز عناصر المجموعة:\n- **أسلوب لفظي:** س = مجموعة الأعداد الزوجية الأصغر من ١٠.\n- **أسلوب رمزي:** س = {أ : أ عدد زوجي موجب، أ < ١٠}، والرمز (:) يُقرأ «حيث».",
    "sections": [
        {"type": "concept", "title": "مفهوم المجموعة", "content": "المجموعة تجمع من العناصر المحددة تحديداً تاماً لا لبس فيه.", "order": 1},
        {"type": "rule", "title": "طرق التعبير", "content": "طريقة السرد تذكر العناصر نفسها، وطريقة الصفة المميزة تصف الخاصية المشتركة لفظياً أو رمزياً.", "order": 2}
    ],
    "examples": [
        {"title": "التعبير بالصفة المميزة", "problem": "اكتب المجموعة س = {١، ٣، ٥، ٧، ٩} بالصفة المميزة رمزياً.", "solution": "س = {أ : أ عدد فردي، ٠ < أ < ١٠}.", "explanation": "حددنا الخاصية المشتركة وهي أنها أعداد فردية بين 0 و 10.", "difficulty": "easy", "order": 1}
    ],
    "exercises": [
        {"type": "multiple_choice", "question": "أي من المجموعات التالية مكتوبة بطريقة السرد؟", "choices": ["{٢، ٤، ٦}", "{أ : أ عدد زوجي}", "مجموعة الألوان", "{س : س حرف من حروف كلمة يمن}"], "correct_answer": "{٢، ٤، ٦}", "explanation": "طريقة السرد هي ذكر العناصر نفسها محصورة بين قوسي مجموعة ومفصولة بفواصل.", "difficulty": "easy", "order": 1}
    ],
    "rag_keywords": "الرياضيات, الصف التاسع, المجموعات, طريقة السرد, الصفة المميزة"
}

def get_math_data():
    part1_units = []
    part2_units = []
    
    for item in math_module.CURRICULUM:
        pnum = item["part_number"]
        u_order = item["unit_order"]
        u_title = item["unit_title"]
        u_desc = item.get("unit_desc", "")
        lessons = []
        
        # If Unit 1, ensure Lesson 1 is present
        if pnum == 1 and u_order == 1:
            lessons.append(MATH_LESSON_1)
            
        for l in item["lessons"]:
            # normalize lesson dict
            ex_list = []
            for ex in l.get("examples", []):
                ex_list.append({
                    "title": ex.get("title", "مثال"),
                    "problem": ex.get("problem", ""),
                    "solution": ex.get("solution", ""),
                    "explanation": ex.get("explanation", ""),
                    "difficulty": ex.get("difficulty", "medium"),
                    "order": ex.get("order", 1)
                })
            q_list = []
            for q in l.get("exercises", []):
                q_list.append({
                    "type": q.get("type", "multiple_choice"),
                    "question": q.get("question", ""),
                    "choices": q.get("choices"),
                    "correct_answer": q.get("correct_answer"),
                    "explanation": q.get("explanation", ""),
                    "difficulty": q.get("difficulty", "medium"),
                    "order": q.get("order", 1)
                })
            lessons.append({
                "sort_order": l.get("sort_order"),
                "title": l.get("title"),
                "objectives": l.get("objectives"),
                "content": l.get("content"),
                "sections": l.get("sections", []),
                "examples": ex_list,
                "exercises": q_list,
                "rag_keywords": f"الرياضيات, الصف التاسع, {u_title}, {l.get('title')}"
            })
            
        unit_obj = {
            "unit_order": u_order,
            "title": u_title,
            "description": u_desc,
            "lessons": lessons
        }
        if pnum == 1:
            part1_units.append(unit_obj)
        else:
            part2_units.append(unit_obj)
            
    return [
        {
            "part_number": 1,
            "part_title": "الجزء الأول",
            "book_file": "math_9_1.pdf",
            "doc_title": "كتاب الرياضيات - الجزء الأول",
            "units": part1_units
        },
        {
            "part_number": 2,
            "part_title": "الجزء الثاني",
            "book_file": "math_9_2.pdf",
            "doc_title": "كتاب الرياضيات - الجزء الثاني",
            "units": part2_units
        }
    ]

# -----------------------------------------------------------------------------
# 2. Format Science Curriculum
# -----------------------------------------------------------------------------
def get_science_data():
    def transform_units(raw_units):
        res = []
        for u in raw_units:
            lessons = []
            for l in u["lessons"]:
                secs = []
                for s in l.get("sections", []):
                    # each section in sci is a tuple: (type, title, content)
                    secs.append({
                        "type": s[0],
                        "title": s[1],
                        "content": s[2],
                        "order": len(secs) + 1
                    })
                ex_list = []
                if "example" in l and l["example"]:
                    ex = l["example"]
                    ex_list.append({
                        "title": ex.get("title", "مثال محلول"),
                        "problem": ex.get("problem", ""),
                        "solution": ex.get("solution", ""),
                        "explanation": ex.get("explanation", ""),
                        "difficulty": "medium",
                        "order": 1
                    })
                q_list = []
                if "exercise" in l and l["exercise"]:
                    q = l["exercise"]
                    # choices in sci is list of dicts: [{"id": "أ", "text": "..."}]
                    choices_text = [f"{c['id']}) {c['text']}" for c in q.get("choices", [])] if q.get("choices") else None
                    q_list.append({
                        "type": "multiple_choice",
                        "question": q.get("question", ""),
                        "choices": choices_text,
                        "correct_answer": q.get("correct", ""),
                        "explanation": q.get("explanation", ""),
                        "difficulty": "easy",
                        "order": 1
                    })
                lessons.append({
                    "sort_order": l.get("order"),
                    "title": l.get("title"),
                    "objectives": l.get("objectives"),
                    "content": l.get("content"),
                    "sections": secs,
                    "examples": ex_list,
                    "exercises": q_list,
                    "rag_keywords": l.get("chunk", f"العلوم, الصف التاسع, {l.get('title')}")
                })
            res.append({
                "unit_order": u["unit_order"],
                "title": u["title"],
                "description": f"الوحدة {u['unit_order']}: {u['title']}",
                "lessons": lessons
            })
        return res

    return [
        {
            "part_number": 1,
            "part_title": "العلوم - الجزء الأول",
            "book_file": "science_9_1.pdf",
            "doc_title": "كتاب العلوم - الجزء الأول",
            "units": transform_units(sci_module.PART_1_UNITS)
        },
        {
            "part_number": 2,
            "part_title": "العلوم - الجزء الثاني",
            "book_file": "science_9_2.pdf",
            "doc_title": "كتاب العلوم - الجزء الثاني",
            "units": transform_units(sci_module.PART_2_UNITS)
        }
    ]

# -----------------------------------------------------------------------------
# Generate SQL
# -----------------------------------------------------------------------------
def generate_sql():
    math_data = get_math_data()
    science_data = get_science_data()
    arabic_data = ARABIC_CURRICULUM
    english_data = other_modules.ENGLISH_CURRICULUM
    quran_data = other_modules.QURAN_CURRICULUM
    islamic_data = other_modules.ISLAMIC_CURRICULUM
    history_data = other_modules.HISTORY_CURRICULUM
    geography_data = other_modules.GEOGRAPHY_CURRICULUM
    national_edu_data = other_modules.NATIONAL_EDU_CURRICULUM

    ALL_SUBJECTS = [
        {"code": "math", "name": "الرياضيات", "parts": math_data},
        {"code": "science", "name": "العلوم", "parts": science_data},
        {"code": "arabic", "name": "اللغة العربية", "parts": arabic_data},
        {"code": "english", "name": "اللغة الإنجليزية", "parts": english_data},
        {"code": "quran", "name": "القرآن الكريم وعلومه", "parts": quran_data},
        {"code": "islamic", "name": "التربية الإسلامية", "parts": islamic_data},
        {"code": "history", "name": "التاريخ", "parts": history_data},
        {"code": "geography", "name": "الجغرافيا", "parts": geography_data},
        {"code": "national_edu", "name": "التربية الوطنية", "parts": national_edu_data},
    ]

    sql_lines = []
    sql_lines.append("-- ===========================================================================")
    sql_lines.append("-- Complete Grade 9 Curriculum Ingestion Seed for Rafiq AI Platform")
    sql_lines.append("-- Covers all 9 subjects, both parts (1 & 2), and all 15 textbooks in كتب_الصف_التاسع/")
    sql_lines.append("-- Fully idempotent and transactional")
    sql_lines.append("-- ===========================================================================")
    sql_lines.append("\\encoding UTF8\n")
    sql_lines.append("DO $$\nDECLARE")
    sql_lines.append("    v_grade_id integer;")
    sql_lines.append("    v_subj_id integer;")
    sql_lines.append("    v_gs_id integer;")
    sql_lines.append("    v_part_id integer;")
    sql_lines.append("    v_unit_id integer;")
    sql_lines.append("    v_lesson_id integer;")
    sql_lines.append("    v_doc_id integer;")
    sql_lines.append("    v_doc2_id integer;")
    sql_lines.append("BEGIN")
    sql_lines.append("    -- 1. Identify Grade 9")
    sql_lines.append("    SELECT id INTO v_grade_id FROM grades WHERE sort_order = 9;")
    sql_lines.append("    IF v_grade_id IS NULL THEN")
    sql_lines.append("        RAISE EXCEPTION 'Grade 9 not found in grades table.';")
    sql_lines.append("    END IF;\n")

    for subj in ALL_SUBJECTS:
        code = subj["code"]
        name = subj["name"]
        parts = subj["parts"]

        sql_lines.append(f"    -- =======================================================================")
        sql_lines.append(f"    -- SUBJECT: {name} ({code})")
        sql_lines.append(f"    -- =======================================================================")
        sql_lines.append(f"    SELECT id INTO v_subj_id FROM subjects WHERE code = {sql_str(code)};")
        sql_lines.append(f"    IF v_subj_id IS NULL THEN")
        sql_lines.append(f"        RAISE EXCEPTION 'Subject {code} not found in subjects table.';")
        sql_lines.append(f"    END IF;")
        sql_lines.append(f"    -- Upsert grade_subjects")
        sql_lines.append(f"    INSERT INTO grade_subjects (grade_id, subject_id)")
        sql_lines.append(f"    VALUES (v_grade_id, v_subj_id)")
        sql_lines.append(f"    ON CONFLICT (grade_id, subject_id) DO UPDATE SET grade_id = EXCLUDED.grade_id")
        sql_lines.append(f"    RETURNING id INTO v_gs_id;\n")

        for part in parts:
            pnum = part["part_number"]
            ptitle = part["part_title"]
            bfile = part.get("book_file")
            dtitle = part.get("doc_title", f"{name} - {ptitle}")
            units = part.get("units", [])

            sql_lines.append(f"    -- Part {pnum}: {ptitle}")
            sql_lines.append(f"    INSERT INTO parts (grade_subject_id, part_number, title)")
            sql_lines.append(f"    VALUES (v_gs_id, {pnum}, {sql_str(ptitle)})")
            sql_lines.append(f"    ON CONFLICT (grade_subject_id, part_number) DO UPDATE SET title = EXCLUDED.title")
            sql_lines.append(f"    RETURNING id INTO v_part_id;\n")

            # Register document(s)
            file_path = f"كتب_الصف_التاسع/{bfile}"
            sql_lines.append(f"    -- Register primary document: {bfile}")
            sql_lines.append(f"    SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = {sql_str(file_path)} AND part_id = v_part_id;")
            sql_lines.append(f"    IF v_doc_id IS NULL THEN")
            sql_lines.append(f"        INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)")
            sql_lines.append(f"        VALUES (v_grade_id, v_subj_id, v_part_id, {sql_str(dtitle)}, {sql_str(file_path)}, true)")
            sql_lines.append(f"        RETURNING id INTO v_doc_id;")
            sql_lines.append(f"    ELSE")
            sql_lines.append(f"        UPDATE curriculum_documents SET title = {sql_str(dtitle)}, processed = true WHERE id = v_doc_id;")
            sql_lines.append(f"    END IF;\n")

            # For English, also register Workbook
            if "book_file_wb" in part and part["book_file_wb"]:
                wb_file = part["book_file_wb"]
                wb_title = part["doc_title_wb"]
                wb_path = f"كتب_الصف_التاسع/{wb_file}"
                sql_lines.append(f"    -- Register workbook document: {wb_file}")
                sql_lines.append(f"    SELECT id INTO v_doc2_id FROM curriculum_documents WHERE file_url = {sql_str(wb_path)} AND part_id = v_part_id;")
                sql_lines.append(f"    IF v_doc2_id IS NULL THEN")
                sql_lines.append(f"        INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)")
                sql_lines.append(f"        VALUES (v_grade_id, v_subj_id, v_part_id, {sql_str(wb_title)}, {sql_str(wb_path)}, true)")
                sql_lines.append(f"        RETURNING id INTO v_doc2_id;")
                sql_lines.append(f"    ELSE")
                sql_lines.append(f"        UPDATE curriculum_documents SET title = {sql_str(wb_title)}, processed = true WHERE id = v_doc2_id;")
                sql_lines.append(f"    END IF;\n")

            # Iterate Units
            for u in units:
                u_order = u["unit_order"]
                u_title = u["title"]
                u_desc = u.get("description", "")
                sql_lines.append(f"    -- Unit {u_order}: {u_title}")
                sql_lines.append(f"    INSERT INTO units (part_id, title, description, sort_order, is_published)")
                sql_lines.append(f"    VALUES (v_part_id, {sql_str(u_title)}, {sql_str(u_desc)}, {u_order}, true)")
                sql_lines.append(f"    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true")
                sql_lines.append(f"    RETURNING id INTO v_unit_id;\n")

                # Iterate Lessons
                for l in u.get("lessons", []):
                    l_order = l["sort_order"]
                    l_title = l["title"]
                    l_obj = l.get("objectives", "")
                    l_content = l.get("content", "")
                    rag_kw = l.get("rag_keywords", f"{name}, الصف التاسع, {l_title}")

                    sql_lines.append(f"    -- Lesson {l_order}: {l_title}")
                    sql_lines.append(f"    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)")
                    sql_lines.append(f"    VALUES (v_unit_id, {sql_str(l_title)}, {sql_str(l_obj)}, {sql_str(l_content)}, {l_order}, true)")
                    sql_lines.append(f"    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true")
                    sql_lines.append(f"    RETURNING id INTO v_lesson_id;")

                    # Clean previous child items for idempotency
                    sql_lines.append(f"    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;")
                    sql_lines.append(f"    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;")
                    sql_lines.append(f"    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;")
                    sql_lines.append(f"    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;")

                    # Insert Sections
                    for s in l.get("sections", []):
                        s_type = s.get("type", "concept")
                        s_title = s.get("title", "")
                        s_content = s.get("content", "")
                        s_order = s.get("order", 1)
                        sql_lines.append(f"    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)")
                        sql_lines.append(f"    VALUES (v_lesson_id, {sql_str(s_type)}, {sql_str(s_title)}, {sql_str(s_content)}, {s_order}, true);")

                    # Insert Examples
                    for ex in l.get("examples", []):
                        ex_title = ex.get("title", "مثال محلول")
                        ex_prob = ex.get("problem", "")
                        ex_sol = ex.get("solution", "")
                        ex_exp = ex.get("explanation", "")
                        ex_diff = ex.get("difficulty", "medium")
                        ex_order = ex.get("order", 1)
                        sql_lines.append(f"    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)")
                        sql_lines.append(f"    VALUES (v_lesson_id, {sql_str(ex_title)}, {sql_str(ex_prob)}, {sql_str(ex_sol)}, {sql_str(ex_exp)}, {sql_str(ex_diff)}, {ex_order}, true);")

                    # Insert Exercises
                    for q in l.get("exercises", []):
                        q_type = q.get("type", "multiple_choice")
                        q_text = q.get("question", "")
                        q_choices = q.get("choices")
                        q_ans = q.get("correct_answer")
                        q_exp = q.get("explanation", "")
                        q_diff = q.get("difficulty", "medium")
                        q_order = q.get("order", 1)
                        sql_lines.append(f"    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)")
                        sql_lines.append(f"    VALUES (v_lesson_id, {sql_str(q_type)}, {sql_str(q_text)}, {json_str(q_choices)}, {json_str(q_ans)}, {sql_str(q_exp)}, {sql_str(q_diff)}, {q_order}, true);")

                    # Insert RAG chunk
                    sql_lines.append(f"    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)")
                    sql_lines.append(f"    VALUES (v_doc_id, v_lesson_id, 1, {sql_str(l_content[:1500])}, {sql_str(rag_kw)}, 1);\n")

    sql_lines.append("    RAISE NOTICE 'Grade 9 complete curriculum ingestion finished successfully!';")
    sql_lines.append("END $$;")

    output_path = os.path.join(os.path.dirname(os.path.abspath(__file__)), "seed-complete-grade9-all.sql")
    with open(output_path, "w", encoding="utf-8") as f:
        f.write("\n".join(sql_lines))

    print(f"Generated SQL file at: {output_path}")
    print(f"Total lines: {len(sql_lines)}")

if __name__ == "__main__":
    generate_sql()
