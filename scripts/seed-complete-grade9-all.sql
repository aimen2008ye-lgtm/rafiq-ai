-- ===========================================================================
-- Complete Grade 9 Curriculum Ingestion Seed for Rafiq AI Platform
-- Covers all 9 subjects, both parts (1 & 2), and all 15 textbooks in كتب_الصف_التاسع/
-- Fully idempotent and transactional
-- ===========================================================================
\encoding UTF8

DO $$
DECLARE
    v_grade_id integer;
    v_subj_id integer;
    v_gs_id integer;
    v_part_id integer;
    v_unit_id integer;
    v_lesson_id integer;
    v_doc_id integer;
    v_doc2_id integer;
BEGIN
    -- 1. Identify Grade 9
    SELECT id INTO v_grade_id FROM grades WHERE sort_order = 9;
    IF v_grade_id IS NULL THEN
        RAISE EXCEPTION 'Grade 9 not found in grades table.';
    END IF;

    -- =======================================================================
    -- SUBJECT: الرياضيات (math)
    -- =======================================================================
    SELECT id INTO v_subj_id FROM subjects WHERE code = 'math';
    IF v_subj_id IS NULL THEN
        RAISE EXCEPTION 'Subject math not found in subjects table.';
    END IF;
    -- Upsert grade_subjects
    INSERT INTO grade_subjects (grade_id, subject_id)
    VALUES (v_grade_id, v_subj_id)
    ON CONFLICT (grade_id, subject_id) DO UPDATE SET grade_id = EXCLUDED.grade_id
    RETURNING id INTO v_gs_id;

    -- Part 1: الجزء الأول
    INSERT INTO parts (grade_subject_id, part_number, title)
    VALUES (v_gs_id, 1, 'الجزء الأول')
    ON CONFLICT (grade_subject_id, part_number) DO UPDATE SET title = EXCLUDED.title
    RETURNING id INTO v_part_id;

    -- Register primary document: math_9_1.pdf
    SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'كتب_الصف_التاسع/math_9_1.pdf' AND part_id = v_part_id;
    IF v_doc_id IS NULL THEN
        INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
        VALUES (v_grade_id, v_subj_id, v_part_id, 'كتاب الرياضيات - الجزء الأول', 'كتب_الصف_التاسع/math_9_1.pdf', true)
        RETURNING id INTO v_doc_id;
    ELSE
        UPDATE curriculum_documents SET title = 'كتاب الرياضيات - الجزء الأول', processed = true WHERE id = v_doc_id;
    END IF;

    -- Unit 1: المجموعات والعلاقات
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'المجموعات والعلاقات', 'دراسة التعبير عن المجموعات، العمليات على المجموعات (الفرق والمتممة)، العلاقات (المتعدية والتكافؤ)، والتطبيق والتطبيق الخطي ومجموعة الأعداد الحقيقية.', 1, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: طرق التعبير عن المجموعة (السرد والصفة المميزة)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'طرق التعبير عن المجموعة (السرد والصفة المميزة)', 'أن يتعرف الطالب على مفهوم المجموعة، وطرق التعبير عنها: طريقة السرد، وطريقة الصفة المميزة (لفظياً ورمزياً).', '# طرق التعبير عن المجموعة

## 1. مفهوم المجموعة:
المجموعة هي تجمع من الأشياء المعرفة جيداً، ولها صفة مشتركة تميزها تماماً، وتسمى هذه الأشياء عناصر المجموعة.

## 2. طرق التعبير عن المجموعة:
### أ) طريقة السرد (حصر العناصر):
كتابة جميع عناصر المجموعة داخل قوسين معقوفين { } مع الفصل بينها بفواصل دون تكرار العنصر، وبأي ترتيب.
- مثال: س = {٢، ٤، ٦، ٨}.

### ب) طريقة الصفة المميزة:
وصف الخاصية المشتركة التي تميز عناصر المجموعة:
- **أسلوب لفظي:** س = مجموعة الأعداد الزوجية الأصغر من ١٠.
- **أسلوب رمزي:** س = {أ : أ عدد زوجي موجب، أ < ١٠}، والرمز (:) يُقرأ «حيث».', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'concept', 'مفهوم المجموعة', 'المجموعة تجمع من العناصر المحددة تحديداً تاماً لا لبس فيه.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'طرق التعبير', 'طريقة السرد تذكر العناصر نفسها، وطريقة الصفة المميزة تصف الخاصية المشتركة لفظياً أو رمزياً.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'التعبير بالصفة المميزة', 'اكتب المجموعة س = {١، ٣، ٥، ٧، ٩} بالصفة المميزة رمزياً.', 'س = {أ : أ عدد فردي، ٠ < أ < ١٠}.', 'حددنا الخاصية المشتركة وهي أنها أعداد فردية بين 0 و 10.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'أي من المجموعات التالية مكتوبة بطريقة السرد؟', '["{٢، ٤، ٦}", "{أ : أ عدد زوجي}", "مجموعة الألوان", "{س : س حرف من حروف كلمة يمن}"]'::jsonb, '"{٢، ٤، ٦}"'::jsonb, 'طريقة السرد هي ذكر العناصر نفسها محصورة بين قوسي مجموعة ومفصولة بفواصل.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# طرق التعبير عن المجموعة

## 1. مفهوم المجموعة:
المجموعة هي تجمع من الأشياء المعرفة جيداً، ولها صفة مشتركة تميزها تماماً، وتسمى هذه الأشياء عناصر المجموعة.

## 2. طرق التعبير عن المجموعة:
### أ) طريقة السرد (حصر العناصر):
كتابة جميع عناصر المجموعة داخل قوسين معقوفين { } مع الفصل بينها بفواصل دون تكرار العنصر، وبأي ترتيب.
- مثال: س = {٢، ٤، ٦، ٨}.

### ب) طريقة الصفة المميزة:
وصف الخاصية المشتركة التي تميز عناصر المجموعة:
- **أسلوب لفظي:** س = مجموعة الأعداد الزوجية الأصغر من ١٠.
- **أسلوب رمزي:** س = {أ : أ عدد زوجي موجب، أ < ١٠}، والرمز (:) يُقرأ «حيث».', 'الرياضيات, الصف التاسع, المجموعات, طريقة السرد, الصفة المميزة', 1);

    -- Lesson 2: مجموعة الفرق والمجموعة المتممة
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'مجموعة الفرق والمجموعة المتممة', 'أن يتعرف الطالب على مفهوم فرق مجموعتين ومتممة مجموعة بالنسبة لمجموعة شاملة، وأن يمثل ذلك بأشكال فن، وأن يحل مسائل متنوعة عليها.', '# مجموعة الفرق والمجموعة المتممة

## أولاً: مجموعة الفرق (س - ص)
مجموعة الفرق بين المجموعتين س و ص (وتُقرأ «س فرق ص») هي مجموعة العناصر التي تنتمي إلى المجموعة س ولا تنتمي إلى المجموعة ص.
- **رمزياً:** س - ص = {أ : أ ∈ س ، أ ∉ ص}
- وبالمثل: ص - س = {ب : ب ∈ ص ، ب ∉ س}

### مثال توضيحي:
إذا كانت س = {١، ٢، ٣، ٤} ، ص = {٣، ٤، ٥، ٦}
- س - ص = {١، ٢}
- ص - س = {٥، ٦}
نلاحظ أن: س - ص ≠ ص - س (عملية الفرق ليست إبدالية).

---

## ثانياً: المجموعة المتممة (سَ)
إذا كانت ش هي المجموعة الشاملة، وكانت س مجموعة جزئية منها (س ⊆ ش)، فإن متممة المجموعة س (ويرمز لها بالرمز سَ) هي مجموعة العناصر التي تنتمي إلى ش ولا تنتمي إلى س.
- **أي أن:** سَ = ش - س = {أ : أ ∈ ش ، أ ∉ س}

### خواص المتممة:
1. س ∪ سَ = ش
2. س ∩ سَ = ∅
3. (سَ)َ = س (متممة المتممة تساوي المجموعة الأصلية)
4. شَ = ∅ ، ∅َ = ش', 2, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'introduction', 'تمهيد لمفهوم الفرق بين مجموعتين', 'عندما نقارن بين مجموعتين، نحتاج أحياناً لمعرفة العناصر التي تنفرد بها إحدى المجموعتين دون الأخرى. هذا ما يعبر عنه رياضياً بالفرق.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'explanation', 'تعريف مجموعة الفرق وخصائصها', 'س - ص تعني استبعاد عناصر ص المشتركة من س. إذا لم تكن هناك عناصر مشتركة، فإن س - ص = س.', 2, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'explanation', 'تعريف المجموعة المتممة بالنسبة للمجموعة الشاملة', 'المتممة هي كل ما يحتاجه س ليكتمل ويصبح مساوياً للمجموعة الشاملة ش.', 3, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'summary', 'خلاصة الدرس', 'س - ص = {العناصر الموجودة في س فقط}. ومتممة س (سَ) = ش - س. ودائماً س ∩ سَ = ∅.', 4, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب س - ص و ص - س', 'إذا كانت س = {أ، ب، ج، د} ، ص = {ج، د، هـ، و}، فأوجد: ١) س - ص ، ٢) ص - س.', '١) س - ص = {أ، ب}
٢) ص - س = {هـ، و}', 'العناصر المشتركة بين المجموعتين هي {ج، د}، عند حساب س - ص نحذف المشترك من س، وعند حساب ص - س نحذف المشترك من ص.', 'easy', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'إيجاد متممة مجموعة', 'إذا كانت ش = {١، ٢، ٣، ٤، ٥، ٦، ٧، ٨، ٩} هي مجموعة الأرقام، وكانت س = {٢، ٤، ٦، ٨} هي مجموعة الأرقام الزوجية، فأوجد سَ.', 'سَ = ش - س = {١، ٣، ٥، ٧، ٩}', 'سَ هي مجموعة العناصر في ش غير الموجودة في س، وهي تمثل الأعداد الفردية في المجموعة الشاملة.', 'medium', 2, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'short_answer', 'إذا كانت س = {٣، ٥، ٧} ، ص = {١، ٣، ٥}، فما هي عناصر س - ص؟', NULL, '"{٧}"'::jsonb, 'العنصر ٧ موجود في س وغير موجود في ص، بينما ٣ و ٥ مشتركان.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما حاصل تقاطع أي مجموعة س مع متممتها سَ (س ∩ سَ)؟', '[{"id": "A", "text": "المجموعة الخالية ∅"}, {"id": "B", "text": "المجموعة الشاملة ش"}, {"id": "C", "text": "المجموعة س نفسها"}]'::jsonb, '"المجموعة الخالية ∅"'::jsonb, 'لا يوجد أي عنصر مشترك بين مجموعة ومتممتها لأن سَ تحتوي فقط العناصر التي لا تنتمي إلى س.', 'easy', 2, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# مجموعة الفرق والمجموعة المتممة

## أولاً: مجموعة الفرق (س - ص)
مجموعة الفرق بين المجموعتين س و ص (وتُقرأ «س فرق ص») هي مجموعة العناصر التي تنتمي إلى المجموعة س ولا تنتمي إلى المجموعة ص.
- **رمزياً:** س - ص = {أ : أ ∈ س ، أ ∉ ص}
- وبالمثل: ص - س = {ب : ب ∈ ص ، ب ∉ س}

### مثال توضيحي:
إذا كانت س = {١، ٢، ٣، ٤} ، ص = {٣، ٤، ٥، ٦}
- س - ص = {١، ٢}
- ص - س = {٥، ٦}
نلاحظ أن: س - ص ≠ ص - س (عملية الفرق ليست إبدالية).

---

## ثانياً: المجموعة المتممة (سَ)
إذا كانت ش هي المجموعة الشاملة، وكانت س مجموعة جزئية منها (س ⊆ ش)، فإن متممة المجموعة س (ويرمز لها بالرمز سَ) هي مجموعة العناصر التي تنتمي إلى ش ولا تنتمي إلى س.
- **أي أن:** سَ = ش - س = {أ : أ ∈ ش ، أ ∉ س}

### خواص المتممة:
1. س ∪ سَ = ش
2. س ∩ سَ = ∅
3. (سَ)َ = س (متممة المتممة تساوي المجموعة الأصلية)
4. شَ = ∅ ، ∅َ = ش', 'الرياضيات, الصف التاسع, المجموعات والعلاقات, مجموعة الفرق والمجموعة المتممة', 1);

    -- Lesson 3: العلاقة المتعدية
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'العلاقة المتعدية', 'أن يتعرف الطالب على مفهوم العلاقة المتعدية على مجموعة، وأن يميز بين العلاقات المتعدية وغير المتعدية بيانياً وسهمياً وقرائنياً.', '# العلاقة المتعدية

## تعريف العلاقة المتعدية
لتكن ع علاقة معرفة على مجموعة س. نقول إن العلاقة ع **متعدية** إذا تحقق الشرط التالي لجميع العناصر أ ، ب ، جـ ∈ س:
**إذا كان (أ ، ب) ∈ ع وكان (ب ، جـ) ∈ ع ، فإن (أ ، جـ) ∈ ع.**

### متى تكون العلاقة غير متعدية؟
تكون العلاقة ع غير متعدية إذا وجد زوجان في العلاقة من الشكل (أ ، ب) و (ب ، جـ) ولكن الزوج (أ ، جـ) غير موجود في ع.', 3, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'explanation', 'شرط التعدي', 'لكي تكون العلاقة متعدية، يجب أن نفحص كل انتقال من عنصر أ إلى ب، ومن ب إلى جـ، والتأكد من وجود رابط مباشر من أ إلى جـ.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'فحص تعدي علاقة', 'لتكن س = {١، ٢، ٣} ، وكانت ع = {(١، ٢)، (٢، ٣)، (١، ٣)}. هل العلاقة ع متعدية؟', 'نعم، العلاقة متعدية. لأن (١، ٢) ∈ ع و (٢، ٣) ∈ ع والزوج (١، ٣) موجود في ع.', 'الشرط محقق لجميع الأزواج المرتبطة.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'إذا كانت ع علاقة على س = {١، ٢، ٣} حيث ع = {(١، ٢)، (٢، ٣)}. هل ع متعدية؟', '[{"id": "A", "text": "ليست متعدية لأن الزوج (١، ٣) غير موجود"}, {"id": "B", "text": "متعدية"}, {"id": "C", "text": "علاقة تكافؤ"}]'::jsonb, '"ليست متعدية لأن الزوج (١، ٣) غير موجود"'::jsonb, 'لوجود (١، ٢) و (٢، ٣) وعدم وجود (١، ٣).', 'medium', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# العلاقة المتعدية

## تعريف العلاقة المتعدية
لتكن ع علاقة معرفة على مجموعة س. نقول إن العلاقة ع **متعدية** إذا تحقق الشرط التالي لجميع العناصر أ ، ب ، جـ ∈ س:
**إذا كان (أ ، ب) ∈ ع وكان (ب ، جـ) ∈ ع ، فإن (أ ، جـ) ∈ ع.**

### متى تكون العلاقة غير متعدية؟
تكون العلاقة ع غير متعدية إذا وجد زوجان في العلاقة من الشكل (أ ، ب) و (ب ، جـ) ولكن الزوج (أ ، جـ) غير موجود في ع.', 'الرياضيات, الصف التاسع, المجموعات والعلاقات, العلاقة المتعدية', 1);

    -- Lesson 4: علاقة التكافؤ
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'علاقة التكافؤ', 'أن يدرك الطالب شروط علاقة التكافؤ الثلاثة (انعكاسية، تناظرية، متعدية) وأن يطبقها على مجموعات رياضية.', '# علاقة التكافؤ

## شروط علاقة التكافؤ
تسمى العلاقة ع المعرفة على المجموعة س **علاقة تكافؤ** إذا حققت الشروط الثلاثة معاً:
1. **انعكاسية:** (أ ، أ) ∈ ع لكل أ ∈ س.
2. **تناظرية:** إذا كان (أ ، ب) ∈ ع فإن (ب ، أ) ∈ ع.
3. **متعدية:** إذا كان (أ ، ب) ∈ ع و (ب ، جـ) ∈ ع فإن (أ ، جـ) ∈ ع.

إذا اختل شرط واحد منها، فإن العلاقة لا تعتبر علاقة تكافؤ.', 4, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'explanation', 'الشروط الثلاثة مجتمعة', 'علاقة التكافؤ تشبه مفهوم «التساوي» أو «التطابق»، ولذلك يلزم أن تكون انعكاسية وتناظرية ومتعدية في آن واحد.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'علاقة التساوي على الأعداد', 'بيّن لماذا تعتبر علاقة التساوي (=) على مجموعة الأعداد الصحيحة علاقة تكافؤ.', '١) انعكاسية لأن أ = أ دائماً.
٢) تناظرية: إذا كان أ = ب فإن ب = أ.
٣) متعدية: إذا كان أ = ب و ب = جـ فإن أ = جـ.
إذن علاقة التساوي هي علاقة تكافؤ.', 'تحققت الشروط الثلاثة بالكامل.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'كم شرطاً يجب أن تحققه العلاقة لتكون علاقة تكافؤ؟', '[{"id": "A", "text": "٣ شروط (انعكاسية، تناظرية، متعدية)"}, {"id": "B", "text": "شرطان فقط"}, {"id": "C", "text": "شرط واحد"}]'::jsonb, '"٣ شروط (انعكاسية، تناظرية، متعدية)"'::jsonb, 'يجب أن تكون انعكاسية وتناظرية ومتعدية معاً.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# علاقة التكافؤ

## شروط علاقة التكافؤ
تسمى العلاقة ع المعرفة على المجموعة س **علاقة تكافؤ** إذا حققت الشروط الثلاثة معاً:
1. **انعكاسية:** (أ ، أ) ∈ ع لكل أ ∈ س.
2. **تناظرية:** إذا كان (أ ، ب) ∈ ع فإن (ب ، أ) ∈ ع.
3. **متعدية:** إذا كان (أ ، ب) ∈ ع و (ب ، جـ) ∈ ع فإن (أ ، جـ) ∈ ع.

إذا اختل شرط واحد منها، فإن العلاقة لا تعتبر علاقة تكافؤ.', 'الرياضيات, الصف التاسع, المجموعات والعلاقات, علاقة التكافؤ', 1);

    -- Lesson 5: التطبيق
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'التطبيق', 'أن يتعرف الطالب على مفهوم التطبيق (الدالة)، ومجال التطبيق والمجال المقابل والمدى، وأنواع التطبيقات (متباين، شامل، تقابل).', '# التطبيق (الدالة)

## تعريف التطبيق
تسمى العلاقة ت من المجموعة س إلى المجموعة ص **تطبيقاً** إذا ارتبط كل عنصر من عناصر المجموعة س بعنصر واحد فقط من عناصر المجموعة ص.
- ت: س ← ص
- **س:** تسمى المجال.
- **ص:** تسمى المجال المقابل.
- **المدى:** هو مجموعة صور عناصر المجال في المجال المقابل، والمدى دائماً مجموعة جزئية من المجال المقابل (المدى ⊆ ص).

## أنواع التطبيقات:
1. **التطبيق الشامل:** إذا كان المدى = المجال المقابل ص.
2. **التطبيق المتباين:** إذا ارتبطت العناصر المختلفة بصور مختلفة (أي إذا كان س١ ≠ س٢ فإن ت(س١) ≠ ت(س٢)).
3. **تطبيق التقابل:** إذا كان التطبيق شاملاً ومتبايناً معاً.', 5, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'explanation', 'المجال والمدى والمجال المقابل', 'الشرط الأساسي للتطبيق هو ألا يخرج من أي عنصر في س أكثر من سهم واحد، وألا يترك أي عنصر في س دون سهم.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تحديد مدى التطبيق', 'إذا كانت س = {١، ٢، ٣} ، ص = {٢، ٤، ٦، ٨} ، وكان التطبيق ت(س) = ٢س. أوجد مدى التطبيق وبيّن هل هو شامل؟', 'ت(١) = ٢×١ = ٢
ت(٢) = ٢×٢ = ٤
ت(٣) = ٢×٣ = ٦
المدى = {٢، ٤، ٦}.
بما أن المدى {٢، ٤، ٦} ≠ المجال المقابل ص {٢، ٤، ٦، ٨} (العنصر ٨ ليس له أصل)، فإن التطبيق ليس شاملاً.', 'التطبيق يكون شاملاً فقط عندما يغطي المدى كل عناصر المجال المقابل.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'متى يسمى التطبيق تطبيق تقابل؟', '[{"id": "A", "text": "إذا كان شاملاً ومتبايناً في نفس الوقت"}, {"id": "B", "text": "إذا كان خطياً"}, {"id": "C", "text": "إذا كان مداه يساوي صفراً"}]'::jsonb, '"إذا كان شاملاً ومتبايناً في نفس الوقت"'::jsonb, 'التقابل يجمع صفتي الشمول والتباين معاً.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# التطبيق (الدالة)

## تعريف التطبيق
تسمى العلاقة ت من المجموعة س إلى المجموعة ص **تطبيقاً** إذا ارتبط كل عنصر من عناصر المجموعة س بعنصر واحد فقط من عناصر المجموعة ص.
- ت: س ← ص
- **س:** تسمى المجال.
- **ص:** تسمى المجال المقابل.
- **المدى:** هو مجموعة صور عناصر المجال في المجال المقابل، والمدى دائماً مجموعة جزئية من المجال المقابل (المدى ⊆ ص).

## أنواع التطبيقات:
1. **التطبيق الشامل:** إذا كان المدى = المجال المقابل ص.
2. **التطبيق المتباين:** إذا ارتبطت العناصر المختلفة بصور مختلفة (أي إذا كان س١ ≠ س٢ فإن ت(س١) ≠ ت(س٢)).
3. **تطبيق التقابل:** إذا كان التطبيق شاملاً ومتبايناً معاً.', 'الرياضيات, الصف التاسع, المجموعات والعلاقات, التطبيق', 1);

    -- Lesson 6: مجموعة الأعداد الحقيقية
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'مجموعة الأعداد الحقيقية', 'أن يميز الطالب بين الأعداد النسبية وغير النسبية، وأن يتعرف على الأعداد الحقيقية وتمثيلها على خط الأعداد وفتراتها.', '# مجموعة الأعداد الحقيقية (ح)

## مكونات مجموعة الأعداد الحقيقية
تتكون مجموعة الأعداد الحقيقية ح من اتحاد مجموعتين رئيسيتين:
**ح = ن ∪ نَ**
حيث:
1. **ن (الأعداد النسبية):** هي الأعداد التي يمكن كتابتها على صورة أ / ب حيث أ ، ب عددان صحيحان و ب ≠ ٠ (تشمل الأعداد الطبيعية، الصحيحة، والكسور العشرية المنتهية والدورية).
2. **نَ (الأعداد غير النسبية):** هي الأعداد التي لا يمكن كتابتها على صورة كسر اعتيادي، مثل الجذور الصماء (√٢ ، √٣ ، √٥) والنسبة التقريبية ط (π).

## خواص ح:
- ن ∩ نَ = ∅
- خط الأعداد يمتلئ تماماً بنقاط تمثل الأعداد الحقيقية دون أي فجوات.', 6, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'explanation', 'الفرق بين العدد النسبي وغير النسبي', 'الكسر الدوري أو المنتهي نسبي، بينما الجذر الأصم مثل √٥ هو عدد غير نسبي.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تصنيف الأعداد', 'صنف الأعداد التالية إلى نسبية وغير نسبية: ٣/٤ ، √٩ ، √٧ ، ٠٫٥.', '- ٣/٤ : عدد نسبي
- √٩ = ٣ : عدد نسبي
- √٧ : عدد غير نسبي (جذر أصم)
- ٠٫٥ = ١/٢ : عدد نسبي', '√٩ له قيمة صحيحة تامة (٣) ولذلك هو نسبي، بينما ٧ ليس مربعاً كاملاً ولذلك √٧ غير نسبي.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'أي من الأعداد التالية يعتبر عدداً غير نسبي؟', '[{"id": "A", "text": "√٣"}, {"id": "B", "text": "√٤"}, {"id": "C", "text": "٢/٥"}]'::jsonb, '"√٣"'::jsonb, '√٣ جذر أصم لا يمكن كتابته في صورة أ/ب.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# مجموعة الأعداد الحقيقية (ح)

## مكونات مجموعة الأعداد الحقيقية
تتكون مجموعة الأعداد الحقيقية ح من اتحاد مجموعتين رئيسيتين:
**ح = ن ∪ نَ**
حيث:
1. **ن (الأعداد النسبية):** هي الأعداد التي يمكن كتابتها على صورة أ / ب حيث أ ، ب عددان صحيحان و ب ≠ ٠ (تشمل الأعداد الطبيعية، الصحيحة، والكسور العشرية المنتهية والدورية).
2. **نَ (الأعداد غير النسبية):** هي الأعداد التي لا يمكن كتابتها على صورة كسر اعتيادي، مثل الجذور الصماء (√٢ ، √٣ ، √٥) والنسبة التقريبية ط (π).

## خواص ح:
- ن ∩ نَ = ∅
- خط الأعداد يمتلئ تماماً بنقاط تمثل الأعداد الحقيقية دون أي فجوات.', 'الرياضيات, الصف التاسع, المجموعات والعلاقات, مجموعة الأعداد الحقيقية', 1);

    -- Lesson 7: التطبيق الخطي
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'التطبيق الخطي', 'أن يتعرف الطالب على صورة التطبيق الخطي ت(س) = أ س + ب وتمثيله بيانياً بمستقيم في المستوى الإحداثي.', '# التطبيق الخطي

## تعريف التطبيق الخطي
التطبيق الخطي هو تطبيق من ح إلى ح قاعدته على الصورة:
**ت(س) = أ س + ب**
حيث أ ، ب ∈ ح ، أ ≠ ٠.

### التمثيل البياني للتطبيق الخطي:
التمثيل البياني للتطبيق الخطي هو دائماً **خط مستقيم** في المستوى الإحداثي.
- إذا كانت ب = ٠ (أي ت(س) = أ س)، فإن الخط المستقيم يمر بنقطة الأصل (٠، ٠).
- لإيجاد رسم المستقيم، يكفي إيجاد نقطتين (قيمتين لـ س وحساب ت(س)).', 7, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'explanation', 'قاعدة التطبيق الخطي', 'ت(س) = أ س + ب، وسمي خطياً لأن تمثيله البياني خط مستقيم من الدرجة الأولى.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'رسم تطبيق خطي', 'مثل بيانياً التطبيق الخطي ت(س) = ٢س - ١.', 'نختار قيمتين لـ س:
عند س = ٠: ت(٠) = ٢(٠) - ١ = -١ ← النقطة الأولى: (٠، -١)
عند س = ١: ت(١) = ٢(١) - ١ = ١ ← النقطة الثانية: (١، ١)
نعين النقطتين ونصل بينهما بخط مستقيم مسطري.', 'أي نقطتين على المستوى تكفيان لرسم الخط المستقيم بدقة.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هو التمثيل البياني للتطبيق الخطي ت(س) = أ س + ب؟', '[{"id": "A", "text": "خط مستقيم"}, {"id": "B", "text": "منحنى قطع مكافئ"}, {"id": "C", "text": "دائرة"}]'::jsonb, '"خط مستقيم"'::jsonb, 'معادلة الدرجة الأولى تُمثل دائماً بخط مستقيم.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# التطبيق الخطي

## تعريف التطبيق الخطي
التطبيق الخطي هو تطبيق من ح إلى ح قاعدته على الصورة:
**ت(س) = أ س + ب**
حيث أ ، ب ∈ ح ، أ ≠ ٠.

### التمثيل البياني للتطبيق الخطي:
التمثيل البياني للتطبيق الخطي هو دائماً **خط مستقيم** في المستوى الإحداثي.
- إذا كانت ب = ٠ (أي ت(س) = أ س)، فإن الخط المستقيم يمر بنقطة الأصل (٠، ٠).
- لإيجاد رسم المستقيم، يكفي إيجاد نقطتين (قيمتين لـ س وحساب ت(س)).', 'الرياضيات, الصف التاسع, المجموعات والعلاقات, التطبيق الخطي', 1);

    -- Unit 2: تحليل المقادير الجبرية
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'تحليل المقادير الجبرية', 'تحليل المقادير الجبرية: العامل المشترك، الفرق بين مربعين، المقدار الثلاثي البسيط وغير البسيط، إكمال المربع، مجموع مكعبين والفرق بينهما، والكسور الجبرية.', 2, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: مراجعة طرق التحليل (العامل المشترك والفرق بين مربعين)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'مراجعة طرق التحليل (العامل المشترك والفرق بين مربعين)', 'أن يتذكر الطالب التحليل بإخراج العامل المشترك الأكبر (ع. م. أ) والفرق بين مربعين س² - ص² = (س - ص)(س + ص).', '# مراجعة طرق التحليل الجبري

## أولاً: التحليل بإخراج العامل المشترك الأكبر
هو عكس عملية الضرب بتوزيع الضرب على الجمع.
**مثال:** ٦س² + ٩س = ٣س(٢س + ٣)

## ثانياً: تحليل الفرق بين مربعين
**القاعدة:**
س² - ص² = (س - ص)(س + ص)
حيث يتكون المقدار من حدين مربعين بينهما إشارة طرح.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'explanation', 'قاعدة الفرق بين مربعين', 'نفتح قوسين: أحدهما سالب والآخر موجب، ونأخذ الجذر التربيعي لكل من الحدين.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تحليل فرق بين مربعين', 'حلل المقدار: س² - ٢٥', 'س² - ٢٥ = (س - ٥)(س + ٥)', 'جذر س² هو س، وجذر ٢٥ هو ٥.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'short_answer', 'حلل المقدار: ص² - ٤٩', NULL, '"(ص - ٧)(ص + ٧)"'::jsonb, 'جذر ٤٩ هو ٧، إذن القوسان هما (ص - ٧)(ص + ٧).', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# مراجعة طرق التحليل الجبري

## أولاً: التحليل بإخراج العامل المشترك الأكبر
هو عكس عملية الضرب بتوزيع الضرب على الجمع.
**مثال:** ٦س² + ٩س = ٣س(٢س + ٣)

## ثانياً: تحليل الفرق بين مربعين
**القاعدة:**
س² - ص² = (س - ص)(س + ص)
حيث يتكون المقدار من حدين مربعين بينهما إشارة طرح.', 'الرياضيات, الصف التاسع, تحليل المقادير الجبرية, مراجعة طرق التحليل (العامل المشترك والفرق بين مربعين)', 1);

    -- Lesson 2: تحليل المقدار الثلاثي البسيط وغير البسيط
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'تحليل المقدار الثلاثي البسيط وغير البسيط', 'أن يتمكن الطالب من تحليل المقدار الثلاثي س² + ب س + جـ و أ س² + ب س + جـ.', '# تحليل المقدار الثلاثي

## المقدار الثلاثي البسيط (معامل س² = ١)
الصورة العامة: س² + ب س + جـ
- نبحث عن عددين حاصل ضربهما = جـ ومجموعهما = ب.
- **مثال:** س² + ٥س + ٦ = (س + ٢)(س + ٣) لأن ٢ × ٣ = ٦ و ٢ + ٣ = ٥.', 2, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'explanation', 'قاعدة إشارات الأقواس', 'إذا كانت إشارة الحد الأخير موجبة، فإن إشارتي القوسين متشابهتان ومثل إشارة الحد الأوسط.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تحليل مقدار ثلاثي بسيط', 'حلل: س² - ٧س + ١٢', '(س - ٣)(س - ٤)', 'العددان هما -٣ و -٤ لأن حاصل ضربهما +١٢ ومجموعهما -٧.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'short_answer', 'حلل المقدار: س² + ٦س + ٨', NULL, '"(س + ٢)(س + ٤)"'::jsonb, '٢ × ٤ = ٨ و ٢ + ٤ = ٦.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# تحليل المقدار الثلاثي

## المقدار الثلاثي البسيط (معامل س² = ١)
الصورة العامة: س² + ب س + جـ
- نبحث عن عددين حاصل ضربهما = جـ ومجموعهما = ب.
- **مثال:** س² + ٥س + ٦ = (س + ٢)(س + ٣) لأن ٢ × ٣ = ٦ و ٢ + ٣ = ٥.', 'الرياضيات, الصف التاسع, تحليل المقادير الجبرية, تحليل المقدار الثلاثي البسيط وغير البسيط', 1);

    -- Lesson 3: مجموع مكعبين والفرق بينهما
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'مجموع مكعبين والفرق بينهما', 'أن يطبق الطالب قاعدة تحليل مجموع مكعبين س³ + ص³ والفرق بينهما س³ - ص³.', '# مجموع مكعبين والفرق بينهما

## القاعدة:
1. **مجموع مكعبين:**
   س³ + ص³ = (س + ص)(س² - س ص + ص²)
2. **الفرق بين مكعبين:**
   س³ - ص³ = (س - ص)(س² + س ص + ص²)

**ملاحظة ذهبية:** القوس الصغير يحمل نفس إشارة المقدار، والقوس الكبير الحد الأوسط فيه يحمل عكس الإشارة.', 3, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'explanation', 'طريقة تذكر القوسين', 'القوس الأصغر هو الجذور التكعيبية، والقوس الأكبر: (مربع الأول) عكس الإشارة (الأول × الثاني) + (مربع الثاني).', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تحليل مجموع مكعبين', 'حلل: س³ + ٨', 'س³ + ٨ = (س + ٢)(س² - ٢س + ٤)', 'الجذر التكعيبي لـ ٨ هو ٢، مربع الأول س²، عكس الإشارة -٢س، مربع الثاني +٤.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'short_answer', 'حلل المقدار: ص³ - ٢٧', NULL, '"(ص - ٣)(ص² + ٣ص + ٩)"'::jsonb, 'الجذر التكعيبي لـ ٢٧ هو ٣.', 'medium', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# مجموع مكعبين والفرق بينهما

## القاعدة:
1. **مجموع مكعبين:**
   س³ + ص³ = (س + ص)(س² - س ص + ص²)
2. **الفرق بين مكعبين:**
   س³ - ص³ = (س - ص)(س² + س ص + ص²)

**ملاحظة ذهبية:** القوس الصغير يحمل نفس إشارة المقدار، والقوس الكبير الحد الأوسط فيه يحمل عكس الإشارة.', 'الرياضيات, الصف التاسع, تحليل المقادير الجبرية, مجموع مكعبين والفرق بينهما', 1);

    -- Unit 3: المعادلات
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'المعادلات', 'معادلات الدرجة الأولى ذات متغيرين، نظام معادلتين خطيتين، معادلات الدرجة الثانية في متغير واحد، وحل المسائل التطبيقية.', 3, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: معادلة الدرجة الأولى ذات متغيرين
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'معادلة الدرجة الأولى ذات متغيرين', 'أن يتعرف الطالب على الصورة العامة أ س + ب ص = جـ وتمثيل حلولها بيانياً كأزواج مرتبة.', '# معادلة الدرجة الأولى ذات متغيرين

## الصورة العامة:
**أ س + ب ص = جـ**
حيث أ ، ب ، جـ أعداد حقيقية، أ و ب لا يساويان الصفر معاً.
- للمعادلة من هذا النوع **عدد لا نهائي من الحلول** على صورة أزواج مرتبة (س، ص).
- بيانياً: تمثل بخط مستقيم في المستوى الإحداثي.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'explanation', 'طريقة إيجاد الأزواج المرتبة', 'نعوض بقيمة اختيارية للمتغير س ثم نحسب قيمة ص المقابلة.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'إيجاد حلول معادلة', 'أوجد حلين للمعادلة: س + ص = ٥', 'إذا كانت س = ١ فإن ص = ٤ ← الزوج (١، ٤)
إذا كانت س = ٢ فإن ص = ٣ ← الزوج (٢، ٣)', 'مجموع العددين في كل زوج يساوي ٥.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'كم حلاً يوجد لمعادلة الدرجة الأولى ذات المتغيرين في ح × ح؟', '[{"id": "A", "text": "عدد لا نهائي من الحلول"}, {"id": "B", "text": "حل واحد فقط"}, {"id": "C", "text": "حلان فقط"}]'::jsonb, '"عدد لا نهائي من الحلول"'::jsonb, 'لأن كل نقطة على الخط المستقيم الممثل للمعادلة هي حل لها.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# معادلة الدرجة الأولى ذات متغيرين

## الصورة العامة:
**أ س + ب ص = جـ**
حيث أ ، ب ، جـ أعداد حقيقية، أ و ب لا يساويان الصفر معاً.
- للمعادلة من هذا النوع **عدد لا نهائي من الحلول** على صورة أزواج مرتبة (س، ص).
- بيانياً: تمثل بخط مستقيم في المستوى الإحداثي.', 'الرياضيات, الصف التاسع, المعادلات, معادلة الدرجة الأولى ذات متغيرين', 1);

    -- Lesson 2: نظام معادلتين خطيتين من الدرجة الأولى في متغيرين
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'نظام معادلتين خطيتين من الدرجة الأولى في متغيرين', 'أن يحل الطالب نظام معادلتين خطيتين بطريقتي الحذف والتعويض.', '# حل نظام معادلتين خطيتين في متغيرين

## طرق الحل الجبرية:
1. **طريقة الحذف:** نساوي معاملات أحد المتغيرين بالضرب ثم نجمع أو نطرح المعادلتين للتخلص من متغير واحد.
2. **طريقة التعويض:** نفصل أحد المتغيرين في طرف (مثلاً ص = ...) ونعوض به في المعادلة الأخرى.', 2, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'explanation', 'خطوات طريقة الحذف', 'نرتب المعادلتين، نجعل معامل س أو ص متساوياً في المقدار ومتعاكساً في الإشارة، ثم نجمع.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حل نظام بالحذف', 'حل النظام: س + ص = ٧ ، س - ص = ٣', 'بجمع المعادلتين:
٢س = ١٠  ←  س = ٥
بالتعويض في الأولى:
٥ + ص = ٧  ←  ص = ٢
إذن مجموعة الحل م.ح = {(٥، ٢)}', 'بالجمع اختفى المتغير ص لأن ص + (-ص) = ٠.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'short_answer', 'إذا كان س + ص = ٩ و س - ص = ١، فما قيمة س؟', NULL, '"٥"'::jsonb, 'بالجمع: ٢س = ١٠ ومنها س = ٥.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# حل نظام معادلتين خطيتين في متغيرين

## طرق الحل الجبرية:
1. **طريقة الحذف:** نساوي معاملات أحد المتغيرين بالضرب ثم نجمع أو نطرح المعادلتين للتخلص من متغير واحد.
2. **طريقة التعويض:** نفصل أحد المتغيرين في طرف (مثلاً ص = ...) ونعوض به في المعادلة الأخرى.', 'الرياضيات, الصف التاسع, المعادلات, نظام معادلتين خطيتين من الدرجة الأولى في متغيرين', 1);

    -- Unit 4: حساب المثلثات
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'حساب المثلثات', 'مبرهنة فيثاغورس، النسب المثلثية للزاوية الحادة (الجيب وجيب التمام والظل)، والنسب المثلثية للزوايا الخاصة ٣٠°، ٦٠°، ٤٥°.', 4, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: النسب المثلثية للزاوية الحادة (جا، جتا، ظا)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'النسب المثلثية للزاوية الحادة (جا، جتا، ظا)', 'أن يعرف الطالب تعريف جيب الزاوية (جا) وجيب التمام (جتا) والظل (ظا) في المثلث القائم.', '# النسب المثلثية الأساسية للزاوية الحادة

في أي مثلث قائم الزاوية، بالنسبة لأي زاوية حادة هـ:
1. **جيب الزاوية (جا هـ):**
   جا هـ = الضلع المقابل / الوتر
2. **جيب تمام الزاوية (جتا هـ):**
   جتا هـ = الضلع المجاور / الوتر
3. **ظل الزاوية (ظا هـ):**
   ظا هـ = الضلع المقابل / الضلع المجاور = جا هـ / جتا هـ

### مبرهنة فيثاغورس:
الوتر² = (المقابل)² + (المجاور)²', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'explanation', 'حساب أطوال الأضلاع', 'الوتر هو دائماً أطول ضلع ويقع في مقابلة الزاوية القائمة ٩٠°.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'إيجاد النسب لمثلث ٣، ٤، ٥', 'في مثلث قائم أ ب جـ قائم في ب، فيه أ ب = ٣ سم ، ب جـ = ٤ سم ، أ جـ = ٥ سم. أوجد جا أ ، جتا أ ، ظا أ.', 'جا أ = المقابل / الوتر = ٤ / ٥
جتا أ = المجاور / الوتر = ٣ / ٥
ظا أ = المقابل / المجاور = ٤ / ٣', 'الضلع المقابل للزاوية أ هو ب جـ (٤)، والمجاور هو أ ب (٣)، والوتر أ جـ (٥).', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هو قانون جيب الزاوية (جا هـ) في المثلث القائم؟', '[{"id": "A", "text": "المقابل / الوتر"}, {"id": "B", "text": "المجاور / الوتر"}, {"id": "C", "text": "المقابل / المجاور"}]'::jsonb, '"المقابل / الوتر"'::jsonb, 'الجيب هو نسبة الضلع المقابل إلى الوتر.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# النسب المثلثية الأساسية للزاوية الحادة

في أي مثلث قائم الزاوية، بالنسبة لأي زاوية حادة هـ:
1. **جيب الزاوية (جا هـ):**
   جا هـ = الضلع المقابل / الوتر
2. **جيب تمام الزاوية (جتا هـ):**
   جتا هـ = الضلع المجاور / الوتر
3. **ظل الزاوية (ظا هـ):**
   ظا هـ = الضلع المقابل / الضلع المجاور = جا هـ / جتا هـ

### مبرهنة فيثاغورس:
الوتر² = (المقابل)² + (المجاور)²', 'الرياضيات, الصف التاسع, حساب المثلثات, النسب المثلثية للزاوية الحادة (جا، جتا، ظا)', 1);

    -- Part 2: الجزء الثاني
    INSERT INTO parts (grade_subject_id, part_number, title)
    VALUES (v_gs_id, 2, 'الجزء الثاني')
    ON CONFLICT (grade_subject_id, part_number) DO UPDATE SET title = EXCLUDED.title
    RETURNING id INTO v_part_id;

    -- Register primary document: math_9_2.pdf
    SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'كتب_الصف_التاسع/math_9_2.pdf' AND part_id = v_part_id;
    IF v_doc_id IS NULL THEN
        INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
        VALUES (v_grade_id, v_subj_id, v_part_id, 'كتاب الرياضيات - الجزء الثاني', 'كتب_الصف_التاسع/math_9_2.pdf', true)
        RETURNING id INTO v_doc_id;
    ELSE
        UPDATE curriculum_documents SET title = 'كتاب الرياضيات - الجزء الثاني', processed = true WHERE id = v_doc_id;
    END IF;

    -- Unit 1: الهندسة (الدائرة)
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'الهندسة (الدائرة)', 'القطاع الدائري، الزاوية المحيطية والمركزية، الشكل الرباعي الدائري، مماس الدائرة، والأوضاع النسبية لدائرتين.', 1, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: القطاع الدائري ومساحته
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'القطاع الدائري ومساحته', 'أن يتعرف الطالب على تعريف القطاع الدائري، وحساب مساحته وطول قوسه بمعلومية نصف القطر وزاوية القطاع.', '# القطاع الدائري

## تعريف القطاع الدائري:
هو جزء من سطح الدائرة محصور بين نصفي قطرين وقوس من الدائرة.

## القوانين الأساسية:
1. **طول قوس القطاع (ل):**
   ل = (هـ° / ٣٦٠°) × ٢ ط نق
2. **مساحة القطاع الدائري (م):**
   م = (هـ° / ٣٦٠°) × ط نق²
   أو: م = ١/٢ × ل × نق', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'explanation', 'العلاقة بين زاوية القطاع ومحيط الدائرة', 'النسبة هـ° / ٣٦٠° تمثل الكسر الذي يشغله القطاع من الدائرة الكاملة.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب مساحة قطاع دائري', 'أوجد مساحة قطاع دائري طول نصف قطر دائرته ٦ سم وطول قوسه ٥ سم.', 'م = ١/٢ × ل × نق
م = ١/٢ × ٥ × ٦ = ١٥ سم².', 'استخدمنا القانون المباشر م = ١/٢ ل نق.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'short_answer', 'احسب مساحة قطاع دائري طول قوسه ٤ سم ونصف قطر دائرته ١٠ سم.', NULL, '"٢٠"'::jsonb, 'م = ١/٢ × ٤ × ١٠ = ٢٠ سم².', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# القطاع الدائري

## تعريف القطاع الدائري:
هو جزء من سطح الدائرة محصور بين نصفي قطرين وقوس من الدائرة.

## القوانين الأساسية:
1. **طول قوس القطاع (ل):**
   ل = (هـ° / ٣٦٠°) × ٢ ط نق
2. **مساحة القطاع الدائري (م):**
   م = (هـ° / ٣٦٠°) × ط نق²
   أو: م = ١/٢ × ل × نق', 'الرياضيات, الصف التاسع, الهندسة (الدائرة), القطاع الدائري ومساحته', 1);

    -- Lesson 2: الزاوية المحيطية والزاوية المركزية
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الزاوية المحيطية والزاوية المركزية', 'أن يتعرف الطالب على مبرهنة الزاوية المحيطية وعلاقتها بالزاوية المركزية المشتركة معها في نفس القوس.', '# الزاوية المحيطية والمركزية

## المبرهنة الأساسية:
**قياس الزاوية المحيطية يساوي نصف قياس الزاوية المركزية المشتركة معها في القوس نفسه.**
- قياس الزاوية المحيطية = ١/٢ × قياس الزاوية المركزية.
- قياس الزاوية المركزية = ٢ × قياس الزاوية المحيطية.

### نتائج مهمة:
1. الزوايا المحيطية المرسومة على القوس نفسه متساوية في القياس.
2. الزاوية المحيطية المرسومة في نصف دائرة تكون **قائمة (٩٠°)**.', 2, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'explanation', 'الزاوية في نصف دائرة', 'إذا كان القوس نصف دائرة (١٨٠°)، فإن الزاوية المركزية ١٨٠° والمحيطية تكون نصفها أي ٩٠°.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'إيجاد قياس زاوية محيطية', 'إذا كان قياس الزاوية المركزية أ م ب = ٨٠°، فما قياس الزاوية المحيطية أ جـ ب المشتركة معها في القوس أ ب؟', 'قياس الزاوية المحيطية = ١/٢ × ٨٠° = ٤٠°.', 'قياس المحيطية يساوي دائماً نصف المركزية المشتركة في القوس.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما قياس الزاوية المحيطية المرسومة في نصف دائرة؟', '[{"id": "A", "text": "٩٠° (زاوية قائمة)"}, {"id": "B", "text": "٤٥°"}, {"id": "C", "text": "٦٠°"}]'::jsonb, '"٩٠° (زاوية قائمة)"'::jsonb, 'لأنها تقابل قوساً قياسه ١٨٠° ونصف الـ ١٨٠° هو ٩٠°.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# الزاوية المحيطية والمركزية

## المبرهنة الأساسية:
**قياس الزاوية المحيطية يساوي نصف قياس الزاوية المركزية المشتركة معها في القوس نفسه.**
- قياس الزاوية المحيطية = ١/٢ × قياس الزاوية المركزية.
- قياس الزاوية المركزية = ٢ × قياس الزاوية المحيطية.

### نتائج مهمة:
1. الزوايا المحيطية المرسومة على القوس نفسه متساوية في القياس.
2. الزاوية المحيطية المرسومة في نصف دائرة تكون **قائمة (٩٠°)**.', 'الرياضيات, الصف التاسع, الهندسة (الدائرة), الزاوية المحيطية والزاوية المركزية', 1);

    -- Unit 2: الهندسة الإحداثية والتحويلات الهندسية
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'الهندسة الإحداثية والتحويلات الهندسية', 'البعد بين نقطتين، منتصف قطعة مستقيمة، الانعكاس، الانسحاب، الدوران، والتكبير في المستوى الإحداثي.', 2, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: البعد بين نقطتين في المستوى الإحداثي
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'البعد بين نقطتين في المستوى الإحداثي', 'أن يحسب الطالب المسافة بين أي نقطتين أ(س١، ص١) و ب(س٢، ص٢) باستخدام قانون البعد.', '# قانون البعد بين نقطتين

لتكن النقطتان أ(س١، ص١) و ب(س٢، ص٢) في المستوى الإحداثي:
**البعد (أ ب) = √[ (س٢ - س١)² + (ص٢ - ص١)² ]**

وهذا القانون مشتق مباشرة من مبرهنة فيثاغورس.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'explanation', 'خطوات التطبيق', 'نحسب فرق السينات ونربعه، ونحسب فرق الصادات ونربعه، ثم نجمعهما ونأخذ الجذر التربيعي للناتج.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب المسافة بين نقطتين', 'أوجد البعد بين النقطتين أ(١، ٢) و ب(٤، ٦).', 'أ ب = √[ (٤ - ١)² + (٦ - ٢)² ]
= √[ (٣)² + (٤)² ]
= √[ ٩ + ١٦ ] = √٢٥ = ٥ وحدات طول.', 'طبقنا قانون فرق السينات تربيع زائد فرق الصادات تربيع تحت الجذر.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'short_answer', 'احسب البعد بين النقطتين (٠، ٠) و (٣، ٤).', NULL, '"٥"'::jsonb, '√[ ٩ + ١٦ ] = √٢٥ = ٥.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# قانون البعد بين نقطتين

لتكن النقطتان أ(س١، ص١) و ب(س٢، ص٢) في المستوى الإحداثي:
**البعد (أ ب) = √[ (س٢ - س١)² + (ص٢ - ص١)² ]**

وهذا القانون مشتق مباشرة من مبرهنة فيثاغورس.', 'الرياضيات, الصف التاسع, الهندسة الإحداثية والتحويلات الهندسية, البعد بين نقطتين في المستوى الإحداثي', 1);

    -- Lesson 2: إحداثيات منتصف قطعة مستقيمة
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'إحداثيات منتصف قطعة مستقيمة', 'أن يحسب الطالب إحداثيات نقطة المنتصف لقطعة مستقيمة طرفاها أ و ب.', '# منتصف قطعة مستقيمة

إحداثيات نقطة المنتصف م للقطعة المستقيمة الواصلة بين أ(س١، ص١) و ب(س٢، ص٢) هي:
**م = ( (س١ + س٢) / ٢  ،  (ص١ + ص٢) / ٢ )**', 2, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'explanation', 'المتوسط الحسابي للإحداثيات', 'نقطة المنتصف هي ببساطة المتوسط الحسابي للسينات والمتوسط الحسابي للصادات.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'إيجاد نقطة المنتصف', 'أوجد إحداثيات منتصف القطعة أ ب حيث أ(٢، ٤) و ب(٦، ٨).', 'م = ( (٢ + ٦)/٢ ، (٤ + ٨)/٢ ) = ( ٨/٢ ، ١٢/٢ ) = (٤، ٦).', 'جمعنا السينات وقسمنا على ٢، وجمعنا الصادات وقسمنا على ٢.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'short_answer', 'ما إحداثيات منتصف القطعة بين (٠، ٠) و (٦، ٤)؟', NULL, '"(٣، ٢)"'::jsonb, '٦/٢ = ٣ و ٤/٢ = ٢، إذن النقطة هي (٣، ٢).', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# منتصف قطعة مستقيمة

إحداثيات نقطة المنتصف م للقطعة المستقيمة الواصلة بين أ(س١، ص١) و ب(س٢، ص٢) هي:
**م = ( (س١ + س٢) / ٢  ،  (ص١ + ص٢) / ٢ )**', 'الرياضيات, الصف التاسع, الهندسة الإحداثية والتحويلات الهندسية, إحداثيات منتصف قطعة مستقيمة', 1);

    -- Unit 3: الإحصاء
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'الإحصاء', 'مقاييس النزعة المركزية: المتوسط الحسابي، المنوال، الوسيط، والتكرار المتجمع الصاعد والهابط.', 3, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: المتوسط الحسابي والمنوال والوسيط
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'المتوسط الحسابي والمنوال والوسيط', 'أن يحسب الطالب مقاييس النزعة المركزية الثلاثة لمجموعة بيانات ويميز استخداماتها.', '# مقاييس النزعة المركزية

## ١. المتوسط الحسابي (س̄):
المتوسط الحسابي = مجموع القيم / عدد القيم
**س̄ = (∑ س) / ن**

## ٢. المنوال:
هو القيمة **الأكثر تكراراً** (أو شيوعاً) بين القيم.
- قد يكون للبيانات منوال واحد، أو أكثر من منوال، أو لا يوجد منوال.

## ٣. الوسيط:
هو القيمة التي تتوسط القيم تماماً بعد **ترتيبها تصاعدياً أو تنازلياً**.
- إذا كان عدد القيم ن فردياً: رتبة الوسيط = (ن + ١) / ٢.
- إذا كان عدد القيم ن زوجياً: نأخذ متوسط القيمتين اللتين في المنتصف.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'explanation', 'أهمية الترتيب في الوسيط', 'الخطوة الإلزامية الأولى لحساب الوسيط هي دائماً ترتيب الأعداد تصاعدياً من الأصغر للأكبر.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب المقاييس لمجموعة قيم', 'للقيم التالية: ٥ ، ٧ ، ٣ ، ٧ ، ٨. احسب: ١) المتوسط الحسابي ، ٢) المنوال ، ٣) الوسيط.', '١) المتوسط = (٥ + ٧ + ٣ + ٧ + ٨) / ٥ = ٣٠ / ٥ = ٦.
٢) المنوال = ٧ (لأنه تكرر مرتين).
٣) الترتيب التصاعدي: ٣ ، ٥ ، ٧ ، ٧ ، ٨. القيمة التي في المنتصف هي ٧، إذن الوسيط = ٧.', 'تم تطبيق القواعد الثلاث بدقة بعد الترتيب.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'short_answer', 'ما هو منوال الأعداد: ٤ ، ٩ ، ٤ ، ٦ ، ٤ ، ٧؟', NULL, '"٤"'::jsonb, 'العدد ٤ هو الأكثر تكراراً (تكرر ٣ مرات).', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'short_answer', 'احسب المتوسط الحسابي للأعداد: ١٠ ، ٢٠ ، ٣٠.', NULL, '"٢٠"'::jsonb, 'مجموعها ٦٠ مقسوماً على عددها ٣ يساوي ٢٠.', 'easy', 2, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# مقاييس النزعة المركزية

## ١. المتوسط الحسابي (س̄):
المتوسط الحسابي = مجموع القيم / عدد القيم
**س̄ = (∑ س) / ن**

## ٢. المنوال:
هو القيمة **الأكثر تكراراً** (أو شيوعاً) بين القيم.
- قد يكون للبيانات منوال واحد، أو أكثر من منوال، أو لا يوجد منوال.

## ٣. الوسيط:
هو القيمة التي تتوسط القيم تماماً بعد **ترتيبها تصاعدياً أو تنازلياً**.
- إذا كان عدد القيم ن فردياً: رتبة الوسيط = (ن + ١) / ٢.
- إذا كان عدد القيم ن زوجياً: نأخذ متوسط القيمتين اللتين في المنتصف.', 'الرياضيات, الصف التاسع, الإحصاء, المتوسط الحسابي والمنوال والوسيط', 1);

    -- =======================================================================
    -- SUBJECT: العلوم (science)
    -- =======================================================================
    SELECT id INTO v_subj_id FROM subjects WHERE code = 'science';
    IF v_subj_id IS NULL THEN
        RAISE EXCEPTION 'Subject science not found in subjects table.';
    END IF;
    -- Upsert grade_subjects
    INSERT INTO grade_subjects (grade_id, subject_id)
    VALUES (v_grade_id, v_subj_id)
    ON CONFLICT (grade_id, subject_id) DO UPDATE SET grade_id = EXCLUDED.grade_id
    RETURNING id INTO v_gs_id;

    -- Part 1: العلوم - الجزء الأول
    INSERT INTO parts (grade_subject_id, part_number, title)
    VALUES (v_gs_id, 1, 'العلوم - الجزء الأول')
    ON CONFLICT (grade_subject_id, part_number) DO UPDATE SET title = EXCLUDED.title
    RETURNING id INTO v_part_id;

    -- Register primary document: science_9_1.pdf
    SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'كتب_الصف_التاسع/science_9_1.pdf' AND part_id = v_part_id;
    IF v_doc_id IS NULL THEN
        INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
        VALUES (v_grade_id, v_subj_id, v_part_id, 'كتاب العلوم - الجزء الأول', 'كتب_الصف_التاسع/science_9_1.pdf', true)
        RETURNING id INTO v_doc_id;
    ELSE
        UPDATE curriculum_documents SET title = 'كتاب العلوم - الجزء الأول', processed = true WHERE id = v_doc_id;
    END IF;

    -- Unit 1: المحاليل وطرق تحضيرها
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'المحاليل وطرق تحضيرها', 'الوحدة 1: المحاليل وطرق تحضيرها', 1, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: المحلول ومكوناته
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'المحلول ومكوناته', 'أن يتعرف الطالب على مفهوم المحلول، والفرق بين المذيب والمذاب، وكيفية تكوين المحاليل المتجانسة.', '# المحلول ومكوناته

## 1. ما هو المحلول؟
المحلول هو مخلوط متجانس من مادتين أو أكثر لا يمكن التمييز بين مكوناته بالعين المجردة.

## 2. مكونات المحلول:
- **المذيب (Solvent):** المادة التي توجد بنسبة أكبر في المحلول وتعمل على إذابة المذاب، مثل الماء (ويعتبر الماء مذيباً عاماً).
- **المذاب (Solute):** المادة التي توجد بنسبة أقل وتتفكك وتنتشر دقائقها بين جزيئات المذيب، مثل ملح الطعام أو السكر.

## 3. تكوّن المحلول:
عند وضع كمية من الملح في الماء، تتخلل دقائق الملح المسافات البينية لجزيئات الماء وتنتشر بانتظام، فيتكون محلول مائي متجانس.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'concept', 'مفهوم المحلول', 'المحلول خليط متجانس التركيب والخواص في جميع أجزائه، بحيث تبدو المكونات كمادة واحدة متجانسة.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'components', 'المذيب والمذاب', 'المذيب هو الوسط المشتت ذو الكمية الأكبر، بينما المذاب هو المادة المنتشرة ذات الكمية الأقل.', 2, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'application', 'الماء كمذيب قطبي', 'يمتلك الماء قدرة فائقة على إذابة العديد من المركبات الأيونية والقطبية بسبب قطبيته العالية ورابطته الهيدروجينية.', 3, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تحديد مكونات المحلول المائي السكري', 'عند إذابة 10 جرامات من السكر في 100 جرام من الماء النقي، حدد كلاً من المذيب والمذاب مع التعليل.', 'المذيب هو الماء لأنه يوجد بالنسبة الأكبر (100 جرام)، والمذاب هو السكر لأنه يوجد بالنسبة الأقل (10 جرامات).', 'المادة الأكثر وفرة في المحلول تمثل المذيب، بينما المادة الأقل تمثل المذاب.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هو المكون الذي يتواجد بنسبة أكبر في المحلول ويعمل على تفكيك جزيئات المادة الأخرى؟', '["أ) المذيب", "ب) المذاب", "ج) الراسب", "د) المعلق"]'::jsonb, '"أ"'::jsonb, 'المذيب هو المادة الموجودة بالنسبة الأكبر في المحلول وتقوم بإذابة المذاب مثل الماء في المحاليل المائية.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# المحلول ومكوناته

## 1. ما هو المحلول؟
المحلول هو مخلوط متجانس من مادتين أو أكثر لا يمكن التمييز بين مكوناته بالعين المجردة.

## 2. مكونات المحلول:
- **المذيب (Solvent):** المادة التي توجد بنسبة أكبر في المحلول وتعمل على إذابة المذاب، مثل الماء (ويعتبر الماء مذيباً عاماً).
- **المذاب (Solute):** المادة التي توجد بنسبة أقل وتتفكك وتنتشر دقائقها بين جزيئات المذيب، مثل ملح الطعام أو السكر.

## 3. تكوّن المحلول:
عند وضع كمية من الملح في الماء، تتخلل دقائق الملح المسافات البينية لجزيئات الماء وتنتشر بانتظام، فيتكون محلول مائي متجانس.', 'المحلول مخلوط متجانس من مادتين أو أكثر يتكون من مذيب ومذاب. المذيب يوجد بنسبة أكبر والمذاب بنسبة أقل. الماء مذيب عام قطبي.', 1);

    -- Lesson 2: أهم أنواع المحاليل وطرق تحضيرها
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'أهم أنواع المحاليل وطرق تحضيرها', 'أن يصنف الطالب المحاليل حسب حالة المادة (صلب، سائل، غاز) وحسب درجة التشبع (مشبع، غير مشبع، فوق مشبع).', '# أنواع المحاليل وطرق تحضيرها

## 1. تصنيف المحاليل حسب حالة المذيب والمذاب:
- **سائل في سائل:** مثل الكحول في الماء.
- **صلب في سائل:** مثل السكر أو الملح في الماء.
- **غاز في سائل:** مثل غاز ثاني أكسيد الكربون في المشروبات الغازية.
- **صلب في صلب:** مثل السبائك المعدنية (الذهب والنحاس).
- **غاز في غاز:** مثل الهواء الجوي.

## 2. تصنيف المحاليل حسب التشبع:
- **محلول غير مشبع:** يقبل إذابة كميات إضافية من المذاب عند درجة حرارة معينة.
- **محلول مشبع:** يحتوي على أقصى كمية ممكنة من المذاب ولا يقبل المزيد عند تلك الحرارة.
- **محلول فوق مشبع:** يحتوي على كمية مذاب أكبر مما يحتويه المحلول المشبع عند نفس الحرارة (يحضر بالتسخين ثم التبريد ببطء).', 2, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'classification', 'تصنيف المحاليل حسب التشبع', 'المحلول المشبع يحتوي على أقصى كمية من المذاب، وغير المشبع يقبل المزيد، وفوق المشبع غير مستقر.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'preparation', 'طرق التحضير', 'تحضير المحاليل القياسية يتطلب وزناً دقيقاً للمذاب وإذابته في حجم محدد من المذيب باستخدام دورق عياري.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'التمييز بين المحلول المشبع وغير المشبع', 'أضيفت بلورة صغيرة من السكر إلى كأس به محلول سكري، فلوحظ أنها ذابت واختفت تماماً. ما نوع المحلول الأصلي؟', 'المحلول الأصلي غير مشبع، لأنه كان قادراً على إذابة كمية إضافية من المذاب عند نفس درجة الحرارة.', 'المحلول غير المشبع يستوعب المزيد من المذاب، بينما المشبع لا يذيب البلورة وتبقى كما هي.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'يُعد الهواء الجوي مثالاً على محلول من نوع:', '["أ) غاز في غاز", "ب) غاز في سائل", "ج) سائل في غاز", "د) صلب في غاز"]'::jsonb, '"أ"'::jsonb, 'الهواء الجوي خليط متجانس من غازات متعددة (نيتروجين، أكسجين وغيرها) فيعتبر محلولاً من نوع غاز في غاز.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# أنواع المحاليل وطرق تحضيرها

## 1. تصنيف المحاليل حسب حالة المذيب والمذاب:
- **سائل في سائل:** مثل الكحول في الماء.
- **صلب في سائل:** مثل السكر أو الملح في الماء.
- **غاز في سائل:** مثل غاز ثاني أكسيد الكربون في المشروبات الغازية.
- **صلب في صلب:** مثل السبائك المعدنية (الذهب والنحاس).
- **غاز في غاز:** مثل الهواء الجوي.

## 2. تصنيف المحاليل حسب التشبع:
- **محلول غير مشبع:** يقبل إذابة كميات إضافية من المذاب عند درجة حرارة معينة.
- **محلول مشبع:** يحتوي على أقصى كمية ممكنة من المذاب ولا يقبل المزيد عند تلك الحرارة.
- **محلول فوق مشبع:** يحتوي على كمية مذاب أكبر مما يحتويه المحلول المشبع عند نفس الحرارة (يحضر بالتسخين ثم التبريد ببطء).', 'أنواع المحاليل: مشبعة، غير مشبعة، وفوق مشبعة. وحسب الحالة الفيزيائية: صلب في سائل، سائل في سائل، غاز في سائل، غاز في غاز.', 1);

    -- Unit 2: الحموض والقواعد
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'الحموض والقواعد', 'الوحدة 2: الحموض والقواعد', 2, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: أهمية وصفات الحموض والقواعد
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'أهمية وصفات الحموض والقواعد', 'أن يتعرف الطالب على خواص الحموض والقواعد، واستخدام الأدلة والكواشف للتمييز بينهما.', '# الحموض والقواعد في حياتنا

## 1. خواص الحموض:
- طعمها حامض أو لاذع (مثل الليمون والخل).
- تغير لون ورقة تباع الشمس الزرقاء إلى اللون الأحمر.
- تتفاعل مع الفلزات النشطة وتطلق غاز الهيدروجين.
- محاليلها المائية توصل التيار الكهربائي لاحتوائها على أيونات الهيدروجين الموجبة (+H).

## 2. خواص القواعد:
- طعمها مر ولها ملمس صابوني لزج.
- تغير لون ورقة تباع الشمس الحمراء إلى اللون الأزرق.
- محاليلها المائية توصل التيار الكهربائي لاحتوائها على أيونات الهيدروكسيد السالبة (-OH).
- تدخل في صناعة الصابون والمنظفات ومواد البناء (مثل هيدروكسيد الكالسيوم أو النورة).', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'properties_acids', 'خواص الحموض', 'الحموض تحتوي على الهيدروجين وتحمر ورقة تباع الشمس وتتفاعل مع الفلزات كالمغنيسيوم والخارصين.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'properties_bases', 'خواص القواعد', 'القواعد تزرق ورقة تباع الشمس ولها ملمس زلق وصابوني وتتفاعل مع الحموض لتكوين أملاح.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'التمييز بين الحمض والقاعدة بورقة تباع الشمس', 'لديك سائلان شفافان (أ) و (ب)، غُمرت ورقة تباع شمس زرقاء في (أ) فتحولت إلى اللون الأحمر، وغُمرت ورقة حمراء في (ب) فتحولت إلى الأزرق. ما طبيعة السائلين؟', 'السائل (أ) حمضي لأنه أحمر ورقة تباع الشمس الزرقاء، والسائل (ب) قاعدي لأنه أزرق ورقة تباع الشمس الحمراء.', 'الأدلة مثل تباع الشمس تكشف عن أيونات الهيدروجين (حمض) أو أيونات الهيدروكسيد (قاعدة).', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'عند غمس ورقة تباع الشمس الحمراء في محلول هيدروكسيد الصوديوم، فإن لونها يتحول إلى:', '["أ) الأزرق", "ب) الأصفر", "ج) الأخضر", "د) يبقى أحمر دون تغيير"]'::jsonb, '"أ"'::jsonb, 'هيدروكسيد الصوديوم مادة قاعدية، والقواعد تحول ورقة تباع الشمس الحمراء إلى اللون الأزرق.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# الحموض والقواعد في حياتنا

## 1. خواص الحموض:
- طعمها حامض أو لاذع (مثل الليمون والخل).
- تغير لون ورقة تباع الشمس الزرقاء إلى اللون الأحمر.
- تتفاعل مع الفلزات النشطة وتطلق غاز الهيدروجين.
- محاليلها المائية توصل التيار الكهربائي لاحتوائها على أيونات الهيدروجين الموجبة (+H).

## 2. خواص القواعد:
- طعمها مر ولها ملمس صابوني لزج.
- تغير لون ورقة تباع الشمس الحمراء إلى اللون الأزرق.
- محاليلها المائية توصل التيار الكهربائي لاحتوائها على أيونات الهيدروكسيد السالبة (-OH).
- تدخل في صناعة الصابون والمنظفات ومواد البناء (مثل هيدروكسيد الكالسيوم أو النورة).', 'الحموض ذات طعم حامض وتحمر تباع الشمس وتنتج أيون الهيدروجين. القواعد ذات طعم مر وملمس صابوني وتزرق تباع الشمس وتنتج أيون الهيدروكسيد.', 1);

    -- Lesson 2: تدرج الحموض والقواعد في قوتها
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'تدرج الحموض والقواعد في قوتها', 'أن يفهم الطالب مفهوم الرقم الهيدروجيني (pH) ومقياس الحموضة وتدرج القوة بين الأحماض والقواعد.', '# الرقم الهيدروجيني وقوة الحموض والقواعد

## 1. مقياس الرقم الهيدروجيني (pH):
مقياس رقمي مدرج من 0 إلى 14 لقياس مدى حموضة أو قاعدية المحلول:
- **pH = 7:** محلول متعادل (مثل الماء النقي).
- **pH < 7:** محلول حمضي (كلما قل الرقم زادت قوة الحمض، ويكون أقواها عند 0 و 1).
- **pH > 7:** محلول قاعدي (كلما زاد الرقم زادت قوة القاعدة، وتكون أقواها عند 13 و 14).

## 2. قوة الحمض والقاعدة:
- **حمض قوي:** يتأين تأيناً تاماً في الماء مثل حمض الهيدروكلوريك (HCl).
- **حمض ضعيف:** يتأين تأيناً جزئياً مثل حمض الخليك (CH3COOH) وحمض الكربونيك.
- **قاعدة قوية:** تتأين تأيناً تاماً مثل هيدروكسيد الصوديوم (NaOH).
- **قاعدة ضعيفة:** تتأين تأيناً جزئياً مثل محلول النشادر (هيدروكسيد الأمونيوم).', 2, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'ph_scale', 'مقياس الرقم الهيدروجيني', 'مقياس الـ pH من 0 إلى 14، 7 متعادل، أقل من 7 حمضي، وأكثر من 7 قاعدي.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'ionization', 'التأين وقوة المحلول', 'الحمض القوي يتفكك كلياً لأيونات هيدروجين بينما الحمض الضعيف يتفكك جزئياً.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'مقارنة قوة محاليل مختلفة بـ pH', 'محلولان: المحلول (س) قيمة pH له تساوي 2، والمحلول (ص) قيمة pH له تساوي 5. أي المحلولين أكثر حموضة؟', 'المحلول (س) أكثر حموضة من المحلول (ص)، لأن تركيز أيونات الهيدروجين يزداد كلما انخفضت قيمة الرقم الهيدروجيني دون 7.', 'في مقياس الـ pH، القيمة الأقل تدل على حمضية أعلى.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'إذا كانت قيمة الرقم الهيدروجيني (pH) لمحلول ما تساوي 12، فإن هذا المحلول يعتبر:', '["أ) قاعدياً قوياً", "ب) حمضياً قوياً", "ج) متعادلاً", "د) حمضياً ضعيفاً"]'::jsonb, '"أ"'::jsonb, 'القيم الأكبر من 7 تشير لمحاليل قاعدية، والقيم القريبة من 14 مثل 12 تدل على قاعدة قوية.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# الرقم الهيدروجيني وقوة الحموض والقواعد

## 1. مقياس الرقم الهيدروجيني (pH):
مقياس رقمي مدرج من 0 إلى 14 لقياس مدى حموضة أو قاعدية المحلول:
- **pH = 7:** محلول متعادل (مثل الماء النقي).
- **pH < 7:** محلول حمضي (كلما قل الرقم زادت قوة الحمض، ويكون أقواها عند 0 و 1).
- **pH > 7:** محلول قاعدي (كلما زاد الرقم زادت قوة القاعدة، وتكون أقواها عند 13 و 14).

## 2. قوة الحمض والقاعدة:
- **حمض قوي:** يتأين تأيناً تاماً في الماء مثل حمض الهيدروكلوريك (HCl).
- **حمض ضعيف:** يتأين تأيناً جزئياً مثل حمض الخليك (CH3COOH) وحمض الكربونيك.
- **قاعدة قوية:** تتأين تأيناً تاماً مثل هيدروكسيد الصوديوم (NaOH).
- **قاعدة ضعيفة:** تتأين تأيناً جزئياً مثل محلول النشادر (هيدروكسيد الأمونيوم).', 'مقياس pH من 0 إلى 14: 7 متعادل، أقل من 7 حمضي، أكبر من 7 قاعدي. الأحماض القوية تتأين كلياً مثل HCl والقواعد القوية مثل NaOH.', 1);

    -- Unit 3: دور التفاعلات الكيميائية للحموض والقواعد في حياتنا
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'دور التفاعلات الكيميائية للحموض والقواعد في حياتنا', 'الوحدة 3: دور التفاعلات الكيميائية للحموض والقواعد في حياتنا', 3, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: تفاعل الحموض والقواعد
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'تفاعل الحموض والقواعد', 'أن يتعرف الطالب على تفاعل التعادل بين الحمض والقاعدة وإنتاج الملح والماء.', '# تفاعل التعادل (Neutralization)

## 1. مفهوم تفاعل التعادل:
هو التفاعل الكيميائي الذي يحدث بين حمض وقاعدة لإنتاج ملح وماء:
حمض + قاعدة ← ملح + ماء

## 2. مثال كيميائي شهير:
تفاعل حمض الهيدروكلوريك مع هيدروكسيد الصوديوم:
HCl + NaOH → NaCl + H2O
(حمض هيدروكلوريك + هيدروكسيد الصوديوم ← كلوريد الصوديوم [ملح الطعام] + ماء)

## 3. التطبيقات الحياتية:
- معالجة حموضة المعدة باستخدام أدوية مضادة للحموضة تحتوي على قواعد ضعيفة (مثل هيدروكسيد المغنيسيوم أو الألومنيوم).
- معالجة التربة الزراعية الحمضية بإضافة الجير المطفأ (هيدروكسيد الكالسيوم).', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'neutralization', 'معادلة التعادل', 'تفاعل التعادل: أيون H+ من الحمض يتحد مع أيون OH- من القاعدة لإنتاج جزيء الماء H2O بالإضافة للأيونات المكونة للملح.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'applications', 'تطبيقات التعادل في الطب والزراعة', 'مضادات الحموضة تعادل زيادة إفراز حمض الهيدروكلوريك في المعدة وتخفف الحرقة.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'كتابة معادلة التعادل', 'اكتب معادلة التفاعل بين حمض النيتريك (HNO3) وهيدروكسيد البوتاسيوم (KOH).', 'HNO3 + KOH → KNO3 + H2O
ينتج نترات البوتاسيوم (ملح) والماء.', 'تفاعل حمض مع هيدروكسيد فلز يعطي دائماً ملحاً وماء.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'الناتج المشترك لجميع تفاعلات التعادل بين الحموض والقواعد هو:', '["أ) الماء والملح", "ب) غاز الهيدروجين والماء", "ج) غاز الأكسجين والملح", "د) حمض جديد وقاعدة جديدة"]'::jsonb, '"أ"'::jsonb, 'تفاعل التعادل بين أي حمض وقاعدة ينتج دائماً ملحاً وماء: حمض + قاعدة ← ملح + ماء.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# تفاعل التعادل (Neutralization)

## 1. مفهوم تفاعل التعادل:
هو التفاعل الكيميائي الذي يحدث بين حمض وقاعدة لإنتاج ملح وماء:
حمض + قاعدة ← ملح + ماء

## 2. مثال كيميائي شهير:
تفاعل حمض الهيدروكلوريك مع هيدروكسيد الصوديوم:
HCl + NaOH → NaCl + H2O
(حمض هيدروكلوريك + هيدروكسيد الصوديوم ← كلوريد الصوديوم [ملح الطعام] + ماء)

## 3. التطبيقات الحياتية:
- معالجة حموضة المعدة باستخدام أدوية مضادة للحموضة تحتوي على قواعد ضعيفة (مثل هيدروكسيد المغنيسيوم أو الألومنيوم).
- معالجة التربة الزراعية الحمضية بإضافة الجير المطفأ (هيدروكسيد الكالسيوم).', 'تفاعل التعادل هو اتحاد الحمض مع القاعدة لإنتاج ملح وماء: HCl + NaOH -> NaCl + H2O. يستخدم في علاج حموضة المعدة ومعالجة التربة.', 1);

    -- Lesson 2: أثر الحموض في أملاح الفلزات
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'أثر الحموض في أملاح الفلزات', 'أن يدرس الطالب تفاعل الحموض مع كربونات الفلزات وتصاعد غاز ثاني أكسيد الكربون.', '# تفاعل الحموض مع أملاح الفلزات

## 1. تفاعل الحموض مع كربونات وبيكربونات الفلزات:
عند إضافة حمض مخفف إلى ملح كربونات فلز (مثل كربونات الكالسيوم أو الحجر الجيري)، يحدث فوران شديد ويتصاعد غاز ثاني أكسيد الكربون:
كربونات الكالسيوم + حمض الهيدروكلوريك ← كلوريد الكالسيوم + ماء + ثاني أكسيد الكربون
CaCO3 + 2HCl → CaCl2 + H2O + CO2↑

## 2. الكشف عن غاز ثاني أكسيد الكربون:
يعكر غاز ثاني أكسيد الكربون ماء الجير الرائق [محلول هيدروكسيد الكالسيوم Ca(OH)2] بسبب تكون راسب أبيض غير ذائب من كربونات الكالسيوم.', 2, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'reaction_carbonates', 'التفاعل مع الكربونات', 'الحموض تحلل أملاح الكربونات محررة غاز ثاني أكسيد الكربون مع تشكل فقاعات فوران.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'limewater_test', 'الكشف بماء الجير', 'ماء الجير الرائق يتعكر عند إمرار غاز CO2 فيه لتشكل كربونات الكالسيوم الشحيحة الذوبان.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'أثر الخل على قشرة البيض', 'ماذا يحدث عند وضع بيضة في كأس يحتوي على الخل المنزلي لعدة ساعات؟ فسر علمياً.', 'تتآكل قشرة البيضة الصلبة ويحدث فوران وتصاعد فقاعات غازية، لأن قشرة البيض تتكون من كربونات الكالسيوم التي تتفاعل مع حمض الخليك متحرراً غاز CO2.', 'تتفاعل الحموض مع كربونات الفلزات وتذيبها محررة غاز ثاني أكسيد الكربون.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'الغاز المتصاعد عند تفاعل حمض الهيدروكلوريك مع كربونات الصوديوم هو:', '["أ) ثاني أكسيد الكربون", "ب) الهيدروجين", "ج) الأكسجين", "د) النيتروجين"]'::jsonb, '"أ"'::jsonb, 'تفاعل الأحماض مع أملاح الكربونات والبيكربونات يؤدي دائماً إلى تصاعد غاز ثاني أكسيد الكربون (CO2).', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# تفاعل الحموض مع أملاح الفلزات

## 1. تفاعل الحموض مع كربونات وبيكربونات الفلزات:
عند إضافة حمض مخفف إلى ملح كربونات فلز (مثل كربونات الكالسيوم أو الحجر الجيري)، يحدث فوران شديد ويتصاعد غاز ثاني أكسيد الكربون:
كربونات الكالسيوم + حمض الهيدروكلوريك ← كلوريد الكالسيوم + ماء + ثاني أكسيد الكربون
CaCO3 + 2HCl → CaCl2 + H2O + CO2↑

## 2. الكشف عن غاز ثاني أكسيد الكربون:
يعكر غاز ثاني أكسيد الكربون ماء الجير الرائق [محلول هيدروكسيد الكالسيوم Ca(OH)2] بسبب تكون راسب أبيض غير ذائب من كربونات الكالسيوم.', 'تتفاعل الحموض مع كربونات الفلزات محررة غاز ثاني أكسيد الكربون والماء والملح. يعكر غاز CO2 ماء الجير الرائق.', 1);

    -- Lesson 3: المطر الحمضي
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'المطر الحمضي', 'أن يتعرف الطالب على ظاهرة المطر الحمضي، أسباب تكونه، وآثاره البيئية على المباني والتربة والغابات.', '# المطر الحمضي وآثاره البيئية

## 1. ما هو المطر الحمضي؟
هو مطر يمتلك رقم هيدروجيني (pH) أقل من 5.6، نتيجة ذوبان غازات أكاسيد الكبريت وأكاسيد النيتروجين المنبعثة من المصانع ومحطات توليد الكهرباء وعوادم السيارات في مياه السحب والأمطار.

## 2. الغازات المسببة:
- ثاني أكسيد الكبريت (SO2) ← يتحول إلى حمض الكبريتيك (H2SO4).
- أكاسيد النيتروجين (NOx) ← تتحول إلى حمض النيتريك (HNO3).

## 3. الأضرار البيئية:
- تآكل المنشآت والمباني التاريخية المصنوعة من الحجر الجيري والرخام.
- تدمير الغابات وموت الأشجار وحرق أوراقها.
- زيادة حموضة مياه الأنهار والبحيرات مما يؤدي لموت الأسماك والكائنات المائية.
- تآكل المعادن والجسور وهياكل السيارات.', 3, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'acid_rain_cause', 'أسباب تشكل المطر الحمضي', 'الانبعاثات الصناعية المحتوية على SO2 و NO2 تذوب في بخار ماء السحب مكونة أحماضاً قوية.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'environmental_impact', 'الأثر البيئي وطرق الحد منه', 'يؤدي المطر الحمضي لموت الغابات وتآكل الآثار. للحد منه تستخدم الفلاتر والمرشحات في المصانع.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تفسير تآكل تماثيل الرخام بالمدن الصناعية', 'علل: تتآكل التماثيل والمباني الأثرية الرخامية في المناطق القريبة من المصانع بسرعة تفوق مثيلاتها في المناطق الريفية.', 'بسبب سقوط الأمطار الحمضية الناتجة عن انبعاثات المصانع، حيث يتفاعل حمض الكبريتيك والنيتريك في المطر مع كربونات الكالسيوم المكونة للرخام والحجر الجيري ويؤدي لذوبانها وتفتتها.', 'المطر الحمضي يتفاعل مع الصخور الجيرية والرخام ويتلفها.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ينتج المطر الحمضي بشكل رئيسي عن ذوبان غازين في مياه الأمطار هما:', '["أ) أكاسيد الكبريت وأكاسيد النيتروجين", "ب) الأكسجين والنيتروجين", "ج) الميثان والهيليوم", "د) الهيدروجين وبخار الماء"]'::jsonb, '"أ"'::jsonb, 'أكاسيد الكبريت وأكاسيد النيتروجين تنبعث من الوقود الأحفوري وتذوب في المطر مكونة أحماضاً تسقط كمطر حمضي.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# المطر الحمضي وآثاره البيئية

## 1. ما هو المطر الحمضي؟
هو مطر يمتلك رقم هيدروجيني (pH) أقل من 5.6، نتيجة ذوبان غازات أكاسيد الكبريت وأكاسيد النيتروجين المنبعثة من المصانع ومحطات توليد الكهرباء وعوادم السيارات في مياه السحب والأمطار.

## 2. الغازات المسببة:
- ثاني أكسيد الكبريت (SO2) ← يتحول إلى حمض الكبريتيك (H2SO4).
- أكاسيد النيتروجين (NOx) ← تتحول إلى حمض النيتريك (HNO3).

## 3. الأضرار البيئية:
- تآكل المنشآت والمباني التاريخية المصنوعة من الحجر الجيري والرخام.
- تدمير الغابات وموت الأشجار وحرق أوراقها.
- زيادة حموضة مياه الأنهار والبحيرات مما يؤدي لموت الأسماك والكائنات المائية.
- تآكل المعادن والجسور وهياكل السيارات.', 'المطر الحمضي ذو pH أقل من 5.6، ينتج عن أكاسيد الكبريت والنيتروجين. يسبب تآكل المباني الحجرية وموت الكائنات المائية وتلف الغابات.', 1);

    -- Unit 4: الإنسان والفضاء الكوني
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'الإنسان والفضاء الكوني', 'الوحدة 4: الإنسان والفضاء الكوني', 4, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: الكون
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الكون', 'أن يتعرف الطالب على مكونات الكون من مجرات ونجوم وكواكب وسدم، وموقع المجموعة الشمسية في مجرة درب التبانة.', '# الكون الفسيح ومكوناته

## 1. تعريف الكون:
هو الفضاء الشاسع غير المحدود الممتد الذي يحتوي على بلايين المجرات والنجوم والكواكب والأجرام السماوية والمادة والطاقة.

## 2. المكونات الأساسية للكون:
- **المجرات (Galaxies):** تجمعات هائلة تضم مليارات النجوم والغازات والغبار الكوني. مجرتنا هي «مجرة درب التبانة» (أو درب اللبانة) وهي مجرة لولبية حلزونية.
- **النجوم (Stars):** أجرام سماوية غازية مضيئة وملتهبة وساخنة بذاتها، تولد طاقتها بالاندماج النووي، وأقربها إلينا هو الشمس.
- **الكواكب (Planets):** أجرام سماوية معتمة تدور حول النجوم وتعكس ضوءها، وتضم مجموعتنا الشمسية 8 كواكب رئيسية.
- **السدم (Nebulae):** سحب كونية ضخمة من الغازات والغبار تمثل مهد ولادة النجوم.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'universe_structure', 'بنية الكون والمجرات', 'الكون يضم مليارات المجرات، ومجرتنا درب التبانة حلزونية الشكل تقع شمسنا في أحد أذرعها.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'stars_planets', 'الفرق بين النجوم والكواكب', 'النجوم أجسام مضيئة بذاتها ومصدر للطاقة، بينما الكواكب معتمة تستمد ضوءها من نجمها الأم.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'قياس المسافات الكونية بالسنة الضوئية', 'لماذا لا يستخدم العلماء وحدة الكيلومتر لقياس المسافات بين النجوم والمجرات، وما الوحدة المستخدمة بديلاً عنها؟', 'لأن المسافات بين النجوم شاسعة جداً ويصعب التعبير عنها بالكيلومترات، وتستخدم وحدة «السنة الضوئية» (المسافة التي يقطعها الضوء في سنة كاملة وتساوي حوالي 9.46 تريليون كم).', 'سرعة الضوء 300 ألف كم/ثانية، فالسنة الضوئية مقياس مسافة فلكية للأجرام البعيدة.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'تنتمي مجموعتنا الشمسية إلى مجرة لولبية حلزونية تُعرف باسم:', '["أ) درب التبانة", "ب) المرأة المسلسلة (أندروميدا)", "ج) سحابة ماجلان", "د) قنطورس"]'::jsonb, '"أ"'::jsonb, 'مجموعتنا الشمسية تقع في أحد أذرع مجرة درب التبانة الحلزونية.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# الكون الفسيح ومكوناته

## 1. تعريف الكون:
هو الفضاء الشاسع غير المحدود الممتد الذي يحتوي على بلايين المجرات والنجوم والكواكب والأجرام السماوية والمادة والطاقة.

## 2. المكونات الأساسية للكون:
- **المجرات (Galaxies):** تجمعات هائلة تضم مليارات النجوم والغازات والغبار الكوني. مجرتنا هي «مجرة درب التبانة» (أو درب اللبانة) وهي مجرة لولبية حلزونية.
- **النجوم (Stars):** أجرام سماوية غازية مضيئة وملتهبة وساخنة بذاتها، تولد طاقتها بالاندماج النووي، وأقربها إلينا هو الشمس.
- **الكواكب (Planets):** أجرام سماوية معتمة تدور حول النجوم وتعكس ضوءها، وتضم مجموعتنا الشمسية 8 كواكب رئيسية.
- **السدم (Nebulae):** سحب كونية ضخمة من الغازات والغبار تمثل مهد ولادة النجوم.', 'الكون فضاء غير محدود يحتوي على المجرات والنجوم والكواكب. مجرتنا هي درب التبانة. تقاس المسافات الفلكية بالسنة الضوئية.', 1);

    -- Lesson 2: إرتياد الفضاء
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'إرتياد الفضاء', 'أن يتعرف الطالب على وسائل استكشاف الفضاء من تلسكوبات وأقمار صناعية ومركبات فضائية ورواد فضاء.', '# إرتياد واستكشاف الفضاء

## 1. وسائل استكشاف الفضاء:
- **المراصد والتلسكوبات الفلكية:** الأرضية والفضائية (مثل تلسكوب هابل وجيمس ويب) لرصد الأشعة الكونية والضوء المنبعث من النجوم.
- **الأقمار الصناعية:** تدور حول الأرض في مدارات محددة وتستخدم للاتصالات، البث التلفزيوني، الأرصاد الجوية، والاستشعار عن بعد.
- **المسابير الفضائية:** مركبات غير مأهولة تُرسل في رحلات بعيدة لاستكشاف كواكب ومذنبات المجموعة الشمسية.
- **محطات الفضاء الدولية (ISS):** مختبرات علمية عملاقة تدور حول الأرض مجهزة لإقامة رواد الفضاء لفترات طويلة وإجراء التجارب في بيئة انعدام الجاذبية.

## 2. صعوبات إرتياد الفضاء:
- انعدام الجاذبية وتأثيره على ضمور العضلات وهشاشة العظام.
- غياب الأكسجين والضغط الجوي والحاجة لبدلات فضائية خاصة.
- الإشعاعات الكونية الضارة ودرجات الحرارة الشديدة التباين.', 2, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'space_tools', 'أدوات ريادة الفضاء', 'التلسكوبات، الصواريخ الفضائية، الأقمار الصناعية، والمحطات المأهولة تمثل منظومة غزو الفضاء.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'astronaut_challenges', 'تحديات بيئة الفضاء', 'انعدام الجاذبية، الإشعاع الكوني، ونقص الأكسجين تتطلب تقنيات دعم حياة فائقة التطور.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'أهمية بدلة رائد الفضاء', 'لماذا لا يمكن لرائد الفضاء الخروج إلى الفضاء الخارجي بدون ارتداء البدلة الفضائية المخصصة؟', 'لأن الفضاء الخارجي فراغ يخلو من الأكسجين والضغط الجوي، وبه إشعاعات كونية خطيرة وتباين حراري حاد؛ فتوفر البدلة الأكسجين والضغط المناسب والعزل الحراري والحماية من الإشعاع.', 'بدلة الفضاء تعد بمثابة سفينة فضائية مصغرة تحافظ على استقرار وظائف الجسم الحيوية.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'أجهزة تدور حول الأرض وتُستخدم في البث التلفزيوني ونقل الاتصالات ومراقبة الطقس تسمى:', '["أ) الأقمار الصناعية", "ب) المذنبات", "ج) النيازك", "د) السدم"]'::jsonb, '"أ"'::jsonb, 'الأقمار الصناعية أجهزة صناعية تُطلق في مدارات حول الأرض لخدمة الاتصالات والطقس والاستكشاف العلمي.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# إرتياد واستكشاف الفضاء

## 1. وسائل استكشاف الفضاء:
- **المراصد والتلسكوبات الفلكية:** الأرضية والفضائية (مثل تلسكوب هابل وجيمس ويب) لرصد الأشعة الكونية والضوء المنبعث من النجوم.
- **الأقمار الصناعية:** تدور حول الأرض في مدارات محددة وتستخدم للاتصالات، البث التلفزيوني، الأرصاد الجوية، والاستشعار عن بعد.
- **المسابير الفضائية:** مركبات غير مأهولة تُرسل في رحلات بعيدة لاستكشاف كواكب ومذنبات المجموعة الشمسية.
- **محطات الفضاء الدولية (ISS):** مختبرات علمية عملاقة تدور حول الأرض مجهزة لإقامة رواد الفضاء لفترات طويلة وإجراء التجارب في بيئة انعدام الجاذبية.

## 2. صعوبات إرتياد الفضاء:
- انعدام الجاذبية وتأثيره على ضمور العضلات وهشاشة العظام.
- غياب الأكسجين والضغط الجوي والحاجة لبدلات فضائية خاصة.
- الإشعاعات الكونية الضارة ودرجات الحرارة الشديدة التباين.', 'استكشاف الفضاء يتم عبر التلسكوبات، الأقمار الصناعية، المحطات الفضائية والمسابير. يواجه رواد الفضاء انعدام الجاذبية والإشعاع الفضائي.', 1);

    -- Unit 5: المغناطيسية والحث الكهرومغناطيسي
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'المغناطيسية والحث الكهرومغناطيسي', 'الوحدة 5: المغناطيسية والحث الكهرومغناطيسي', 5, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: المغناطيس وطرق التمغنط
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'المغناطيس وطرق التمغنط', 'أن يتعرف الطالب على خواص المغناطيس، أقطابه، وطرق التمغنط (بالدلك، باللمس، بالتيار الكهربائي).', '# المغناطيس وطرائق التمغنط

## 1. خواص المغناطيس:
- يجذب المواد المغناطيسية مثل الحديد والصلب والنيكل والكوبالت.
- له قطبان: قطب شمالي (ش / N) وقطب جنوبي (ج / S).
- الأقطاب المغناطيسية المتشابهة تتنافر، والمختلفة تتجاذب.
- تتركز قوة المغناطيس عند قطبيه وتنعدم في منتصفه.

## 2. طرائق التمغنط:
1. **التمغنط بالدلك:** دلك مسمار حديدي بقطب مغناطيسي في اتجاه واحد عدة مرات.
2. **التمغنط بالتأثير (اللمس أو الحث):** تقريب مادة مغناطيسية من مغناطيس قوي.
3. **التمغنط بالكهرباء:** لف سلك معزول حول قضيب حديدي وتمرير تيار كهربائي مستمر فيه.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'magnetic_poles', 'أقطاب المغناطيس والمجال', 'لكل مغناطيس قطبان شمالي وجنوبي، وتخرج خطوط المجال من القطب الشمالي نحو الجنوبي.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'magnetization_methods', 'طرق التمغنط', 'الدلك، التأثير، والكهرباء هي الطرق الأساسية لتحويل الحديد العادي إلى مغناطيس.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'قاعدة الأقطاب المتجاذبة والمتنافرة', 'عُلق مغناطيس تعليقاً حراً وقُرب قطب شمالي لمغناطيس آخر من قطبه الشمالي، فماذا يحدث؟ ولماذا؟', 'يتنافران ويبتعد المغناطيس المعلق، لأن الأقطاب المغناطيسية المتشابهة تتنافر.', 'الأقطاب المتشابهة تتنافر دائماً (شمالي مع شمالي، أو جنوبي مع جنوبي).', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'تتركز قوة الجذب في المغناطيس عند:', '["أ) القطبين", "ب) المنتصف", "ج) الحواف الجانبية", "د) تتوزع بالتساوي تماماً"]'::jsonb, '"أ"'::jsonb, 'قوة المغناطيس تتركز عند القطبين (الشمالي والجنوبي) وتنعدم في منطقة الوسط.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# المغناطيس وطرائق التمغنط

## 1. خواص المغناطيس:
- يجذب المواد المغناطيسية مثل الحديد والصلب والنيكل والكوبالت.
- له قطبان: قطب شمالي (ش / N) وقطب جنوبي (ج / S).
- الأقطاب المغناطيسية المتشابهة تتنافر، والمختلفة تتجاذب.
- تتركز قوة المغناطيس عند قطبيه وتنعدم في منتصفه.

## 2. طرائق التمغنط:
1. **التمغنط بالدلك:** دلك مسمار حديدي بقطب مغناطيسي في اتجاه واحد عدة مرات.
2. **التمغنط بالتأثير (اللمس أو الحث):** تقريب مادة مغناطيسية من مغناطيس قوي.
3. **التمغنط بالكهرباء:** لف سلك معزول حول قضيب حديدي وتمرير تيار كهربائي مستمر فيه.', 'المغناطيس له قطبان: شمالي وجنوبي، الأقطاب المتشابهة تتنافر والمختلفة تتجاذب. طرق التمغنط: بالدلك، بالتأثير، وبالتيار الكهربائي.', 1);

    -- Lesson 2: أهمية المغناطيس الكهربائي في حياتنا
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'أهمية المغناطيس الكهربائي في حياتنا', 'أن يشرح الطالب تركيب المغناطيس الكهربائي وكيفية زيادة شدته وتطبيقاته اليومية والصناعية.', '# المغناطيس الكهربائي وتطبيقاته

## 1. تركيب المغناطيس الكهربائي:
يتكون من سلك نحاسي معزول ملفوف حول ساق من الحديد المطاوع، ويتصل طرفاه بمصدر تيار كهربائي مستمر (بطارية).

## 2. العوامل المؤثرة في شدة المغناطيس الكهربائي:
- زيادة شدة التيار الكهربائي المار في الملف.
- زيادة عدد لفات السلك المعزول.
- استخدام قلب من الحديد المطاوع.

## 3. تطبيقاته في الحياة اليومية والصناعة:
- الأوناش والرافعات الكهرومغناطيسية لرفع خردة الحديد والسيارات في المصانع والموانئ.
- الجرس الكهربائي المنزلي.
- السماعات والميكروفونات ومكبرات الصوت.
- أجهزة التصوير بالرنين المغناطيسي (MRI) في المستشفيات.', 2, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'electromagnet_design', 'تركيب المغناطيس الكهربائي', 'المغناطيس الكهربائي مؤقت، يعمل فقط عند مرور التيار ويفقد مغنطته عند قطعه.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'practical_uses', 'تطبيقات صناعية وطبية', 'الجرس الكهربائي، المحركات، وروافع الخردة وأجهزة الرنين المغناطيسي تعتمد عليه.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'زيادة قوة المغناطيس الكهربائي', 'اقترح طريقتين لمضاعفة قوة المغناطيس الكهربائي المستخدم في تجربة مدرسية.', '1) زيادة عدد لفات السلك النحاسي حول ساق الحديد. 2) زيادة شدة التيار الكهربائي بإضافة بطارية إضافية على التوالي.', 'شدة المجال المغناطيسي تتناسب طردياً مع عدد اللفات وشدة التيار الكهربائي.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'يفقد المغناطيس الكهربائي خاصية الجذب المغناطيسي تماماً عندما:', '["أ) ينقطع التيار الكهربائي عنه", "ب) يزداد عدد لفات الملف", "ج) يوضع بداخله حديد مطاوع", "د) تنخفض درجة حرارة السلك"]'::jsonb, '"أ"'::jsonb, 'المغناطيس الكهربائي مغناطيس مؤقت، تنشأ مغنطته بتدفق التيار وتزول فور انقطاعه.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# المغناطيس الكهربائي وتطبيقاته

## 1. تركيب المغناطيس الكهربائي:
يتكون من سلك نحاسي معزول ملفوف حول ساق من الحديد المطاوع، ويتصل طرفاه بمصدر تيار كهربائي مستمر (بطارية).

## 2. العوامل المؤثرة في شدة المغناطيس الكهربائي:
- زيادة شدة التيار الكهربائي المار في الملف.
- زيادة عدد لفات السلك المعزول.
- استخدام قلب من الحديد المطاوع.

## 3. تطبيقاته في الحياة اليومية والصناعة:
- الأوناش والرافعات الكهرومغناطيسية لرفع خردة الحديد والسيارات في المصانع والموانئ.
- الجرس الكهربائي المنزلي.
- السماعات والميكروفونات ومكبرات الصوت.
- أجهزة التصوير بالرنين المغناطيسي (MRI) في المستشفيات.', 'المغناطيس الكهربائي يتكون من ملف يمر به تيار حول حديد مطاوع. تزداد قوته بزيادة عدد اللفات والتيار. يدخل في الجرس الكهربائي والروافع.', 1);

    -- Lesson 3: الحث الكهرومغناطيسي وتطبيقاته في الحياة
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الحث الكهرومغناطيسي وتطبيقاته في الحياة', 'أن يتعرف الطالب على ظاهرة الحث الكهرومغناطيسي واكتشاف فاراداي ومبدأ عمل المولد الكهربائي (الدينامو).', '# الحث الكهرومغناطيسي والمولدات

## 1. ظاهرة الحث الكهرومغناطيسي:
هي ظاهرة توليد تيار كهربائي (يسمى تياراً تأثيرياً أو حثياً) وقوة دافعة كهربائية في موصل نتيجة تغير خطوط المجال المغناطيسي التي تقطع هذا الموصل. اكتشف هذه الظاهرة العالم الإنجليزي مايكل فاراداي.

## 2. المولد الكهربائي (الدينامو):
جهاز يحول الطاقة الميكانيكية (الحركية) إلى طاقة كهربائية بالحث الكهرومغناطيسي.
- **تركيبه:** ملف قابل للدوران بين قطبي مغناطيس قوي، حلقتان معدنيتان، وفرشاتان من الكربون.
- **عمله:** عند دوران الملف داخل المجال المغناطيسي يقطع خطوط الفيض فيتولد فيه تيار كهربائي متردد.

## 3. المحول الكهربائي (Transformer):
جهاز يستخدم لرفع أو خفض الجهد الكهربائي المتردد (محول رافع أو خافض) لنقل الطاقة الكهربائية بكفاءة عبر المسافات الطويلة.', 3, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'faraday_law', 'تجربة فاراداي', 'تحريك المغناطيس داخل ملف حلزوني يولد تياراً كهربائياً لحظياً يسجله الجلفانومتر.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'generator_transformer', 'الدينامو والمحول', 'الدينامو يحول الحركة لكهرباء، والمحول يرفع أو يخفض الجهد لنقل الطاقة بفاقد قليل.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'مبدأ عمل دينامو الدراجة الهوائية', 'كيف يضيء مصباح الدراجة الهوائية عند دوران عجلاتها دون وجود بطارية كيميائية؟', 'تدور أسطوانة الدينامو المتصلة بإطار العجلة فيدور مغناطيس داخل ملف ثابت، مما يولد تياراً كهربائياً حثياً يغذي المصباح ويضيئه.', 'تحول الطاقة الحركية لعجلة الدراجة إلى طاقة كهربائية عبر الحث الكهرومغناطيسي.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'الجهاز الذي يقوم بتحويل الطاقة الحركية (الميكانيكية) إلى طاقة كهربائية يُسمى:', '["أ) المولد الكهربائي (الدينامو)", "ب) المحرك الكهربائي", "ج) المكثف الكهربائي", "د) الأميتر"]'::jsonb, '"أ"'::jsonb, 'المولد الكهربائي (الدينامو) يحول الطاقة الميكانيكية إلى طاقة كهربائية بناءً على الحث الكهرومغناطيسي.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# الحث الكهرومغناطيسي والمولدات

## 1. ظاهرة الحث الكهرومغناطيسي:
هي ظاهرة توليد تيار كهربائي (يسمى تياراً تأثيرياً أو حثياً) وقوة دافعة كهربائية في موصل نتيجة تغير خطوط المجال المغناطيسي التي تقطع هذا الموصل. اكتشف هذه الظاهرة العالم الإنجليزي مايكل فاراداي.

## 2. المولد الكهربائي (الدينامو):
جهاز يحول الطاقة الميكانيكية (الحركية) إلى طاقة كهربائية بالحث الكهرومغناطيسي.
- **تركيبه:** ملف قابل للدوران بين قطبي مغناطيس قوي، حلقتان معدنيتان، وفرشاتان من الكربون.
- **عمله:** عند دوران الملف داخل المجال المغناطيسي يقطع خطوط الفيض فيتولد فيه تيار كهربائي متردد.

## 3. المحول الكهربائي (Transformer):
جهاز يستخدم لرفع أو خفض الجهد الكهربائي المتردد (محول رافع أو خافض) لنقل الطاقة الكهربائية بكفاءة عبر المسافات الطويلة.', 'الحث الكهرومغناطيسي هو توليد تيار بتغير المجال المغناطيسي (فاراداي). الدينامو يحول الطاقة الحركية لكهربائية والمحول يعدل الجهد.', 1);

    -- Lesson 4: الموجات الكهرومغناطيسية
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الموجات الكهرومغناطيسية', 'أن يتعرف الطالب على طبيعة الموجات الكهرومغناطيسية وسرعتها وأقسام الطيف الكهرومغناطيسي واستخداماته.', '# الموجات الكهرومغناطيسية والطيف

## 1. ما هي الموجات الكهرومغناطيسية؟
هي موجات مستعرضة تتكون من مجالين أحدهما كهربائي والآخر مغناطيسي يتذبذبان ويتعامدان على بعضهما البعض وعلى اتجاه انتشار الموجة، وتنتشر في الفراغ بسرعة الضوء (300,000 كم/ثانية).

## 2. الطيف الكهرومغناطيسي (Electromagnetic Spectrum):
مرتبة حسب زيادة التردد ونقصان الطول الموجي:
1. موجات الراديو والتلفزيون (الأطول موجة والأقل طاقة).
2. موجات الميكروويف (الرادار والاتصالات وأفران الميكروويف).
3. الأشعة تحت الحمراء (الحرارية، أجهزة التحكم عن بعد).
4. الضوء المرئي (ألوان الطيف السبعة من الأحمر للبنفسجي).
5. الأشعة فوق البنفسجية (تعقيم، إنتاج فيتامين د).
6. الأشعة السينية (أشعة إكس للتشخيص الطبي وتصوير العظام).
7. أشعة جاما (الأعلى طاقة وتردداً، تستخدم في علاج الأورام السرطانية).', 4, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'em_nature', 'طبيعة الموجة الكهرومغناطيسية', 'موجة مستعرضة لا تحتاج لوسط مادي وتنتقل في الفراغ بسرعة 300,000 كم/ث.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'spectrum_types', 'أقسام الطيف وتطبيقاتها', 'يشمل الطيف موجات الراديو، الضوء المرئي، الأشعة السينية، وأشعة جاما عالية الطاقة.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'استخدام الأشعة السينية في الطب', 'لماذا تظهر العظام واضحة باللون الأبيض في صورة الأشعة السينية (X-ray) بينما تظهر الأنسجة الرخوة داكنة؟', 'لأن العظام تحتوي على الكالسيوم ذي الكثافة العالية الذي يمتص الأشعة السينية ويمنع نفاذها إلى فيلم الكشف، بينما تخترق الأشعة الأنسجة الرخوة والجلد بسهولة.', 'امتصاص الأشعة يعتمد على كثافة وتركيب النسيج البيولوجي.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'أعلى موجات الطيف الكهرومغناطيسي من حيث التردد والطاقة هي:', '["أ) أشعة جاما", "ب) موجات الراديو", "ج) الأشعة تحت الحمراء", "د) الضوء المرئي"]'::jsonb, '"أ"'::jsonb, 'أشعة جاما تمتلك أقصر طول موجي وأعلى تردد وطاقة في الطيف الكهرومغناطيسي.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# الموجات الكهرومغناطيسية والطيف

## 1. ما هي الموجات الكهرومغناطيسية؟
هي موجات مستعرضة تتكون من مجالين أحدهما كهربائي والآخر مغناطيسي يتذبذبان ويتعامدان على بعضهما البعض وعلى اتجاه انتشار الموجة، وتنتشر في الفراغ بسرعة الضوء (300,000 كم/ثانية).

## 2. الطيف الكهرومغناطيسي (Electromagnetic Spectrum):
مرتبة حسب زيادة التردد ونقصان الطول الموجي:
1. موجات الراديو والتلفزيون (الأطول موجة والأقل طاقة).
2. موجات الميكروويف (الرادار والاتصالات وأفران الميكروويف).
3. الأشعة تحت الحمراء (الحرارية، أجهزة التحكم عن بعد).
4. الضوء المرئي (ألوان الطيف السبعة من الأحمر للبنفسجي).
5. الأشعة فوق البنفسجية (تعقيم، إنتاج فيتامين د).
6. الأشعة السينية (أشعة إكس للتشخيص الطبي وتصوير العظام).
7. أشعة جاما (الأعلى طاقة وتردداً، تستخدم في علاج الأورام السرطانية).', 'الموجات الكهرومغناطيسية مستعرضة تنتشر بالفراغ بسرعة الضوء. تشمل الراديو، الضوء المرئي، الأشعة السينية، وأشعة جاما الأكثر طاقة.', 1);

    -- Unit 6: الإخراج في الكائنات الحية
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'الإخراج في الكائنات الحية', 'الوحدة 6: الإخراج في الكائنات الحية', 6, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: الإخراج في الطلائعيات (الأميبا)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الإخراج في الطلائعيات (الأميبا)', 'أن يتعرف الطالب على مفهوم الإخراج وكيف تتخلص الكائنات وحيدة الخلية كالأميبا من الفضلات والماء الزائد بواسطة الفجوة المنقبضة.', '# الإخراج في الكائنات الدقيقة وحيدة الخلية

## 1. مفهوم الإخراج الحيوي:
هو تخلص الكائن الحي من الفضلات والمواد السامة الناتجة عن عمليات الأيض (التمثيل الغذائي) مثل اليوريا وثاني أكسيد الكربون والماء الزائد والأملاح.

## 2. الإخراج في الأميبا والبراميسيوم:
- **الفجوة المنقبضة (Contractile Vacuole):** هي العضية المتخصصة في تجميع الماء الزائد والأملاح الذائبة وطردها خارج الخلية للحفاظ على الضغط الأسموزي الداخلي.
- **الانتشار البسيط (Simple Diffusion):** يتم التخلص من الفضلات النيتروجينية وغاز ثاني أكسيد الكربون بالانتشار المباشر عبر الغشاء البلازمي الرقيق إلى الوسط المائي المحيط.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'excretion_definition', 'تعريف الإخراج الحيوي', 'التخلص من نواتج الهدم والتمثيل الغذائي الضارة للحفاظ على ثبات البيئة الداخلية للكائن.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'contractile_vacuole', 'الفجوة المنقبضة', 'تجمع الفجوة المنقبضة الماء الزائد وتفرغه خارج غشاء الأميبا بانتظام لتمنع انفجار الخلية.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'وظيفة الفجوة المنقبضة في مياه البرك', 'ماذا تتوقع أن يحدث لأميبا تعيش في بركة ماء عذب إذا تم تثبيط عمل الفجوة المنقبضة؟', 'سيتراكم الماء الداخلي داخل الخلية بالخاصية الأسموزية حتى تنتفخ وتنفجر الخلية وتموت الأميبا.', 'الفجوة المنقبضة تعمل كمضخة لطرد الماء الزائد وضبط التوازن المائي للخلية.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'العضية المسؤولة عن التخلص من الماء الزائد في الأميبا تسمى:', '["أ) الفجوة المنقبضة", "ب) الفجوة الغذائية", "ج) الميتوكوندريا", "د) الريبوسوم"]'::jsonb, '"أ"'::jsonb, 'الفجوة المنقبضة هي المسؤولة عن طرد الماء الزائد والحفاظ على التوازن الأسموزي في الأميبا والبراميسيوم.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# الإخراج في الكائنات الدقيقة وحيدة الخلية

## 1. مفهوم الإخراج الحيوي:
هو تخلص الكائن الحي من الفضلات والمواد السامة الناتجة عن عمليات الأيض (التمثيل الغذائي) مثل اليوريا وثاني أكسيد الكربون والماء الزائد والأملاح.

## 2. الإخراج في الأميبا والبراميسيوم:
- **الفجوة المنقبضة (Contractile Vacuole):** هي العضية المتخصصة في تجميع الماء الزائد والأملاح الذائبة وطردها خارج الخلية للحفاظ على الضغط الأسموزي الداخلي.
- **الانتشار البسيط (Simple Diffusion):** يتم التخلص من الفضلات النيتروجينية وغاز ثاني أكسيد الكربون بالانتشار المباشر عبر الغشاء البلازمي الرقيق إلى الوسط المائي المحيط.', 'الإخراج هو التخلص من فضلات الأيض. في الأميبا يتم إخراج الفضلات بالانتشار عبر الغشاء والماء الزائد بواسطة الفجوة المنقبضة.', 1);

    -- Lesson 2: الإخراج في النبات
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الإخراج في النبات', 'أن يشرح الطالب طرق الإخراج في النبات عبر الثغور (النتح) والعديسات والإدماع وتخزين الفضلات.', '# الإخراج عند النباتات

## 1. خصائص الإخراج في النبات:
النباتات لا تمتلك جهاز إخراج متخصص كالحيوانات، لأن معدل أيضها أبطأ، وفضلاتها أقل سمية ويمكن إعادة استخدامها (مثل استخدام CO2 الناتج من التنفس في البناء الضوئي).

## 2. طرق الإخراج في النبات:
- **النتح (Transpiration):** خروج الماء الزائد على هيئة بخار ماء عبر الثغور المنتشرة في الأوراق بنسبة 90%.
- **الإدماع (Guttation):** خروج قطرات مائية سائلة عبر فتحات خاصة على حواف الأوراق تسمى «الثغور المائية» في الصباح الباكر عند ارتفاع الرطوبة.
- **العديسات وقلف الأشجار:** التخلص من بعض الغازات والماء عبر شقوق السيقان الخشبية.
- **تساقط الأوراق:** تخزين بعض الأملاح والفضلات غير القابلة للذوبان (مثل بلورات أوكسالات الكالسيوم) في خلايا الأوراق وتسقط معها في الخريف.', 2, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'plant_excretion_nature', 'طبيعة إخراج النبات', 'معدل فضلات النبات قليل ويمكن تدويرها؛ فالأكسجين فضل بناء ضوئي يُستخدم في التنفس.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'transpiration_guttation', 'النتح والإدماع', 'النتح خروج بخار ماء عبر الثغور، والإدماع خروج قطرات سائلة من الثغور المائية.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'أهمية عملية النتح لرفع العصارة', 'كيف تساعد عملية النتح في صعود الماء والأملاح المعدنية من الجذور إلى قمم الأشجار الشاهقة؟', 'يولد تبخر الماء من خلايا الورقة قوة سحب أسموزية وتوتراً في أوعية الخشب تسحب عمود الماء إلى أعلى (قوة الشد النتحي).', 'النتح يولد قوة شد تسحب الماء لأعلى ويساهم في تبريد النبات في الأيام الحارة.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'العملية التي يفقد بها النبات الماء الزائد على هيئة بخار عبر الثغور تسمى:', '["أ) النتح", "ب) الإدماع", "ج) البناء الضوئي", "د) التنفس"]'::jsonb, '"أ"'::jsonb, 'النتح هو فقد الماء على شكل بخار ماء من خلال الثغور الموجودة في الأوراق وسيقان النباتات الخضراء.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# الإخراج عند النباتات

## 1. خصائص الإخراج في النبات:
النباتات لا تمتلك جهاز إخراج متخصص كالحيوانات، لأن معدل أيضها أبطأ، وفضلاتها أقل سمية ويمكن إعادة استخدامها (مثل استخدام CO2 الناتج من التنفس في البناء الضوئي).

## 2. طرق الإخراج في النبات:
- **النتح (Transpiration):** خروج الماء الزائد على هيئة بخار ماء عبر الثغور المنتشرة في الأوراق بنسبة 90%.
- **الإدماع (Guttation):** خروج قطرات مائية سائلة عبر فتحات خاصة على حواف الأوراق تسمى «الثغور المائية» في الصباح الباكر عند ارتفاع الرطوبة.
- **العديسات وقلف الأشجار:** التخلص من بعض الغازات والماء عبر شقوق السيقان الخشبية.
- **تساقط الأوراق:** تخزين بعض الأملاح والفضلات غير القابلة للذوبان (مثل بلورات أوكسالات الكالسيوم) في خلايا الأوراق وتسقط معها في الخريف.', 'النبات يخرج الماء بالنتح (بخار عبر الثغور) والإدماع (قطرات عبر الثغور المائية). تتخلص النباتات من بعض الفضلات بتساقط الأوراق.', 1);

    -- Lesson 3: الإخراج في الإنسان
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الإخراج في الإنسان', 'أن يتعرف الطالب على تركيب الجهاز البولي في الإنسان (الكليتان، الحالبان، المثانة، ومجرى البول) ودور النفرون في تنقية الدم.', '# الجهاز البولي وتنقية الدم في الإنسان

## 1. أعضاء الجهاز البولي:
- **الكليتان:** عضوان على شكل حبتي فاصوليا يقعان في التجويف البطني خلف الغشاء البريتوني، وظيفتها تنقية الدم من الفضلات النيتروجينية (البولينا واليوريك أسيد) وتنظيم الأملاح وحجم الدم.
- **الحالبان:** أنبوبان عضليان ينقلان البول قطرة بقطرة من حوض الكلية إلى المثانة.
- **المثانة البولية:** كيس عضلي مرن يجمع البول مؤقتاً لحين تفريغه.
- **الإحليل (مجرى البول):** قناة يمر عبرها البول إلى خارج الجسم.

## 2. النفرون (وحدة الكلية الوظيفية):
تحتوي كل كلية على حوالي مليون وحدة أنبوبية كلوية (نفرون). يمر الدم فيها بعمليتين:
1. **الترشيح (Filtration):** في محفظة بومان حيث تُرشح البلازما والمواد الصغيرة عدا خلايا الدم والبروتينات.
2. **إعادة الامتصاص (Reabsorption):** في الأنابيب الكلوية حيث يُعاد امتصاص 99% من الماء والجلوكوز والأملاح النافعة إلى الدم.', 3, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'urinary_anatomy', 'تشريح الجهاز البولي', 'يتكون من الكليتين والحالبين والمثانة والإحليل، وتعمل الكليتان على تصفية 180 لتراً من الدم يومياً.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'nephron_physiology', 'وظيفة النفرون', 'الترشيح في كبيبة بومان يتبعه إعادة امتصاص لمعظم الماء والجلوكوز ليخرج البول المركز باليوريا.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تفسير غياب السكر في بول الشخص السليم', 'لماذا لا يظهر سكر الجلوكوز في بول الشخص السليم رغم أنه يُرشح في محفظة بومان؟', 'لأن الأنابيب الكلوية تقوم بإعادة امتصاص الجلوكوز بالكامل (100%) بالنقل النشط إلى الشعيرات الدموية المحيطة.', 'الكلية تحافظ على المواد الغذائية النافعة وتطرح فقط الفضلات النيتروجينية الزائدة.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'الوحدة الوظيفية الأساسية المسؤولة عن ترشيح وتنقية الدم داخل الكلية هي:', '["أ) النفرون (الوحدة الأنبوبية الكلوية)", "ب) الحويصلة الهوائية", "ج) الخلية الكبدية", "د) العقدة اللمفاوية"]'::jsonb, '"أ"'::jsonb, 'النفرون هو الوحدة المجهرية التركيبية والوظيفية في الكلية التي ترشح الدم وتكون البول.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# الجهاز البولي وتنقية الدم في الإنسان

## 1. أعضاء الجهاز البولي:
- **الكليتان:** عضوان على شكل حبتي فاصوليا يقعان في التجويف البطني خلف الغشاء البريتوني، وظيفتها تنقية الدم من الفضلات النيتروجينية (البولينا واليوريك أسيد) وتنظيم الأملاح وحجم الدم.
- **الحالبان:** أنبوبان عضليان ينقلان البول قطرة بقطرة من حوض الكلية إلى المثانة.
- **المثانة البولية:** كيس عضلي مرن يجمع البول مؤقتاً لحين تفريغه.
- **الإحليل (مجرى البول):** قناة يمر عبرها البول إلى خارج الجسم.

## 2. النفرون (وحدة الكلية الوظيفية):
تحتوي كل كلية على حوالي مليون وحدة أنبوبية كلوية (نفرون). يمر الدم فيها بعمليتين:
1. **الترشيح (Filtration):** في محفظة بومان حيث تُرشح البلازما والمواد الصغيرة عدا خلايا الدم والبروتينات.
2. **إعادة الامتصاص (Reabsorption):** في الأنابيب الكلوية حيث يُعاد امتصاص 99% من الماء والجلوكوز والأملاح النافعة إلى الدم.', 'الجهاز البولي يتكون من الكليتين والحالبين والمثانة ومجرى البول. النفرون هو وحدة التنقية التي تقوم بالترشيح وإعادة الامتصاص.', 1);

    -- Lesson 4: الإخراج عن طريق الجلد
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الإخراج عن طريق الجلد', 'أن يشرح الطالب تركيب الجلد (البشرة والأدمة) ودور الغدد العرقية في تنظيم حرارة الجسم وإخراج العرق.', '# الجلد ووظيفة الإخراج وتنظيم الحرارة

## 1. طبقات الجلد الأساسية:
- **البشرة (Epidermis):** الطبقة السطحية الخارجية، تتكون من خلايا ميتة تحتوي على مادة الكيراتين القرنية وخلايا صبغية تفرز صبغة الميلانين.
- **الأدمة (Dermis):** الطبقة السميكة الداخلية وتحتوي على الأوعية الدموية، النهايات العصبية الحسية، بصيلات الشعر، الغدد الدهنية، والغدد العرقية.

## 2. الغدد العرقية ووظيفة العرق:
- **الغدة العرقية:** أنبوبة ملتفة في الأدمة تمتص الماء والأملاح ونسبة ضئيلة من اليوريا من الدم وتفرزها كعرق عبر مسام الجلد.
- **الوظيفة الحيوية للعرق:** تبريد الجسم وخفض درجة حرارته عند تبخر العرق، والتخلص من الفضلات والأملاح الزائدة.', 4, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'skin_structure', 'تركيب طبقات الجلد', 'البشرة توفر الحماية الميكانيكية والكيميائية، والأدمة تحتوي على الأعصاب والغدد العرقية والأوعية.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'sweat_thermoregulation', 'العرق وتنظيم الحرارة', 'تبخر قطرات العرق يمتص حرارة الجسم الزائدة ويحافظ على درجة حرارة ثابتة (37 درجة مئوية).', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تفسير زيادة التعرق صيفاً وقلة التبول', 'علل: يزداد إفراز العرق صيفاً ويقل حجم البول، بينما يحدث العكس في فصل الشتاء.', 'صيفاً تتسع الأوعية الدموية بالجلد وتنشط الغدد العرقية لتبريد الجسم فيخرج معظم الماء كعرق ويقل ما يخرج كبول؛ وشتاءً تضيق الأوعية فيقل العرق ويتجه الماء للكليتين.', 'الجسم يحافظ على توازنه المائي والحراري عبر الموازنة بين العرق والبول.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'العضو الذي يقوم بتنظيم درجة حرارة الجسم وإخراج الماء والأملاح عبر الغدد العرقية هو:', '["أ) الجلد", "ب) الكبد", "ج) الرئة", "د) البنكرياس"]'::jsonb, '"أ"'::jsonb, 'الجلد يفرز العرق بواسطة الغدد العرقية لخفض حرارة الجسم عند التبخر وطرح الأملاح والماء.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# الجلد ووظيفة الإخراج وتنظيم الحرارة

## 1. طبقات الجلد الأساسية:
- **البشرة (Epidermis):** الطبقة السطحية الخارجية، تتكون من خلايا ميتة تحتوي على مادة الكيراتين القرنية وخلايا صبغية تفرز صبغة الميلانين.
- **الأدمة (Dermis):** الطبقة السميكة الداخلية وتحتوي على الأوعية الدموية، النهايات العصبية الحسية، بصيلات الشعر، الغدد الدهنية، والغدد العرقية.

## 2. الغدد العرقية ووظيفة العرق:
- **الغدة العرقية:** أنبوبة ملتفة في الأدمة تمتص الماء والأملاح ونسبة ضئيلة من اليوريا من الدم وتفرزها كعرق عبر مسام الجلد.
- **الوظيفة الحيوية للعرق:** تبريد الجسم وخفض درجة حرارته عند تبخر العرق، والتخلص من الفضلات والأملاح الزائدة.', 'الجلد يتكون من البشرة والأدمة. الغدد العرقية تفرز العرق المحتوي على ماء وأملاح وقليل من اليوريا لتنظيم درجة حرارة الجسم.', 1);

    -- Unit 7: التكاثر في الكائنات الحية
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'التكاثر في الكائنات الحية', 'الوحدة 7: التكاثر في الكائنات الحية', 7, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: التكاثر في النباتات الزهرية
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'التكاثر في النباتات الزهرية', 'أن يتعرف الطالب على تركيب الزهرة، والتلقيح الذاتي والخلطي، والإخصاب وتكوين الثمار والبذور.', '# التكاثر الجنسي في النباتات الزهرية

## 1. أجزاء الزهرة النموذجية:
- **الكأس:** وريقات خضراء تسمى السبلات لحماية البرعم الزهري.
- **التويج:** وريقات ملونة ذات رائحة تسمى البتلات لجذب الحشرات.
- **الطلع (عضو التذكير):** يتكون من أسدية، وكل سداة تتكون من خيط ومتك ينتج حبوب اللقاح.
- **المتاع (عضو التأنيث):** يتكون من كربلة أو أكثر تضم مبيضاً (به البويضات) وقلماً وميسماً.

## 2. التلقيح والإخصاب:
- **التلقيح (Pollination):** انتقال حبوب اللقاح من المتك إلى الميسم (تلقيح ذاتي في نفس الزهرة، أو خلطي بين زهرتين).
- **الإخصاب (Fertilization):** اندماج النواة الذكرية لحبة اللقاح مع نواة البويضة داخل المبيض لتكوين الزيجوت (اللاقحة) التي تنمو إلى جنين البذرة، ويتحول المبيض إلى ثمرة.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'flower_parts', 'أجزاء الزهرة', 'الطلع هو عضو التذكير وينتج حبوب اللقاح، والمتاع عضو التأنيث ويحتوي على المبيض والبويضات.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'pollination_fertilization', 'التلقيح والإخصاب', 'التلقيح انتقال حبوب اللقاح، والإخصاب اندماج النوى لتكوين البذور والثمار.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'الفرق بين التلقيح الذاتي والخلطي', 'قارن بين التلقيح الذاتي والتلقيح الخلطي من حيث انتقال حبوب اللقاح.', 'التلقيح الذاتي: تنتقل حبوب اللقاح من متك الزهرة إلى ميسم نفس الزهرة أو زهرة أخرى على نفس النبات. التلقيح الخلطي: تنتقل حبوب اللقاح إلى ميسم زهرة على نبات آخر من نفس النوع بواسطة الرياح أو الحشرات.', 'التلقيح الخلطي يزيد من التنوع الوراثي للنباتات وقوتها.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'عضو التذكير في الزهرة الذي ينتج حبوب اللقاح يسمى:', '["أ) الطلع (الأسدية)", "ب) المتاع (الكربلة)", "ج) التويج (البتلات)", "د) الكأس (السبلات)"]'::jsonb, '"أ"'::jsonb, 'الطلع هو عضو التذكير في الزهرة ويتكون من أسدية تحمل المتوك التي تنتج حبوب اللقاح.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# التكاثر الجنسي في النباتات الزهرية

## 1. أجزاء الزهرة النموذجية:
- **الكأس:** وريقات خضراء تسمى السبلات لحماية البرعم الزهري.
- **التويج:** وريقات ملونة ذات رائحة تسمى البتلات لجذب الحشرات.
- **الطلع (عضو التذكير):** يتكون من أسدية، وكل سداة تتكون من خيط ومتك ينتج حبوب اللقاح.
- **المتاع (عضو التأنيث):** يتكون من كربلة أو أكثر تضم مبيضاً (به البويضات) وقلماً وميسماً.

## 2. التلقيح والإخصاب:
- **التلقيح (Pollination):** انتقال حبوب اللقاح من المتك إلى الميسم (تلقيح ذاتي في نفس الزهرة، أو خلطي بين زهرتين).
- **الإخصاب (Fertilization):** اندماج النواة الذكرية لحبة اللقاح مع نواة البويضة داخل المبيض لتكوين الزيجوت (اللاقحة) التي تنمو إلى جنين البذرة، ويتحول المبيض إلى ثمرة.', 'الزهرة عضو التكاثر في النبات. الطلع ينتج حبوب اللقاح والمتاع يحتوي البويضات. التلقيح يتبعه إخصاب لتكوين البذرة والمبيض يصبح ثمرة.', 1);

    -- Lesson 2: التكاثر في الحيوان والإنسان
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'التكاثر في الحيوان والإنسان', 'أن يشرح الطالب التكاثر الجنسي، وتكوين الأمشاج (الحيوان المنوي والبويضة)، والإخصاب والحمل والولادة.', '# التكاثر الجنسي في الإنسان والحيوان

## 1. الأمشاج المذكرة والمؤنثة:
- **الحيوان المنوي:** مشيج مذكر مجهري متحرك ذو ذيل، يُنتج في الخصيتين بأعداد هائلة.
- **البويضة:** مشيج مؤنث كبير وساكن وغني بالغذاء، يُنتج في المبيضين بمعدل بويضة واحدة شهرياً بالتبادل.

## 2. الإخصاب وتكوين الجنين:
- يحدث الإخصاب في الثلث الأول من قناة فالوب (قناة البيض) باندماج نواة الحيوان المنوي (23 كروموسوم) مع نواة البويضة (23 كروموسوم) لتكوين الزيجوت (46 كروموسوم).
- تنقسم اللاقحة انقسامات ميتوزية متتالية وتنغرس في بطانة الرحم لتنمو مكونة الجنين وتتغذى عبر المشيمة والحبل السري لمدة 9 أشهر حتى الولادة.', 2, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'gametes', 'الأمشاج المذكرة والمؤنثة', 'الحيوان المنوي متحرك ويحمل 23 كروموسوماً، والبويضة ساكنة وتحمل 23 كروموسوماً.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'fertilization_development', 'الإخصاب ونمو الجنين', 'يحدث الإخصاب في قناة فالوب وينغرس الجنين في الرحم حيث يكتمل نموه خلال فترة الحمل.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب عدد الكروموسومات في الزيجوت', 'كم عدد الكروموسومات في الخلية الناتجة عن إخصاب بويضة بشرية بحيوان منوي؟ وما دلالة ذلك؟', '46 كروموسوماً (23 زوجاً)، حيث يساهم الحيوان المنوي بـ 23 كروموسوماً والبويضة بـ 23، ليعود العدد الثنائي الكامل المميز للنوع البشري.', 'اندماج الأمشاج الأحادية يعيد العدد الكروموسومي الكامل (2n).', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'المكان الطبيعي الذي يحدث فيه إخصاب البويضة بالحيوان المنوي في الجهاز التناسلي للأنثى هو:', '["أ) قناة فالوب (قناة المبيض)", "ب) الرحم", "ج) المبيض", "د) المهبل"]'::jsonb, '"أ"'::jsonb, 'يحدث الإخصاب الطبيعي في الثلث الأول من قناة فالوب قبل انتقال البويضة المخصبة للاستقرار في جدار الرحم.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# التكاثر الجنسي في الإنسان والحيوان

## 1. الأمشاج المذكرة والمؤنثة:
- **الحيوان المنوي:** مشيج مذكر مجهري متحرك ذو ذيل، يُنتج في الخصيتين بأعداد هائلة.
- **البويضة:** مشيج مؤنث كبير وساكن وغني بالغذاء، يُنتج في المبيضين بمعدل بويضة واحدة شهرياً بالتبادل.

## 2. الإخصاب وتكوين الجنين:
- يحدث الإخصاب في الثلث الأول من قناة فالوب (قناة البيض) باندماج نواة الحيوان المنوي (23 كروموسوم) مع نواة البويضة (23 كروموسوم) لتكوين الزيجوت (46 كروموسوم).
- تنقسم اللاقحة انقسامات ميتوزية متتالية وتنغرس في بطانة الرحم لتنمو مكونة الجنين وتتغذى عبر المشيمة والحبل السري لمدة 9 أشهر حتى الولادة.', 'التكاثر الجنسي يقوم على اندماج الحيوان المنوي مع البويضة في قناة فالوب لتكوين الزيجوت (46 كروموسوم) الذي ينمو في الرحم إلى جنين.', 1);

    -- Unit 8: أمراض الجهازين البولي والتناسلي
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'أمراض الجهازين البولي والتناسلي', 'الوحدة 8: أمراض الجهازين البولي والتناسلي', 8, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: أمراض تصيب الجهاز البولي
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'أمراض تصيب الجهاز البولي', 'أن يتعرف الطالب على أمراض الجهاز البولي كالفشل الكلوي، حصى الكلى، والتهابات المسالك، وأسبابها وطرق الوقاية.', '# أمراض الكلى والمسالك البولية

## 1. الفشل الكلوي (Kidney Failure):
- **المفهوم:** توقف إحدى الكليتين أو كلتيهما عن أداء وظائف ترشيح وتنقية الدم، مما يؤدي لتراكم السموم واليوريا في الدم (تسمم بولي).
- **الأسباب:** مضاعفات ارتفاع ضغط الدم والسكري، الإفراط في المسكنات، التهابات الكلى المزمنة، وقلة شرب الماء.
- **العلاج:** الغسيل الكلوي (الديلزة الدموية) ثلاث مرات أسبوعياً، أو زراعة كلية من متبرع متطابق.

## 2. حصوات الكلى والمسالك:
- ترسبات صلبة من أملاح الكالسيوم أو اليورات أو الأوكسالات تتكون في حوض الكلية أو الحالب مسببة مغصاً كلوياً حاداً وصعوبة وتبولاً مدمماً.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'renal_failure', 'الفشل الكلوي والغسيل', 'الفشل الكلوي يؤدي لتسمم بولي، ويستخدم جهاز الكلية الصناعية لترشيح الدم عبر غشاء شبه منفذ.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'kidney_stones', 'حصى الكلى والوقاية', 'قلة شرب الماء وزيادة الأملاح تؤدي لتكون الحصوات. الوقاية بشرب الماء النقي والتقليل من الأملاح.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'طريقة عمل الكلية الصناعية', 'كيف يقوم جهاز الغسيل الكلوي بتنقية دم المريض المصاب بالفشل الكلوي؟', 'يمر دم المريض عبر أنابيب محاطة بسائل غسيل خاص مفصول بغشاء شبه منفذ، فتنتقل اليوريا والسموم من الدم إلى السائل بالانتشار بينما تظل خلايا الدم والبروتينات.', 'الكلية الصناعية تعتمد على مبدأ الانتشار الغشائي لإزالة الفضلات.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'أهم إجراء وقائي يومي للحماية من تكون حصوات الكلى وترسب الأملاح هو:', '["أ) شرب كميات كافية من الماء النقي يومياً", "ب) الإفراط في تناول اللحوم والبروتينات", "ج) حبس البول لفترات طويلة", "د) تناول المسكنات عند أي ألم خفيف"]'::jsonb, '"أ"'::jsonb, 'شرب من 2 إلى 3 لترات من الماء يومياً يخفف تركيز الأملاح في البول ويمنع تبلورها وترسبها كحصوات.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# أمراض الكلى والمسالك البولية

## 1. الفشل الكلوي (Kidney Failure):
- **المفهوم:** توقف إحدى الكليتين أو كلتيهما عن أداء وظائف ترشيح وتنقية الدم، مما يؤدي لتراكم السموم واليوريا في الدم (تسمم بولي).
- **الأسباب:** مضاعفات ارتفاع ضغط الدم والسكري، الإفراط في المسكنات، التهابات الكلى المزمنة، وقلة شرب الماء.
- **العلاج:** الغسيل الكلوي (الديلزة الدموية) ثلاث مرات أسبوعياً، أو زراعة كلية من متبرع متطابق.

## 2. حصوات الكلى والمسالك:
- ترسبات صلبة من أملاح الكالسيوم أو اليورات أو الأوكسالات تتكون في حوض الكلية أو الحالب مسببة مغصاً كلوياً حاداً وصعوبة وتبولاً مدمماً.', 'الفشل الكلوي هو عجز الكلى عن تصفية الدم من اليوريا والسموم، يعالج بالغسيل الكلوي. تتكون الحصى من ترسب الأملاح بقلة شرب الماء.', 1);

    -- Lesson 2: أمراض تصيب الجهاز التناسلي
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'أمراض تصيب الجهاز التناسلي', 'أن يتعرف الطالب على الأمراض المعدية المنقولة جنسياً (كالزهري، السيلان، والإيدز) ومسبباتها وأعراضها وطرق الحماية.', '# الأمراض المنقولة جنسياً (STDs)

## 1. مرض السيلان (Gonorrhea):
- تسببه بكتيريا مكورة، يؤدي لالتهابات حادة في مجرى البول وإفرازات صديدية وألم حارق عند التبول، وقد يسبب العقم إذا أهمل علاجه بالمضادات الحيوية.

## 2. مرض الزهري (Syphilis):
- تسببه بكتيريا لولبية حلزونية (اللولبية الشاحبة)، يظهر بقرحة صلبة غير مؤلمة ثم طفح جلدي، ويؤدي في مراحله المتأخرة لتلف الجهاز العصبي والقلب.

## 3. مرض نقص المناعة المكتسب (الإيدز - AIDS):
- يسببه فيروس HIV، يهاجم خلايا الدم البيضاء اللمفاوية (T4) ويدمر الجهاز المناعي مما يجعل الجسم عرضة للعدوى الانتهازية والأورام.
- طرق انتقاله: العلاقات المحرمة، نقل الدم الملوث، الأدوات الحادة الملوثة، ومن الأم المصابة لجنينها.', 2, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'bacterial_stds', 'الأمراض البكتيرية (السيلان والزهري)', 'تسببها بكتيريا معدية وتعالج بالمضادات الحيوية مبكراً لتفادي العقم وتلف الأعضاء.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'hiv_aids', 'فيروس الإيدز وخطورته', 'فيروس نقص المناعة يهاجم الخلايا التائية ويدمر مناعة الجسم، والوقاية بالالتزام بالأخلاق وتجنب نقل الدم غير المفحوص.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'خطورة فيروس HIV على الجهاز المناعي', 'لماذا يعجز مريض الإيدز عن مقاومة نزلات البرد العادية أو الميكروبات البسيطة؟', 'لأن فيروس HIV يدمر الخلايا اللمفاوية التائية المساعدة المسؤولة عن تنسيق عمل جهاز المناعة، فيفقد الجسم خطوط دفاعه الرئيسية وتفتك به العدوى الانتهازية.', 'الإيدز يدمر جهاز المناعة كلياً تاركاً الجسم بلا حماية.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'المرض الفيروسي الخطير الذي يهاجم خلايا الدم اللمفاوية ويدمر الجهاز المناعي للإنسان هو:', '["أ) الإيدز (نقص المناعة المكتسب)", "ب) السيلان", "ج) الملاريا", "د) الكوليرا"]'::jsonb, '"أ"'::jsonb, 'الإيدز يسببه فيروس HIV الذي يهاجم الجهاز المناعي ويدمر الخلايا اللمفاوية التائية.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# الأمراض المنقولة جنسياً (STDs)

## 1. مرض السيلان (Gonorrhea):
- تسببه بكتيريا مكورة، يؤدي لالتهابات حادة في مجرى البول وإفرازات صديدية وألم حارق عند التبول، وقد يسبب العقم إذا أهمل علاجه بالمضادات الحيوية.

## 2. مرض الزهري (Syphilis):
- تسببه بكتيريا لولبية حلزونية (اللولبية الشاحبة)، يظهر بقرحة صلبة غير مؤلمة ثم طفح جلدي، ويؤدي في مراحله المتأخرة لتلف الجهاز العصبي والقلب.

## 3. مرض نقص المناعة المكتسب (الإيدز - AIDS):
- يسببه فيروس HIV، يهاجم خلايا الدم البيضاء اللمفاوية (T4) ويدمر الجهاز المناعي مما يجعل الجسم عرضة للعدوى الانتهازية والأورام.
- طرق انتقاله: العلاقات المحرمة، نقل الدم الملوث، الأدوات الحادة الملوثة، ومن الأم المصابة لجنينها.', 'الأمراض التناسلية تشمل السيلان والزهري (بكتيرية) والإيدز (فيروسي يدمر خلايا المناعة T4). الوقاية بالالتزام الأخلاقي وفحص الدم.', 1);

    -- Lesson 3: صحة وسلامة الجهازين البولي والتناسلي
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'صحة وسلامة الجهازين البولي والتناسلي', 'أن يكتسب الطالب عادات صحية وسلوكية سليمة للحفاظ على سلامة الجهازين البولي والتناسلي.', '# الإرشادات الصحية للوقاية والنظافة الشخصية

## 1. قواعد الحفاظ على صحة الجهاز البولي:
- شرب كميات وافرة من الماء النقي (لا تقل عن 2-3 لتر يومياً).
- عدم حبس البول عند الشعور بالحاجة للتبول تجنباً لارتجاعه والتهاب المثانة والكليتين.
- التقليل من تناول الأطعمة شديدة الملوحة والتوابل والمشروبات الغازية.
- علاج التهابات الحلق واللوزتين بالمضادات الحيوية لتجنب التهاب كبيبات الكلى المناعي.

## 2. قواعد الحفاظ على صحة الجهاز التناسلي:
- العناية التامة بالنظافة الشخصية والاستحمام بانتظام.
- التمسك بالقيم الأخلاقية والدينية التي تحرم العلاقات غير الشرعية.
- استشارة الطبيب فوراً عند ظهور أي إفرازات أو آلام غير طبيعية.', 3, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'urinary_hygiene', 'إرشادات صحة الكلى', 'شرب الماء، عدم حبس البول، تقليل الملح، وممارسة الرياضة تحمي الكلى والمسالك.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'reproductive_health', 'النظافة والصحة الوقائية', 'النظافة الشخصية المستمرة والوعي الصحي يقيان من العدوى البكتيرية والفطرية.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'أضرار حبس البول المتكرر', 'ما هي الأضرار الصحية المترتبة على حبس البول لفترات طويلة باستمرار؟', 'يؤدي لضعف عضلات المثانة وتمددها، وركود البول الذي يوفر بيئة خصبة لتكاثر البكتيريا وحدوث التهابات المسالك وصعود العدوى إلى الكليتين.', 'التفريغ المنتظم للمثانة يطهر المسالك ويمنع نمو الميكروبات.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'أحد السلوكيات الخاطئة التي تؤدي إلى ضعف عضلات المثانة والتهاب المسالك البولية هو:', '["أ) حبس البول لفترات طويلة", "ب) شرب الماء النقي بكثرة", "ج) ممارسة الرياضة بانتظام", "د) التقليل من تناول الأملاح"]'::jsonb, '"أ"'::jsonb, 'حبس البول يضغط على المثانة ويزيد من احتمالية الإصابة بالتهابات بكتيرية وصعودها للكلى.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# الإرشادات الصحية للوقاية والنظافة الشخصية

## 1. قواعد الحفاظ على صحة الجهاز البولي:
- شرب كميات وافرة من الماء النقي (لا تقل عن 2-3 لتر يومياً).
- عدم حبس البول عند الشعور بالحاجة للتبول تجنباً لارتجاعه والتهاب المثانة والكليتين.
- التقليل من تناول الأطعمة شديدة الملوحة والتوابل والمشروبات الغازية.
- علاج التهابات الحلق واللوزتين بالمضادات الحيوية لتجنب التهاب كبيبات الكلى المناعي.

## 2. قواعد الحفاظ على صحة الجهاز التناسلي:
- العناية التامة بالنظافة الشخصية والاستحمام بانتظام.
- التمسك بالقيم الأخلاقية والدينية التي تحرم العلاقات غير الشرعية.
- استشارة الطبيب فوراً عند ظهور أي إفرازات أو آلام غير طبيعية.', 'سلامة الجهازين البولي والتناسلي تتطلب شرب الماء بوفرة، عدم حبس البول، النظافة الشخصية اليومية، وتجنب الإفراط في المسكنات والأملاح.', 1);

    -- Part 2: العلوم - الجزء الثاني
    INSERT INTO parts (grade_subject_id, part_number, title)
    VALUES (v_gs_id, 2, 'العلوم - الجزء الثاني')
    ON CONFLICT (grade_subject_id, part_number) DO UPDATE SET title = EXCLUDED.title
    RETURNING id INTO v_part_id;

    -- Register primary document: science_9_2.pdf
    SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'كتب_الصف_التاسع/science_9_2.pdf' AND part_id = v_part_id;
    IF v_doc_id IS NULL THEN
        INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
        VALUES (v_grade_id, v_subj_id, v_part_id, 'كتاب العلوم - الجزء الثاني', 'كتب_الصف_التاسع/science_9_2.pdf', true)
        RETURNING id INTO v_doc_id;
    ELSE
        UPDATE curriculum_documents SET title = 'كتاب العلوم - الجزء الثاني', processed = true WHERE id = v_doc_id;
    END IF;

    -- Unit 1: تفاعلات العناصر والمركبات
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'تفاعلات العناصر والمركبات', 'الوحدة 1: تفاعلات العناصر والمركبات', 1, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: أكاسيد العناصر
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'أكاسيد العناصر', 'أن يميز الطالب بين الأكاسيد الفلزية (القاعدية) والأكاسيد اللافلزية (الحمضية) وتفاعلاتها مع الماء.', '# أكاسيد العناصر الكيميائية

## 1. ما هي الأكاسيد؟
هي مركبات كيميائية تنتج عن اتحاد عنصر ما مع غاز الأكسجين.

## 2. أقسام الأكاسيد:
- **الأكاسيد القاعدية (أكاسيد الفلزات):** تتكون من اتحاد الفلز مع الأكسجين (مثل أكسيد المغنيسيوم MgO، وأكسيد الكالسيوم CaO). وعندما تذوب في الماء تكون محاليل قلوية (قواعد) تزرق تباع الشمس:
MgO + H2O → Mg(OH)2
- **الأكاسيد الحمضية (أكاسيد اللافلزات):** تتكون من اتحاد لافلز مع الأكسجين (مثل ثاني أكسيد الكربون CO2، وثاني أكسيد الكبريت SO2). وتذوب في الماء مكونة أحماضاً تحمر تباع الشمس:
CO2 + H2O → H2CO3 (حمض الكربونيك)', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'basic_oxides', 'الأكاسيد القاعدية', 'أكاسيد الفلزات تذوب بالماء لتعطي قلويات كهيدروكسيد الصوديوم وهيدروكسيد المغنيسيوم.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'acidic_oxides', 'الأكاسيد الحمضية', 'أكاسيد اللافلزات تذوب لتعطي أحماضاً كحمض الكربونيك وحمض الكبريتوز.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تفاعل حرق شريط المغنيسيوم', 'عند إحراق شريط مغنيسيوم في الهواء ينتج مسحوق أبيض يذوب في الماء. ما اسم المسحوق وما أثر المحلول على تباع الشمس؟', 'المسحوق الأبيض هو أكسيد المغنيسيوم (MgO). ومحلوله المائي هيدروكسيد المغنيسيوم، وهو قلوي يزرق ورقة تباع الشمس الحمراء.', 'المغنيسيوم فلز يعطي أكسيداً قاعدياً قلوي التأثير.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'أكسيد الكبريت (SO2) يعتبر من الأكاسيد الحمضية لأنه عند ذوبانه في الماء يُكوّن:', '["أ) حمضاً يحمر ورقة تباع الشمس", "ب) قاعدة تزرق ورقة تباع الشمس", "ج) محلولاً ملحياً متعادلاً", "د) غاز الهيدروجين"]'::jsonb, '"أ"'::jsonb, 'أكاسيد اللافلزات مثل SO2 تذوب في الماء مكونة أحماضاً تحول ورقة تباع الشمس إلى اللون الأحمر.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# أكاسيد العناصر الكيميائية

## 1. ما هي الأكاسيد؟
هي مركبات كيميائية تنتج عن اتحاد عنصر ما مع غاز الأكسجين.

## 2. أقسام الأكاسيد:
- **الأكاسيد القاعدية (أكاسيد الفلزات):** تتكون من اتحاد الفلز مع الأكسجين (مثل أكسيد المغنيسيوم MgO، وأكسيد الكالسيوم CaO). وعندما تذوب في الماء تكون محاليل قلوية (قواعد) تزرق تباع الشمس:
MgO + H2O → Mg(OH)2
- **الأكاسيد الحمضية (أكاسيد اللافلزات):** تتكون من اتحاد لافلز مع الأكسجين (مثل ثاني أكسيد الكربون CO2، وثاني أكسيد الكبريت SO2). وتذوب في الماء مكونة أحماضاً تحمر تباع الشمس:
CO2 + H2O → H2CO3 (حمض الكربونيك)', 'الأكاسيد مركبات الأكسجين. أكاسيد الفلزات قاعدية تذوب لتعطي قلويات، وأكاسيد اللافلزات حمضية تذوب لتعطي أحماضاً.', 1);

    -- Lesson 2: آثار ضارة للأكسدة
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'آثار ضارة للأكسدة', 'أن يتعرف الطالب على ظاهرة صدأ الحديد، وشروطه، وكيفية حماية المعادن من التآكل والصدأ.', '# صدأ الحديد ومقاومة التآكل

## 1. صدأ الحديد (Rusting):
طبقة هشة بنية محمرة تتكون على سطح الحديد نتيجة تفاعله البطيء مع أكسجين الهواء بوجود الرطوبة (الماء)، وتركيبها الكيميائي أكسيد الحديد المائي (Fe2O3.nH2O).

## 2. شروط حدوث الصدأ:
1. وجود غاز الأكسجين.
2. وجود الرطوبة (بخار الماء).

## 3. طرق حماية الحديد من الصدأ:
- **الدهان والطلاء الزيتي:** عزل الحديد عن الهواء والرطوبة.
- **الجلفنة (Galvanization):** تغطية الحديد بطبقة رقيقة من الخارصين (الزنك) غير القابل للصدأ.
- **الطلاء بالكهرباء:** طلاء الحديد بطبقة من الكروم أو القصدير أو النيكل.
- **صنع السبائك المقاومة للصدأ:** مثل الفولاذ الذي لا يصدأ (الستانلس ستيل).', 2, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rust_chemistry', 'كيمياء الصدأ', 'يتأكسد الحديد بفعل الأكسجين والماء مكوناً أكسيد الحديد المائي الهش الذي يتفتت ويكشف طبقات جديدة.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'protection_methods', 'طرق حماية المعادن', 'الجلفنة بالزنك والدهان وسبائك الستانلس ستيل تعزل المعدن وتمنع تآكله.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'مقارنة الصدأ في بيئات مختلفة', 'لماذا تصدأ هياكل السيارات في مدينة عدن أو الحديدة الساحلية أسرع بكثير من مدينة صنعاء؟', 'بسبب ارتفاع نسبة الرطوبة الجوية ووجود رذاذ الأملاح في هواء المدن الساحلية، حيث تعمل الأملاح على تسريع التفاعل الكهروكيميائي للصدأ.', 'الملوحة والرطوبة العالية تسرعان من أكسدة الحديد وتآكله.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'العملية التي يتم فيها تغطية الحديد بطبقة من الخارصين (الزنك) لحمايته من الصدأ تسمى:', '["أ) الجلفنة", "ب) الأكسدة", "ج) الاختزال", "د) التقطير"]'::jsonb, '"أ"'::jsonb, 'الجلفنة هي غمس الحديد في مصهور الزنك ليكون طبقة عازلة تحميه من الرطوبة والأكسجين.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# صدأ الحديد ومقاومة التآكل

## 1. صدأ الحديد (Rusting):
طبقة هشة بنية محمرة تتكون على سطح الحديد نتيجة تفاعله البطيء مع أكسجين الهواء بوجود الرطوبة (الماء)، وتركيبها الكيميائي أكسيد الحديد المائي (Fe2O3.nH2O).

## 2. شروط حدوث الصدأ:
1. وجود غاز الأكسجين.
2. وجود الرطوبة (بخار الماء).

## 3. طرق حماية الحديد من الصدأ:
- **الدهان والطلاء الزيتي:** عزل الحديد عن الهواء والرطوبة.
- **الجلفنة (Galvanization):** تغطية الحديد بطبقة رقيقة من الخارصين (الزنك) غير القابل للصدأ.
- **الطلاء بالكهرباء:** طلاء الحديد بطبقة من الكروم أو القصدير أو النيكل.
- **صنع السبائك المقاومة للصدأ:** مثل الفولاذ الذي لا يصدأ (الستانلس ستيل).', 'صدأ الحديد يتطلب الماء والأكسجين وهو أكسيد حديد مائي. يحمى الحديد بالدهان، الجلفنة بالزنك، أو صناعة السبائك المقاومة.', 1);

    -- Lesson 3: الكربون
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الكربون', 'أن يتعرف الطالب على عنصر الكربون، تأصله (الجرافيت والماس)، واستخداماته الصناعية.', '# عنصر الكربون وظاهرة التآصل

## 1. عنصر الكربون (C):
عنصر لافوازي يقع في المجموعة الرابعة، رباعي التكافؤ، وهو حجر الأساس في جميع المركبات العضوية الحية.

## 2. ظاهرة التآصل (Allotropy) في الكربون:
وجود العنصر في عدة صور تختلف في الخواص الفيزيائية وتتفق في الخواص الكيميائية:
- **الماس (Diamond):** أصلب مادة طبيعية على وجه الأرض، شفاف ولامع، لا يوصل الكهرباء، يستخدم في المجوهرات وقص المعادن وحفر الصخور.
- **الجرافيت (Graphite):** مادة سوداء رمادية لينة، لها ملمس دهني، موصلة جيدة للتيار الكهربائي، تستخدم في أقلام الرصاص وأقطاب البطاريات الجافة وكمشحم جاف.', 3, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'allotropy', 'ظاهرة التآصل', 'اختلاف الترتيب البلوري لذرات الكربون يمنح الماس صلابة فائقة ويمنح الجرافيت ليونة وتوصيلاً كهربائياً.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'carbon_uses', 'استخدامات الماس والجرافيت', 'الماس في الحلي والقص، والجرافيت في أقلام الرصاص وبطاريات السيارات والأقطاب.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'توصيل الجرافيت للكهرباء مقابل الماس', 'علل: يوصل الجرافيت التيار الكهربائي بينما يعتبر الماس عازلاً للكهرباء رغم أن كلاهما كربون نقي.', 'في الجرافيت ترتبط كل ذرة كربون بثلاث ذرات فقط في طبقات تاركة إلكتروناً حراً موصلاً، بينما في الماس ترتبط كل ذرة بأربع ذرات في شبكة ثلاثية الأبعاد محكمة بلا إلكترونات حرة.', 'وجود الإلكترونات الحرة في الجرافيت يجعله موصلاً جيداً.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'الصورة التآصلية للكربون التي تتميز بأنها لينة وتوصل التيار الكهربائي هي:', '["أ) الجرافيت", "ب) الماس", "ج) الفحم الحجري", "د) السناج"]'::jsonb, '"أ"'::jsonb, 'الجرافيت موصل جيد للكهرباء ولين الملمس ويدخل في صناعة أقطاب البطاريات وأقلام الرصاص.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# عنصر الكربون وظاهرة التآصل

## 1. عنصر الكربون (C):
عنصر لافوازي يقع في المجموعة الرابعة، رباعي التكافؤ، وهو حجر الأساس في جميع المركبات العضوية الحية.

## 2. ظاهرة التآصل (Allotropy) في الكربون:
وجود العنصر في عدة صور تختلف في الخواص الفيزيائية وتتفق في الخواص الكيميائية:
- **الماس (Diamond):** أصلب مادة طبيعية على وجه الأرض، شفاف ولامع، لا يوصل الكهرباء، يستخدم في المجوهرات وقص المعادن وحفر الصخور.
- **الجرافيت (Graphite):** مادة سوداء رمادية لينة، لها ملمس دهني، موصلة جيدة للتيار الكهربائي، تستخدم في أقلام الرصاص وأقطاب البطاريات الجافة وكمشحم جاف.', 'الكربون عنصر لافوازي رباعي التكافؤ. يظهر فيه التآصل: الماس صلب عازل للكهرباء، والجرافيت لين موصل للكهرباء.', 1);

    -- Lesson 4: غاز ثاني أكسيد الكربون CO2
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'غاز ثاني أكسيد الكربون CO2', 'أن يشرح الطالب تحضير غاز ثاني أكسيد الكربون، خواصه الفيزيائية والكيميائية، واستخداماته.', '# غاز ثاني أكسيد الكربون CO2

## 1. تحضيره في المختبر:
يتفاعل حمض الهيدروكلوريك المخفف مع قطع الرخام (كربونات الكالسيوم):
CaCO3 + 2HCl → CaCl2 + H2O + CO2↑
يُجمع الغاز بإزاحة الهواء إلى أعلى لأنه أثقل وأكثف من الهواء.

## 2. خواصه:
- غاز عديم اللون والرائحة، أثقل من الهواء، يذوب في الماء مكوناً حمض الكربونيك.
- لا يشتعل ولا يساعد على الاشتعال (يطفئ الشموع).
- يعكر ماء الجير الرائق.

## 3. أهم استخداماته:
- إطفاء الحرائق.
- صناعة المشروبات الغازية.
- صناعة الثلج الجاف (ثاني أكسيد الكربون الصلب في التبريد).
- يدخل في عملية البناء الضوئي في النباتات.', 4, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'co2_prep', 'التحضير المخبري', 'يحضر بتفاعل حمض HCl مع الحجر الجيري ويجمع بإزاحة الهواء لأعلى لكثافته العالية.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'fire_extinguishing', 'إطفاء الحرائق والثلج الجاف', 'لأنه لا يشتعل وأثقل من الهواء يخنق اللهب، ويستخدم كثلج جاف بالتبريد بالضغط.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'استخدام CO2 في إطفاء الحرائق', 'علل: يُستخدم غاز ثاني أكسيد الكربون بفعالية في طفايات الحريق.', 'لأنه غاز لا يشتعل ولا يساعد على الاشتعال، وهو أثقل من الهواء فيعزل اللهب عن أكسجين الهواء الجوي ويخمد الحريق.', 'كثافة CO2 العالية تجعله يغطي الوقود ويحجب الأكسجين.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'يُجمع غاز ثاني أكسيد الكربون في المختبر بإزاحة الهواء إلى أعلى لأن الغاز:', '["أ) أثقل (أكثف) من الهواء", "ب) أخف من الهواء", "ج) سريع الاشتعال", "د) لا يذوب في الماء"]'::jsonb, '"أ"'::jsonb, 'ثاني أكسيد الكربون غاز كثافته أكبر من كثافة الهواء، فيهبط للأسفل ويزيح الهواء لأعلى.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# غاز ثاني أكسيد الكربون CO2

## 1. تحضيره في المختبر:
يتفاعل حمض الهيدروكلوريك المخفف مع قطع الرخام (كربونات الكالسيوم):
CaCO3 + 2HCl → CaCl2 + H2O + CO2↑
يُجمع الغاز بإزاحة الهواء إلى أعلى لأنه أثقل وأكثف من الهواء.

## 2. خواصه:
- غاز عديم اللون والرائحة، أثقل من الهواء، يذوب في الماء مكوناً حمض الكربونيك.
- لا يشتعل ولا يساعد على الاشتعال (يطفئ الشموع).
- يعكر ماء الجير الرائق.

## 3. أهم استخداماته:
- إطفاء الحرائق.
- صناعة المشروبات الغازية.
- صناعة الثلج الجاف (ثاني أكسيد الكربون الصلب في التبريد).
- يدخل في عملية البناء الضوئي في النباتات.', 'غاز CO2 عديم اللون والرائحة، أثقل من الهواء، يطفئ النار ويعكر ماء الجير. يستخدم في طفايات الحريق وصناعة المشروبات والثلج الجاف.', 1);

    -- Lesson 5: النفط
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'النفط', 'أن يتعرف الطالب على أصل النفط، ومراحل تكوينه، والتكرير بالتقطير التجزيئي للمشتقات النفطية.', '# النفط الخام وتكريره

## 1. أصل وتكون النفط:
سائل لزج أسود أو بني داكن ذو رائحة مميزة، تكون عبر ملايين السنين من بقايا كائنات حية بحرية دقيقة طُمرت تحت طبقات الطين والرسوبيات وتعرضت لضغط وحرارة شديدين بمعزل عن الهواء.

## 2. التقطير التجزيئي للنفط (Fractional Distillation):
فصل مكونات النفط الخام في برج التجزئة بناءً على الاختلاف في درجات غليانها:
- **الغازات البترولية:** (غاز الطبخ/البوتاجاز) تغلي عند أقل من 40 مئوية.
- **البنزين (الجازولين):** وقود السيارات، يغلي بين 40 - 200 مئوية.
- **الكيروسين (الكيروسين/الكيروسين):** وقود الطائرات النفاثة والإنارة المنزلية.
- **الديزل (السولار):** وقود الشاحنات والمولدات ومضخات المياه.
- **زيوت التشحيم والشحوم:** للمحركات.
- **القار (الأسفلت):** في قاع البرج لرصف الطرق وتعبيدها.', 5, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'petroleum_origin', 'نشأة النفط', 'هيدروكربونات ناتجة عن تحلل العوالق البحرية المدفونة تحت طبقات القشرة الأرضية لملايين السنين.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'fractional_distillation', 'برج التقطير التجزيئي', 'فصل المكونات حسب درجات الغليان: المشتقات الخفيفة تتصاعد للأعلى والثقيلة تبقى بالأسفل.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'ترتيب مشتقات النفط في برج التجزئة', 'أيهما يُجمع من أعلى برج التقطير: غاز البترول أم زيت الديزل؟ ولماذا؟', 'غاز البترول يجمع من قمة البرج لأنه يمتلك وزناً جزيئياً أقل ودرجة غليان منخفضة جداً تجعله يتبخر أولاً ويصعد لأعلى البرج.', 'كلما قل الطول السلسلي الهيدروكربوني انخفضت درجة الغليان وتصاعد المشتق لأعلى.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'طريقة فصل مكونات النفط الخام إلى مشتقات نافعة تعتمد على اختلاف درجات غليانها تسمى:', '["أ) التقطير التجزيئي", "ب) الترشيح", "ج) التبلور", "د) الترسيب"]'::jsonb, '"أ"'::jsonb, 'التقطير التجزيئي هو العملية الصناعية المعتمدة لفصل النفط في أبراج التجزئة اعتماداً على تباين درجات غليان المكونات.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# النفط الخام وتكريره

## 1. أصل وتكون النفط:
سائل لزج أسود أو بني داكن ذو رائحة مميزة، تكون عبر ملايين السنين من بقايا كائنات حية بحرية دقيقة طُمرت تحت طبقات الطين والرسوبيات وتعرضت لضغط وحرارة شديدين بمعزل عن الهواء.

## 2. التقطير التجزيئي للنفط (Fractional Distillation):
فصل مكونات النفط الخام في برج التجزئة بناءً على الاختلاف في درجات غليانها:
- **الغازات البترولية:** (غاز الطبخ/البوتاجاز) تغلي عند أقل من 40 مئوية.
- **البنزين (الجازولين):** وقود السيارات، يغلي بين 40 - 200 مئوية.
- **الكيروسين (الكيروسين/الكيروسين):** وقود الطائرات النفاثة والإنارة المنزلية.
- **الديزل (السولار):** وقود الشاحنات والمولدات ومضخات المياه.
- **زيوت التشحيم والشحوم:** للمحركات.
- **القار (الأسفلت):** في قاع البرج لرصف الطرق وتعبيدها.', 'النفط سائل هيدروكربوني تكون من أحافير بحرية قديمة. يفصل بالتقطير التجزيئي إلى بنزين، كيروسين، ديزل، وزيوت وأسفلت.', 1);

    -- Lesson 6: التلوث الناتج عن الصناعات الكيميائية
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'التلوث الناتج عن الصناعات الكيميائية', 'أن يحدد الطالب ملوثات الصناعات الكيميائية وأثرها على الهواء والماء والتربة وكيفية معالجتها.', '# التلوث الكيميائي الصناعي وطرق الحد منه

## 1. مصادر التلوث الكيميائي:
- انبعاث الغازات السامة من مداخن المصانع (SO2، CO، أكاسيد النيتروجين، ومركبات الرصاص).
- صرف المخلفات الصناعية السائلة والمياه العادمة والمعادن الثقيلة (الزئبق والكادميوم) في الأودية والأنهار ومياه البحار.
- النفايات البلاستيكية غير القابلة للتحلل الحيوي والمبيدات الحشرية والأسمدة الكيماوية الزائدة.

## 2. آثاره الصحية والبيئية:
- ظاهرة الاحتباس الحراري وتغير المناخ.
- الأمراض الصدرية والسرطانات والتسمم بالمعادن الثقيلة.
- القضاء على التنوع الحيوي وموت الأسماك وتدهور خصوبة التربة.

## 3. المعالجة والحلول:
- تركيب مرشحات وفلاتر في مداخن المصانع.
- إنشاء محطات معالجة مياه الصرف الصناعي وإعادة تدوير المخلفات.
- الاعتماد على الكيمياء الخضراء والطاقات المتجددة النظيفة.', 6, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'chemical_pollutants', 'أنواع الملوثات الكيميائية', 'الغازات السامة، المعادن الثقيلة كالزئبق، والمخلفات البلاستيكية غير القابلة للتحلل.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'green_solutions', 'الحلول ومعالجة النفايات', 'معالجة المخلفات السائلة، استخدام الفلاتر، وتدوير النفايات البلاستيكية لحماية البيئة.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'أثر الزئبق الصناعي في السلسلة الغذائية', 'كيف يؤدي إلقاء مخلفات المصانع المحتوية على الزئبق في مياه البحر إلى تسمم الإنسان؟', 'تمتص العوالق النباتية الزئبق، فتأكلها الأسماك الصغيرة وتتراكم فيها، ثم تأكلها الأسماك الكبيرة، وعندما يتغذى الإنسان عليها يصاب بالتسمم العصبي وتلف الدماغ (ظاهرة التضخم الحيوي).', 'المعادن الثقيلة لا تتحلل حيوياً وتتراكم عبر المستويات الغذائية.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'أحد الحلول الفعالة للحد من تلوث الهواء الناجم عن مداخن مصانع الإسمنت والكيماويات هو:', '["أ) تركيب مرشحات وفلاتر تنقية خاصة", "ب) زيادة حرق الفحم الحجري", "ج) تصريف الغازات ليلاً", "د) خفض مداخن المصانع"]'::jsonb, '"أ"'::jsonb, 'فلاتر ومرشحات المداخن تحجز الغازات الضارة والغبار الكيميائي وتمنع انطلاقه في الغلاف الجوي.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# التلوث الكيميائي الصناعي وطرق الحد منه

## 1. مصادر التلوث الكيميائي:
- انبعاث الغازات السامة من مداخن المصانع (SO2، CO، أكاسيد النيتروجين، ومركبات الرصاص).
- صرف المخلفات الصناعية السائلة والمياه العادمة والمعادن الثقيلة (الزئبق والكادميوم) في الأودية والأنهار ومياه البحار.
- النفايات البلاستيكية غير القابلة للتحلل الحيوي والمبيدات الحشرية والأسمدة الكيماوية الزائدة.

## 2. آثاره الصحية والبيئية:
- ظاهرة الاحتباس الحراري وتغير المناخ.
- الأمراض الصدرية والسرطانات والتسمم بالمعادن الثقيلة.
- القضاء على التنوع الحيوي وموت الأسماك وتدهور خصوبة التربة.

## 3. المعالجة والحلول:
- تركيب مرشحات وفلاتر في مداخن المصانع.
- إنشاء محطات معالجة مياه الصرف الصناعي وإعادة تدوير المخلفات.
- الاعتماد على الكيمياء الخضراء والطاقات المتجددة النظيفة.', 'التلوث الكيميائي ينتج عن مخلفات المصانع والغازات السامة والمعادن الثقيلة. يعالج بالفلاتر وإعادة التدوير ومحطات تنقية المياه.', 1);

    -- Unit 2: الهالوجينات
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'الهالوجينات', 'الوحدة 2: الهالوجينات', 2, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: خصائص الهالوجينات
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'خصائص الهالوجينات', 'أن يتعرف الطالب على عناصر المجموعة السابعة (الهالوجينات: فلور، كلور، بروم، يود)، وخواصها وتدرج حالتها الفيزيائية.', '# عائلة الهالوجينات (المجموعة VII A)

## 1. عناصر الهالوجينات:
- الفلور (F): غاز أصفر باهت، أنشط اللافلزات على الإطلاق.
- الكلور (Cl): غاز أصفر مخضر خانق وسام.
- البروم (Br): سائل أحمر بني متطاير وذو أبخرة خانقة (اللافلز السائل الوحيد).
- اليود (I): مادة صلبة رمادية داكنة تتسامى لأبخرة بنفسجية.

## 2. الخواص العامة للهالوجينات:
- عناصر لافلزية أحادية التكافؤ، جزيئاتها ثنائية الذرة (F2, Cl2, Br2, I2).
- شديدة النشاط الكيميائي ولا توجد منفردة في الطبيعة بل متحدة على هيئة أملاح هاليدات (وهذا سبب تسميتها بـ «مكونات الأملاح»).
- يقل النشاط الكيميائي بالنزول إلى أسفل المجموعة (الفلور أنشطها واليود أقلها).', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'halogen_elements', 'عناصر عائلة الهالوجينات', 'الفلور والكلور غازات، البروم سائل، واليود صلب. جزيئاتها ثنائية الذرات.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'halogen_reactivity', 'نشاط وتدرج الهالوجينات', 'الهالوجين الأسبق يحل محل الهالوجين الذي يليه في محاليل أملاحه، فالفلور والكلور يطردان البروم واليود.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تفاعل إحلال الكلور محل البروم', 'ماذا يحدث عند إمرار غاز الكلور في محلول بروميد البوتاسيوم (KBr)؟', 'يتحول المحلول إلى اللون البني المحمر دلالة على تحرر البروم، لأن الكلور أكثر نشاطاً من البروم ويحل محله:
Cl2 + 2KBr → 2KCl + Br2', 'الهالوجين الأقوى يطرد الهالوجين الأضعف من مركباته.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'عنصر الهالوجينات الوحيد الذي يتواجد في الحالة السائلة عند درجة حرارة الغرفة هو:', '["أ) البروم", "ب) الكلور", "ج) اليود", "د) الفلور"]'::jsonb, '"أ"'::jsonb, 'البروم هو اللافلز السائل الوحيد في الجدول الدوري ويتميز بلونه الأحمر البني وأبخرته الخانقة.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# عائلة الهالوجينات (المجموعة VII A)

## 1. عناصر الهالوجينات:
- الفلور (F): غاز أصفر باهت، أنشط اللافلزات على الإطلاق.
- الكلور (Cl): غاز أصفر مخضر خانق وسام.
- البروم (Br): سائل أحمر بني متطاير وذو أبخرة خانقة (اللافلز السائل الوحيد).
- اليود (I): مادة صلبة رمادية داكنة تتسامى لأبخرة بنفسجية.

## 2. الخواص العامة للهالوجينات:
- عناصر لافلزية أحادية التكافؤ، جزيئاتها ثنائية الذرة (F2, Cl2, Br2, I2).
- شديدة النشاط الكيميائي ولا توجد منفردة في الطبيعة بل متحدة على هيئة أملاح هاليدات (وهذا سبب تسميتها بـ «مكونات الأملاح»).
- يقل النشاط الكيميائي بالنزول إلى أسفل المجموعة (الفلور أنشطها واليود أقلها).', 'الهالوجينات (فلور، كلور، بروم، يود) لافلزات نشطة أحادية التكافؤ جزيئاتها ثنائية. البروم سائل واليود صلب ويتدرج نشاطها من الفلور لليود.', 1);

    -- Lesson 2: الهالوجينات في حياتنا
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الهالوجينات في حياتنا', 'أن يعدد الطالب استخدامات الهالوجينات ومركباتها في الطب والتعقيم والصناعة وتأثير نقص اليود.', '# استخدامات الهالوجينات الحياتية والطبية

## 1. الفلور (Fluorine):
- تضاف مركبات الفلورايد إلى معاجين الأسنان ومياه الشرب لحماية الأسنان من التسوس وتصليد المينا.
- يدخل في صناعة مادة التيفلون (المقاومة للالتصاق في أواني الطهي).

## 2. الكلور (Chlorine):
- تعقيم وتطهير مياه الشرب ومياه المسابح للقضاء على الميكروبات.
- صناعة المبيضات المنزلية (الكلوركس / هيبوكلوريت الصوديوم).
- صناعة ملح الطعام (كلوريد الصوديوم NaCl) وبلاستيك PVC.

## 3. البروم (Bromine):
- يدخل في صناعة بروميد الفضة المستخدم في أفلام التصوير الضوئي ومثبطات الحرائق.

## 4. اليود (Iodine):
- مطهر للجروح (صبغة اليود الكحولية).
- عنصر أساسي لعمل الغدة الدرقية في إفراز هرمون الثيروكسين، ونقصه يؤدي لتضخم الغدة الدرقية (الجويتر)، لذلك يضاف لملح الطعام المؤيد.', 2, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'fluorine_chlorine_uses', 'استخدامات الفلور والكلور', 'الفلورايد يحمي الأسنان من التسوس، والكلور يعقم مياه الشرب ويدخل في المنظفات.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'iodine_thyroid', 'اليود والغدة الدرقية', 'اليود مطهر للجروح وعنصر رئيسي لتصنيع هرمون الثيروكسين ومنع تضخم الغدة الدرقية.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'أهمية يودنة ملح الطعام', 'علل: تحرص وزارة الصحة والمصانع على إضافة مركبات اليود إلى ملح الطعام.', 'لحماية أفراد المجتمع من أمراض نقص اليود وخاصة تضخم الغدة الدرقية (الجويتر) والبلادة العقلية عند الأطفال، فالغدة تحتاجه لصنع هرمون الثيروكسين.', 'اليود عنصر تتبع غذائي حيوي لصحة الغدد الصماء.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'يؤدي نقص عنصر اليود في غذاء الإنسان ومياه شربه إلى الإصابة بمرض:', '["أ) تضخم الغدة الدرقية (الجويتر)", "ب) هشاشة العظام", "ج) فقر الدم (الأنيميا)", "د) مرض السكري"]'::jsonb, '"أ"'::jsonb, 'نقص اليود يعطل إنتاج هرمون الثيروكسين فيؤدي لتضخم الغدة الدرقية في قاعدة العنق.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# استخدامات الهالوجينات الحياتية والطبية

## 1. الفلور (Fluorine):
- تضاف مركبات الفلورايد إلى معاجين الأسنان ومياه الشرب لحماية الأسنان من التسوس وتصليد المينا.
- يدخل في صناعة مادة التيفلون (المقاومة للالتصاق في أواني الطهي).

## 2. الكلور (Chlorine):
- تعقيم وتطهير مياه الشرب ومياه المسابح للقضاء على الميكروبات.
- صناعة المبيضات المنزلية (الكلوركس / هيبوكلوريت الصوديوم).
- صناعة ملح الطعام (كلوريد الصوديوم NaCl) وبلاستيك PVC.

## 3. البروم (Bromine):
- يدخل في صناعة بروميد الفضة المستخدم في أفلام التصوير الضوئي ومثبطات الحرائق.

## 4. اليود (Iodine):
- مطهر للجروح (صبغة اليود الكحولية).
- عنصر أساسي لعمل الغدة الدرقية في إفراز هرمون الثيروكسين، ونقصه يؤدي لتضخم الغدة الدرقية (الجويتر)، لذلك يضاف لملح الطعام المؤيد.', 'الهالوجينات في حياتنا: الفلورايد لحماية الأسنان، الكلور لتعقيم المياه والملح، واليود لتطهير الجروح ولصحة الغدة الدرقية.', 1);

    -- Lesson 3: الكلور
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الكلور', 'أن يشرح الطالب تحضير غاز الكلور في المختبر، خواصه، وقدرته على القصر اللوني وإزالة الأصباغ.', '# تحضير غاز الكلور وخواصه

## 1. التحضير المخبري لغاز الكلور:
يحضر بأكسدة حمض الهيدروكلوريك المركز المركز بواسطة عامل مؤكسد قوي مثل ثاني أكسيد المنجنيز (MnO2) مع التسخين:
MnO2 + 4HCl → MnCl2 + 2H2O + Cl2↑
يُجمع الغاز بإزاحة الهواء لأعلى لأنه أثقل من الهواء بمقدار مرتين ونصف، ويمرر في الماء ثم حمض الكبريتيك لتنقيته وتجفيفه.

## 2. خواص الكلور:
- غاز أصفر مخضر سام ذو رائحة خانقة تسبب السعال وتلف الجهاز التنفسي.
- شحيح الذوبان في الماء ويكون ماء الكلور.
- عامل مؤكسد وقاصر قوي للألوان: يقصر ويزيل ألوان الأقمشة والزهور الرطبة بسبب تكون حمض الهيبوكلوروز (HClO) الذي ينحل طارداً أكسجيناً ذرياً فعالاً يزيل الصبغة.', 3, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'chlorine_prep', 'التحضير المخبري', 'يحضر بتفاعل حمض HCl مع MnO2 ويجمع بإزاحة الهواء لأعلى لكثافته وسميته.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'bleaching_action', 'خاصية القصر اللوني (التبييض)', 'الكلور الرطب يزيل الألوان بفعل حمض الهيبوكلوروز والأكسجين الوليد الفعال.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'شرط القصر اللوني لغاز الكلور', 'إذا وُضعت قطعة قماش زرقاء جافة تماماً في مخبار به غاز كلور جاف، هل يزول لونها؟ فسر إجابتك.', 'لا يزول لونها، لأن الكلور الجاف لا يقصر الألوان بذاته، بل يحتاج إلى وجود الماء ليتفاعل معه مكوناً حمض الهيبوكلوروز الذي يحرر الأكسجين الفعال لإزالة اللون.', 'الرطوبة شرط أساسي لعملية التبييض بواسطة الكلور.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'الخاصية التي يتميز بها غاز الكلور الرطب وتجعله يستخدم في تبييض المنسوجات وصناعة الورق هي:', '["أ) القصر اللوني (إزالة الألوان)", "ب) الاشتعال بلهب أزرق", "ج) توصيل التيار الكهربائي", "د) الخمول الكيميائي"]'::jsonb, '"أ"'::jsonb, 'الكلور الرطب يمتلك قوة قصر وتبييض تزيل الصبغات والألوان من الأقمشة وعجائن الورق.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# تحضير غاز الكلور وخواصه

## 1. التحضير المخبري لغاز الكلور:
يحضر بأكسدة حمض الهيدروكلوريك المركز المركز بواسطة عامل مؤكسد قوي مثل ثاني أكسيد المنجنيز (MnO2) مع التسخين:
MnO2 + 4HCl → MnCl2 + 2H2O + Cl2↑
يُجمع الغاز بإزاحة الهواء لأعلى لأنه أثقل من الهواء بمقدار مرتين ونصف، ويمرر في الماء ثم حمض الكبريتيك لتنقيته وتجفيفه.

## 2. خواص الكلور:
- غاز أصفر مخضر سام ذو رائحة خانقة تسبب السعال وتلف الجهاز التنفسي.
- شحيح الذوبان في الماء ويكون ماء الكلور.
- عامل مؤكسد وقاصر قوي للألوان: يقصر ويزيل ألوان الأقمشة والزهور الرطبة بسبب تكون حمض الهيبوكلوروز (HClO) الذي ينحل طارداً أكسجيناً ذرياً فعالاً يزيل الصبغة.', 'يحضر الكلور بتفاعل HCl مع MnO2. غاز أصفر مخضر سام، أثقل من الهواء. يزيل ألوان الأقمشة الرطبة (قاصر للألوان) ويعقم المياه.', 1);

    -- Unit 3: خواص الأجسام
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'خواص الأجسام', 'الوحدة 3: خواص الأجسام', 3, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: بعض خواص الأجسام الصلبة
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'بعض خواص الأجسام الصلبة', 'أن يتعرف الطالب على خواص المادة الصلبة: المرونة، الصلادة، الهشاشة، الليونة، وقانون هوك للمرونة.', '# خواص الأجسام الصلبة والمرونة

## 1. الخواص الميكانيكية للمواد الصلبة:
- **المرونة (Elasticity):** قدرة الجسم على استعادة شكله وحجمه الأصلي بعد زوال القوة المؤثرة عليه (مثل النوابض والمطاط).
- **حد المرونة:** أقصى قوة يتحملها الجسم ويعود بعدها لشكله الأصلي، وإذا تجاوزها يحدث له تشوه دائم.
- **الصلادة (Hardness):** مقاومة المادة للخدش أو الاختراق (والماس أصلد المواد).
- **الهشاشة (Brittleness):** تكسر المادة وتفتتها بسهولة عند تعرضها للصدمات دون حدوث تشوه مرن ملحوظ (مثل الزجاج والطباشير).
- **الليونة والمطيلية:** قابلية المادة للسحب إلى أسلاك والطرق إلى صفائح (مثل الذهب والنحاس والألومنيوم).

## 2. قانون هوك (Hooke''s Law):
الاستطالة الحادثة في نابض تتناسب طردياً مع القوة المسببة لها ما دمنا داخل حدود المرونة:
ق = جـ × س  (حيث ق: القوة، جـ: ثابت النابض، س: مقدار الاستطالة).', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'solid_properties', 'الخواص الميكانيكية', 'المرونة، الصلادة، الهشاشة، وقابلية الطرق والسحب تميز سلوك المواد الصلبة تحت تأثير القوى.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'hooke_law', 'قانون هوك', 'القوة تتناسب طردياً مع مقدار الاستطالة: F = k * x ما لم نتجاوز حد المرونة.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب استطالة نابض بقانون هوك', 'نابض مرن ثابته (جـ = 50 نيوتن/متر)، عُلق فيه ثقل بقوة 10 نيوتن داخل حد المرونة، احسب مقدار الاستطالة في النابض.', 'من قانون هوك: ق = جـ × س  ←  س = ق ÷ جـ
س = 10 ÷ 50 = 0.2 متر = 20 سم.', 'الاستطالة تحسب بقسمة قوة الشد على ثابت مرونة النابض.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ينص قانون هوك على أن الاستطالة في سلك مرن تتناسب طردياً مع قوة الشد المؤثرة بشرط:', '["أ) عدم تجاوز حد المرونة", "ب) تجاوز حد المرونة", "ج) ارتفاع درجة الحرارة لأعلى حد", "د) أن يكون السلك مصنوعاً من الزجاج"]'::jsonb, '"أ"'::jsonb, 'قانون هوك ينطبق فقط داخل حدود المرونة، فإذا تجاوزها السلك يحدث تشوه دائم وينكسر.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# خواص الأجسام الصلبة والمرونة

## 1. الخواص الميكانيكية للمواد الصلبة:
- **المرونة (Elasticity):** قدرة الجسم على استعادة شكله وحجمه الأصلي بعد زوال القوة المؤثرة عليه (مثل النوابض والمطاط).
- **حد المرونة:** أقصى قوة يتحملها الجسم ويعود بعدها لشكله الأصلي، وإذا تجاوزها يحدث له تشوه دائم.
- **الصلادة (Hardness):** مقاومة المادة للخدش أو الاختراق (والماس أصلد المواد).
- **الهشاشة (Brittleness):** تكسر المادة وتفتتها بسهولة عند تعرضها للصدمات دون حدوث تشوه مرن ملحوظ (مثل الزجاج والطباشير).
- **الليونة والمطيلية:** قابلية المادة للسحب إلى أسلاك والطرق إلى صفائح (مثل الذهب والنحاس والألومنيوم).

## 2. قانون هوك (Hooke''s Law):
الاستطالة الحادثة في نابض تتناسب طردياً مع القوة المسببة لها ما دمنا داخل حدود المرونة:
ق = جـ × س  (حيث ق: القوة، جـ: ثابت النابض، س: مقدار الاستطالة).', 'خواص المواد الصلبة: المرونة، الصلادة، الهشاشة، والليونة. قانون هوك: الاستطالة تتناسب طردياً مع القوة المؤثرة ضمن حدود المرونة.', 1);

    -- Lesson 2: الغشاء المشدود لسطوح السوائل
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الغشاء المشدود لسطوح السوائل', 'أن يشرح الطالب ظاهرة التوتر السطحي للسوائل وتفسيرها الجزيئي وتطبيقاتها وسلوك قطرات المطر.', '# التوتر السطحي (Surface Tension)

## 1. ظاهرة التوتر السطحي:
ميل سطح السائل الحر لأن يشغل أقل مساحة ممكنة ويتصرف وكأنه غشاء مرن مشدود في حالة توتر دائم.

## 2. التفسير الجزيئي للتوتر السطحي:
- الجزيء في عمق السائل يتأثر بقوى تجاذب متساوية في جميع الاتجاهات من الجزيئات المحيطة، فتكون محصلة القوى صفراً.
- بينما الجزيء على سطح السائل يتأثر بقوى جذب نحو الداخل والأسفل فقط لعدم وجود جزيئات سائلة فوقه، فتنشأ محصلة قوى تجذب جزيئات السطح نحو الداخل مما يجعله مشدوداً كالغشاء.

## 3. مشاهدات وتطبيقات:
- طفو إبرة معدنية أو شفرة حلاقة برفق على سطح الماء رغم كثافتها العالية.
- وقوف ومشية حشرة بق الماء أو الناموس على سطح ماء البرك دون أن تغرق.
- اتخاذ قطرات المطر شكلاً كروياً (لأن الكرة أقل الأشكال الهندسية مساحة لنفس الحجم).', 2, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'surface_tension_concept', 'مفهوم التوتر السطحي', 'تصرف سطح السائل كغشاء مطاطي مشدود نتيجة محصلة قوى الشد الجزيئية نحو الداخل.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'practical_phenomena', 'مشاهدات التوتر السطحي', 'طفو الإبرة وسير الحشرات على الماء وكروية قطرات الندى ترجع جميعها للتوتر السطحي.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تفسير كروية قطرات المطر', 'علل: تتخذ قطرات المطر وقطرات الزئبق شكلاً كروياً شبه تام أثناء سقوطها في الهواء.', 'بفعل ظاهرة التوتر السطحي، حيث تعمل قوى التجاذب الداخلية على جعل مساحة سطح القطرة أقل ما يمكن، والشكل الهندسي ذو أصغر مساحة لنفس الحجم هو الكرة.', 'التوتر السطحي يقلص المساحة الخارجية إلى الحد الأدنى مشكلاً كرة.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'الظاهرة الفيزيائية المسؤولة عن قدرة حشرة بق الماء على السير فوق سطح البركة دون أن تغرق هي:', '["أ) التوتر السطحي", "ب) اللزوجة", "ج) الانتشار", "د) الطفو بأرشميدس"]'::jsonb, '"أ"'::jsonb, 'التوتر السطحي يجعل سطح الماء بمثابة غشاء مرن مشدود يدعم وزن الحشرة الخفيف.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# التوتر السطحي (Surface Tension)

## 1. ظاهرة التوتر السطحي:
ميل سطح السائل الحر لأن يشغل أقل مساحة ممكنة ويتصرف وكأنه غشاء مرن مشدود في حالة توتر دائم.

## 2. التفسير الجزيئي للتوتر السطحي:
- الجزيء في عمق السائل يتأثر بقوى تجاذب متساوية في جميع الاتجاهات من الجزيئات المحيطة، فتكون محصلة القوى صفراً.
- بينما الجزيء على سطح السائل يتأثر بقوى جذب نحو الداخل والأسفل فقط لعدم وجود جزيئات سائلة فوقه، فتنشأ محصلة قوى تجذب جزيئات السطح نحو الداخل مما يجعله مشدوداً كالغشاء.

## 3. مشاهدات وتطبيقات:
- طفو إبرة معدنية أو شفرة حلاقة برفق على سطح الماء رغم كثافتها العالية.
- وقوف ومشية حشرة بق الماء أو الناموس على سطح ماء البرك دون أن تغرق.
- اتخاذ قطرات المطر شكلاً كروياً (لأن الكرة أقل الأشكال الهندسية مساحة لنفس الحجم).', 'التوتر السطحي يجعل سطح السائل كغشاء مشدود بسبب قوى الجذب للداخل. يسبب طفو الإبرة وسير الحشرات وشكل قطرات المطر الكروي.', 1);

    -- Lesson 3: قوى التماسك والتلاصق بين جزيئات السائل
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'قوى التماسك والتلاصق بين جزيئات السائل', 'أن يقارن الطالب بين قوى التماسك وقوى التلاصق ويفسر بلل السوائل للأجسام وشكل السطح الهلالي.', '# قوى التماسك والتلاصق في السوائل

## 1. قوى التماسك (Cohesion):
قوى تجاذب كهرومغناطيسية متبادلة بين جزيئات المادة نفسها (من نفس النوع)، مثل قوى التجاذب بين جزيئات الماء وبعضها، أو بين جزيئات الزئبق.

## 2. قوى التلاصق (Adhesion):
قوى تجاذب متبادلة بين جزيئات مادتين مختلفتين، مثل قوى التجاذب بين جزيئات الماء وجزيئات الزجاج.

## 3. مقارنة بين الماء والزئبق في الأنابيب الزجاجية:
- **الماء مع الزجاج:** قوى التلاصق (بين الماء والزجاج) أكبر من قوى التماسك (بين جزيئات الماء)، لذلك يبلل الماء الزجاج ويكون سطحه مقعراً.
- **الزئبق مع الزجاج:** قوى التماسك (بين جزيئات الزئبق) أكبر بكثير من قوى التلاصق (بين الزئبق والزجاج)، لذلك لا يبلل الزئبق الزجاج ويكون سطحه محدباً.', 3, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'cohesion_adhesion', 'الفرق بين التماسك والتلاصق', 'التماسك بين جزيئات نفس المادة، والتلاصق بين جزيئات مادتين مختلفتين كالسائل والوعاء.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'meniscus_wetting', 'سطح السائل والتبليل', 'الماء يبلل الزجاج وسطحه مقعر لتفوق التلاصق، والزئبق لا يبلله وسطحه محدب لتفوق التماسك.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'شكل سطح الماء مقارنة بالزئبق في المخبار', 'لماذا يكون سطح الماء في الأنبوب مقعراً، بينما سطح الزئبق محدباً؟', 'في الماء: قوى التلاصق بين الماء والزجاج أكبر من تماسك الماء فيرتفع السائل عند الجدران ويكون مقعراً. في الزئبق: قوى التماسك بين جزيئاته أكبر من تلاصقه بالزجاج فينحني للأسفل مكوناً سطحاً محدباً.', 'شكل السطح الهلالي يتحدد بالتوازن بين قوتي التلاصق والتماسك.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'يكون سطح الزئبق داخل أنبوبة زجاجية محدباً والزئبق لا يبلل الزجاج لأن:', '["أ) قوى التماسك بين جزيئات الزئبق أكبر من قوى التلاصق بالزجاج", "ب) قوى التلاصق بالزجاج أكبر من قوى التماسك", "ج) الزئبق سائل عديم الكثافة", "د) قوى التوتر السطحي معدومة في الزئبق"]'::jsonb, '"أ"'::jsonb, 'كبر قوى التماسك بين جزيئات الزئبق مقارنة بالتلاصق بالزجاج يجعله يتجمع على نفسه محدباً ولا يبلل الجدار.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# قوى التماسك والتلاصق في السوائل

## 1. قوى التماسك (Cohesion):
قوى تجاذب كهرومغناطيسية متبادلة بين جزيئات المادة نفسها (من نفس النوع)، مثل قوى التجاذب بين جزيئات الماء وبعضها، أو بين جزيئات الزئبق.

## 2. قوى التلاصق (Adhesion):
قوى تجاذب متبادلة بين جزيئات مادتين مختلفتين، مثل قوى التجاذب بين جزيئات الماء وجزيئات الزجاج.

## 3. مقارنة بين الماء والزئبق في الأنابيب الزجاجية:
- **الماء مع الزجاج:** قوى التلاصق (بين الماء والزجاج) أكبر من قوى التماسك (بين جزيئات الماء)، لذلك يبلل الماء الزجاج ويكون سطحه مقعراً.
- **الزئبق مع الزجاج:** قوى التماسك (بين جزيئات الزئبق) أكبر بكثير من قوى التلاصق (بين الزئبق والزجاج)، لذلك لا يبلل الزئبق الزجاج ويكون سطحه محدباً.', 'قوى التماسك بين جزيئات نفس المادة، والتلاصق بين مواد مختلفة. إذا كان التلاصق أكبر (كالماء) يبلل ويكون مقعراً، والعكس للزئبق.', 1);

    -- Lesson 4: ارتفاع الماء في الأنابيب الضيقة
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'ارتفاع الماء في الأنابيب الضيقة', 'أن يشرح الطالب الخاصية الشعرية وتطبيقاتها في صعود الماء بالنبات والتربة وتجفيف المناديل.', '# الخاصية الشعرية (Capillarity)

## 1. مفهوم الخاصية الشعرية:
ظاهرة ارتفاع (أو انخفاض) السوائل في الأنابيب الضيقة جداً (الشعرية) دون الحاجة لقوى ميكانيكية خارجية.
- يرتفع الماء في الأنبوبة الشعرية (كلما ضاق قطر الأنبوبة زاد ارتفاع السائل).
- ينخفض الزئبق في الأنبوبة الشعرية دون مستواه خارجها.

## 2. العوامل المؤثرة:
- نصف قطر الأنبوبة (علاقة عكسية: الأنبوبة الأضيق ترتفع فيها المياه لمستوى أعلى).
- كثافة السائل والتوتر السطحي وقوى التلاصق.

## 3. أهمية وتطبيقات الخاصية الشعرية:
- صعود الماء والأملاح المعدنية من التربة عبر جذور وسيقان النباتات إلى الأوراق.
- امتصاص المناديل الورقية وقطع القماش والإسفنج للماء والسوائل المنسكبة.
- صعود الكيروسين والزيت في فتيلة المصباح أو المدفأة الزيتية.
- انتقال الماء بين مسام حبيبات التربة الزراعية إلى جذور النباتات.', 4, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'capillarity_concept', 'الخاصية الشعرية', 'ارتفاع السائل المبلل وانخفاض غير المبلل في الأنابيب دقيقة القطر تحت تأثير التوتر السطحي والتلاصق.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'capillarity_applications', 'تطبيقات حيوية وزراعية', 'صعود العصارة في أوعية الخشب بالنبات، صعود الزيت في الفتائل، وامتصاص ورق النشاف.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'صعود الزيت في فتيلة المصباح', 'كيف يرتفع الزيت أو الكيروسين إلى قمة فتيلة المصباح المشتعلة رغم اتجاه الجاذبية الأرضية للأسفل؟', 'بفعل الخاصية الشعرية، حيث تحتوي الفتيلة القطنية على فراغات ومسامات دقيقة جداً تعمل كأنابيب شعرية يرتفع عبرها الزيت لأعلى باستمرار ليغذي اللهب.', 'المسامات الضيقة في الألياف تسحب السوائل لأعلى بالخاصية الشعرية.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'الخاصية المسؤولة عن صعود الماء من التربة عبر جذور النبات إلى أوعية الساق هي:', '["أ) الخاصية الشعرية", "ب) اللزوجة العالية", "ج) الضغط الجوي المنخفض", "د) التصعيد"]'::jsonb, '"أ"'::jsonb, 'الخاصية الشعرية تمكن السوائل من الارتفاع داخل الأنابيب النباتية الضيقة (أوعية الخشب).', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# الخاصية الشعرية (Capillarity)

## 1. مفهوم الخاصية الشعرية:
ظاهرة ارتفاع (أو انخفاض) السوائل في الأنابيب الضيقة جداً (الشعرية) دون الحاجة لقوى ميكانيكية خارجية.
- يرتفع الماء في الأنبوبة الشعرية (كلما ضاق قطر الأنبوبة زاد ارتفاع السائل).
- ينخفض الزئبق في الأنبوبة الشعرية دون مستواه خارجها.

## 2. العوامل المؤثرة:
- نصف قطر الأنبوبة (علاقة عكسية: الأنبوبة الأضيق ترتفع فيها المياه لمستوى أعلى).
- كثافة السائل والتوتر السطحي وقوى التلاصق.

## 3. أهمية وتطبيقات الخاصية الشعرية:
- صعود الماء والأملاح المعدنية من التربة عبر جذور وسيقان النباتات إلى الأوراق.
- امتصاص المناديل الورقية وقطع القماش والإسفنج للماء والسوائل المنسكبة.
- صعود الكيروسين والزيت في فتيلة المصباح أو المدفأة الزيتية.
- انتقال الماء بين مسام حبيبات التربة الزراعية إلى جذور النباتات.', 'الخاصية الشعرية هي ارتفاع السوائل بالأنابيب الضيقة. كلما ضاق القطر زاد الارتفاع. مسؤولة عن صعود الماء بالنبات وتشرب المناديل.', 1);

    -- Lesson 5: الجريان الانسيابي المنتظم للسوائل خلال الأنابيب
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الجريان الانسيابي المنتظم للسوائل خلال الأنابيب', 'أن يتعرف الطالب على شروط السريان الهادئ (الانسيابي) ومعادلة الاستمرارية وتدفق الموائع.', '# السريان الانسيابي للسوائل

## 1. أنواع سريان الموائع:
- **السريان الانسيابي (الهادئ):** سريان منتظم لطبقات السائل بانزلاق هادئ دون دوامات، وتكون سرعة كل نقطة في مسار معين ثابتة بمرور الزمن.
- **السريان المضطرب (الدوامي):** سريان غير منتظم تتداخل فيه الطبقات وتتشكل دوامات عند زيادة السرعة عن حد حرج.

## 2. خطوط الانسياب (Streamlines):
خطوط وهمية تدل على مسار جزيئات السائل أثناء حركتها، ولا تتقاطع أبداً، وتدل كثافة الخطوط على سرعة تدفق السائل.

## 3. معادلة الاستمرارية (Continuity Equation):
كمية السائل الداخلة في وحدة الزمن تساوي كمية السائل الخارجة في أنبوب مغلق غير قابل للتسرب:
المساحة (أ1) × السرعة (ع1) = المساحة (أ2) × السرعة (ع2)
**النتيجة:** تزداد سرعة السائل كلما ضاقت مساحة مقطع الأنبوب، وتقل سرعته كلما اتسعت المساحة.', 5, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'laminar_flow', 'السريان الهادئ وخطوط الانسياب', 'خطوط الانسياب مسارات جزيئات السائل لا تتقاطع وكثافتها مقياس لسرعة التدفق.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'continuity_equation', 'معادلة الاستمرارية', 'مساحة المقطع تتناسب عكسياً مع سرعة التدفق: A1 * V1 = A2 * V2.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تضييق فوهة خرطوم المياه', 'لماذا نضغط بأصابعنا على فوهة خرطوم ري الحديقة لزيادة اندفاع الماء لمسافات أبعد؟', 'بناءً على معادلة الاستمرارية؛ عند تقليل مساحة مقطع الفوهة بالضغط تزداد سرعة تدفق السائل تلقائياً ليندفع بقوة وسرعة أكبر.', 'تقليل المساحة يزيد من سرعة الجريان لنفس معدل التدفق.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'وفقاً لمعادلة الاستمرارية، عندما تضيق مساحة مقطع الأنبوب الذي يتدفق خلاله سائل بسريان هادئ فإن سرعة السائل:', '["أ) تزداد", "ب) تقل", "ج) تصبح صفراً", "د) تبقى ثابتة دون تغيير"]'::jsonb, '"أ"'::jsonb, 'العلاقة عكسية بين مساحة مقطع الأنبوب وسرعة السائل؛ فتضييق المقطع يؤدي إلى زيادة سرعة الاندفاع.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# السريان الانسيابي للسوائل

## 1. أنواع سريان الموائع:
- **السريان الانسيابي (الهادئ):** سريان منتظم لطبقات السائل بانزلاق هادئ دون دوامات، وتكون سرعة كل نقطة في مسار معين ثابتة بمرور الزمن.
- **السريان المضطرب (الدوامي):** سريان غير منتظم تتداخل فيه الطبقات وتتشكل دوامات عند زيادة السرعة عن حد حرج.

## 2. خطوط الانسياب (Streamlines):
خطوط وهمية تدل على مسار جزيئات السائل أثناء حركتها، ولا تتقاطع أبداً، وتدل كثافة الخطوط على سرعة تدفق السائل.

## 3. معادلة الاستمرارية (Continuity Equation):
كمية السائل الداخلة في وحدة الزمن تساوي كمية السائل الخارجة في أنبوب مغلق غير قابل للتسرب:
المساحة (أ1) × السرعة (ع1) = المساحة (أ2) × السرعة (ع2)
**النتيجة:** تزداد سرعة السائل كلما ضاقت مساحة مقطع الأنبوب، وتقل سرعته كلما اتسعت المساحة.', 'السريان الانسيابي هو انزلاق منتظم لطبقات السائل. معادلة الاستمرارية: A1 * V1 = A2 * V2. تزداد سرعة السائل كلما ضاقت مساحة الأنبوب.', 1);

    -- Lesson 6: للسائل خاصية لزوجة
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'للسائل خاصية لزوجة', 'أن يشرح الطالب مفهوم اللزوجة وقوى الاحتكاك الداخلي وأثر درجة الحرارة على لزوجة السوائل والغازات.', '# خاصية اللزوجة في الموائع (Viscosity)

## 1. مفهوم اللزوجة:
مقاومة السائل للسريان أو الحركة نتيجة قوى الاحتكاك الداخلي بين طبقاته أثناء انزلاقها فوق بعضها البعض.
- سائل عالي اللزوجة: مثل العسل، الجلسرين، وزيوت السيارات (ينسكب ببطء ويقاوم الحركة).
- سائل منخفض اللزوجة: مثل الماء، البنزين، والكحول (ينسكب بسهولة وسرعة).

## 2. أثر درجة الحرارة على اللزوجة:
- **في السوائل:** تقل اللزوجة بارتفاع درجة الحرارة (لأن التسخين يباعد بين الجزيئات ويضعف قوى التجاذب بينها، فيصبح العسل دافئاً أقل لزوجة وأسرع انسكاباً).
- **في الغازات:** تزداد اللزوجة بارتفاع درجة الحرارة نتيجة زيادة تصادمات الجزيئات.

## 3. أهمية اللزوجة في التزييت والتشحيم:
تستخدم الزيوت عالية اللزوجة لتزييت محركات السيارات والآلات لتقليل الاحتكاك بين الأجزاء المعدنية وحمايتها من التآكل وتبريدها.', 6, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'viscosity_concept', 'مفهوم اللزوجة والاحتكاك الداخلي', 'اللزوجة تعبر عن قوى الإعاقة بين طبقات السائل؛ العسل عالي اللزوجة والماء منخفض اللزوجة.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'temperature_lubrication', 'أثر الحرارة وزيوت المحركات', 'الحرارة تقلل لزوجة السوائل. تصنع زيوت السيارات بلزوجة مدروسة لتتحمل حرارة المحرك.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'سقوط كرة في مخبارين بهما ماء وعسل', 'أُسقطت كرتان معدنيتان متماثلتان في نفس اللحظة: الأولى في مخبار به ماء، والثانية في مخبار به عسل. أيهما تصل إلى القاع أولاً؟ ولماذا؟', 'الكرة في مخبار الماء تصل للقاع أولاً، لأن لزوجة الماء منخفضة فتكون قوى الإعاقة والاحتكاك أقل بكثير من لزوجة العسل العالية التي تقاوم حركة الكرة بشدة.', 'اللزوجة تزيد من قوى مقاومة الحركة داخل المائع.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'عند تسخين سائل مثل العسل أو زيت الطهي فإن لزوجته:', '["أ) تقل ويصبح أكثر سيولة", "ب) تزداد ويصبح أكثر كثافة", "ج) تبقى ثابتة لا تتأثر بالحرارة", "د) تنعدم ويتحول لمادة صلبة"]'::jsonb, '"أ"'::jsonb, 'ارتفاع درجة الحرارة يضعف قوى التجاذب بين جزيئات السائل فتقل لزوجته وينسكب بسهولة أكبر.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# خاصية اللزوجة في الموائع (Viscosity)

## 1. مفهوم اللزوجة:
مقاومة السائل للسريان أو الحركة نتيجة قوى الاحتكاك الداخلي بين طبقاته أثناء انزلاقها فوق بعضها البعض.
- سائل عالي اللزوجة: مثل العسل، الجلسرين، وزيوت السيارات (ينسكب ببطء ويقاوم الحركة).
- سائل منخفض اللزوجة: مثل الماء، البنزين، والكحول (ينسكب بسهولة وسرعة).

## 2. أثر درجة الحرارة على اللزوجة:
- **في السوائل:** تقل اللزوجة بارتفاع درجة الحرارة (لأن التسخين يباعد بين الجزيئات ويضعف قوى التجاذب بينها، فيصبح العسل دافئاً أقل لزوجة وأسرع انسكاباً).
- **في الغازات:** تزداد اللزوجة بارتفاع درجة الحرارة نتيجة زيادة تصادمات الجزيئات.

## 3. أهمية اللزوجة في التزييت والتشحيم:
تستخدم الزيوت عالية اللزوجة لتزييت محركات السيارات والآلات لتقليل الاحتكاك بين الأجزاء المعدنية وحمايتها من التآكل وتبريدها.', 'اللزوجة هي مقاومة السائل للحركة والانسكاب بفعل الاحتكاك الداخلي. تقل لزوجة السوائل بالتسخين. تستخدم الزيوت اللزجة في تشحيم المحركات.', 1);

    -- Lesson 7: الانتشار في السوائل
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الانتشار في السوائل', 'أن يتعرف الطالب على ظاهرة الانتشار والحركة البراونية العشوائية لجزيئات المادة وعلاقتها بالحرارة.', '# ظاهرة الانتشار والحركة الجزيئية

## 1. مفهوم الانتشار (Diffusion):
حركة وانتقال دقائق المادة من منطقة ذات تركيز عالٍ إلى منطقة ذات تركيز منخفض بفعل حركتها الذاتية العشوائية حتى يتساوى التركيز في جميع أجزاء الحيز.

## 2. الحركة البراونية (Brownian Motion):
الحركة العشوائية المتعرجة والمستمرة في جميع الاتجاهات لدقائق المادة العالقة في مائع نتيجة تصادم جزيئات المائع بها باستمرار (اكتشفها العالم روبرت براون).

## 3. العوامل المؤثرة في سرعة الانتشار:
- **درجة الحرارة:** تزداد سرعة الانتشار بزيادة درجة الحرارة (لأن الحرارة تزيد من الطاقة الحركية للجزيئات وسرعة تصادماتها).
- **الكتلة الجزيئية:** الجزيئات الأخف وزناً تنتشر أسرع من الجزيئات الأثقل.
- **حالة المادة:** الانتشار في الغازات أسرع من السوائل، وفي السوائل أسرع من المواد الصلبة.', 7, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'diffusion_concept', 'مفهوم الانتشار', 'انتقال الجزيئات من التركيز المرتفع إلى المنخفض تلقائياً بفعل طاقتها الحركية المستمرة.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'brownian_motion', 'الحركة البراونية وأثر الحرارة', 'حركة عشوائية متعرجة تسرعها الحرارة لزيادة تصادم جزيئات السائل بالمادة المذابة.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'انتشار قطرة حبر في ماء ساخن وماء بارد', 'وضعت قطرة حبر في كأس به ماء بارد، وقطرة مماثلة في كأس به ماء ساخن، أين يتلون الماء بالكامل أسرع؟ ولماذا؟', 'في كأس الماء الساخن، لأن ارتفاع درجة الحرارة يزيد من الطاقة الحركية لجزيئات الماء والحبر فتتحرك وتتصادم وتنتشر بسرعة أكبر بكثير.', 'سرعة الانتشار تتناسب طردياً مع درجة الحرارة.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'الظاهرة المسؤولة عن تلون الماء بالكامل عند وضع كيس شاي أو قطرة حبر فيه دون تحريك تسمى:', '["أ) الانتشار", "ب) الخاصية الشعرية", "ج) التوتر السطحي", "د) التبلور"]'::jsonb, '"أ"'::jsonb, 'الانتشار هو انتقال جزيئات المادة تلقائياً من مكان التركيز المرتفع نحو التركيز المنخفض حتى يعم التجانس.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# ظاهرة الانتشار والحركة الجزيئية

## 1. مفهوم الانتشار (Diffusion):
حركة وانتقال دقائق المادة من منطقة ذات تركيز عالٍ إلى منطقة ذات تركيز منخفض بفعل حركتها الذاتية العشوائية حتى يتساوى التركيز في جميع أجزاء الحيز.

## 2. الحركة البراونية (Brownian Motion):
الحركة العشوائية المتعرجة والمستمرة في جميع الاتجاهات لدقائق المادة العالقة في مائع نتيجة تصادم جزيئات المائع بها باستمرار (اكتشفها العالم روبرت براون).

## 3. العوامل المؤثرة في سرعة الانتشار:
- **درجة الحرارة:** تزداد سرعة الانتشار بزيادة درجة الحرارة (لأن الحرارة تزيد من الطاقة الحركية للجزيئات وسرعة تصادماتها).
- **الكتلة الجزيئية:** الجزيئات الأخف وزناً تنتشر أسرع من الجزيئات الأثقل.
- **حالة المادة:** الانتشار في الغازات أسرع من السوائل، وفي السوائل أسرع من المواد الصلبة.', 'الانتشار هو حركة الجزيئات من التركيز العالي إلى المنخفض. الحركة البراونية عشوائية ومستمرة، وتزداد سرعة الانتشار بارتفاع درجة الحرارة.', 1);

    -- Unit 4: الضغط في المواد الصلبة والموائع
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'الضغط في المواد الصلبة والموائع', 'الوحدة 4: الضغط في المواد الصلبة والموائع', 4, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: الضغط في الأجسام الصلبة
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الضغط في الأجسام الصلبة', 'أن يعرف الطالب مفهوم الضغط الميكانيكي، وحدته (الباسكال)، والعلاقة بين القوة والمساحة.', '# الضغط في الأجسام الصلبة

## 1. مفهوم الضغط (Pressure):
هو القوة العمودية المؤثرة على وحدة المساحات من السطح:
الضغط (ض) = القوة (ق) ÷ المساحة (أ)

## 2. وحدة القياس:
يقاس الضغط في النظام الدولي بوحدة **نيوتن / متر مربع (N/m²)** وتعرف باسم **الباسكال (Pascal - Pa)**.

## 3. العوامل المؤثرة في الضغط:
- **القوة العمودية (الوزن):** علاقة طردية (كلما زادت القوة زاد الضغط لنفس المساحة).
- **مساحة السطح:** علاقة عكسية (كلما قلت مساحة السطح زاد الضغط، وكلما زادت المساحة قل الضغط).

## 4. تطبيقات حياتية:
- شحذ السكاكين والمسامير والإبر لجعل أطرافها مدببة صغيرة المساحة فيزداد الضغط وتخترق بسهولة.
- زيادة عريضة إطارات الشاحنات وجرافات الدبابات لتقليل الضغط ومنع غوصها في الرمال والأراضي الرخوة.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'pressure_formula', 'قانون الضغط', 'الضغط = القوة / المساحة (P = F / A). يقاس بالباسكال (نيوتن/م2).', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'solid_pressure_apps', 'تطبيقات القوة والمساحة', 'الإبر والسكاكين حادة لزيادة الضغط، وعجلات الشاحنات عريضة لتوزيع الوزن وتقليل الضغط.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب ضغط قالب طوب على الأرض', 'قالب بناء وزنه 60 نيوتن، وُضع على الأرض بحيث كانت مساحة قاعدته الملامسة للأرض 0.03 م²، احسب الضغط الناشئ عنه.', 'الضغط = القوة ÷ المساحة = 60 ÷ 0.03 = 2000 باسكال (2000 N/m²).', 'نقسم القوة المؤثرة عمودياً (الوزن) على المساحة السطحية.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'تصنع المسامير والإبر بأطراف مدببة دقيقة المساحة بهدف:', '["أ) زيادة الضغط وسهولة الاختراق", "ب) تقليل الضغط لتفادي الكسر", "ج) تقليل قوة الاحتكاك فقط", "د) زيادة وزن المسمار"]'::jsonb, '"أ"'::jsonb, 'تقليل مساحة الرأس يؤدي إلى مضاعفة الضغط عند التأثير بنفس القوة، مما يسهل اختراق الأجسام.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# الضغط في الأجسام الصلبة

## 1. مفهوم الضغط (Pressure):
هو القوة العمودية المؤثرة على وحدة المساحات من السطح:
الضغط (ض) = القوة (ق) ÷ المساحة (أ)

## 2. وحدة القياس:
يقاس الضغط في النظام الدولي بوحدة **نيوتن / متر مربع (N/m²)** وتعرف باسم **الباسكال (Pascal - Pa)**.

## 3. العوامل المؤثرة في الضغط:
- **القوة العمودية (الوزن):** علاقة طردية (كلما زادت القوة زاد الضغط لنفس المساحة).
- **مساحة السطح:** علاقة عكسية (كلما قلت مساحة السطح زاد الضغط، وكلما زادت المساحة قل الضغط).

## 4. تطبيقات حياتية:
- شحذ السكاكين والمسامير والإبر لجعل أطرافها مدببة صغيرة المساحة فيزداد الضغط وتخترق بسهولة.
- زيادة عريضة إطارات الشاحنات وجرافات الدبابات لتقليل الضغط ومنع غوصها في الرمال والأراضي الرخوة.', 'الضغط = القوة العمودية / المساحة، يقاس بالباسكال. يزداد الضغط بزيادة القوة وبنقصان المساحة كالإبر والسكاكين الحادة.', 1);

    -- Lesson 2: للسوائل ضغط
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'للسوائل ضغط', 'أن يستنتج الطالب قانون ضغط السوائل (ض = ث × جـ × ف) وقاعدة باسكال وتطبيقات المكبس الهيدروليكي.', '# ضغط السوائل وقاعدة باسكال

## 1. ضغط السائل عند نقطة في باطنه:
ينشأ ضغط السائل عن وزن عمود السائل المؤثر عمودياً على وحدة المساحات:
الضغط (ض) = كثافة السائل (ث) × تسارع الجاذبية (جـ) × العمق (ف)

## 2. خصائص ضغط السائل:
- يزداد ضغط السائل طردياً كلما زاد العمق (لذا تُبنى السدود أكثر سمكاً في الأسفل).
- الضغط متساوٍ في جميع الاتجاهات عند جميع النقاط الواقعة في مستوى أفقي واحد داخل نفس السائل الساكن.

## 3. قاعدة باسكال (Pascal''s Principle):
إذا خضع سائل محصور لضغط خارجي، فإن هذا الضغط ينتقل بتمامه إلى جميع أجزاء السائل وجدران الإناء الحاوي له.
- **تطبيقاتها:** المكبس الهيدروليكي، روافع السيارات الهيدروليكية، فرامل السيارات، وكرسي طبيب الأسنان.', 2, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'liquid_depth_pressure', 'ضغط السائل والعمق', 'ضغط السائل = الكثافة * الجاذبية * العمق (P = ρ * g * h). يزداد بازدياد العمق.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'pascal_principle', 'قاعدة باسكال والمكبس', 'السوائل غير قابلة للانضغاط، لذا ينقل المكبس الضغط لمضاعفة القوة ورفع الأثقال.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'سبب زيادة سمك قواعد السدود', 'علل: تُبنى قواعد السدود المائية في قيعان الأودية بسمك أكبر بكثير من أعلاها.', 'لأن ضغط الماء يزداد بالعمق (ض = ث جـ ف)، فيكون الضغط عند قاعدة السد في أقصى قيمة له ويتطلب جداراً خرسانياً عريضاً لتحمل هذا الضغط الهائل ومنع انهيار السد.', 'تدرج ضغط السائل يفرض زيادة سمك القاعدة المائية.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'تعتمد الفرامل وروافع السيارات الهيدروليكية في عملها على مبدأ فيزيائي يُعرف باسم:', '["أ) قاعدة باسكال", "ب) قاعدة أرشميدس", "ج) قانون هوك", "د) قانون فاراداي"]'::jsonb, '"أ"'::jsonb, 'قاعدة باسكال تنص على انتقال الضغط المؤثر على سائل محصور إلى جميع أجزائه بالتساوي لتوليد قوى رفع كبيرة.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# ضغط السوائل وقاعدة باسكال

## 1. ضغط السائل عند نقطة في باطنه:
ينشأ ضغط السائل عن وزن عمود السائل المؤثر عمودياً على وحدة المساحات:
الضغط (ض) = كثافة السائل (ث) × تسارع الجاذبية (جـ) × العمق (ف)

## 2. خصائص ضغط السائل:
- يزداد ضغط السائل طردياً كلما زاد العمق (لذا تُبنى السدود أكثر سمكاً في الأسفل).
- الضغط متساوٍ في جميع الاتجاهات عند جميع النقاط الواقعة في مستوى أفقي واحد داخل نفس السائل الساكن.

## 3. قاعدة باسكال (Pascal''s Principle):
إذا خضع سائل محصور لضغط خارجي، فإن هذا الضغط ينتقل بتمامه إلى جميع أجزاء السائل وجدران الإناء الحاوي له.
- **تطبيقاتها:** المكبس الهيدروليكي، روافع السيارات الهيدروليكية، فرامل السيارات، وكرسي طبيب الأسنان.', 'ضغط السائل يعتمد على العمق والكثافة (ض = ث جـ ف). قاعدة باسكال: الضغط ينتقل في السائل المحصور بتمامه (المكبس والفرامل).', 1);

    -- Lesson 3: الضغط الجوي
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الضغط الجوي', 'أن يتعرف الطالب على الضغط الجوي، تجربـة تورشيللي، البارومتر، وتغير الضغط مع الارتفاع.', '# الضغط الجوي وقياسه (Atmospheric Pressure)

## 1. ما هو الضغط الجوي؟
هو وزن عمود الهواء المؤثر عمودياً على وحدة المساحات ويمتد من مستوى سطح البحر وحتى نهاية الغلاف الجوي.

## 2. تجربة تورشيللي وقياس الضغط الجوي:
- استخدم العالم الإيطالي إيفانجليستا تورشيللي أنبوبة زئبقية طولها متر ونكسها في حوض به زئبق.
- وجد أن ارتفاع عمود الزئبق يستقر عند **76 سم زئبق (760 ملم زئبق)** عند مستوى سطح البحر ودرجة حرارة الصفر المئوي، ويسمى الضغط الجوي المعتاد ويعادل **1.013 × 10^5 باسكال (1 ضغط جوي)**.

## 3. العوامل المؤثرة:
- **الارتفاع عن سطح البحر:** يقل الضغط الجوي كلما ارتفعنا لأعلى (مثل قمم الجبال في اليمن كجبل النبي شعيب) لنقصان طول عمود الهواء وكثافته.
- **درجة الحرارة والرطوبة.**
- **أجهزة القياس:** البارومتر الزئبقي، البارومتر المعدني (الأنيرويد)، ومقياس الارتفاع (الألتيميتر) في الطائرات.', 3, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'torricelli_experiment', 'تجربة تورشيللي', 'عمود الزئبق البالغ 76 سم يوازن وزن الغلاف الجوي، والفراغ فوقه يسمى فراغ تورشيللي.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'atmospheric_altitude', 'تغير الضغط مع الارتفاع', 'يقل الضغط الجوي بالارتفاع لأعلى الجبال، ولهذا تستخدم قدور الضغط لإنضاج الطعام في المرتفعات.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'استخدام قدر الضغط في المرتفعات الجبلية', 'علل: يستغرق نضج الطعام وقتاً أطول على قمم الجبال العالية في الأواني المفتوحة، ويفضل استخدام قدر الضغط.', 'لأن الضغط الجوي يقل بالارتفاع فتنخفض درجة غليان الماء دون 100 مئوية ولا ينضج الطعام سريعاً، بينما يحبس قدر الضغط البخار ويرفع الضغط فتصل حرارة الغليان لـ 120 مئوية فينضج بسرعة.', 'درجة غليان السوائل تتبع الضغط الجوي المحيط طردياً.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'قيمة الضغط الجوي المعتاد عند مستوى سطح البحر تعادل ارتفاع عمود من الزئبق مقداره:', '["أ) 76 سم زئبق", "ب) 100 سم زئبق", "ج) 50 سم زئبق", "د) 10 سم زئبق"]'::jsonb, '"أ"'::jsonb, 'أثبت تورشيللي أن الضغط الجوي عند مستوى سطح البحر يعادل تماماً ضغط عمود زئبق ارتفاعه 76 سم.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# الضغط الجوي وقياسه (Atmospheric Pressure)

## 1. ما هو الضغط الجوي؟
هو وزن عمود الهواء المؤثر عمودياً على وحدة المساحات ويمتد من مستوى سطح البحر وحتى نهاية الغلاف الجوي.

## 2. تجربة تورشيللي وقياس الضغط الجوي:
- استخدم العالم الإيطالي إيفانجليستا تورشيللي أنبوبة زئبقية طولها متر ونكسها في حوض به زئبق.
- وجد أن ارتفاع عمود الزئبق يستقر عند **76 سم زئبق (760 ملم زئبق)** عند مستوى سطح البحر ودرجة حرارة الصفر المئوي، ويسمى الضغط الجوي المعتاد ويعادل **1.013 × 10^5 باسكال (1 ضغط جوي)**.

## 3. العوامل المؤثرة:
- **الارتفاع عن سطح البحر:** يقل الضغط الجوي كلما ارتفعنا لأعلى (مثل قمم الجبال في اليمن كجبل النبي شعيب) لنقصان طول عمود الهواء وكثافته.
- **درجة الحرارة والرطوبة.**
- **أجهزة القياس:** البارومتر الزئبقي، البارومتر المعدني (الأنيرويد)، ومقياس الارتفاع (الألتيميتر) في الطائرات.', 'الضغط الجوي هو وزن عمود الهواء، يقاس بالبارومتر ويعادل 76 سم زئبق عند سطح البحر. يقل الضغط بالارتفاع عن سطح الأرض.', 1);

    -- Unit 5: الطاقة الشمسية واستغلالها
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'الطاقة الشمسية واستغلالها', 'الوحدة 5: الطاقة الشمسية واستغلالها', 5, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: الطاقة الشمسية (الإشعاع الشمسي)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الطاقة الشمسية (الإشعاع الشمسي)', 'أن يتعرف الطالب على طبيعة الطاقة الشمسية ومميزاتها كطاقة متجددة ونظيفة وكثافة الإشعاع في اليمن.', '# الطاقة الشمسية والإشعاع الشمسي

## 1. مفهوم الطاقة الشمسية:
هي الطاقة الإشعاعية المنبعثة من باطن الشمس نتيجة تفاعلات الاندماج النووي لذرات الهيدروجين وتحولها إلى هيليوم، وتصل إلى الأرض عبر الفضاء على هيئة موجات كهرومغناطيسية (ضوء وحرارة).

## 2. مميزات الطاقة الشمسية:
- طاقة متجددة ودائمة لا تنضب.
- طاقة نظيفة بيئياً لا تسبب انبعاث غازات الدفيئة أو التلوث.
- مجانية ومتاحة في معظم بقاع الأرض وخاصة في اليمن.

## 3. حزام الإشعاع الشمسي واليمن:
تقع الجمهورية اليمنية ضمن الحزام الشمسي العالمي وتتمتع بأعلى معدلات سطوع شمسي في العالم (أكثر من 3000 ساعة سطوع سنوياً بمعدل 5 - 7 كيلوواط ساعة / م² يومياً)، مما يجعلها بيئة مثالية لإنتاج الطاقة المستدامة.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'solar_nature', 'طبيعة الإشعاع الشمسي', 'ينشأ من الاندماج النووي في الشمس ويصل كضوء وحرارة ويغذي كافة دورات الحياة على الأرض.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'yemen_solar_potential', 'إمكانات الطاقة الشمسية في اليمن', 'اليمن يمتلك وفرة شمسية استثنائية تؤهله للاكتفاء الذاتي والتنمية الريفية النظيفة.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'أهمية الطاقة الشمسية في الريف اليمني', 'لماذا تمثل منظومات الطاقة الشمسية خياراً استراتيجياً مثالياً للمناطق والقرى الريفية في اليمن؟', 'بسبب وعورة التضاريس وصعوبة تمديد شبكات الكهرباء المركزية، ووفرة الإشعاع الشمسي طوال العام، مما يوفر طاقة مستدامة ورخيصة لضخ مياه الآبار وإنارة المنازل.', 'الطاقة الشمسية اللامركزية تتفوق في المناطق الجغرافية الوعرة.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'تعتبر الطاقة الشمسية من أهم مصادر الطاقة في العصر الحالي لأنها:', '["أ) طاقة متجددة ونظيفة لا تلوث البيئة", "ب) طاقة غير متجددة ومعرضة للنفاد", "ج) تسبب انبعاث كميات كبيرة من الكربون", "د) تنعدم تماماً في البلدان الاستوائية"]'::jsonb, '"أ"'::jsonb, 'الطاقة الشمسية مصدر مستدام ونظيف لا ينتج عنه أي انبعاثات ضارة للمناخ.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# الطاقة الشمسية والإشعاع الشمسي

## 1. مفهوم الطاقة الشمسية:
هي الطاقة الإشعاعية المنبعثة من باطن الشمس نتيجة تفاعلات الاندماج النووي لذرات الهيدروجين وتحولها إلى هيليوم، وتصل إلى الأرض عبر الفضاء على هيئة موجات كهرومغناطيسية (ضوء وحرارة).

## 2. مميزات الطاقة الشمسية:
- طاقة متجددة ودائمة لا تنضب.
- طاقة نظيفة بيئياً لا تسبب انبعاث غازات الدفيئة أو التلوث.
- مجانية ومتاحة في معظم بقاع الأرض وخاصة في اليمن.

## 3. حزام الإشعاع الشمسي واليمن:
تقع الجمهورية اليمنية ضمن الحزام الشمسي العالمي وتتمتع بأعلى معدلات سطوع شمسي في العالم (أكثر من 3000 ساعة سطوع سنوياً بمعدل 5 - 7 كيلوواط ساعة / م² يومياً)، مما يجعلها بيئة مثالية لإنتاج الطاقة المستدامة.', 'الطاقة الشمسية تنتج عن اندماج نووي في الشمس، طاقة متجددة ونظيفة. تتميز اليمن بموقعها في الحزام الشمسي مع سطوع استثنائي.', 1);

    -- Lesson 2: التحويل الحراري للطاقة الشمسية
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'التحويل الحراري للطاقة الشمسية', 'أن يشرح الطالب كيفية تحويل ضوء الشمس لحرارة، السخانات الشمسية، والمجمعات الشمسية والمقطرات.', '# تطبيقات التحويل الحراري للطاقة الشمسية

## 1. مبدأ التحويل الحراري:
امتصاص الأجسام الداكنة والسوداء للأشعة الشمسية وتحويل طاقتها الضوئية إلى طاقة حرارية تستخدم لرفع درجة حرارة الماء أو الهواء.

## 2. السخانات الشمسية (Solar Water Heaters):
- تتكون من مجمعات شمسية ذات أنابيب مدهونة بلون أسود معتم معزولة حرارياً ومغطاة بالزجاج للاستفادة من ظاهرة البيت الزجاجي (الاحتباس الحراري).
- تستخدم لتسخين المياه للمنازل والمستشفيات والفنادق بديلاً عن السخانات الكهربائية والغازية.

## 3. المقطرات الشمسية (Solar Stills):
- أجهزة تستخدم حرارة الشمس لتبخير المياه المالحة أو الملوثة، ثم تكثيف البخار على أسطح مائلة لإنتاج مياه صالحة للشرب والزراعة في المناطق الساحلية والجافة.', 2, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'thermal_conversion', 'مبدأ السخانات الشمسية', 'تعتمد على طلاء الأسطح بالأسود لامتصاص الحرارة وحبسها بغطاء زجاجي لتسخين المياه.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'solar_distillation', 'تحلية المياه بالطاقة الشمسية', 'تبخير المياه المالحة بحرارة الشمس وتكثيفها يفصل الشوائب والأملاح ويوفر مياه الشرب.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'أهمية طلاء المجمعات الشمسية باللون الأسود', 'علل: تُدهن أنابيب وألواح السخانات الشمسية باللون الأسود المائل للاعتام.', 'لأن اللون الأسود الداكن يمتص معظم الإشعاعات الضوئية والحرارية الساقطة عليه ولا يعكسها، مما يرفع كفاءة تسخين المياه إلى أقصى حد.', 'الأجسام الداكنة أفضل امتصاصاً للإشعاع الحراري من الأجسام اللامعة.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'الجهاز الذي يستخدم أشعة الشمس لتسخين المياه المنزلية يسمى:', '["أ) السخان الشمسي", "ب) الخلية الكهروضوئية", "ج) الدينامو الحراري", "د) المحول الكهربائي"]'::jsonb, '"أ"'::jsonb, 'السخان الشمسي يحول الطاقة الشمسية إلى طاقة حرارية لتسخين المياه.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# تطبيقات التحويل الحراري للطاقة الشمسية

## 1. مبدأ التحويل الحراري:
امتصاص الأجسام الداكنة والسوداء للأشعة الشمسية وتحويل طاقتها الضوئية إلى طاقة حرارية تستخدم لرفع درجة حرارة الماء أو الهواء.

## 2. السخانات الشمسية (Solar Water Heaters):
- تتكون من مجمعات شمسية ذات أنابيب مدهونة بلون أسود معتم معزولة حرارياً ومغطاة بالزجاج للاستفادة من ظاهرة البيت الزجاجي (الاحتباس الحراري).
- تستخدم لتسخين المياه للمنازل والمستشفيات والفنادق بديلاً عن السخانات الكهربائية والغازية.

## 3. المقطرات الشمسية (Solar Stills):
- أجهزة تستخدم حرارة الشمس لتبخير المياه المالحة أو الملوثة، ثم تكثيف البخار على أسطح مائلة لإنتاج مياه صالحة للشرب والزراعة في المناطق الساحلية والجافة.', 'التحويل الحراري يعتمد على امتصاص الحرارة بالأسطح الداكنة. السخانات الشمسية تسخن المياه والمقطرات تحلي مياه الشرب.', 1);

    -- Lesson 3: تحويل الطاقة الشمسية إلى طاقة كهربائية
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'تحويل الطاقة الشمسية إلى طاقة كهربائية', 'أن يشرح الطالب مبدأ عمل الخلايا الكهروضوئية (السليكونية)، ومنظومات الطاقة الشمسية المنزلية والزراعية.', '# الخلايا الكهروضوئية (Photovoltaic Cells)

## 1. التأثير الكهروضوئي (Photovoltaic Effect):
ظاهرة تحويل ضوء الشمس مباشرة إلى تيار كهربائي عند سقوطه على مواد شبه موصلة (أشهرها عنصر السليكون المعالج بشوائب الفوسفور والبورون).

## 2. مكونات المنظومة الشمسية المتكاملة:
1. **الألواح الشمسية (Solar Panels):** مجموعة خلايا متصلة تجمع الضوء وتولد تياراً كهربائياً مستمراً (DC).
2. **منظم الشحن (Charge Controller):** ينظم الجهد والتيار الداخل للبطاريات ويحميها من الشحن الزائد والتفريغ العميق.
3. **البطاريات (Batteries):** تخزن الطاقة الكهربائية لاستخدامها ليلاً أو أثناء الغيوم.
4. **العاكس (الإنفرتر - Inverter):** يحول التيار المستمر (DC) إلى تيار متردد (AC) بجهد 220 فولت لتشغيل الأجهزة المنزلية ومضخات الآبار.', 3, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'pv_cells', 'الخلية الكهروضوئية والسليكون', 'السليكون شبه موصل يحرر إلكترونات عند امتصاص فوتونات الضوء مولداً تياراً كهربائياً.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'solar_system_components', 'مكونات المنظومة الشمسية', 'اللوح يولد، المنظم يحمي، البطارية تخزن، والإنفرتر يحول الجهد لتشغيل الأجهزة.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'وظيفة جهاز الإنفرتر في المنظومة', 'لماذا لا يمكن تشغيل ثلاجة أو تلفاز منزلي يعمل بجهد 220 فولت مباشرة من اللوح الشمسي؟ وما الحل؟', 'لأن الألواح والبطاريات تنتج تياراً مستمراً (DC) بجهد منخفض (12 أو 24 فولت)، بينما تتطلب الأجهزة المنزلية تياراً متردداً (AC) بجهد 220 فولت، لذا يستخدم جهاز العاكس (الإنفرتر) للتحويل والرفع.', 'الإنفرتر يحول التيار المستمر DC إلى تيار متردد AC.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'العنصر الكيميائي شبه الموصل الذي يصنع منه الجزء الأساسي من الخلايا الكهروضوئية هو:', '["أ) السليكون", "ب) النحاس", "ج) الحديد", "د) الكبريت"]'::jsonb, '"أ"'::jsonb, 'السليكون عالي النقاوة هو المادة شبه الموصلة الرئيسية المستخدمة في تصنيع الخلايا الشمسية الكهروضوئية.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# الخلايا الكهروضوئية (Photovoltaic Cells)

## 1. التأثير الكهروضوئي (Photovoltaic Effect):
ظاهرة تحويل ضوء الشمس مباشرة إلى تيار كهربائي عند سقوطه على مواد شبه موصلة (أشهرها عنصر السليكون المعالج بشوائب الفوسفور والبورون).

## 2. مكونات المنظومة الشمسية المتكاملة:
1. **الألواح الشمسية (Solar Panels):** مجموعة خلايا متصلة تجمع الضوء وتولد تياراً كهربائياً مستمراً (DC).
2. **منظم الشحن (Charge Controller):** ينظم الجهد والتيار الداخل للبطاريات ويحميها من الشحن الزائد والتفريغ العميق.
3. **البطاريات (Batteries):** تخزن الطاقة الكهربائية لاستخدامها ليلاً أو أثناء الغيوم.
4. **العاكس (الإنفرتر - Inverter):** يحول التيار المستمر (DC) إلى تيار متردد (AC) بجهد 220 فولت لتشغيل الأجهزة المنزلية ومضخات الآبار.', 'الخلايا الكهروضوئية تحول الضوء مباشرة لكهرباء (تأثير كهروضوئي) بواسطة السليكون. تضم المنظومة الألواح والمنظم والبطاريات والإنفرتر.', 1);

    -- Unit 6: الإنسان يستثمر موارد البيئة الحية
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'الإنسان يستثمر موارد البيئة الحية', 'الوحدة 6: الإنسان يستثمر موارد البيئة الحية', 6, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: وسائل تنمية الثروة النباتية والحيوانية
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'وسائل تنمية الثروة النباتية والحيوانية', 'أن يتعرف الطالب على طرق استثمار وتنمية الموارد الزراعية والحيوانية في اليمن كالري الحديث والتهجين والتحصين.', '# تنمية الموارد الزراعية والحيوانية في اليمن

## 1. تنمية الثروة النباتية والزراعية:
- اتباع أساليب الري الحديثة (الري بالتنقيط والرش) لتوفير المياه الجوفية ومنع إهدارها.
- استخدام البذور المحسنة عالية الإنتاجية ومقاومة الجفاف والآفات.
- بناء السدود والحواجز المائية لحصاد مياه الأمطار وتغذية المياه الجوفية والمدرجات الزراعية الجبلية.
- مكافحة التصحر والزحف الرملي والاعتماد على المكافحة الحيوية للآفات.

## 2. تنمية الثروة الحيوانية:
- تحسين السلالات المحلية للأبقار والأغنام والماعز عبر الانتخاب والتهجين.
- توفير الرعاية البيطرية والتحصينات الدورية ضد الأوبئة والأمراض الحيوانية.
- تنظيم الرعي وتجنب الرعي الجائر لحماية المراعي الطبيعية.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'plant_resource_dev', 'تنمية الثروة النباتية والري الحديث', 'الري بالتنقيط وبناء الحواجز المائية يضمنان استدامة الزراعة اليمنية ومكافحة التصحر.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'animal_resource_dev', 'تنمية الثروة الحيوانية والبيطرة', 'الرعاية البيطرية والتحسين الوراثي للأعلاف والسلالات يرفعان إنتاجية اللحوم والألبان.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'أهمية الري بالتنقيط في اليمن', 'علل: تشجع الدولة المزارعين في اليمن على استبدال طريقة الري بالغمر بطريقة الري بالتنقيط.', 'لأن الري بالتنقيط يقلل من هدر المياه بنسبة تصل إلى 60%، ويوصل الماء مباشرة لجذور النبات، ويمنع تملح التربة، مما يحافظ على المخزون المائي الجوفي الشحيح.', 'الري بالتنقيط يوفر المياه ويزيد من جودة الإنتاج الزراعي.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'أحد أكثر أساليب الري كفاءة في توفير المياه والحد من استنزاف المياه الجوفية هو:', '["أ) الري بالتنقيط", "ب) الري بالغمر المفتوح", "ج) الري بالسواقي الترابية الواسعة", "د) التصريف السطحي المستمر"]'::jsonb, '"أ"'::jsonb, 'الري بالتنقيط يوفر كميات المياه المستهلكة ويوجه الرطوبة بدقة إلى منطقة الجذور.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# تنمية الموارد الزراعية والحيوانية في اليمن

## 1. تنمية الثروة النباتية والزراعية:
- اتباع أساليب الري الحديثة (الري بالتنقيط والرش) لتوفير المياه الجوفية ومنع إهدارها.
- استخدام البذور المحسنة عالية الإنتاجية ومقاومة الجفاف والآفات.
- بناء السدود والحواجز المائية لحصاد مياه الأمطار وتغذية المياه الجوفية والمدرجات الزراعية الجبلية.
- مكافحة التصحر والزحف الرملي والاعتماد على المكافحة الحيوية للآفات.

## 2. تنمية الثروة الحيوانية:
- تحسين السلالات المحلية للأبقار والأغنام والماعز عبر الانتخاب والتهجين.
- توفير الرعاية البيطرية والتحصينات الدورية ضد الأوبئة والأمراض الحيوانية.
- تنظيم الرعي وتجنب الرعي الجائر لحماية المراعي الطبيعية.', 'تنمية الثروة النباتية والحيوانية تتطلب الري بالتنقيط، حصاد مياه الأمطار بالسدود، البذور المحسنة، والرعاية البيطرية ومنع الرعي الجائر.', 1);

    -- Lesson 2: صناعات تعتمد على الثروة النباتية والحيوانية
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'صناعات تعتمد على الثروة النباتية والحيوانية', 'أن يعدد الطالب الصناعات الغذائية والتحويلية كصناعة النسيج والجلود والزيوت والسكر وحفظ الأغذية.', '# الصناعات القائمة على الموارد الحيوية

## 1. صناعات تعتمد على الموارد النباتية:
- **صناعة الغزل والنسيج:** اعتماداً على ألياف القطن والكتان في إنتاج الأقمشة والملابس.
- **صناعة الزيوت النباتية:** استخلاص الزيوت من السمسم وبذور القطن والذرة ودوار الشمس.
- **صناعة السكر:** استخلاصه من قصب السكر وبنجر السكر.
- **الصناعات الغذائية وحفظ الأغذية:** تعليب وتجفيف الفواكه والخضار وصناعة الدقيق والمخبوزات.
- **الصناعات الخشبية والورقية:** صناعة الأثاث والورق من ألياف الأشجار وسيقان النباتات.

## 2. صناعات تعتمد على الموارد الحيوانية:
- **صناعة الألبان ومشتقاتها:** إنتاج الجبن والزبدة والزبادي والحليب المبستر.
- **دباغة الجلود والصناعات الجلدية:** دباغة جلود الأبقار والأغنام وتصنيع الأحذية والحقائب.
- **صناعة الصوف:** غزل صوف الأغنام لصناعة السجاد والملابس الشتوية والمنسوجات التراثية.', 2, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'plant_industries', 'الصناعات النباتية', 'صناعة الغزل والنسيج القطني، عصر الزيوت، صناعة السكر، وتعليب المواد الغذائية.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'animal_industries', 'الصناعات الحيوانية والجلدية', 'صناعات الألبان، دباغة الجلود وصناعة الأحذية، وغزل الصوف للسجاد والملابس.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'أهمية صناعة دباغة الجلود', 'ما الغرض من عملية دباغة جلود الحيوانات قبل تصنيعها؟', 'الدباغة تعالج الجلود الخام بمواد كيميائية ونباتية تمنع تعفنها وتآكلها وتمنحها المتانة والمرونة لتصبح صالحة لصناعة الأحذية والحقائب والأحزمة.', 'الدباغة توقف التحلل البكتيري وتثبت بروتينات الجلد.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'الصناعة التي يتم فيها معالجة جلود الحيوانات لحمايتها من التعفن وإكسابها المرونة والمتانة تسمى:', '["أ) دباغة الجلود", "ب) البسترة", "ج) التقطير", "د) الجلفنة"]'::jsonb, '"أ"'::jsonb, 'دباغة الجلود هي العملية التحويلية الأساسية لتجهيز جلود الماشية وتصنيع المنتجات الجلدية.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# الصناعات القائمة على الموارد الحيوية

## 1. صناعات تعتمد على الموارد النباتية:
- **صناعة الغزل والنسيج:** اعتماداً على ألياف القطن والكتان في إنتاج الأقمشة والملابس.
- **صناعة الزيوت النباتية:** استخلاص الزيوت من السمسم وبذور القطن والذرة ودوار الشمس.
- **صناعة السكر:** استخلاصه من قصب السكر وبنجر السكر.
- **الصناعات الغذائية وحفظ الأغذية:** تعليب وتجفيف الفواكه والخضار وصناعة الدقيق والمخبوزات.
- **الصناعات الخشبية والورقية:** صناعة الأثاث والورق من ألياف الأشجار وسيقان النباتات.

## 2. صناعات تعتمد على الموارد الحيوانية:
- **صناعة الألبان ومشتقاتها:** إنتاج الجبن والزبدة والزبادي والحليب المبستر.
- **دباغة الجلود والصناعات الجلدية:** دباغة جلود الأبقار والأغنام وتصنيع الأحذية والحقائب.
- **صناعة الصوف:** غزل صوف الأغنام لصناعة السجاد والملابس الشتوية والمنسوجات التراثية.', 'الصناعات التحويلية: نباتية (غزل القطن، الزيوت، السكر والتعليب) وحيوانية (مشتقات الألبان، دباغة الجلود، وصناعة الصوف والسجاد).', 1);

    -- Unit 7: رعاية الأمومة والطفولة
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'رعاية الأمومة والطفولة', 'الوحدة 7: رعاية الأمومة والطفولة', 7, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: العناية بالأم الحامل والجنين
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'العناية بالأم الحامل والجنين', 'أن يتعرف الطالب على الاحتياجات الغذائية للحامل، الفحوصات الدورية، وتجنب الأدوية والتدخين لحماية الجنين.', '# رعاية صحة الحامل ونمو الجنين

## 1. التغذية المتوازنة للأم الحامل:
تحتاج الأم الحامل لغذاء متوازن وغني بالعناصر التالية:
- **الحديد وحمض الفوليك:** للوقاية من فقر الدم (الأنيميا) وتشوهات القناة العصبية للجنين.
- **الكالسيوم وفيتامين د:** لبناء عظام وأسنان الجنين وحماية عظام الأم من الهشاشة.
- **البروتينات:** لبناء أنسجة وخلايا الجنين والمشيمة.

## 2. الفحوصات الطبية الدورية:
- قياس ضغط الدم المنتظم لتجنب تسمم الحمل.
- فحص نسبة السكر والدم وتحليل البول.
- الفحص بالموجات فوق الصوتية (السونار) لمتابعة نمو الجنين وسلامته.

## 3. المحاذير والمخاطر أثناء الحمل:
- الامتناع التام عن تناول أي أدوية دون وصفة طبية دقيقة لتجنب حدوث تشوهات خلقية.
- تجنب التعرض للأشعة السينية (X-ray).
- الابتعاد عن التدخين والتدخين السلبي والإجهاد البدني الشديد.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'pregnancy_nutrition', 'تغذية الحامل والمكملات', 'حمض الفوليك، الحديد، والكالسيوم والبروتينات عناصر أساسية لمنع التشوهات وبناء الجنين.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'prenatal_precautions', 'محاذير الحمل والأدوية', 'تجنب الأدوية العشوائية والأشعة السينية والتدخين لحماية الجنين من التشوهات والإجهاض.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'أهمية حمض الفوليك في بداية الحمل', 'لماذا يوصي الأطباء بتناول حمض الفوليك للأم قبل الحمل وخلال الأشهر الثلاثة الأولى منه؟', 'لأن حمض الفوليك يقي الجنين من التشوهات الخلقية الخطيرة في الجهاز العصبي المركزي والعمود الفقري (مثل الشق الشوكي).', 'حمض الفوليك ضروري للانقسام الخلوي وإغلاق الأنبوب العصبي للجنين.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'العنصر الغذائي الضروري للأم الحامل لبناء الهيموجلوبين والوقاية من فقر الدم هو:', '["أ) الحديد", "ب) الصوديوم", "ج) الكبريت", "د) الفلور"]'::jsonb, '"أ"'::jsonb, 'الحديد عنصر أساسي لتكوين خلايا الدم الحمراء ونقل الأكسجين للأم والجنين ومنع الأنيميا.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# رعاية صحة الحامل ونمو الجنين

## 1. التغذية المتوازنة للأم الحامل:
تحتاج الأم الحامل لغذاء متوازن وغني بالعناصر التالية:
- **الحديد وحمض الفوليك:** للوقاية من فقر الدم (الأنيميا) وتشوهات القناة العصبية للجنين.
- **الكالسيوم وفيتامين د:** لبناء عظام وأسنان الجنين وحماية عظام الأم من الهشاشة.
- **البروتينات:** لبناء أنسجة وخلايا الجنين والمشيمة.

## 2. الفحوصات الطبية الدورية:
- قياس ضغط الدم المنتظم لتجنب تسمم الحمل.
- فحص نسبة السكر والدم وتحليل البول.
- الفحص بالموجات فوق الصوتية (السونار) لمتابعة نمو الجنين وسلامته.

## 3. المحاذير والمخاطر أثناء الحمل:
- الامتناع التام عن تناول أي أدوية دون وصفة طبية دقيقة لتجنب حدوث تشوهات خلقية.
- تجنب التعرض للأشعة السينية (X-ray).
- الابتعاد عن التدخين والتدخين السلبي والإجهاد البدني الشديد.', 'رعاية الحامل تتطلب تغذية متوازنة بالحديد وحمض الفوليك والكالسيوم، المتابعة الطبية، وتجنب الأدوية العشوائية والأشعة لحماية الجنين.', 1);

    -- Lesson 2: الرضاعة الطبيعية
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الرضاعة الطبيعية', 'أن يشرح الطالب فوائد الرضاعة الطبيعية ولبن السرسوب وأهميتها للمناعة والنمو النفسي والجسدي للطفل.', '# فوائد الرضاعة الطبيعية وخصائصها

## 1. لبن السرسوب (Colostrum):
السائل الأصفر الغني الذي يفرزه الثدي في الأيام الأولى بعد الولادة، وهو بمثابة اللقاح الطبيعي الأول للرضيع لاحتوائه على تركيزات عالية جداً من الأجسام المضادة (Antibodies) والبروتينات التي تحميه من الأمراض المعوية والتنفسية.

## 2. فوائد الرضاعة الطبيعية للطفل:
- غذاء مثالي متكامل سهل الهضم ومعقم وبدرجة حرارة مناسبة دائماً.
- يحتوي على جميع العناصر الغذائية بنسب دقيقة تتغير تلقائياً مع مراحل نمو الطفل.
- يقوي جهاز المناعة ويحمي من الحساسية والإسهال والأمراض المعدية.
- يعزز الرابطة العاطفية والنفسية والشعور بالأمان بين الأم وطفلها.

## 3. فوائد الرضاعة الطبيعية للأم:
- تساعد على عودة الرحم إلى حجمه الطبيعي بسرعة وتقليل نزيف ما بعد الولادة.
- تقلل من خطر الإصابة بسرطان الثدي والمبيض.
- وسيلة طبيعية للمباعدة بين الولادات.', 2, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'colostrum_immunity', 'لبن السرسوب والمناعة', 'السائل الأصفر الأول غني بالأجسام المضادة ويمثل درعاً مناعياً أولياً للجهاز الهضمي للرضيع.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'breastfeeding_benefits', 'فوائد الرضاعة للطفل والأم', 'غذاء معقم متكامل ينمي ذكاء الطفل ويحمي الأم من الأورام ويساعد في تعافي الرحم.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'مقارنة حليب الأم بالحليب الصناعي', 'لماذا يعتبر حليب الأم أفضل بكثير من الحليب الصناعي المجفف للأطفال الرضع؟', 'لأن حليب الأم يحتوي على أجسام مضادة حية وخلايا مناعية لا يمكن تصنيعها في الحليب المجفف، فضلاً عن كونه معقماً ومناسب الهضم وبدرجة حرارة مثالية دائماً.', 'المناعة الطبيعية والتوافق الهضمي يجعلان حليب الأم الخيار الأفضل بلا منازع.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'السائل الغذائي الأصفر الذي يفرزه الثدي في الأيام الأولى بعد الولادة ويحتوي على أجسام مضادة مناعية يسمى:', '["أ) لبن السرسوب", "ب) اللعاب الأولي", "ج) البلازما النقية", "د) الحليب الجاف"]'::jsonb, '"أ"'::jsonb, 'لبن السرسوب هو الحليب الأول الغني بالأجسام المناعية والبروتينات لحماية المواليد الجدد.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# فوائد الرضاعة الطبيعية وخصائصها

## 1. لبن السرسوب (Colostrum):
السائل الأصفر الغني الذي يفرزه الثدي في الأيام الأولى بعد الولادة، وهو بمثابة اللقاح الطبيعي الأول للرضيع لاحتوائه على تركيزات عالية جداً من الأجسام المضادة (Antibodies) والبروتينات التي تحميه من الأمراض المعوية والتنفسية.

## 2. فوائد الرضاعة الطبيعية للطفل:
- غذاء مثالي متكامل سهل الهضم ومعقم وبدرجة حرارة مناسبة دائماً.
- يحتوي على جميع العناصر الغذائية بنسب دقيقة تتغير تلقائياً مع مراحل نمو الطفل.
- يقوي جهاز المناعة ويحمي من الحساسية والإسهال والأمراض المعدية.
- يعزز الرابطة العاطفية والنفسية والشعور بالأمان بين الأم وطفلها.

## 3. فوائد الرضاعة الطبيعية للأم:
- تساعد على عودة الرحم إلى حجمه الطبيعي بسرعة وتقليل نزيف ما بعد الولادة.
- تقلل من خطر الإصابة بسرطان الثدي والمبيض.
- وسيلة طبيعية للمباعدة بين الولادات.', 'الرضاعة الطبيعية غذاء معقم متكامل. لبن السرسوب غني بالأجسام المضادة ويحمي الطفل من الأمراض، ويقي الأم من سرطان الثدي.', 1);

    -- Lesson 3: تنظيم الأسرة
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'تنظيم الأسرة', 'أن يوضح الطالب مفهوم تنظيم الأسرة، والمباعدة بين الولادات، وأثرها الإيجابي على صحة الأم والطفل والمجتمع.', '# تنظيم الأسرة والمباعدة بين الولادات

## 1. مفهوم تنظيم الأسرة:
هو التخطيط الواعي والمدروس لتحديد الفترات الزمنية المناسبة بين الحمل والآخر (المباعدة لسنتين أو ثلاث على الأقل) باستخدام وسائل صحية آمنة بإشراف طبي.

## 2. فوائد المباعدة بين الولادات:
- **لصحة الأم:** إعطاء فرصة لجسم الأم لاستعادة صحته ومخزونه من الكالسيوم والحديد والمغذيات، وتقليل مخاطر الوفيات والولادة المبكرة والإجهاض.
- **لصحة الطفل:** حصول الرضيع على حقه الكامل في الرضاعة الطبيعية والرعاية النفسية والصحية والتغذوية والتعليمية.
- **للأسرة والمجتمع:** تحسين المستوى المعيشي والاقتصادي للأسرة والحد من أعباء الفقر وتوفير تعليم وصحة أفضل للأبناء.

## 3. وسائل تنظيم الأسرة الحديثة:
- الحبوب المانعة للحمل، اللولب الرحمي، الحقن، والوسائل الموضعية، وتؤخذ جميعها باستشارة الطبيب المختص.', 3, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'family_planning_concept', 'مفهوم المباعدة', 'المباعدة بين الولادات تمنح الأم وقتاً للتعافي البيولوجي وتمنح الطفل حقه الكامل في الرعاية.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'socio_health_impact', 'الآثار الصحية والاجتماعية', 'تنظيم الأسرة يخفض وفيات الأمهات والأطفال ويحسن المستوى الاقتصادي والتربوي للأسرة.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'أثر الحمل المتتابع على صحة الأم', 'ما هي المخاطر الصحية التي تتعرض لها الأم في حال حدوث ولادات متقاربة دون مباعدة؟', 'تتعرض الأم لفقر دم حاد (أنيميا)، هشاشة العظام نتيجة استنزاف الكالسيوم، تدلي وهبوط الرحم، والإرهاق الجسدي والنفسي المزمن.', 'المباعدة لمدة 3 سنوات تتيح تعويض النقص الغذائي والهرموني للأم.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'أهم فائدة صحية مباشرة للمباعدة بين فترات الحمل بالنسبة للأم هي:', '["أ) استعادة صحتها وتعويض مخزون جسمها من المغذيات", "ب) زيادة وزنها بشكل دائم", "ج) منع الرضاعة الطبيعية", "د) التوقف عن ممارسة الرياضة"]'::jsonb, '"أ"'::jsonb, 'المباعدة تمنح الأم وقتاً كافياً لتعويض ما فقده جسمها من دم ومعادن كالكالسيوم والحديد.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# تنظيم الأسرة والمباعدة بين الولادات

## 1. مفهوم تنظيم الأسرة:
هو التخطيط الواعي والمدروس لتحديد الفترات الزمنية المناسبة بين الحمل والآخر (المباعدة لسنتين أو ثلاث على الأقل) باستخدام وسائل صحية آمنة بإشراف طبي.

## 2. فوائد المباعدة بين الولادات:
- **لصحة الأم:** إعطاء فرصة لجسم الأم لاستعادة صحته ومخزونه من الكالسيوم والحديد والمغذيات، وتقليل مخاطر الوفيات والولادة المبكرة والإجهاض.
- **لصحة الطفل:** حصول الرضيع على حقه الكامل في الرضاعة الطبيعية والرعاية النفسية والصحية والتغذوية والتعليمية.
- **للأسرة والمجتمع:** تحسين المستوى المعيشي والاقتصادي للأسرة والحد من أعباء الفقر وتوفير تعليم وصحة أفضل للأبناء.

## 3. وسائل تنظيم الأسرة الحديثة:
- الحبوب المانعة للحمل، اللولب الرحمي، الحقن، والوسائل الموضعية، وتؤخذ جميعها باستشارة الطبيب المختص.', 'تنظيم الأسرة والمباعدة بين الولادات يحمي صحة الأم من استنزاف المعادن وفقر الدم، ويمنح الطفل رعاية ورضاعة كاملة ويحسن وضع الأسرة.', 1);

    -- Unit 8: الوراثة في الكائنات الحية
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'الوراثة في الكائنات الحية', 'الوحدة 8: الوراثة في الكائنات الحية', 8, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: ما الوراثة؟
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'ما الوراثة؟', 'أن يتعرف الطالب على علم الوراثة، تجارب مندل، والفرق بين الصفات السائدة والصفات المتنحية والجينات والكروموسومات.', '# علم الوراثة وقوانين مندل

## 1. علم الوراثة (Genetics):
هو العلم الذي يدرس كيفية انتقال الصفات الوراثية من الآباء إلى الأبناء وتفسير أوجه التشابه والاختلاف بين أفراد النوع الواحد.

## 2. غريغور مندل (مؤسس علم الوراثة):
أجرى تجاربه الشهيرة على نبات البازلاء لسهولة زراعته وقصر دورة حياته ووضوح صفاته المتضادة.

## 3. المفاهيم الأساسية:
- **الصفة السائدة (Dominant Trait):** الصفة التي تظهر وتغلب في الجيل الأول بنسبة 100% وتحجب الصفة المقابلة (مثل اللون البنفسجي لأزهار البازلاء وطول الساق).
- **الصفة المتنحية (Recessive Trait):** الصفة التي تختفي في الجيل الأول وتعاود الظهور في الجيل الثاني بنسبة 25% (مثل الأزهار البيضاء وقصر الساق).
- **الجين (Gene):** جزء من الحمض النووي (DNA) محمول على الكروموسوم داخل النواة ومسؤول عن إظهار صفة وراثية معينة.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'genetics_intro', 'مفهوم الوراثة وتجارب مندل', 'علم الوراثة يدرس انتقال الصفات. اختار مندل البازلاء لسرعة نموها وصفاتها المتضادة.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'genes_traits', 'الصفات السائدة والمتنحية والجينات', 'الصفة السائدة تظهر دائماً والمتنحية تختفي بوجود السائدة. الجينات محمولة على الكروموسومات في DNA.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تطبيق على الصفة السائدة والمتنحية', 'عند تزاوج نبات بازلاء طويل الساق نقي (TT) مع نبات قصير الساق (tt)، ما صفة نباتات الجيل الأول؟', 'جميع نباتات الجيل الأول (100%) تكون طويلة الساق هجينة (Tt)، لأن صفة طول الساق سائدة تماماً على صفة قصر الساق.', 'الجين السائد يلغي ويعطل تعبير الجين المتنحي في الجيل الأول.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'الصفة الوراثية التي تظهر في جميع أفراد الجيل الأول وتحجب الصفة المقابلة في تجارب مندل تسمى:', '["أ) الصفة السائدة", "ب) الصفة المتنحية", "ج) الصفة المكتسبة", "د) الصفة الطافرة"]'::jsonb, '"أ"'::jsonb, 'الصفة السائدة هي التي تسود وتظهر عند التقاء أليلها مع أليل الصفة المتنحية.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# علم الوراثة وقوانين مندل

## 1. علم الوراثة (Genetics):
هو العلم الذي يدرس كيفية انتقال الصفات الوراثية من الآباء إلى الأبناء وتفسير أوجه التشابه والاختلاف بين أفراد النوع الواحد.

## 2. غريغور مندل (مؤسس علم الوراثة):
أجرى تجاربه الشهيرة على نبات البازلاء لسهولة زراعته وقصر دورة حياته ووضوح صفاته المتضادة.

## 3. المفاهيم الأساسية:
- **الصفة السائدة (Dominant Trait):** الصفة التي تظهر وتغلب في الجيل الأول بنسبة 100% وتحجب الصفة المقابلة (مثل اللون البنفسجي لأزهار البازلاء وطول الساق).
- **الصفة المتنحية (Recessive Trait):** الصفة التي تختفي في الجيل الأول وتعاود الظهور في الجيل الثاني بنسبة 25% (مثل الأزهار البيضاء وقصر الساق).
- **الجين (Gene):** جزء من الحمض النووي (DNA) محمول على الكروموسوم داخل النواة ومسؤول عن إظهار صفة وراثية معينة.', 'علم الوراثة يدرس انتقال الصفات. مندل مؤسس علم الوراثة درس البازلاء. الصفة السائدة تغلب المتنحية والجينات محمولة على DNA.', 1);

    -- Lesson 2: زواج الأقارب وما ينجم عنه
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'زواج الأقارب وما ينجم عنه', 'أن يوضح الطالب الأخطار الوراثية لزواج الأقارب واحتمالات ظهور الأمراض المتنحية وأهمية الفحص قبل الزواج.', '# الأخطار الوراثية لزواج الأقارب

## 1. ما هو زواج الأقارب؟
هو الزواج بين أشخاص ينحدرون من نفس السلالة أو العائلة (مثل أبناء العمومة وأبناء الخؤولة)، مما يزيد من فرصة اشتراكهم في نفس الجينات المتنحية الحاملة للأمراض.

## 2. المخاطر الوراثية:
- زيادة احتمالية التقاء الجينات المتنحية المعيبة المسببة للأمراض والتشوهات في الأبناء (مثل الثلاسيميا، أنيميا الخلايا المنجلية، الصمم، والتخلف العقلي).
- زيادة نسبة وفيات الأطفال الرضع والإجهاضات المتكررة.
- ضعف المقاومة المناعية لبعض الأمراض البيئية.

## 3. الوقاية والفحص الطبي قبل الزواج:
- إجراء الفحص الطبي الشامل للمقبلين على الزواج للتأكد من خلو الطرفين من حمل جينات أمراض الدم الوراثية.
- تشجيع التزاوج بين الأباعد لتعزيز التنوع الوراثي وقوة النسل.', 2, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'consanguinity_risks', 'مخاطر زواج الأقارب', 'يزيد من فرصة التقاء الجينات المتنحية الضارة وظهور أمراض الدم الوراثية والتشوهات.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'premarital_screening', 'الفحص الطبي قبل الزواج', 'الفحص الوراثي قبل الزواج يحدد احتمالات ولادة أطفال مصابين بالثلاسيميا والمنجلية.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'احتمال ظهور مرض متنحٍ عند الأقارب', 'إذا كان كلا الزوجين الأقارب حاملين لجين مرض الثلاسيميا (صفة متنحية دون ظهور أعراض)، ما احتمال إصابة طفلهما بالمرض؟', 'احتمال إصابة الطفل بالمرض هو 25% (طفل مصاب من كل أربعة أطفال)، و 50% حامل للمرض، و 25% سليم تماماً.', 'التقاء جينين متنحيين من الأبوين الحاملين يظهر المرض كاملاً.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'أهم إجراء طبي يُنصح به للحد من انتشار الأمراض الوراثية الناتجة عن زواج الأقارب هو:', '["أ) الفحص الطبي الوراثي قبل الزواج", "ب) تناول المضادات الحيوية بانتظام", "ج) العلاج بالأشعة السينية", "د) الامتناع عن التطعيمات"]'::jsonb, '"أ"'::jsonb, 'الفحص قبل الزواج يكشف إذا كان الخطيبان يحملان نفس الجينات الممرضة لتفادي إنجاب أطفال مصابين.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# الأخطار الوراثية لزواج الأقارب

## 1. ما هو زواج الأقارب؟
هو الزواج بين أشخاص ينحدرون من نفس السلالة أو العائلة (مثل أبناء العمومة وأبناء الخؤولة)، مما يزيد من فرصة اشتراكهم في نفس الجينات المتنحية الحاملة للأمراض.

## 2. المخاطر الوراثية:
- زيادة احتمالية التقاء الجينات المتنحية المعيبة المسببة للأمراض والتشوهات في الأبناء (مثل الثلاسيميا، أنيميا الخلايا المنجلية، الصمم، والتخلف العقلي).
- زيادة نسبة وفيات الأطفال الرضع والإجهاضات المتكررة.
- ضعف المقاومة المناعية لبعض الأمراض البيئية.

## 3. الوقاية والفحص الطبي قبل الزواج:
- إجراء الفحص الطبي الشامل للمقبلين على الزواج للتأكد من خلو الطرفين من حمل جينات أمراض الدم الوراثية.
- تشجيع التزاوج بين الأباعد لتعزيز التنوع الوراثي وقوة النسل.', 'زواج الأقارب يزيد من فرصة التقاء الجينات المتنحية المسببة لأمراض الدم كالثلاسيميا. الوقاية تتم عبر الفحص الطبي قبل الزواج.', 1);

    -- Lesson 3: الطفرات الوراثية
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الطفرات الوراثية', 'أن يتعرف الطالب على مفهوم الطفرة الوراثية، أسبابها (الإشعاع والمواد الكيميائية)، والفرق بين الطفرات النافعة والضارة.', '# الطفرات الوراثية (Genetic Mutations)

## 1. مفهوم الطفرة الوراثية:
تغير فجائي في التركيب الكيميائي للجين (تسلسل القواعد النيتروجينية في DNA) أو في تركيب وعدد الكروموسومات، مما يؤدي إلى تغير الصفة الوراثية الناتجة.

## 2. مسببات الطفرات (Mutagens):
- **عوامل فيزيائية:** التعرض للإشعاعات المؤينة (مثل الأشعة السينية X-ray، أشعة جاما، والأشعة فوق البنفسجية UV).
- **عوامل كيميائية:** استنشاق أو تناول مبيدات حشرية مسرطنة، الغازات السامة، ومواد التبغ والتدخين.

## 3. تصنيف الطفرات:
- **طفرات ضارة:** وهي الغالبية العظمى، تسبب تشوهات خلقية وأمراضاً وراثية وسرطانات وعقماً.
- **طفرات نافعة:** نادرة، تسهم في تطور صفات جديدة تفيد الكائن (مثل مقاومة البكتيريا لظروف قاسية، أو سلالات محاصيل وفيرة الإنتاج ومقاومة للجفاف).', 3, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'mutation_concept', 'مفهوم الطفرة وأسبابها', 'تغير في ترتيب قواعد DNA بفعل الإشعاعات أو المواد الكيميائية يؤدي لظهور صفات مفاجئة.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'mutation_types', 'الطفرات النافعة والضارة', 'معظم الطفرات ضارة ومسببة للأمراض والتشوهات، والنافعة منها نادرة تستغل في تهجين النباتات.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'أثر الإشعاع على خلايا الأجنة', 'لماذا يُحظر تماماً على المرأة الحامل دخول غرف التصوير بالأشعة السينية (X-ray)؟', 'لأن الأشعة السينية تخترق الأنسجة وتسبب طفرات جينية وتلفاً في كروموسومات خلايا الجنين سريعة الانقسام، مما يؤدي لتشوهات خلقية خطيرة.', 'الأشعة السينية عامل مطفر قوي للأنسجة سريعة النمو.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'التغير الفجائي في تركيب الجينات أو الكروموسومات المؤدي إلى تغيير في الصفات الوراثية يسمى:', '["أ) الطفرة الوراثية", "ب) الانتشار", "ج) التأين", "د) التهجين"]'::jsonb, '"أ"'::jsonb, 'الطفرة الوراثية هي تعديل دائم في الشفرة الجينية للـ DNA ينتقل إلى الخلايا الناتجة.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# الطفرات الوراثية (Genetic Mutations)

## 1. مفهوم الطفرة الوراثية:
تغير فجائي في التركيب الكيميائي للجين (تسلسل القواعد النيتروجينية في DNA) أو في تركيب وعدد الكروموسومات، مما يؤدي إلى تغير الصفة الوراثية الناتجة.

## 2. مسببات الطفرات (Mutagens):
- **عوامل فيزيائية:** التعرض للإشعاعات المؤينة (مثل الأشعة السينية X-ray، أشعة جاما، والأشعة فوق البنفسجية UV).
- **عوامل كيميائية:** استنشاق أو تناول مبيدات حشرية مسرطنة، الغازات السامة، ومواد التبغ والتدخين.

## 3. تصنيف الطفرات:
- **طفرات ضارة:** وهي الغالبية العظمى، تسبب تشوهات خلقية وأمراضاً وراثية وسرطانات وعقماً.
- **طفرات نافعة:** نادرة، تسهم في تطور صفات جديدة تفيد الكائن (مثل مقاومة البكتيريا لظروف قاسية، أو سلالات محاصيل وفيرة الإنتاج ومقاومة للجفاف).', 'الطفرة تغير مفاجئ في تركيب الجين أو الكروموسوم. تسببها الإشعاعات والمواد الكيميائية. أغلبها ضار والنافع منها نادر.', 1);

    -- Lesson 4: الأمراض الوراثية
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الأمراض الوراثية', 'أن يتعرف الطالب على أشهر الأمراض الوراثية في اليمن (أنيميا الخلايا المنجلية، الثلاسيميا، عمى الألوان، والهيموفيليا) وأعراضها وطرق التعايش.', '# الأمراض الوراثية الشائعة

## 1. أنيميا الخلايا المنجلية (Sickle Cell Anemia):
- خلل وراثي في جين الهيموجلوبين يجعل خلايا الدم الحمراء تفقد شكلها القرصي المرن وتتحول إلى شكل منجلي هلالي هادف عند نقص الأكسجين، فتسد الشعيرات الدموية وتتكسر مسببة نوبات ألم مبرحة وفقر دم وتلفاً في الطحال.

## 2. الثلاسيميا (أنيميا البحر المتوسط):
- عجز الجسم عن إنتاج كمية كافية من الهيموجلوبين الطبيعي، مما يتطلب نقل دم دوري للمريض كل 3-4 أسابيع وأدوية لإزالة الحديد الزائد.

## 3. نزف الدم الوراثي (الهيموفيليا - Hemophilia):
- صفة متنحية مرتبطة بالجنس (محمولة على الكروموسوم X)، تسبب عدم تجلط الدم نتيجة غياب أحد عوامل التجلط مما يهدد بنزيف مميت عند أي جرح.

## 4. عمى الألوان (Color Blindness):
- عدم القدرة على التمييز بين اللونين الأحمر والأخضر، وتسببه جينات متنحية مرتبطة بالكروموسوم الجنسي X وتكثر عند الذكور.', 4, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'blood_disorders', 'أمراض الدم الوراثية (المنجلية والثلاسيميا)', 'المنجلية تجعل الكريات هلالية وتعيق الدوران الدموي، والثلاسيميا تكسر الدم وتستوجب النقل الدوري.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'sex_linked_disorders', 'الأمراض المرتبطة بالجنس (الهيموفيليا وعمى الألوان)', 'صفات محمولة على الكروموسوم X تظهر بوضوح في الذكور لامتلاكهم كروموسوم X واحداً.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'وراثة عمى الألوان بين الذكور والإناث', 'علل: يصاب الذكور بمرض عمى الألوان ونزف الدم (الهيموفيليا) بنسبة تفوق الإناث كثيراً.', 'لأن جينات هذه الأمراض محمولة على الكروموسوم الجنسي (X)، ويكفي جين متنحٍ واحد على كروموسوم X لدى الذكر (XY) لإصابته، بينما تحتاج الأنثى (XX) إلى جينين متنحيين لتصاب بالمرض.', 'الذكور يمتلكون كروموسوم X واحداً يورثونه من الأم فقط.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'المرض الوراثي الذي تفقد فيه خلايا الدم الحمراء شكلها الطبيعي وتصبح هلالية وتسد الأوعية الدموية هو:', '["أ) أنيميا الخلايا المنجلية", "ب) الهيموفيليا", "ج) السكري", "د) تضخم الغدة الدرقية"]'::jsonb, '"أ"'::jsonb, 'أنيميا الخلايا المنجلية تؤدي لتشوه كريات الدم الحمراء لشكل منجلي متصلب يسبب فقر دم ونوبات ألم.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# الأمراض الوراثية الشائعة

## 1. أنيميا الخلايا المنجلية (Sickle Cell Anemia):
- خلل وراثي في جين الهيموجلوبين يجعل خلايا الدم الحمراء تفقد شكلها القرصي المرن وتتحول إلى شكل منجلي هلالي هادف عند نقص الأكسجين، فتسد الشعيرات الدموية وتتكسر مسببة نوبات ألم مبرحة وفقر دم وتلفاً في الطحال.

## 2. الثلاسيميا (أنيميا البحر المتوسط):
- عجز الجسم عن إنتاج كمية كافية من الهيموجلوبين الطبيعي، مما يتطلب نقل دم دوري للمريض كل 3-4 أسابيع وأدوية لإزالة الحديد الزائد.

## 3. نزف الدم الوراثي (الهيموفيليا - Hemophilia):
- صفة متنحية مرتبطة بالجنس (محمولة على الكروموسوم X)، تسبب عدم تجلط الدم نتيجة غياب أحد عوامل التجلط مما يهدد بنزيف مميت عند أي جرح.

## 4. عمى الألوان (Color Blindness):
- عدم القدرة على التمييز بين اللونين الأحمر والأخضر، وتسببه جينات متنحية مرتبطة بالكروموسوم الجنسي X وتكثر عند الذكور.', 'الأمراض الوراثية: أنيميا الخلايا المنجلية والثلاسيميا (أمراض دم)، الهيموفيليا (نزف الدم)، وعمى الألوان (مرتبط بالكروموسوم X).', 1);

    -- =======================================================================
    -- SUBJECT: اللغة العربية (arabic)
    -- =======================================================================
    SELECT id INTO v_subj_id FROM subjects WHERE code = 'arabic';
    IF v_subj_id IS NULL THEN
        RAISE EXCEPTION 'Subject arabic not found in subjects table.';
    END IF;
    -- Upsert grade_subjects
    INSERT INTO grade_subjects (grade_id, subject_id)
    VALUES (v_grade_id, v_subj_id)
    ON CONFLICT (grade_id, subject_id) DO UPDATE SET grade_id = EXCLUDED.grade_id
    RETURNING id INTO v_gs_id;

    -- Part 1: الجزء الأول
    INSERT INTO parts (grade_subject_id, part_number, title)
    VALUES (v_gs_id, 1, 'الجزء الأول')
    ON CONFLICT (grade_subject_id, part_number) DO UPDATE SET title = EXCLUDED.title
    RETURNING id INTO v_part_id;

    -- Register primary document: arabic_9_1.pdf
    SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'كتب_الصف_التاسع/arabic_9_1.pdf' AND part_id = v_part_id;
    IF v_doc_id IS NULL THEN
        INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
        VALUES (v_grade_id, v_subj_id, v_part_id, 'كتاب لغتي العربية - الجزء الأول', 'كتب_الصف_التاسع/arabic_9_1.pdf', true)
        RETURNING id INTO v_doc_id;
    ELSE
        UPDATE curriculum_documents SET title = 'كتاب لغتي العربية - الجزء الأول', processed = true WHERE id = v_doc_id;
    END IF;

    -- Unit 1: الوحدة الأولى: قضايا وطنية وقومية
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'الوحدة الأولى: قضايا وطنية وقومية', 'نصوص وقراءة في حب الوطن وقواعد النحو: المعرب والمبني من الأسماء والأفعال.', 1, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: موطني والولاء والانتماء
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'موطني والولاء والانتماء', 'أن يتعرف الطالب على معاني النص وأفكاره الرئيسة وقيم التضحية من أجل الوطن والاعتزاز بالهوية اليمانية.', '# موطني والولاء والانتماء

## 1. الفكرة العامة للنص:
الوطن ليس مجرد بقعة جغرافية نعيش عليها، بل هو هوية وتاريخ ومستقبل. حب الوطن من الإيمان، والولاء لليمن أرضاً وشعباً واجب ديني ووطني مقدس.

## 2. معاني المفردات اللغوية:
- **الموطن:** مسقط الرأس ومستقر الإنسان.
- **السؤدد:** المجد والشرف والرفعة.
- **الذّود:** الدفاع والحماية، يقال: ذاد عن وطنه أي دافع عنه ببسالة.
- **التليد:** القديم الأصيل المتوارث عبر الأجيال.

## 3. الأفكار الرئيسة:
1. منزلة الوطن في وجدان الإنسان اليمني.
2. واجب الشباب في بناء الوطن وحمايته من الأخطار.
3. التمسك بالهوية الإيمانية والحضارية لليمن.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'concept', 'مفهوم حب الوطن', 'حب الوطن غريزة فطرية تجعل الإنسان مرتبطاً بتراب وطنه، معتزاً بتاريخه وتراثه.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'analysis', 'التحليل الأدبي والجمالي', 'استخدم الشاعر تشبيهات بليغة وأساليب نداء وتوكيد تعبر عن عمق العاطفة الصادقة نحو اليمن.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'استخراج الجماليات اللغوية', 'ما الجمال في قول الشاعر: «اليمن مهد الحضارات ونور الهدى»؟', 'شبه اليمن بالمهد الذي ولدت فيه الحضارة، وبالنور الذي يهدي السائرين، وهو تعبير يدل على أصالة التاريخ اليمني ودوره الحضاري.', 'التشبيه البليغ يعطي المعنى قوة ويوضح الفكرة في صورة محسوسة مؤثرة.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما معنى كلمة (الذّود) في سياق: الذود عن حياض الوطن؟', '["الدفاع والحماية", "السفر والترحال", "البناء والتعمير", "التأمل والتفكير"]'::jsonb, '"الدفاع والحماية"'::jsonb, 'الذود في المعاجم العربية يعني الدفاع والحماية ودفع العدوان.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# موطني والولاء والانتماء

## 1. الفكرة العامة للنص:
الوطن ليس مجرد بقعة جغرافية نعيش عليها، بل هو هوية وتاريخ ومستقبل. حب الوطن من الإيمان، والولاء لليمن أرضاً وشعباً واجب ديني ووطني مقدس.

## 2. معاني المفردات اللغوية:
- **الموطن:** مسقط الرأس ومستقر الإنسان.
- **السؤدد:** المجد والشرف والرفعة.
- **الذّود:** الدفاع والحماية، يقال: ذاد عن وطنه أي دافع عنه ببسالة.
- **التليد:** القديم الأصيل المتوارث عبر الأجيال.

## 3. الأفكار الرئيسة:
1. منزلة الوطن في وجدان الإنسان اليمني.
2. واجب الشباب في بناء الوطن وحمايته من الأخطار.
3. التمسك بالهوية الإيمانية والحضارية لليمن.', 'اللغة العربية, الصف التاسع, قضايا وطنية, موطني, الذود, الهوية اليمانية', 1);

    -- Lesson 2: قواعد النحو: المعرب والمبني من الأسماء والأفعال
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'قواعد النحو: المعرب والمبني من الأسماء والأفعال', 'أن يميز الطالب بين الاسم المعرب والمبني، ويتعرف على حالات البناء وعلامات الإعراب الأصلية والفرعية.', '# المعرب والمبني من الأسماء والأفعال

## 1. التعريف:
- **المعرب:** ما يتغير آخره بتغير موقعه الإعرابي في الجملة (مثل: جاءَ زيدٌ، رأيتُ زيداً، مررتُ بزيدٍ).
- **المبني:** ما يلزم آخره حالة واحدة مهما تغير موقعه في الجملة (مثل: هؤلاءِ، الذي، حيثُ).

## 2. الأسماء المبنية:
1. الضمائر كلها (أنا، نحن، أنتَ، هو...).
2. أسماء الإشارة (هذا، هذه، هؤلاء) ما عدا هذين وهاتين.
3. الأسماء الموصولة (الذي، التي، الذين) ما عدا اللذين واللتين.
4. أسماء الاستفهام والشرط وبعض الظروف (حيثُ، الآنَ، أمسِ).

## 3. الأفعال المبنية:
- الفعل الماضي مبني دائماً.
- فعل الأمر مبني دائماً.
- الفعل المضارع يبنى في حالتين: إذا اتصلت به نون النسوة (يبنى على السكون)، أو نون التوكيد المباشرة (يبنى على الفتح).', 2, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'قاعدة الإعراب والبناء', 'الأصل في الأسماء الإعراب والبناء فرع، والأصل في الأفعال البناء والإعراب خاص بالمضارع المجرد من النونين.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'إعراب الاسم المبني', 'أعرب ما تحته خط: «نجح هؤلاءِ الطلابُ».', 'هؤلاءِ: اسم إشارة مبني على الكسر في محل رفع فاعل.', 'الاسم المبني لا تظهر عليه علامات الإعراب الأصلية بل يأخذ محلاً إعرابياً بحسب موقعه.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'أي من الكلمات التالية اسم مبني دائماً؟', '["هؤلاءِ", "الطالبُ", "المدرسةَ", "المعلمون"]'::jsonb, '"هؤلاءِ"'::jsonb, 'هؤلاء اسم إشارة وهو مبني دائماً على الكسر في محل رفع أو نصب أو جر.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# المعرب والمبني من الأسماء والأفعال

## 1. التعريف:
- **المعرب:** ما يتغير آخره بتغير موقعه الإعرابي في الجملة (مثل: جاءَ زيدٌ، رأيتُ زيداً، مررتُ بزيدٍ).
- **المبني:** ما يلزم آخره حالة واحدة مهما تغير موقعه في الجملة (مثل: هؤلاءِ، الذي، حيثُ).

## 2. الأسماء المبنية:
1. الضمائر كلها (أنا، نحن، أنتَ، هو...).
2. أسماء الإشارة (هذا، هذه، هؤلاء) ما عدا هذين وهاتين.
3. الأسماء الموصولة (الذي، التي، الذين) ما عدا اللذين واللتين.
4. أسماء الاستفهام والشرط وبعض الظروف (حيثُ، الآنَ، أمسِ).

## 3. الأفعال المبنية:
- الفعل الماضي مبني دائماً.
- فعل الأمر مبني دائماً.
- الفعل المضارع يبنى في حالتين: إذا اتصلت به نون النسوة (يبنى على السكون)، أو نون التوكيد المباشرة (يبنى على الفتح).', 'قواعد النحو, المعرب والمبني, الأسماء المبنية, الأفعال المبنية, إعراب هؤلاء', 1);

    -- Unit 2: الوحدة الثانية: قيم ومثل عليا
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'الوحدة الثانية: قيم ومثل عليا', 'دراسة القيم الأخلاقية وقواعد المثنى والجموع وملحقاتها.', 2, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: من أخلاق الإسلام وقيم التسامح
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'من أخلاق الإسلام وقيم التسامح', 'أن يستوعب الطالب القيم الإنسانية النبيلة كالتسامح والوفاء والصدق وأثرها في تماسك المجتمع.', '# من أخلاق الإسلام وقيم التسامح

الأخلاق ركيزة أساسية في الإسلام، قال رسول الله صلى الله عليه وسلم: «إنما بعثت لأتمم مكارم الأخلاق». التسامح والعفو عند المقدرة من شيم الكرام ودلائل قوة الإيمان.

## معاني الكلمات:
- **المروءة:** كمال الرجولة والحرص على مكارم الأخلاق.
- **الصفح:** العفو والتجاوز عن الإساءة والخطأ.
- **الغِل:** الحقد الكامن في الصدر.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'concept', 'التسامح وأثره الاجتماعي', 'التسامح ينشر المحبة وينهي الخلافات ويوحد أبناء الشعب الواحد.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'دلالة الألفاظ', 'ما الفرق بين العفو والصفح؟', 'العفو: إسقاط العقوبة عن المخطئ، والصفح: إزالة أثر الإساءة من النفس تماماً وعدم معاتبته.', 'الصفح الجميل لا عتاب فيه ولا لوم.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما المعنى الدقيق لكلمة (الصفح الجميل)؟', '["العفو دون عتاب أو ضغينة", "المعاقبة بالمثل", "السكوت مع الحقد", "الانتصار للنفس"]'::jsonb, '"العفو دون عتاب أو ضغينة"'::jsonb, 'الصفح الجميل هو العفو مع إزالة أي لوم أو ضغينة من القلب.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# من أخلاق الإسلام وقيم التسامح

الأخلاق ركيزة أساسية في الإسلام، قال رسول الله صلى الله عليه وسلم: «إنما بعثت لأتمم مكارم الأخلاق». التسامح والعفو عند المقدرة من شيم الكرام ودلائل قوة الإيمان.

## معاني الكلمات:
- **المروءة:** كمال الرجولة والحرص على مكارم الأخلاق.
- **الصفح:** العفو والتجاوز عن الإساءة والخطأ.
- **الغِل:** الحقد الكامن في الصدر.', 'اللغة العربية, الصف التاسع, قيم إسلامية, التسامح, الصفح, مكارم الأخلاق', 1);

    -- Lesson 2: قواعد النحو: المثنى وما يلحق به والجموع
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'قواعد النحو: المثنى وما يلحق به والجموع', 'أن يتعرف الطالب على علامات إعراب المثنى والملحق به وجموع المذكر والمؤنث والتكسير.', '# إعراب المثنى والجموع

## 1. المثنى:
- يدل على اثنين أو اثنتين بزيادة ألف ونون أو ياء ونون.
- **إعرابه:** يرفع بالألف (حضر الطالبانِ)، وينصب ويجر بالياء (كافأتُ الطالبينِ، سلمتُ على الطالبينِ).
- **ملحقات المثنى:** اثنان، اثنتان، كلا وكلتا المضافتان إلى ضمير.

## 2. جمع المذكر السالم:
- يرفع بالواو وينصب ويجر بالياء.
- ملحقاته: أولو، بنون، سنون، وعالمون، وألفاظ العقود (عشرون إلى تسعون).', 2, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'إعراب كلا وكلتا', 'تعربان إعراب المثنى إذا أضيفتا إلى ضمير، وإذا أضيفتا إلى اسم ظاهر أعربتا بحركات مقدرة.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'إعراب الملحق بالمثنى', 'أعرب كلمة (كلاهما) في: «حضر الطالبانِ كلاهما».', 'كلاهما: توكيد معنوي مرفوع وعلامة رفعه الألف لأنه ملحق بالمثنى، وهما ضمير متصل في محل جر مضاف إليه.', 'كلا أضيفت إلى ضمير فأعربت إعراب المثنى.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما علامة رفع جمع المذكر السالم وملحقاته؟', '["الواو", "الألف", "الضمة الظاهرة", "ثبوت النون"]'::jsonb, '"الواو"'::jsonb, 'يرفع جمع المذكر السالم وملحقاته بالواو نيابة عن الضمة.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# إعراب المثنى والجموع

## 1. المثنى:
- يدل على اثنين أو اثنتين بزيادة ألف ونون أو ياء ونون.
- **إعرابه:** يرفع بالألف (حضر الطالبانِ)، وينصب ويجر بالياء (كافأتُ الطالبينِ، سلمتُ على الطالبينِ).
- **ملحقات المثنى:** اثنان، اثنتان، كلا وكلتا المضافتان إلى ضمير.

## 2. جمع المذكر السالم:
- يرفع بالواو وينصب ويجر بالياء.
- ملحقاته: أولو، بنون، سنون، وعالمون، وألفاظ العقود (عشرون إلى تسعون).', 'قواعد النحو, المثنى, الملحق بالمثنى, جمع المذكر السالم, كلاهما', 1);

    -- Unit 3: الوحدة الثالثة: العلم والعمل وبناء الحضارة
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'الوحدة الثالثة: العلم والعمل وبناء الحضارة', 'نصوص حول مكانة العلماء والعمل المهني، وقواعد الأسماء الخمسة.', 3, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: العلم والعمل أساس نهضة الأمم
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'العلم والعمل أساس نهضة الأمم', 'أن يدرك الطالب التكامل بين طلب العلم وتطبيقه في ميادين العمل والإنتاج.', '# العلم والعمل

العلم بلا عمل كالشجر بلا ثمر. لا تستقيم حياة أمة من الأمم إلا باقتران العلم النظري بالعمل الميداني والإنتاج الزراعي والصناعي. حضارة اليمن العريقة بنيت بسواعد المهندسين والزراع الذين شيدوا سد مأرب ونحتوا الجبال مدرجات شامخة.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'concept', 'قيمة العمل والإنتاج', 'العمل شرف والاعتماد على الذات واجب وطني يعزز استقلال القرار.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'استيعاب النص', 'لماذا اقترن العلم بالعمل في تعاليم الإسلام وحضارة اليمن؟', 'لأن المعرفة إن لم تترجم إلى إنتاج وبناء تظل حبراً على ورق ولا تنفع المجتمع.', 'التكامل بين الفكر والتطبيق أساس التقدم.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما الغرض الرئيسي من إبراز إنجازات حضارة سبأ وحمير في دروس النصوص؟', '["غرس الاعتزاز بالهوية الحضارية والعمل الجاد", "مجرد سرد القصص القديمة", "الحنين إلى الماضي دون عمل", "دراسة الجغرافيا فقط"]'::jsonb, '"غرس الاعتزاز بالهوية الحضارية والعمل الجاد"'::jsonb, 'الهدف هو ربط الحاضر بأمجاد الأجداد لتحفيز الشباب على العمل والبناء.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# العلم والعمل

العلم بلا عمل كالشجر بلا ثمر. لا تستقيم حياة أمة من الأمم إلا باقتران العلم النظري بالعمل الميداني والإنتاج الزراعي والصناعي. حضارة اليمن العريقة بنيت بسواعد المهندسين والزراع الذين شيدوا سد مأرب ونحتوا الجبال مدرجات شامخة.', 'اللغة العربية, العلم والعمل, نهضة اليمن, سد مأرب, الحضارة اليمنية', 1);

    -- Lesson 2: قواعد النحو: الأسماء الخمسة وإعرابها
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'قواعد النحو: الأسماء الخمسة وإعرابها', 'أن يتعرف الطالب على الأسماء الخمسة وشروط إعرابها بالحروف (الواو، الألف، الياء).', '# الأسماء الخمسة

## 1. ما هي الأسماء الخمسة؟
هي: (أبُو، أخُو، حَمُو، فُو، ذُو).

## 2. علامات إعرابها:
- **الرفع بالواو:** «جاءَ **أبوك**». «حضر **ذو** الفضلِ».
- **النصب بالألف:** «رأيتُ **أباك**». «أكرمتُ **ذا** العلمِ».
- **الجر بالياء:** «مررتُ **بأبيك**». «سلمتُ على **ذي** المروءةِ».

## 3. شروط إعرابها بالحروف:
1. أن تكون مفردة (ليست مثناة ولا مجموعة).
2. أن تكون مضافة إلى غير ياء المتكلم.
3. أن تكون (فو) خالية من الميم (إذا اتصلت بالميم أعربت بالحركات: هذا فَمٌ).
4. أن تكون (ذو) بمعنى صاحب وتضاف لاسم جنس ظاهر.', 2, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'شروط الإعراب بالحروف', 'إذا أضيفت الأسماء الخمسة إلى ياء المتكلم (أبي، أخي) أعربت بحركات مقدرة.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'إعراب ذو', 'أعرب ما تحته خط: «إنّ **أخاك** **ذو** خلقٍ كريمٍ».', 'أخاك: اسم إن منصوب بالألف لأنه من الأسماء الخمسة والكاف مضاف إليه. ذو: خبر إن مرفوع بالواو لأنه من الأسماء الخمسة.', 'توفرت فيهما شروط الإفراد والإضافة لغير ياء المتكلم.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما علامة نصب الأسماء الخمسة عندما تتوفر فيها شروط الإعراب؟', '["الألف", "الفتحة", "الياء", "الكسرة"]'::jsonb, '"الألف"'::jsonb, 'تنصب الأسماء الخمسة بالألف نيابة عن الفتحة (مثل: رأيتُ حماك).', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# الأسماء الخمسة

## 1. ما هي الأسماء الخمسة؟
هي: (أبُو، أخُو، حَمُو، فُو، ذُو).

## 2. علامات إعرابها:
- **الرفع بالواو:** «جاءَ **أبوك**». «حضر **ذو** الفضلِ».
- **النصب بالألف:** «رأيتُ **أباك**». «أكرمتُ **ذا** العلمِ».
- **الجر بالياء:** «مررتُ **بأبيك**». «سلمتُ على **ذي** المروءةِ».

## 3. شروط إعرابها بالحروف:
1. أن تكون مفردة (ليست مثناة ولا مجموعة).
2. أن تكون مضافة إلى غير ياء المتكلم.
3. أن تكون (فو) خالية من الميم (إذا اتصلت بالميم أعربت بالحركات: هذا فَمٌ).
4. أن تكون (ذو) بمعنى صاحب وتضاف لاسم جنس ظاهر.', 'قواعد النحو, الأسماء الخمسة, أبو, أخو, ذو العلم, شروط إعراب الأسماء الخمسة', 1);

    -- Unit 4: الوحدة الرابعة: شخصيات يمنية وإسلامية خالدة
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'الوحدة الرابعة: شخصيات يمنية وإسلامية خالدة', 'دراسة مواقف الصحابي معاذ بن جبل وقواعد الأفعال الخمسة.', 4, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: معاذ بن جبل ورسالته إلى أهل اليمن
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'معاذ بن جبل ورسالته إلى أهل اليمن', 'أن يتعرف الطالب على وصايا النبي صلى الله عليه وسلم لمعاذ بن جبل حين بعثه إلى اليمن.', '# معاذ بن جبل في اليمن

بعث النبي صلى الله عليه وسلم معاذ بن جبل إلى أهل اليمن قاضياً ومعلماً، وأوصاه بوصاياه الخالدة: «يسرا ولا تعسرا، وبشرا ولا تنفرا، وتطاوعا ولا تختلفا». استقبل أهل اليمن رسالة الإسلام بحكمة وطواعية، وكان معاذ نعم المعلم الحكيم.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'values', 'الحكمة اليمانية', 'قال صلى الله عليه وسلم: «أتاكم أهل اليمن، هم أرق أفئدة وألين قلوباً، الإيمان يمان والحكمة يمانية».', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'استخلاص المبادئ', 'ما المبدأ التربوي في قوله صلى الله عليه وسلم: «يسرا ولا تعسرا»؟', 'التيسير على الناس في أمور الدين والدنيا والرفق بهم لتأليف قلوبهم وحب الخير.', 'سماحة الإسلام ومنهجه الوسطي.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'من هو الصحابي الجليل الذي بعثه النبي صلى الله عليه وسلم قاضياً ومعلماً إلى اليمن؟', '["معاذ بن جبل", "سلمان الفارسي", "أبو عبيدة بن الجراح", "عمار بن ياسر"]'::jsonb, '"معاذ بن جبل"'::jsonb, 'بعث النبي صلى الله عليه وسلم معاذاً إلى الجند باليمن ليعلم الناس القرآن وشرائع الإسلام.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# معاذ بن جبل في اليمن

بعث النبي صلى الله عليه وسلم معاذ بن جبل إلى أهل اليمن قاضياً ومعلماً، وأوصاه بوصاياه الخالدة: «يسرا ولا تعسرا، وبشرا ولا تنفرا، وتطاوعا ولا تختلفا». استقبل أهل اليمن رسالة الإسلام بحكمة وطواعية، وكان معاذ نعم المعلم الحكيم.', 'اللغة العربية, معاذ بن جبل, الإيمان يمان, الجند, الحكمة اليمانية', 1);

    -- Lesson 2: قواعد النحو: الأفعال الخمسة وإعرابها
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'قواعد النحو: الأفعال الخمسة وإعرابها', 'أن يتقن الطالب صياغة الأفعال الخمسة وإعرابها بثبوت النون وحذفها.', '# الأفعال الخمسة

## 1. التعريف:
هي كل فعل مضارع اتصلت به: ألف الاثنين (يكتبان، تكتبان)، أو واو الجماعة (يكتبون، تكتبون)، أو ياء المخاطبة (تكتبين).

## 2. علامات إعرابها:
- **الرفع:** بثبوت النون (مثل: الطلابُ **يجتهدون**).
- **النصب:** بحذف النون بعد أدوات النصب (مثل: لن **تنالوا** البر حتى تنفقوا).
- **الجزم:** بحذف النون بعد أدوات الجزم (مثل: لم **يقصروا** في واجبهم).

## 3. إعراب الضمائر المتصلة بها:
ألف الاثنين، واو الجماعة، وياء المخاطبة تعرب ضميراً متصلاً في محل رفع فاعل (أو نائب فاعل).', 2, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'قاعدة النصب والجزم', 'علامة نصب وجزم الأفعال الخمسة هي حذف النون دائماً.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'إعراب فعل من الأفعال الخمسة', 'أعرب الفعل في: ﴿وَلَا **تَحْزَنُوا**﴾.', 'تحزنوا: فعل مضارع مجزوم بلا الناهية وعلامة جزمه حذف النون لأنه من الأفعال الخمسة، والواو ضمير متصل في محل رفع فاعل.', 'اتصل بواو الجماعة وسبق بحرف جزم.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما علامة جزم الأفعال الخمسة؟', '["حذف النون", "السكون", "حذف حرف العلة", "الفتحة"]'::jsonb, '"حذف النون"'::jsonb, 'تجزم الأفعال الخمسة وتنصب بحذف النون (مثل: لم يكتبوا، لن يكتبوا).', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# الأفعال الخمسة

## 1. التعريف:
هي كل فعل مضارع اتصلت به: ألف الاثنين (يكتبان، تكتبان)، أو واو الجماعة (يكتبون، تكتبون)، أو ياء المخاطبة (تكتبين).

## 2. علامات إعرابها:
- **الرفع:** بثبوت النون (مثل: الطلابُ **يجتهدون**).
- **النصب:** بحذف النون بعد أدوات النصب (مثل: لن **تنالوا** البر حتى تنفقوا).
- **الجزم:** بحذف النون بعد أدوات الجزم (مثل: لم **يقصروا** في واجبهم).

## 3. إعراب الضمائر المتصلة بها:
ألف الاثنين، واو الجماعة، وياء المخاطبة تعرب ضميراً متصلاً في محل رفع فاعل (أو نائب فاعل).', 'قواعد النحو, الأفعال الخمسة, ثبوت النون, حذف النون, واو الجماعة', 1);

    -- Part 2: الجزء الثاني
    INSERT INTO parts (grade_subject_id, part_number, title)
    VALUES (v_gs_id, 2, 'الجزء الثاني')
    ON CONFLICT (grade_subject_id, part_number) DO UPDATE SET title = EXCLUDED.title
    RETURNING id INTO v_part_id;

    -- Register primary document: arabic_9_2.pdf
    SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'كتب_الصف_التاسع/arabic_9_2.pdf' AND part_id = v_part_id;
    IF v_doc_id IS NULL THEN
        INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
        VALUES (v_grade_id, v_subj_id, v_part_id, 'كتاب لغتي العربية - الجزء الثاني', 'كتب_الصف_التاسع/arabic_9_2.pdf', true)
        RETURNING id INTO v_doc_id;
    ELSE
        UPDATE curriculum_documents SET title = 'كتاب لغتي العربية - الجزء الثاني', processed = true WHERE id = v_doc_id;
    END IF;

    -- Unit 5: الوحدة الخامسة: أدب الطبيعة والبيئة
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'الوحدة الخامسة: أدب الطبيعة والبيئة', 'روائع وصف الطبيعة وقواعد التوابع: النعت الحقيقي والسببي.', 5, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: جمال الطبيعة اليمنية في الشعر والأدب
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'جمال الطبيعة اليمنية في الشعر والأدب', 'أن يتذوق الطالب الصور الجمالية في وصف الروابي والوديان والغيوم في سماء اليمن.', '# جمال الطبيعة اليمنية في الشعر والأدب

تتميز الطبيعة اليمنية بتنوع تضاريسي مذهل يجمع بين خضرة المدرجات الجبلية في إب وريمة وعتمة، وبين صفاء السهول الساحلية وأودية حضرموت والمهارة. تجلت هذه اللوحة الربانية في قصائد الشعراء اليمنيين عبر العصور.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'concept', 'المدرجات الزراعية اليمنية', 'تعد المدرجات الجبلية ابتكاراً بيانياً وزراعياً فريداً حول الجبال إلى بساط أخضر بديع.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'الصورة الفنية', 'وضح الصورة في قول الأديب: «ارتدت الجبال حلة سندسية خضراء مع هطول المطر»', 'شبه الجبال المكسوة بالزرع بإنسان يرتدي ثوباً حريرياً أخضر جميلاً.', 'استعارة مكنية تبرز نضارة الأرض وجمالها.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما المحافظة اليمنية المشهورة بلقب (اللواء الأخضر) لجمال طبيعتها ووفرة أمطارها؟', '["محافظة إب", "محافظة الحديدة", "محافظة مأرب", "محافظة شبوة"]'::jsonb, '"محافظة إب"'::jsonb, 'محافظة إب تشتهر باللواء الأخضر لكثافة الغطاء النباتي والمدرجات الساحرة.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# جمال الطبيعة اليمنية في الشعر والأدب

تتميز الطبيعة اليمنية بتنوع تضاريسي مذهل يجمع بين خضرة المدرجات الجبلية في إب وريمة وعتمة، وبين صفاء السهول الساحلية وأودية حضرموت والمهارة. تجلت هذه اللوحة الربانية في قصائد الشعراء اليمنيين عبر العصور.', 'اللغة العربية, أدب الطبيعة, اللواء الأخضر, إب, التشبيه والاستعارة', 1);

    -- Lesson 2: قواعد النحو: النعت الحقيقي وتطبيقاته
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'قواعد النحو: النعت الحقيقي وتطبيقاته', 'أن يتعرف الطالب على النعت وأقسامه (مفرد، جملة، شبه جملة) وشروط مطابقة النعت للمنعوت.', '# النعت (الصفة)

## 1. تعريف النعت الحقيقي:
تابع يذكر لبيان صفة في متبوعه (المنعوت)، ويتبعه في الإعراب.
- مثال: «قرأتُ كتاباً **مفيداً**».

## 2. أوجه المطابقة في النعت المفرد:
يطابق النعت منعوته في أربعة أمور من عشرة: الإعراب، التعيين، النوع، والعدد.

## 3. أنواع النعت:
- نعت مفرد: «هذا طالبٌ **مجتهدٌ**».
- نعت جملة: «سمعتُ طائراً **يغرد**».
- نعت شبه جملة: «أبصرتُ هلالاً **بين السحاب**».', 2, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'القاعدة الذهبية', 'الجمل وأشباه الجمل بعد النكرات صفات، وبعد المعارف أحوال.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'إعراب جملة النعت', 'أعرب جملة (يغردُ) في: «شاهدتُ عصفوراً **يغردُ**».', 'يغردُ: فعل مضارع مرفوع، والفاعل مستتر تقديره هو، والجملة الفعلية في محل نصب نعت لعصفور.', 'عصفور نكرة، فالجملة بعده نعت.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما القاعدة النحوية للجمل بعد الكلمات النكرة؟', '["الجمل بعد النكرات صفات", "الجمل بعد النكرات أحوال", "الجمل بعد النكرات أخبار", "الجمل بعد النكرات مضاف إليه"]'::jsonb, '"الجمل بعد النكرات صفات"'::jsonb, 'القاعدة المشهورة: الجمل وأشباه الجمل بعد النكرات صفات، وبعد المعارف أحوال.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# النعت (الصفة)

## 1. تعريف النعت الحقيقي:
تابع يذكر لبيان صفة في متبوعه (المنعوت)، ويتبعه في الإعراب.
- مثال: «قرأتُ كتاباً **مفيداً**».

## 2. أوجه المطابقة في النعت المفرد:
يطابق النعت منعوته في أربعة أمور من عشرة: الإعراب، التعيين، النوع، والعدد.

## 3. أنواع النعت:
- نعت مفرد: «هذا طالبٌ **مجتهدٌ**».
- نعت جملة: «سمعتُ طائراً **يغرد**».
- نعت شبه جملة: «أبصرتُ هلالاً **بين السحاب**».', 'النعت, التوابع, النعت المفرد, نعت الجملة, الجمل بعد النكرات صفات', 1);

    -- Unit 6: الوحدة السادسة: الشعر الوجداني والتوابع
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'الوحدة السادسة: الشعر الوجداني والتوابع', 'دراسة العطف والتوكيد والبدل في اللغة العربية.', 6, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: همسة في أذن الشباب
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'همسة في أذن الشباب', 'أن يستخلص الطالب نصائح الشاعر للشباب حول العمل والاجتهاد والتحلي بالإرادة والعزيمة.', '# همسة في أذن الشباب

الشباب هم عماد النهضة وطاقة الأمة المتدفقة. في هذه القصيدة يوجه الشاعر رسالة صادقة لشباب اليمن يحثهم فيها على استثمار أوقاتهم، والتسلح بالعلم، والترفع عن سفاسف الأمور، ليكونوا قادة الغد وصناع المستقبل المشرق.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'concept', 'مسؤولية الشباب', 'الوطن يبنى بتكاتف شبابه وبسواعدهم الفتية وعقولهم النيرة.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'الأثر البلاغي', 'ما الغرض من أسلوب الأمر في قول الشاعر: «اصعد إلى قمم المعالي»؟', 'النصح والإرشاد والحث على الهمة العالية والتميز.', 'فعل الأمر الموجه من ناصح يفيد النصح والإرشاد.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما الفكرة الأساسية في خطاب الشاعر للشباب؟', '["استثمار الطاقات في العلم وبناء الوطن", "الراحة والتواكل", "الهجرة وترك الديار", "التنافس في المظاهر"]'::jsonb, '"استثمار الطاقات في العلم وبناء الوطن"'::jsonb, 'الشاعر يدعو الشباب للجد والاجتهاد وبناء وطنهم بالعلم والمعرفة.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# همسة في أذن الشباب

الشباب هم عماد النهضة وطاقة الأمة المتدفقة. في هذه القصيدة يوجه الشاعر رسالة صادقة لشباب اليمن يحثهم فيها على استثمار أوقاتهم، والتسلح بالعلم، والترفع عن سفاسف الأمور، ليكونوا قادة الغد وصناع المستقبل المشرق.', 'همسة في أذن الشباب, الشعر الوجداني, النصح والإرشاد, بلاغة الأمر', 1);

    -- Lesson 2: قواعد النحو: العطف والتوكيد والبدل
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'قواعد النحو: العطف والتوكيد والبدل', 'أن يتقن الطالب أحكام حروف العطف، ونوعي التوكيد (اللفظي والمعنوي)، وأنواع البدل الثلاثة.', '# التوابع: العطف والتوكيد والبدل

## 1. العطف:
- ربط كلمة بأخرى بواسطة حرف عطف (الواو، الفاء، ثم، أو).

## 2. التوكيد:
- **لفظي:** بتكرار اللفظ (الصبرَ الصبرَ).
- **معنوي:** بألفاظ (نفس، عين، كل، جميع، كلا، كلتا) متصلة بضمير.

## 3. البدل:
- بدل مطابق (كل من كل): مثل «قال الفاروقُ **عمرُ**».
- بدل بعض من كل: مثل «أكلتُ الرغيفَ **نصفَهُ**».
- بدل اشتمال: مثل «نفعني المعلمُ **علمُهُ**».', 2, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'أنواع البدل', 'في بدل البعض من كل وبدل الاشتمال يجب اتصال البدل بضمير يعود على المبدل منه.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'إعراب البدل', 'أعرب كلمة (عمرُ) في: «عدلَ الفاروقُ **عمرُ**».', 'عمرُ: بدل مطابق مرفوع وعلامة رفعه الضمة الظاهرة.', 'اسم صاحب اللقب بعد اللقب يعرب بدلاً مطابقاً.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما نوع التوكيد في جملة: «حضر الوزيرُ نفسُهُ»؟', '["توكيد معنوي", "توكيد لفظي", "بدل مطابق", "نعت حقيقي"]'::jsonb, '"توكيد معنوي"'::jsonb, 'كلمة (نفس) المتصلة بضمير يعود على المؤكد هي توكيد معنوي.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# التوابع: العطف والتوكيد والبدل

## 1. العطف:
- ربط كلمة بأخرى بواسطة حرف عطف (الواو، الفاء، ثم، أو).

## 2. التوكيد:
- **لفظي:** بتكرار اللفظ (الصبرَ الصبرَ).
- **معنوي:** بألفاظ (نفس، عين، كل، جميع، كلا، كلتا) متصلة بضمير.

## 3. البدل:
- بدل مطابق (كل من كل): مثل «قال الفاروقُ **عمرُ**».
- بدل بعض من كل: مثل «أكلتُ الرغيفَ **نصفَهُ**».
- بدل اشتمال: مثل «نفعني المعلمُ **علمُهُ**».', 'التوابع, العطف, التوكيد اللفظي والمعنوي, البدل المطابق, بدل الاشتمال', 1);

    -- Unit 7: الوحدة السابعة: التراث والحضارة والممنوع من الصرف
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'الوحدة السابعة: التراث والحضارة والممنوع من الصرف', 'قواعد الممنوع من الصرف لعلة واحدة ولعلتين وصياغة الألف اللينة.', 7, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: صنعاء القديمة درة التراث العالمي
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'صنعاء القديمة درة التراث العالمي', 'أن يتعرف الطالب على فن العمارة الصنعانية والقمريات والنقوش وزخارف الطين والياجور.', '# صنعاء القديمة درة التراث الإنساني

صنعاء التاريخية متحف حي مفتوح، تتميز بطابعها المعماري الفريد حيث تتناسق واجهات منازلها الشاهقة الموشاة بالقمريات الجصية والعقود الحجرية، ومآذنها السامقة في السماء. أدرجتها اليونسكو في قائمة التراث العالمي اعترافاً بقيمتها الإنسانية والحضارية.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'heritage', 'العمارة الصنعانية والقمريات', 'القمريات الزجاجية الملونة تعكس أشعة الشمس بألوان ساحرة تمزج بين الفن والوظيفة البيئية.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'القيمة التاريخية', 'ما هي المادة المستخدمة في بناء الطوابق العليا لمنازل صنعاء القديمة؟', 'الآجر (الياجور) الطيني المشوي خفيف الوزن المقاوم للزلازل والعوامل الجوية.', 'عبقرية المعماري اليمني في اختيار المواد.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'في أي قائمة دولية أدرجت مدينة صنعاء القديمة لحمايتها كرمز للحضارة الإنسانية؟', '["قائمة التراث العالمي لليونسكو", "منظمة الصحة العالمية", "الاتحاد البريدي العالمي", "جامعة الدول العربية"]'::jsonb, '"قائمة التراث العالمي لليونسكو"'::jsonb, 'صنفت صنعاء القديمة ضمن التراث الإنساني العالمي المحمي دولياً.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# صنعاء القديمة درة التراث الإنساني

صنعاء التاريخية متحف حي مفتوح، تتميز بطابعها المعماري الفريد حيث تتناسق واجهات منازلها الشاهقة الموشاة بالقمريات الجصية والعقود الحجرية، ومآذنها السامقة في السماء. أدرجتها اليونسكو في قائمة التراث العالمي اعترافاً بقيمتها الإنسانية والحضارية.', 'صنعاء القديمة, القمريات, الياجور, التراث العالمي, العمارة اليمنية', 1);

    -- Lesson 2: قواعد النحو: الممنوع من الصرف وعلامات إعرابه
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'قواعد النحو: الممنوع من الصرف وعلامات إعرابه', 'أن يتعرف الطالب على الممنوع من الصرف وحالات جره بالفتحة نيابة عن الكسرة وشروط جره بالكسرة.', '# الممنوع من الصرف

## 1. التعريف:
اسم معرب لا ينون، ويجر بالفتحة نيابة عن الكسرة.

## 2. أسباب المنع:
- لعلة واحدة: صيغة منتهى الجموع (مساجد)، ألف التأنيث المقصورة (كبرى)، ألف التأنيث الممدودة (صحراء).
- لعلتين: العلمية مع التأنيث أو العجمة أو التركيب أو زيادة الألف والنون. والوصفية مع وزن أفعل أو فعلان.

## 3. يجر بالكسرة في حالتين:
إذا اقترن بـ (أل) أو أضيف.', 2, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'شروط الجر بالفتحة', 'يشترط لجر الممنوع من الصرف بالفتحة أن يكون مجرداً من أل ومن الإضافة.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'إعراب صيغة منتهى الجموع', 'أعرب كلمة (مساجد) في: «مررتُ بمساجدَ كثيرةٍ».', 'بمساجدَ: الباء حرف جر، مساجد: اسم مجرور وعلامة جره الفتحة نيابة عن الكسرة لأنه ممنوع من الصرف.', 'لأنه مجرد من أل والإضافة.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'متى يجر الاسم الممنوع من الصرف بالكسرة بدلاً من الفتحة؟', '["إذا اقترن بأل أو أضيف", "إذا كان جمع مذكر سالم", "إذا سبق بحرف نداء", "إذا كان في أول الجملة"]'::jsonb, '"إذا اقترن بأل أو أضيف"'::jsonb, 'يرجع الممنوع من الصرف إلى الجر بالكسرة إذا اقترن بأل التعريف أو أضيف.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# الممنوع من الصرف

## 1. التعريف:
اسم معرب لا ينون، ويجر بالفتحة نيابة عن الكسرة.

## 2. أسباب المنع:
- لعلة واحدة: صيغة منتهى الجموع (مساجد)، ألف التأنيث المقصورة (كبرى)، ألف التأنيث الممدودة (صحراء).
- لعلتين: العلمية مع التأنيث أو العجمة أو التركيب أو زيادة الألف والنون. والوصفية مع وزن أفعل أو فعلان.

## 3. يجر بالكسرة في حالتين:
إذا اقترن بـ (أل) أو أضيف.', 'الممنوع من الصرف, صيغة منتهى الجموع, الجر بالفتحة, شروط الصرف', 1);

    -- Unit 8: الوحدة الثامنة: قضايا معاصرة وأسلوب الشرط
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'الوحدة الثامنة: قضايا معاصرة وأسلوب الشرط', 'أدب المقاومة والدفاع عن فلسطين وأدوات الشرط الجازمة وغير الجازمة.', 8, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: فلسطين في وجدان الشعب اليمني
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'فلسطين في وجدان الشعب اليمني', 'أن يستشعر الطالب مكانة المسجد الأقصى والقدس الشريف والواجب الإيماني نحو نصرة الشعب الفلسطيني.', '# فلسطين وقضية الأمة المركزية

تظل القضية الفلسطينية والقدس الشريف القضية المركزية الأولى لليمنيين. ارتباط اليمن بفلسطين ارتباط عقيدة ودم ومصير، ومواقف الشعب اليمني المشرفة في نصرة غزة ومقاومة الاحتلال الصهيوني نابعة من الهوية الإيمانية الأصيلة.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'values', 'الموقف المبدئي الثابت', 'نصرة المظلومين في فلسطين واجب ديني وأخلاقي وإنساني لا مساومة عليه.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'الدلالة الوطنية', 'ما الدليل على مركزية القضية الفلسطينية لدى الطالب اليمني؟', 'التفاعل الدائم في الإذاعات المدرسية والوقفات والمسيرات التضامنية والتبرع بالمال لدعم صمود الأشقاء.', 'تجسيد عملي لمبدأ الجسد الواحد للأمة.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هي القضية المركزية الأولى للأمة العربية والإسلامية وللشعب اليمني؟', '["قضية فلسطين والقدس الشريف", "التجارة الدولية", "استكشاف الفضاء", "الرياضة الإقليمية"]'::jsonb, '"قضية فلسطين والقدس الشريف"'::jsonb, 'فلسطين والمسجد الأقصى مسرى رسول الله صلى الله عليه وسلم هي القضية الكبرى والمركزية.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# فلسطين وقضية الأمة المركزية

تظل القضية الفلسطينية والقدس الشريف القضية المركزية الأولى لليمنيين. ارتباط اليمن بفلسطين ارتباط عقيدة ودم ومصير، ومواقف الشعب اليمني المشرفة في نصرة غزة ومقاومة الاحتلال الصهيوني نابعة من الهوية الإيمانية الأصيلة.', 'فلسطين, القدس الشريف, غزة, الموقف اليمني, أدب المقاومة', 1);

    -- Lesson 2: قواعد النحو: أسلوب الشرط وأدواته الجازمة
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'قواعد النحو: أسلوب الشرط وأدواته الجازمة', 'أن يحدد الطالب أركان أسلوب الشرط (أداة الشرط، فعل الشرط، جواب الشرط) وعلامات جزم الفعلين.', '# أسلوب الشرط

## 1. أركان جملة الشرط:
تتكون جملة الشرط من ثلاثة أركان:
1. **أداة الشرط:** (إنْ، مَنْ، ما، مَهْما، متى، أيَّانَ، أينما، حيثما، كيفما، أيّ).
2. **فعل الشرط:** فعل مضارع مجزوم بالأداة.
3. **جواب الشرط:** فعل مضارع مجزوم بالأداة جزاءً لوقوع فعل الشرط.

## 2. مثال توضيحي:
- ﴿وَمَن **يَتَّقِ** اللَّهَ **يَجْعَل** لَّهُ مَخْرَجًا﴾.
- من: اسم شرط جازم يجزم فعلين.
- يتقِ: فعل الشرط مجزوم بحذف حرف العلة.
- يجعل: جواب الشرط مجزوم بالسكون.', 2, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'علامات جزم المضارع', 'يجزم بالسكون إذا كان صحيح الآخر، وبحذف حرف العلة إذا كان معتل الآخر، وبحذف النون إذا كان من الأفعال الخمسة.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'إعراب جملة الشرط', 'حدد أركان أسلوب الشرط في: «إنْ **تجتهدوا** **تنجحوا**».', 'الأداة: إنْ (حرف شرط جازم). فعل الشرط: تجتهدوا (مجزوم بحذف النون). جواب الشرط: تنجحوا (مجزوم بحذف النون).', 'كلا الفعلين من الأفعال الخمسة لاتصالهما بواو الجماعة.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما علامة جزم الفعل المعتل الآخر في أسلوب الشرط (مثل: مَنْ يسعَ)؟', '["حذف حرف العلة", "السكون", "حذف النون", "الكسرة المقدرة"]'::jsonb, '"حذف حرف العلة"'::jsonb, 'يجزم الفعل المضارع المعتل الآخر بحذف حرف العلة ووضع حركة تدل عليه (الفتحة للألف، الضمة للواو، الكسرة للياء).', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# أسلوب الشرط

## 1. أركان جملة الشرط:
تتكون جملة الشرط من ثلاثة أركان:
1. **أداة الشرط:** (إنْ، مَنْ، ما، مَهْما، متى، أيَّانَ، أينما، حيثما، كيفما، أيّ).
2. **فعل الشرط:** فعل مضارع مجزوم بالأداة.
3. **جواب الشرط:** فعل مضارع مجزوم بالأداة جزاءً لوقوع فعل الشرط.

## 2. مثال توضيحي:
- ﴿وَمَن **يَتَّقِ** اللَّهَ **يَجْعَل** لَّهُ مَخْرَجًا﴾.
- من: اسم شرط جازم يجزم فعلين.
- يتقِ: فعل الشرط مجزوم بحذف حرف العلة.
- يجعل: جواب الشرط مجزوم بالسكون.', 'أسلوب الشرط, أدوات الشرط الجازمة, فعل الشرط, جواب الشرط, جزم المضارع', 1);

    -- =======================================================================
    -- SUBJECT: اللغة الإنجليزية (english)
    -- =======================================================================
    SELECT id INTO v_subj_id FROM subjects WHERE code = 'english';
    IF v_subj_id IS NULL THEN
        RAISE EXCEPTION 'Subject english not found in subjects table.';
    END IF;
    -- Upsert grade_subjects
    INSERT INTO grade_subjects (grade_id, subject_id)
    VALUES (v_grade_id, v_subj_id)
    ON CONFLICT (grade_id, subject_id) DO UPDATE SET grade_id = EXCLUDED.grade_id
    RETURNING id INTO v_gs_id;

    -- Part 1: الجزء الأول (Units 1-4)
    INSERT INTO parts (grade_subject_id, part_number, title)
    VALUES (v_gs_id, 1, 'الجزء الأول (Units 1-4)')
    ON CONFLICT (grade_subject_id, part_number) DO UPDATE SET title = EXCLUDED.title
    RETURNING id INTO v_part_id;

    -- Register primary document: pupils_book_9.pdf
    SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'كتب_الصف_التاسع/pupils_book_9.pdf' AND part_id = v_part_id;
    IF v_doc_id IS NULL THEN
        INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
        VALUES (v_grade_id, v_subj_id, v_part_id, 'اللغة الإنجليزية - الجزء الأول (Units 1-4)', 'كتب_الصف_التاسع/pupils_book_9.pdf', true)
        RETURNING id INTO v_doc_id;
    ELSE
        UPDATE curriculum_documents SET title = 'اللغة الإنجليزية - الجزء الأول (Units 1-4)', processed = true WHERE id = v_doc_id;
    END IF;

    -- Register workbook document: work_book_9.pdf
    SELECT id INTO v_doc2_id FROM curriculum_documents WHERE file_url = 'كتب_الصف_التاسع/work_book_9.pdf' AND part_id = v_part_id;
    IF v_doc2_id IS NULL THEN
        INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
        VALUES (v_grade_id, v_subj_id, v_part_id, 'كتاب واجب إنجليزي - Crescent English 3 Workbook (الجزء الأول)', 'كتب_الصف_التاسع/work_book_9.pdf', true)
        RETURNING id INTO v_doc2_id;
    ELSE
        UPDATE curriculum_documents SET title = 'كتاب واجب إنجليزي - Crescent English 3 Workbook (الجزء الأول)', processed = true WHERE id = v_doc2_id;
    END IF;

    -- Unit 1: Unit 1: Revision & Holidays
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'Unit 1: Revision & Holidays', 'Revision of past simple, descriptions, postcards, and daily routines.', 1, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: Presents from London & Holiday Postcards
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Presents from London & Holiday Postcards', 'To practice writing postcards, using the past simple tense, and describing holiday experiences.', '# Presents from London & Holiday Postcards

## 1. Past Simple Tense Review:
We use the Past Simple to talk about completed actions in the past.
- **Regular verbs:** add -ed (visited, stayed, arrived).
- **Irregular verbs:** (went, bought, saw, took, had).

## 2. Key Vocabulary:
- **Postcard:** A card with a picture on one side sent by mail without an envelope.
- **Souvenir / Present:** Something you buy to remind yourself or others of a holiday.
- **Sightseeing:** Visiting interesting places in a city or town.

## 3. Writing a Postcard Template:
- Start with: `Dear [Name],`
- Say where you are: `Greetings from London! I am having a wonderful time here.`
- Talk about what you did: `Yesterday we visited the British Museum and Big Ben.`
- Close with: `Wish you were here. Best wishes, [Your Name]`', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Past Simple Form & Use', 'Subject + Verb(past) + Object. Negative: didn''t + infinitive. Question: Did + Subject + infinitive?', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'London Sights & Travel Words', 'Flight, airport, passport, tourist, museum, souvenir.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Correcting Verb Forms', 'Correct the verb: «Last week Fuad (buy) some presents from London.»', 'Last week Fuad bought some presents from London.', 'Buy is an irregular verb. Its past simple form is ''bought''.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'What is the past simple of the verb ''go''?', '["went", "goed", "gone", "going"]'::jsonb, '"went"'::jsonb, 'Go is an irregular verb: go -> went -> gone.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# Presents from London & Holiday Postcards

## 1. Past Simple Tense Review:
We use the Past Simple to talk about completed actions in the past.
- **Regular verbs:** add -ed (visited, stayed, arrived).
- **Irregular verbs:** (went, bought, saw, took, had).

## 2. Key Vocabulary:
- **Postcard:** A card with a picture on one side sent by mail without an envelope.
- **Souvenir / Present:** Something you buy to remind yourself or others of a holiday.
- **Sightseeing:** Visiting interesting places in a city or town.

## 3. Writing a Postcard Template:
- Start with: `Dear [Name],`
- Say where you are: `Greetings from London! I am having a wonderful time here.`
- Talk about what you did: `Yesterday we visited the British Museum and Big Ben.`
- Close with: `Wish you were here. Best wishes, [Your Name]`', 'English 9th, Crescent 3, Unit 1, Past Simple, Postcards, London presents', 1);

    -- Unit 2: Unit 2: Describing People & Making Plans
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'Unit 2: Describing People & Making Plans', 'Describing appearances, personality traits, and using ''going to'' for future plans.', 2, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: Describing Appearances & Future Plans (Going to)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Describing Appearances & Future Plans (Going to)', 'To describe people''s physical features and express future intentions with ''be going to''.', '# Describing Appearances & Future Plans

## 1. Physical Descriptions:
- **Height & Build:** tall, short, slim, well-built.
- **Hair:** long, short, curly, straight, dark, fair.
- **Facial features:** glasses, beard, moustache.

## 2. Grammar: Future with (Going to):
We use `am/is/are + going to + verb` to talk about planned intentions in the future.
- *Example:* «I am going to visit my grandparents in Taiz tomorrow.»
- *Question:* «What are you going to do during the weekend?»', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Going to vs Will', 'Going to expresses prior plans and intentions, while will is used for spontaneous decisions and promises.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Making a Future Sentence', 'Form a sentence: (They / visit / Sana''a museum next Friday)', 'They are going to visit Sana''a museum next Friday.', 'Subject ''They'' takes ''are going to'' followed by base verb ''visit''.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Which sentence correctly expresses a planned future action?', '["He is going to study medicine next year.", "He study medicine next year.", "He going to medicine.", "He is study medicine next year."]'::jsonb, '"He is going to study medicine next year."'::jsonb, 'The correct structure is: Subject + is/are/am + going to + infinitive verb.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# Describing Appearances & Future Plans

## 1. Physical Descriptions:
- **Height & Build:** tall, short, slim, well-built.
- **Hair:** long, short, curly, straight, dark, fair.
- **Facial features:** glasses, beard, moustache.

## 2. Grammar: Future with (Going to):
We use `am/is/are + going to + verb` to talk about planned intentions in the future.
- *Example:* «I am going to visit my grandparents in Taiz tomorrow.»
- *Question:* «What are you going to do during the weekend?»', 'English 9th, Describing people, Future plans, Going to, Crescent 3', 1);

    -- Unit 3: Unit 3: Other Countries & The Weather
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'Unit 3: Other Countries & The Weather', 'Comparing countries, weather patterns in Yemen and abroad, and comparative adjectives.', 3, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: Comparative & Superlative Adjectives & Weather
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Comparative & Superlative Adjectives & Weather', 'To compare two or more places using comparative and superlative forms.', '# Comparative & Superlative Adjectives

## 1. Short Adjectives:
- Comparative: add `-er + than` (cold -> colder than, hot -> hotter than).
- Superlative: add `the + -est` (the coldest, the hottest).

## 2. Long Adjectives (2+ syllables):
- Comparative: `more + adjective + than` (more beautiful than).
- Superlative: `the most + adjective` (the most famous).

## 3. Weather in Yemen:
- Coastal areas (Aden, Hodeidah) are hot and humid in summer.
- Highlands (Sana''a, Dhamar) are mild in summer and cold in winter.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'Spelling rules for comparatives', 'Double final consonant after short vowel (big -> bigger). Change y to i (sunny -> sunnier).', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Comparing Cities', 'Make comparison: (Sana''a / cold / Aden in winter)', 'Sana''a is colder than Aden in winter.', 'Cold is a one-syllable adjective so we add -er + than.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Mount Everest is _______ mountain in the world.', '["the highest", "higher than", "high", "most high"]'::jsonb, '"the highest"'::jsonb, 'Superlative form of short adjective ''high'' is ''the highest''.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# Comparative & Superlative Adjectives

## 1. Short Adjectives:
- Comparative: add `-er + than` (cold -> colder than, hot -> hotter than).
- Superlative: add `the + -est` (the coldest, the hottest).

## 2. Long Adjectives (2+ syllables):
- Comparative: `more + adjective + than` (more beautiful than).
- Superlative: `the most + adjective` (the most famous).

## 3. Weather in Yemen:
- Coastal areas (Aden, Hodeidah) are hot and humid in summer.
- Highlands (Sana''a, Dhamar) are mild in summer and cold in winter.', 'Comparative, Superlative, Weather in Yemen, English 9th, Crescent 3', 1);

    -- Unit 4: Unit 4: Visiting Japan & World Cultures
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'Unit 4: Visiting Japan & World Cultures', 'Present perfect tense, life experiences, cultural traditions and Japanese etiquette.', 4, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: Visiting Japan: Present Perfect & Life Experiences
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Visiting Japan: Present Perfect & Life Experiences', 'To talk about life experiences using ''Have you ever...?'' and understand different cultures.', '# Visiting Japan & The Present Perfect

## 1. Present Perfect for Experiences:
We use `have/has + past participle` to talk about experiences at any time up to now.
- *Question:* «Have you ever eaten sushi?»
- *Answer:* «Yes, I have.» or «No, I haven''t. I have never eaten sushi.»

## 2. Japanese Traditions & Etiquette:
- Taking off shoes before entering a traditional house.
- Bowing politely as a sign of respect.
- Using chopsticks to eat rice and noodles.
- Wearing kimonos on special festivals.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Ever and Never with Present Perfect', '''Ever'' is used in questions (Have you ever...?), while ''Never'' expresses a negative experience.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Forming Present Perfect Question', 'Complete the question: (you / ever / visit / Socotra island?)', 'Have you ever visited Socotra island?', 'We use ''Have'' + subject + ''ever'' + past participle ''visited''.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Have you ever _______ traditional Japanese food?', '["eaten", "ate", "eat", "eating"]'::jsonb, '"eaten"'::jsonb, 'The present perfect requires the past participle form ''eaten''.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# Visiting Japan & The Present Perfect

## 1. Present Perfect for Experiences:
We use `have/has + past participle` to talk about experiences at any time up to now.
- *Question:* «Have you ever eaten sushi?»
- *Answer:* «Yes, I have.» or «No, I haven''t. I have never eaten sushi.»

## 2. Japanese Traditions & Etiquette:
- Taking off shoes before entering a traditional house.
- Bowing politely as a sign of respect.
- Using chopsticks to eat rice and noodles.
- Wearing kimonos on special festivals.', 'Present Perfect, Have you ever, Visiting Japan, Crescent 3, English Grade 9', 1);

    -- Part 2: الجزء الثاني (Units 5-8)
    INSERT INTO parts (grade_subject_id, part_number, title)
    VALUES (v_gs_id, 2, 'الجزء الثاني (Units 5-8)')
    ON CONFLICT (grade_subject_id, part_number) DO UPDATE SET title = EXCLUDED.title
    RETURNING id INTO v_part_id;

    -- Register primary document: pupils_book_9.pdf
    SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'كتب_الصف_التاسع/pupils_book_9.pdf' AND part_id = v_part_id;
    IF v_doc_id IS NULL THEN
        INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
        VALUES (v_grade_id, v_subj_id, v_part_id, 'اللغة الإنجليزية - الجزء الثاني (Units 5-8)', 'كتب_الصف_التاسع/pupils_book_9.pdf', true)
        RETURNING id INTO v_doc_id;
    ELSE
        UPDATE curriculum_documents SET title = 'اللغة الإنجليزية - الجزء الثاني (Units 5-8)', processed = true WHERE id = v_doc_id;
    END IF;

    -- Register workbook document: work_book_9.pdf
    SELECT id INTO v_doc2_id FROM curriculum_documents WHERE file_url = 'كتب_الصف_التاسع/work_book_9.pdf' AND part_id = v_part_id;
    IF v_doc2_id IS NULL THEN
        INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
        VALUES (v_grade_id, v_subj_id, v_part_id, 'كتاب واجب إنجليزي - Crescent English 3 Workbook (الجزء الثاني)', 'كتب_الصف_التاسع/work_book_9.pdf', true)
        RETURNING id INTO v_doc2_id;
    ELSE
        UPDATE curriculum_documents SET title = 'كتاب واجب إنجليزي - Crescent English 3 Workbook (الجزء الثاني)', processed = true WHERE id = v_doc2_id;
    END IF;

    -- Unit 5: Unit 5: Safety & Giving Advice
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'Unit 5: Safety & Giving Advice', 'Safety rules on roads and at sea, imperative warnings, giving advice with should/shouldn''t.', 5, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: Road & Water Safety (Should / Shouldn't & Imperatives)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Road & Water Safety (Should / Shouldn''t & Imperatives)', 'To understand warning signs and give safety advice using modal verbs.', '# Safety & Giving Advice

## 1. Modal Verbs for Advice:
- **Should:** used for good advice («You should wear a seatbelt.»)
- **Shouldn''t:** used to advise against something dangerous («You shouldn''t cross the road when the light is red.»)

## 2. Imperatives for Warnings:
- Positive: `Wear a life jacket when you go fishing!`
- Negative: `Don''t play with matches!`

## 3. Road Safety Rules:
1. Look left, right, and left again before crossing.
2. Always walk on the pavement or sidewalk.
3. Never run across busy streets.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'safety_rules', 'Crucial Life Safety Guidelines', 'Always tell someone where you are going when hiking or boating in Yemen''s rugged terrain.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Giving Advice', 'Give advice to a friend who is driving too fast in the rain.', 'You shouldn''t drive fast when the road is wet and slippery.', 'Shouldn''t is the appropriate modal verb for negative safety advice.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Children _______ play with sharp knives or fire.', '["shouldn''t", "should", "must", "can"]'::jsonb, '"shouldn''t"'::jsonb, 'Shouldn''t expresses strong safety advice against dangerous actions.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# Safety & Giving Advice

## 1. Modal Verbs for Advice:
- **Should:** used for good advice («You should wear a seatbelt.»)
- **Shouldn''t:** used to advise against something dangerous («You shouldn''t cross the road when the light is red.»)

## 2. Imperatives for Warnings:
- Positive: `Wear a life jacket when you go fishing!`
- Negative: `Don''t play with matches!`

## 3. Road Safety Rules:
1. Look left, right, and left again before crossing.
2. Always walk on the pavement or sidewalk.
3. Never run across busy streets.', 'Safety rules, Should, Shouldn''t, Road safety, English Crescent 3', 1);

    -- Unit 6: Unit 6: Helping Others & Charities
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'Unit 6: Helping Others & Charities', 'Expressing obligation with have to / must, volunteering, Red Crescent and helping in emergencies.', 6, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: Helping in Emergencies & Obligation (Have to / Don't have to)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Helping in Emergencies & Obligation (Have to / Don''t have to)', 'To discuss community volunteering and express necessity and lack of obligation.', '# Helping Others & Obligation

## 1. Expressing Obligation:
- **Have to / Has to:** external rule or necessity («In an emergency, volunteers have to act quickly.»)
- **Don''t have to / Doesn''t have to:** lack of necessity («You don''t have to be a doctor to give first aid.»)

## 2. Humanitarian Work:
- The Red Crescent society provides medical care, food, and shelter to victims of natural disasters and crises.
- Helping elderly people and orphans is a fundamental humanitarian duty.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'values', 'Community Solidarity', 'Volunteering strengthens bonds between members of society and spreads hope.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Expressing Obligation', 'Complete: (Students _______ wear school uniforms on weekdays.)', 'Students have to wear school uniforms on weekdays.', '''Have to'' expresses an official school rule.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Tomorrow is Friday, so we _______ go to school.', '["don''t have to", "have to", "must", "should"]'::jsonb, '"don''t have to"'::jsonb, '''Don''t have to'' means there is no obligation because Friday is a weekend holiday.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# Helping Others & Obligation

## 1. Expressing Obligation:
- **Have to / Has to:** external rule or necessity («In an emergency, volunteers have to act quickly.»)
- **Don''t have to / Doesn''t have to:** lack of necessity («You don''t have to be a doctor to give first aid.»)

## 2. Humanitarian Work:
- The Red Crescent society provides medical care, food, and shelter to victims of natural disasters and crises.
- Helping elderly people and orphans is a fundamental humanitarian duty.', 'Helping others, Have to, Obligation, Red Crescent, English 9th', 1);

    -- Unit 7: Unit 7: Communications & Technology
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'Unit 7: Communications & Technology', 'Inventions, the internet, mobile phones, and the passive voice (present & past).', 7, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: Inventions & The Passive Voice (Present & Past Simple)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Inventions & The Passive Voice (Present & Past Simple)', 'To describe how inventions are made and used using the passive voice.', '# Communications & The Passive Voice

## 1. Why Use Passive Voice?
We use the passive voice when the action or result is more important than who did it, or when the agent is unknown.

## 2. Passive Structure:
- **Present Simple Passive:** `am / is / are + past participle`
  - *Example:* «Smartphones are used by millions of people every day.»
- **Past Simple Passive:** `was / were + past participle`
  - *Example:* «The telephone was invented by Alexander Graham Bell in 1876.»

## 3. Communication Milestones:
- Smoke signals -> Pigeon post -> Telegraph -> Landline phone -> Internet & 5G mobile networks.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Active to Passive Conversion', 'Object of active becomes subject of passive: (People grow coffee in Yemen -> Coffee is grown in Yemen).', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Changing to Passive', 'Change to passive: «Farmers produce high-quality coffee in Yemen.»', 'High-quality coffee is produced in Yemen by farmers.', 'Coffee is singular uncountable, so we use ''is'' + past participle ''produced''.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'The World Wide Web _______ invented in 1989.', '["was", "is", "were", "are"]'::jsonb, '"was"'::jsonb, 'The invention happened in the past (1989) and the subject is singular, so we use ''was''.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# Communications & The Passive Voice

## 1. Why Use Passive Voice?
We use the passive voice when the action or result is more important than who did it, or when the agent is unknown.

## 2. Passive Structure:
- **Present Simple Passive:** `am / is / are + past participle`
  - *Example:* «Smartphones are used by millions of people every day.»
- **Past Simple Passive:** `was / were + past participle`
  - *Example:* «The telephone was invented by Alexander Graham Bell in 1876.»

## 3. Communication Milestones:
- Smoke signals -> Pigeon post -> Telegraph -> Landline phone -> Internet & 5G mobile networks.', 'Passive Voice, Inventions, Communications, English 9th, Crescent 3', 1);

    -- Unit 8: Unit 8: Sports & Winning Medals
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'Unit 8: Sports & Winning Medals', 'Olympic sports, competitions, training habits, and First Conditional sentences.', 8, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: Olympic Games & First Conditional (If + will)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Olympic Games & First Conditional (If + will)', 'To talk about sports achievements and express real possibilities using conditional type 1.', '# Sports & The First Conditional

## 1. The First Conditional Structure:
Used to talk about real, possible events in the present or future.
- **Pattern:** `If + Present Simple, ... will / won''t + base verb`
- *Example:* «If Ahmed trains hard every day, he will win a gold medal.»
- *Negative:* «If it rains, we won''t play football in the park.»

## 2. Olympic Values:
- Excellence, Respect, and Friendship.
- Athletes from across the globe compete fairly for gold, silver, and bronze medals.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Conditional Clauses', 'The ''if'' clause can come first or second: (He will win if he trains hard). Notice no comma when ''if'' is in the middle.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'First Conditional Completion', 'Complete: «If you (eat) nutritious food, you (become) stronger.»', 'If you eat nutritious food, you will become stronger.', 'Present simple in the if-clause and ''will + verb'' in the main result clause.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'If our team plays well tomorrow, they _______ the tournament.', '["will win", "won", "wins", "winning"]'::jsonb, '"will win"'::jsonb, 'First conditional uses ''will + verb'' in the main clause for future possibility.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# Sports & The First Conditional

## 1. The First Conditional Structure:
Used to talk about real, possible events in the present or future.
- **Pattern:** `If + Present Simple, ... will / won''t + base verb`
- *Example:* «If Ahmed trains hard every day, he will win a gold medal.»
- *Negative:* «If it rains, we won''t play football in the park.»

## 2. Olympic Values:
- Excellence, Respect, and Friendship.
- Athletes from across the globe compete fairly for gold, silver, and bronze medals.', 'First Conditional, Olympic games, Sports, English Crescent 3, Grade 9', 1);

    -- =======================================================================
    -- SUBJECT: القرآن الكريم وعلومه (quran)
    -- =======================================================================
    SELECT id INTO v_subj_id FROM subjects WHERE code = 'quran';
    IF v_subj_id IS NULL THEN
        RAISE EXCEPTION 'Subject quran not found in subjects table.';
    END IF;
    -- Upsert grade_subjects
    INSERT INTO grade_subjects (grade_id, subject_id)
    VALUES (v_grade_id, v_subj_id)
    ON CONFLICT (grade_id, subject_id) DO UPDATE SET grade_id = EXCLUDED.grade_id
    RETURNING id INTO v_gs_id;

    -- Part 1: الجزء الأول (الفصل الدراسي الأول)
    INSERT INTO parts (grade_subject_id, part_number, title)
    VALUES (v_gs_id, 1, 'الجزء الأول (الفصل الدراسي الأول)')
    ON CONFLICT (grade_subject_id, part_number) DO UPDATE SET title = EXCLUDED.title
    RETURNING id INTO v_part_id;

    -- Register primary document: quran_9.pdf
    SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'كتب_الصف_التاسع/quran_9.pdf' AND part_id = v_part_id;
    IF v_doc_id IS NULL THEN
        INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
        VALUES (v_grade_id, v_subj_id, v_part_id, 'كتاب القرآن الكريم وعلومه - الجزء الأول (الفصل الدراسي الأول)', 'كتب_الصف_التاسع/quran_9.pdf', true)
        RETURNING id INTO v_doc_id;
    ELSE
        UPDATE curriculum_documents SET title = 'كتاب القرآن الكريم وعلومه - الجزء الأول (الفصل الدراسي الأول)', processed = true WHERE id = v_doc_id;
    END IF;

    -- Unit 1: الوحدة الأولى: أحكام التلاوة والتجويد
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'الوحدة الأولى: أحكام التلاوة والتجويد', 'أحكام الميم الساكنة وأحكام المد الأصلي والفرعي.', 1, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: أحكام الميم الساكنة: الإخفاء والإدغام والإظهار
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'أحكام الميم الساكنة: الإخفاء والإدغام والإظهار', 'أن يتعرف الطالب على أحكام الميم الساكنة الثلاثة وتطبيقها في التلاوة.', '# أحكام الميم الساكنة

الميم الساكنة هي الميم الخالية من الحركة، ولها عند أحرف الهجاء ثلاثة أحكام:

1. **الإخفاء الشفوي:** عند حرف الباء بغنة (مثل: ﴿تَرْمِيهِم بِحِجَارَةٍ﴾).
2. **الإدغام الشفوي:** عند حرف الميم بغنة (مثل: ﴿لَهُم مَّا يَشَاءُونَ﴾).
3. **الإظهار الشفوي:** عند بقية الأحرف الـ 26 بدون غنة، وأشد ما يكون عند الواو والفاء لقربهما من مخرج الميم.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'قاعدة أحكام الميم الساكنة', 'الباء: إخفاء، الميم: إدغام، بقية الحروف: إظهار.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تطبيق التجويد', 'ما حكم الميم في: ﴿يَعْتَصِم بِاللَّهِ﴾؟', 'إخفاء شفوي مع الغنة لوقوع الباء بعد الميم الساكنة.', 'حرف الباء هو الحرف الوحيد للإخفاء الشفوي.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'كم عدد أحرف الإخفاء الشفوي للميم الساكنة؟', '["حرف واحد وهو الباء", "حرفان الميم والباء", "ستة أحرف", "خمسة عشر حرفاً"]'::jsonb, '"حرف واحد وهو الباء"'::jsonb, 'حرف الباء فقط هو حرف الإخفاء الشفوي.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# أحكام الميم الساكنة

الميم الساكنة هي الميم الخالية من الحركة، ولها عند أحرف الهجاء ثلاثة أحكام:

1. **الإخفاء الشفوي:** عند حرف الباء بغنة (مثل: ﴿تَرْمِيهِم بِحِجَارَةٍ﴾).
2. **الإدغام الشفوي:** عند حرف الميم بغنة (مثل: ﴿لَهُم مَّا يَشَاءُونَ﴾).
3. **الإظهار الشفوي:** عند بقية الأحرف الـ 26 بدون غنة، وأشد ما يكون عند الواو والفاء لقربهما من مخرج الميم.', 'الميم الساكنة, الإخفاء الشفوي, الإدغام الشفوي, الإظهار الشفوي, تجويد القرآن', 1);

    -- Lesson 2: أحكام المد: المد الأصلي والمد الفرعي بسبب الهمز
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'أحكام المد: المد الأصلي والمد الفرعي بسبب الهمز', 'أن يفرق الطالب بين المد الطبيعي والمد المتصل والمنفصل والبدل ومقادير مد كل منها.', '# أحكام المد وقواعده

## 1. المد الطبيعي (الأصلي):
هو الذي لا تقوم ذات الحرف إلا به ولا يتوقف على سبب، ومقداره حركتان (مثل: نوحيها).

## 2. المد الفرعي بسبب الهمز:
- **المد المتصل:** أن يقع الهمز بعد حرف المد في كلمة واحدة (مثل: ﴿السَّمَاءِ﴾، ﴿جِيءَ﴾)، وحكمه واجب، ومقداره 4 إلى 5 حركات.
- **المد المنفصل:** أن يقع حرف المد في آخر الكلمة والهمز في أول الكلمة التالية (مثل: ﴿إِنَّا أَعْطَيْنَاكَ﴾)، وحكمه جائز، ومقداره 4 إلى 5 حركات (ويجوز قصره لحركتين في بعض الروايات).
- **مد البدل:** أن تتقدم الهمزة على حرف المد (مثل: ﴿آمَنُوا﴾، ﴿أُوتُوا﴾)، ومقداره حركتان.', 2, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'مقادير المدود', 'المتصل واجب المد 4-5 حركات، المنفصل جائز المد، والبدل حركتان عند حفص.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تحديد نوع المد', 'ما نوع المد في كلمة: ﴿جَاءَ﴾؟', 'مد متصل واجب، لوقوع حرف المد والهمز في كلمة واحدة، ويمد 4 أو 5 حركات.', 'المد المتصل واجب لا يجوز قصره لحركتين.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما حكم المد المتصل في رواية حفص عن عاصم؟', '["واجب ويمد 4 إلى 5 حركات", "جائز ويمد حركتين فقط", "لازم ويمد 6 حركات", "مكروه المد"]'::jsonb, '"واجب ويمد 4 إلى 5 حركات"'::jsonb, 'المد المتصل حكمه الوجوب ويمد أربع أو خمس حركات.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# أحكام المد وقواعده

## 1. المد الطبيعي (الأصلي):
هو الذي لا تقوم ذات الحرف إلا به ولا يتوقف على سبب، ومقداره حركتان (مثل: نوحيها).

## 2. المد الفرعي بسبب الهمز:
- **المد المتصل:** أن يقع الهمز بعد حرف المد في كلمة واحدة (مثل: ﴿السَّمَاءِ﴾، ﴿جِيءَ﴾)، وحكمه واجب، ومقداره 4 إلى 5 حركات.
- **المد المنفصل:** أن يقع حرف المد في آخر الكلمة والهمز في أول الكلمة التالية (مثل: ﴿إِنَّا أَعْطَيْنَاكَ﴾)، وحكمه جائز، ومقداره 4 إلى 5 حركات (ويجوز قصره لحركتين في بعض الروايات).
- **مد البدل:** أن تتقدم الهمزة على حرف المد (مثل: ﴿آمَنُوا﴾، ﴿أُوتُوا﴾)، ومقداره حركتان.', 'أحكام المد, المد المتصل, المد المنفصل, مد البدل, المد الطبيعي', 1);

    -- Unit 2: الوحدة الثانية: سورة النور - الآداب الأسرية والاجتماعية
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'الوحدة الثانية: سورة النور - الآداب الأسرية والاجتماعية', 'تفسير آيات سورة النور في حفظ الأعراض والاستئذان وغض البصر.', 2, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: آداب الاستئذان وغض البصر في سورة النور (الآيات 27-31)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'آداب الاستئذان وغض البصر في سورة النور (الآيات 27-31)', 'أن يستنبط الطالب الأحكام والآداب الإسلامية لحماية خصوصية البيوت وطهارة المجتمع.', '# آداب الاستئذان وغض البصر في سورة النور

## 1. الاستئذان حرمة للبيوت:
قال تعالى: ﴿يَا أَيُّهَا الَّذِينَ آمَنُوا لَا تَدْخُلُوا بُيُوتًا غَيْرَ بُيُوتِكُمْ حَتَّىٰ تَسْتَأْنِسُوا وَتُسَلِّمُوا عَلَىٰ أَهْلِهَا﴾. شرع الاستئذان من أجل البصر وحفظ عورات المسلمين وخصوصياتهم.

## 2. الأمر بغض البصر:
قال تعالى: ﴿قُل لِّلْمُؤْمِنِينَ يَغُضُّوا مِنْ أَبْصَارِهِمْ وَيَحْفَظُوا فُرُوجَهُمْ ۚ ذَٰلِكَ أَزْكَىٰ لَهُمْ﴾. غض البصر يورث حلاوة الإيمان ونقاء القلب ويمنع الفتن والفساد الأخلاقي.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'morals', 'الحكمة التشريعية', 'الاستئذان ثلاثاً، فإن أذن له وإلا فليرجع ولا يغضب إذا قيل له ارجع.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'استنباط الحكم', 'ما الحكمة الأساسية من تشريع الاستئذان قبل دخول البيوت؟', 'صيانة خصوصية أهل البيت وحفظ عوراتهم من أن تقع عليها الأعين بغير رضاهم.', 'قال النبي صلى الله عليه وسلم: «إنما جعل الاستئذان من أجل البصر».', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'كم عدد مرات الاستئذان المشروعة قبل الانصراف؟', '["ثلاث مرات", "مرة واحدة", "خمس مرات", "سبع مرات"]'::jsonb, '"ثلاث مرات"'::jsonb, 'الاستئذان ثلاثاً، فإن أذن لك وإلا فارجع.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# آداب الاستئذان وغض البصر في سورة النور

## 1. الاستئذان حرمة للبيوت:
قال تعالى: ﴿يَا أَيُّهَا الَّذِينَ آمَنُوا لَا تَدْخُلُوا بُيُوتًا غَيْرَ بُيُوتِكُمْ حَتَّىٰ تَسْتَأْنِسُوا وَتُسَلِّمُوا عَلَىٰ أَهْلِهَا﴾. شرع الاستئذان من أجل البصر وحفظ عورات المسلمين وخصوصياتهم.

## 2. الأمر بغض البصر:
قال تعالى: ﴿قُل لِّلْمُؤْمِنِينَ يَغُضُّوا مِنْ أَبْصَارِهِمْ وَيَحْفَظُوا فُرُوجَهُمْ ۚ ذَٰلِكَ أَزْكَىٰ لَهُمْ﴾. غض البصر يورث حلاوة الإيمان ونقاء القلب ويمنع الفتن والفساد الأخلاقي.', 'سورة النور, آداب الاستئذان, غض البصر, حفظ الفروج, التربية الأسرية', 1);

    -- Part 2: الجزء الثاني (الفصل الدراسي الثاني)
    INSERT INTO parts (grade_subject_id, part_number, title)
    VALUES (v_gs_id, 2, 'الجزء الثاني (الفصل الدراسي الثاني)')
    ON CONFLICT (grade_subject_id, part_number) DO UPDATE SET title = EXCLUDED.title
    RETURNING id INTO v_part_id;

    -- Register primary document: quran_9.pdf
    SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'كتب_الصف_التاسع/quran_9.pdf' AND part_id = v_part_id;
    IF v_doc_id IS NULL THEN
        INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
        VALUES (v_grade_id, v_subj_id, v_part_id, 'كتاب القرآن الكريم وعلومه - الجزء الثاني (الفصل الدراسي الثاني)', 'كتب_الصف_التاسع/quran_9.pdf', true)
        RETURNING id INTO v_doc_id;
    ELSE
        UPDATE curriculum_documents SET title = 'كتاب القرآن الكريم وعلومه - الجزء الثاني (الفصل الدراسي الثاني)', processed = true WHERE id = v_doc_id;
    END IF;

    -- Unit 3: الوحدة الثالثة: أحكام التفخيم والترقيق والمد اللازم
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'الوحدة الثالثة: أحكام التفخيم والترقيق والمد اللازم', 'أحكام تفخيم وترقيق الراء ولام لفظ الجلالة، وأحكام المد اللازم الكلمي والحرفي.', 3, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: أحكام التفخيم والترقيق في الراء ولام لفظ الجلالة
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'أحكام التفخيم والترقيق في الراء ولام لفظ الجلالة', 'أن يتعرف الطالب على حالات تفخيم الراء وترقيقها، وتفخيم لام لفظ الجلالة بعد الفتح والضم وترقيقها بعد الكسر.', '# أحكام التفخيم والترقيق

## 1. تفخيم وترقيق الراء:
- **تفخم الراء:** إذا كانت مفتوحة (رَبَّنا) أو مضمومة (رُسُلنا)، أو ساكنة بعد فتح أو ضم.
- **ترقق الراء:** إذا كانت مكسورة (رِزْقاً)، أو ساكنة بعد كسر أصلي وليس بعدها حرف استعلاء.

## 2. لام لفظ الجلالة (الله):
- **تفخم:** إذا سبقت بفتح (قَالَ اللَّهُ) أو بضم (نَصْرُ اللَّهِ).
- **ترقق:** إذا سبقت بكسر (بِسْمِ اللَّهِ)، أو بتنوين.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'قاعدة التفخيم والترقيق', 'الحركات تحدد التفخيم (الفتحة والضمة للتفخيم، والكسرة للترقيق).', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حكم الراء', 'ما حكم الراء في كلمة: ﴿فِرْعَوْنَ﴾؟', 'مرققة، لأن الراء ساكنة وما قبلها مكسور وليس بعدها حرف استعلاء.', 'الكسر الأصلي يوجب ترقيق الراء.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما حكم لام لفظ الجلالة في قوله تعالى: ﴿بِسْمِ اللَّهِ﴾؟', '["مرققة لوقوعها بعد كسر", "مفخمة لوقوعها بعد كسر", "مفخمة دائماً", "يجوز فيها الوجهان"]'::jsonb, '"مرققة لوقوعها بعد كسر"'::jsonb, 'ترقق لام لفظ الجلالة إذا سبقت بكسر مثل ميم (بسمِ).', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# أحكام التفخيم والترقيق

## 1. تفخيم وترقيق الراء:
- **تفخم الراء:** إذا كانت مفتوحة (رَبَّنا) أو مضمومة (رُسُلنا)، أو ساكنة بعد فتح أو ضم.
- **ترقق الراء:** إذا كانت مكسورة (رِزْقاً)، أو ساكنة بعد كسر أصلي وليس بعدها حرف استعلاء.

## 2. لام لفظ الجلالة (الله):
- **تفخم:** إذا سبقت بفتح (قَالَ اللَّهُ) أو بضم (نَصْرُ اللَّهِ).
- **ترقق:** إذا سبقت بكسر (بِسْمِ اللَّهِ)، أو بتنوين.', 'تفخيم الراء, ترقيق الراء, لام لفظ الجلالة, أحكام التجويد, القرآن الكريم', 1);

    -- Lesson 2: المد اللازم الكلمي والحرفي ومقداره
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'المد اللازم الكلمي والحرفي ومقداره', 'أن يميز الطالب بين المد اللازم الكلمي والحرفي (المثقل والمخفف) ويمده ست حركات لزوماً.', '# المد اللازم وأنواعه

## 1. تعريف المد اللازم:
هو أن يأتي بعد حرف المد حرف ساكن سكوناً أصلياً وصلاً ووقفاً، ومقداره 6 حركات لزوماً لجميع القراء.

## 2. أقسام المد اللازم:
1. **كلمي مثقل:** بعد حرف المد حرف مشدد في كلمة (مثل: ﴿الضَّالِّينَ﴾، ﴿الحَاقَّةُ﴾).
2. **كلمي مخفف:** بعد حرف المد سكون غير مشدد في كلمة (مثل: ﴿آلْآنَ﴾ في سورة يونس).
3. **حرفي مثقل:** في فواتح السور إذا أدغم الحرف فيما بعده (مثل: اللام في ﴿الم﴾).
4. **حرفي مخفف:** في فواتح السور إذا لم يدغم (مثل: الميم في ﴿الم﴾، ﴿ق﴾، ﴿ص﴾).', 2, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'مقدار المد اللازم', 'يمد المد اللازم بجميع أنواعه 6 حركات مشبعة لزوماً.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'نوع المد اللازم', 'ما نوع المد في كلمة: ﴿الصَّاخَّةُ﴾؟', 'مد لازم كلمي مثقل، لأن بعد حرف المد حرفاً مشدداً في كلمة واحدة، ويمد 6 حركات لزوماً.', 'الإدغام يجعله مثقلاً.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'كم حركة يمد المد اللازم لزوماً؟', '["6 حركات", "حركتان", "4 حركات", "3 حركات"]'::jsonb, '"6 حركات"'::jsonb, 'المد اللازم يمد ست حركات مشبعة بلا خلاف.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# المد اللازم وأنواعه

## 1. تعريف المد اللازم:
هو أن يأتي بعد حرف المد حرف ساكن سكوناً أصلياً وصلاً ووقفاً، ومقداره 6 حركات لزوماً لجميع القراء.

## 2. أقسام المد اللازم:
1. **كلمي مثقل:** بعد حرف المد حرف مشدد في كلمة (مثل: ﴿الضَّالِّينَ﴾، ﴿الحَاقَّةُ﴾).
2. **كلمي مخفف:** بعد حرف المد سكون غير مشدد في كلمة (مثل: ﴿آلْآنَ﴾ في سورة يونس).
3. **حرفي مثقل:** في فواتح السور إذا أدغم الحرف فيما بعده (مثل: اللام في ﴿الم﴾).
4. **حرفي مخفف:** في فواتح السور إذا لم يدغم (مثل: الميم في ﴿الم﴾، ﴿ق﴾، ﴿ص﴾).', 'المد اللازم, كلمي مثقل, كلمي مخفف, حرفي مثقل, فواتح السور', 1);

    -- Unit 4: الوحدة الرابعة: سورة الحجرات - الآداب والأخوة الإسلامية
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'الوحدة الرابعة: سورة الحجرات - الآداب والأخوة الإسلامية', 'تفسير سورة الحجرات في التثبت من الأخبار والنهي عن السخرية والغيبة وإصلاح ذات البين.', 4, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: التثبت من الأخبار والأخوة والنهي عن الغيبة (سورة الحجرات 6-12)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'التثبت من الأخبار والأخوة والنهي عن الغيبة (سورة الحجرات 6-12)', 'أن يستوعب الطالب قواعد التثبت من الشائعات وقيم الأخوة والنهي عن السخرية والتجسس والغيبة.', '# آداب المجتمع الإسلامي في سورة الحجرات

## 1. التثبت من الأنباء:
قال تعالى: ﴿يَا أَيُّهَا الَّذِينَ آمَنُوا إِن جَاءَكُمْ فَاسِقٌ بِنَبَإٍ فَتَبَيَّنُوا أَن تُصِيبُوا قَوْمًا بِجَهَالَةٍ فَتُصْبِحُوا عَلَىٰ مَا فَعَلْتُمْ نَادِمِينَ﴾. واجب المسلم التحري والتثبت قبل نقل الأخبار لدرء الفتن والشائعات.

## 2. الأخوة والإصلاح بين المؤمنين:
﴿إِنَّمَا الْمُؤْمِنُونَ إِخْوَةٌ فَأَصْلِحُوا بَيْنَ أَخَوَيْكُمْ﴾.

## 3. محرمات السلوك الاجتماعي:
- النهي عن السخرية واللمز والتنابز بالألقاب.
- اجتناب كثير من الظن السيئ.
- تحريم التجسس وتتبع عورات الناس.
- تحريم الغيبة وشبهها القرآن بأكل لحم الأخ ميتاً: ﴿أَيُحِبُّ أَحَدُكُمْ أَن يَأْكُلَ لَحْمَ أَخِيهِ مَيْتًا فَكَرِهْتُمُوهُ﴾.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'values', 'ميثاق الأخلاق الإسلامية', 'سورة الحجرات تسمى سورة الأخلاق والآداب الرفيعة التي تحفظ للمجتمع نقاءه ووحدته.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'النهي القرآني', 'بماذا شبه القرآن الكريم من يغتاب أخاه المسلم؟', 'شبهه بمن يأكل لحم أخيه وهو ميت، في أبشع صورة للتقبيح والتنفير من هذه الجريمة.', 'لبيان عظم حرمة عرض المسلم.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما الواجب الشرعي عند سماع خبر من مصدر غير موثوق به بحسب الآية؟', '["التبيّن والتثبت قبل الحكم أو النشر", "نشر الخبر فوراً", "تصديقه بلا تردد", "اتهام الناس مباشرة"]'::jsonb, '"التبيّن والتثبت قبل الحكم أو النشر"'::jsonb, 'أمر الله تعالى بالتبيّن والتثبت منعاً للوقوع في ظلم الأبرياء والندم.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# آداب المجتمع الإسلامي في سورة الحجرات

## 1. التثبت من الأنباء:
قال تعالى: ﴿يَا أَيُّهَا الَّذِينَ آمَنُوا إِن جَاءَكُمْ فَاسِقٌ بِنَبَإٍ فَتَبَيَّنُوا أَن تُصِيبُوا قَوْمًا بِجَهَالَةٍ فَتُصْبِحُوا عَلَىٰ مَا فَعَلْتُمْ نَادِمِينَ﴾. واجب المسلم التحري والتثبت قبل نقل الأخبار لدرء الفتن والشائعات.

## 2. الأخوة والإصلاح بين المؤمنين:
﴿إِنَّمَا الْمُؤْمِنُونَ إِخْوَةٌ فَأَصْلِحُوا بَيْنَ أَخَوَيْكُمْ﴾.

## 3. محرمات السلوك الاجتماعي:
- النهي عن السخرية واللمز والتنابز بالألقاب.
- اجتناب كثير من الظن السيئ.
- تحريم التجسس وتتبع عورات الناس.
- تحريم الغيبة وشبهها القرآن بأكل لحم الأخ ميتاً: ﴿أَيُحِبُّ أَحَدُكُمْ أَن يَأْكُلَ لَحْمَ أَخِيهِ مَيْتًا فَكَرِهْتُمُوهُ﴾.', 'سورة الحجرات, التثبت من الأخبار, الأخوة الإسلامية, النهي عن الغيبة, التجسس', 1);

    -- =======================================================================
    -- SUBJECT: التربية الإسلامية (islamic)
    -- =======================================================================
    SELECT id INTO v_subj_id FROM subjects WHERE code = 'islamic';
    IF v_subj_id IS NULL THEN
        RAISE EXCEPTION 'Subject islamic not found in subjects table.';
    END IF;
    -- Upsert grade_subjects
    INSERT INTO grade_subjects (grade_id, subject_id)
    VALUES (v_grade_id, v_subj_id)
    ON CONFLICT (grade_id, subject_id) DO UPDATE SET grade_id = EXCLUDED.grade_id
    RETURNING id INTO v_gs_id;

    -- Part 1: التربية الإسلامية - الجزء الأول
    INSERT INTO parts (grade_subject_id, part_number, title)
    VALUES (v_gs_id, 1, 'التربية الإسلامية - الجزء الأول')
    ON CONFLICT (grade_subject_id, part_number) DO UPDATE SET title = EXCLUDED.title
    RETURNING id INTO v_part_id;

    -- Register primary document: islam_9_1.pdf
    SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'كتب_الصف_التاسع/islam_9_1.pdf' AND part_id = v_part_id;
    IF v_doc_id IS NULL THEN
        INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
        VALUES (v_grade_id, v_subj_id, v_part_id, 'كتاب التربية الإسلامية - الجزء الأول', 'كتب_الصف_التاسع/islam_9_1.pdf', true)
        RETURNING id INTO v_doc_id;
    ELSE
        UPDATE curriculum_documents SET title = 'كتاب التربية الإسلامية - الجزء الأول', processed = true WHERE id = v_doc_id;
    END IF;

    -- Unit 1: الوحدة الأولى: مجال الإيمان (العقيدة الإسلامية)
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'الوحدة الأولى: مجال الإيمان (العقيدة الإسلامية)', 'أركان الإيمان، الإيمان باليوم الآخر والبعث والحساب والجزاء العادل.', 1, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: الإيمان باليوم الآخر وأثره في سلوك المسلم
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الإيمان باليوم الآخر وأثره في سلوك المسلم', 'أن يدرك الطالب حقيقة اليوم الآخر ومراحله وأثره الإيجابي في الاستقامة ومراقبة الله تعالى.', '# الإيمان باليوم الآخر وأثره في السلوك

## 1. مكانة الإيمان باليوم الآخر:
هو الركن الخامس من أركان الإيمان الستة، ولا يصح إيمان عبد بدونه. قال تعالى: ﴿وَبِالْآخِرَةِ هُمْ يُوقِنُونَ﴾.

## 2. مراحل اليوم الآخر:
- البعث والنشور: إحياء الموتى وخروجهم من القبور.
- الحشر: جمع الخلائق في أرض المحشر للحساب.
- الحساب والميزان وتطاير الصحف: ينال كل إنسان جزاء ما قدم.
- الصراط والجنة والنار: المستقر الأبدي للمؤمنين الصالحين والكافرين الظالمين.

## 3. أثر الإيمان باليوم الآخر في الحياة:
1. يدفع المسلم للعمل الصالح ومراقبة الله في السر والعلن.
2. يمنع من الظلم وأكل أموال الناس بالباطل.
3. يبعث الطمأنينة والصبر عند الشدائد لعلمه أن الحقوق ستوفى عند الله.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'concept', 'العدالة الإلهية المطلقة', 'اليوم الآخر هو يوم إنصاف المظلومين ومجازاة المحسنين وإقامة ميزان القسط الأبدي.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'الأثر السلوكي', 'كيف يؤثر الإيمان باليوم الآخر على نزاهة الموظف وأمانته؟', 'يجعله يستشعر رقابة الله في عمله ويمتنع عن الرشوة والتقصير لعلمه بأنه سيحاسب على كل صغيرة وكبيرة.', 'الوازع الديني أقوى حافز للنزاهة والإخلاص.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما الركن الخامس من أركان الإيمان الستة؟', '["الإيمان باليوم الآخر", "الإيمان بالملائكة", "الإيمان بالقدر", "الإيمان بالكتب"]'::jsonb, '"الإيمان باليوم الآخر"'::jsonb, 'أركان الإيمان: الإيمان بالله وملائكته وكتبه ورسله واليوم الآخر وبالقدر خيره وشره.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# الإيمان باليوم الآخر وأثره في السلوك

## 1. مكانة الإيمان باليوم الآخر:
هو الركن الخامس من أركان الإيمان الستة، ولا يصح إيمان عبد بدونه. قال تعالى: ﴿وَبِالْآخِرَةِ هُمْ يُوقِنُونَ﴾.

## 2. مراحل اليوم الآخر:
- البعث والنشور: إحياء الموتى وخروجهم من القبور.
- الحشر: جمع الخلائق في أرض المحشر للحساب.
- الحساب والميزان وتطاير الصحف: ينال كل إنسان جزاء ما قدم.
- الصراط والجنة والنار: المستقر الأبدي للمؤمنين الصالحين والكافرين الظالمين.

## 3. أثر الإيمان باليوم الآخر في الحياة:
1. يدفع المسلم للعمل الصالح ومراقبة الله في السر والعلن.
2. يمنع من الظلم وأكل أموال الناس بالباطل.
3. يبعث الطمأنينة والصبر عند الشدائد لعلمه أن الحقوق ستوفى عند الله.', 'التربية الإسلامية, الإيمان باليوم الآخر, البعث والحساب, أثر الإيمان في السلوك', 1);

    -- Unit 2: الوحدة الثانية: مجال الحديث الشريف والأخلاق
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'الوحدة الثانية: مجال الحديث الشريف والأخلاق', 'دراسة أحاديث طلب العلم، الصدق والأمانة، وحرمة دم المسلم وماله وعرضه.', 2, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: حديث حرمة المسلم وأخوة الإيمان
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'حديث حرمة المسلم وأخوة الإيمان', 'أن يستشعر الطالب حرمة دم المسلم وماله وعرضه ودعوة النبي لسلامة الصدور.', '# حديث حرمة المسلم

عن أبي هريرة رضي الله عنه قال: قال رسول الله صلى الله عليه وسلم: «كُلُّ الْمُسْلِمِ عَلَى الْمُسْلِمِ حَرَامٌ: دَمُهُ، وَمَالُهُ، وَعِرْضُهُ».

## الدلالات والأحكام:
1. تحريم الاعتداء على الأنفس بغير حق.
2. تحريم أكل أموال الناس بالباطل أو السرقة أو الغش.
3. صيانة الأعراض من الغيبة والنميمة والقذف.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'hadith', 'شرح الحديث', 'الأخوة الإيمانية توجب التراحم والنصرة وحرمة المسلم أعظم عند الله من حرمة الكعبة.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'التطبيق العملي', 'ما هي الكليات الثلاث المحرمة في الحديث؟', 'الدم والمال والعرض.', 'أهم مقاصد الشريعة الإسلامية.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما حكم ترويج الشائعات والطعن في أعراض الناس في ميزان الإسلام؟', '["حرام ومن كبائر الذنوب", "مباح للترفيه", "مكروه فقط", "جائز في الخلافات"]'::jsonb, '"حرام ومن كبائر الذنوب"'::jsonb, 'عرض المسلم محرم شرعاً والطعن فيه اعتداء على كليات الإسلام.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# حديث حرمة المسلم

عن أبي هريرة رضي الله عنه قال: قال رسول الله صلى الله عليه وسلم: «كُلُّ الْمُسْلِمِ عَلَى الْمُسْلِمِ حَرَامٌ: دَمُهُ، وَمَالُهُ، وَعِرْضُهُ».

## الدلالات والأحكام:
1. تحريم الاعتداء على الأنفس بغير حق.
2. تحريم أكل أموال الناس بالباطل أو السرقة أو الغش.
3. صيانة الأعراض من الغيبة والنميمة والقذف.', 'الحديث الشريف, حرمة المسلم, دمه وماله وعرضه, أخوة الإيمان', 1);

    -- Unit 3: الوحدة الثالثة: مجال الفقه الإسلامي
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'الوحدة الثالثة: مجال الفقه الإسلامي', 'أحكام صلاة الجماعة والجمعة، وصلاة العيدين والكسوف والاستسقاء.', 3, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: صلاة الجماعة والجمعة وفضلها وأحكامها
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'صلاة الجماعة والجمعة وفضلها وأحكامها', 'أن يتعرف الطالب على فضل صلاة الجماعة وشروط صحة صلاة الجمعة وآدابها.', '# صلاة الجماعة والجمعة

## 1. فضل صلاة الجماعة:
صلاة الجماعة تفضل صلاة الفذ (المنفرد) بسبع وعشرين درجة. وهي مظهر من مظاهر وحدة المسلمين والمساواة بينهم.

## 2. صلاة الجمعة:
- فرض عين على كل مسلم ذكر حر مكلف مقيم قادر.
- تتكون من خطبتين وركعتين يجهر فيهما الإمام بالقراءة.
- **من آدابها:** الاغتسال، التطيب، لبس أحسن الثياب، التبكير إلى المسجد، والإنصات للخطيب وعدم اللغو.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'fiqh', 'أحكام الجمعة', 'من تكلم والإمام يخطب فقد لغا ومن لغا فلا جمعة له.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حكم فقهي', 'ما فضل صلاة الجماعة مقارنة بصلاة الفرد؟', 'تفضلها بسبع وعشرين درجة في الأجر والثواب.', 'كما ورد في الحديث الصحيح المتفق عليه.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'بكم درجة تفضل صلاة الجماعة صلاة الفرد؟', '["بـ 27 درجة", "بـ 10 درجات", "بـ 5 درجات", "بدرجة واحدة"]'::jsonb, '"بـ 27 درجة"'::jsonb, 'صلاة الجماعة تفضل صلاة الفذ بسبع وعشرين درجة.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# صلاة الجماعة والجمعة

## 1. فضل صلاة الجماعة:
صلاة الجماعة تفضل صلاة الفذ (المنفرد) بسبع وعشرين درجة. وهي مظهر من مظاهر وحدة المسلمين والمساواة بينهم.

## 2. صلاة الجمعة:
- فرض عين على كل مسلم ذكر حر مكلف مقيم قادر.
- تتكون من خطبتين وركعتين يجهر فيهما الإمام بالقراءة.
- **من آدابها:** الاغتسال، التطيب، لبس أحسن الثياب، التبكير إلى المسجد، والإنصات للخطيب وعدم اللغو.', 'صلاة الجماعة, صلاة الجمعة, آداب الجمعة, الفقه الإسلامي, 27 درجة', 1);

    -- Unit 4: الوحدة الرابعة: مجال السيرة النبوية العطرة
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'الوحدة الرابعة: مجال السيرة النبوية العطرة', 'الهجرة النبوية المباركة وبناء المجتمع المدني، ووثيقة المدينة وغزوة بدر الكبرى.', 4, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: الهجرة النبوية وأسس بناء الدولة الإسلامية في المدينة
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الهجرة النبوية وأسس بناء الدولة الإسلامية في المدينة', 'أن يستخلص الطالب الدروس العقدية والتنظيمية من الهجرة النبوية وبناء المسجد والمؤاخاة ووثيقة المدينة.', '# الهجرة وبناء الدولة الإسلامية

## 1. أسس بناء المجتمع في المدينة:
1. **بناء المسجد النبوي الشريف:** مركزاً للعبادة والشورى والتعليم والقيادة.
2. **المؤاخاة بين المهاجرين والأنصار:** ضرب الأنصار أروع أمثلة الإيثار والبذل.
3. **وثيقة المدينة المنورة:** أول دستور مدني ينظم التعايش السلمي وحقوق المواطنة بين المسلمين واليهود وسائر سكان المدينة.

## 2. الدروس المستفادة:
- التخطيط والأخذ بالأسباب مع التوكل التام على الله.
- وحدة الصف والتعايش السلمي ركيزة استقرار المجتمعات.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'sira', 'وثيقة المدينة كدستور إنساني', 'أقرت وثيقة المدينة حرية الاعتقاد والتعاون المشترك في الدفاع عن الوطن ضد أي عدوان خارجي.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'الدلالة القيادية', 'ما الركيزة الأولى التي بدأ بها رسول الله ﷺ فور وصوله المدينة؟', 'بناء المسجد النبوي الشريف ليكون مركز الإشعاع الروحي والتعليمي والقيادي للأمة.', 'المسجد قلب المجتمع الإسلامي النابض.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما الوثيقة التاريخية التي وضعها النبي ﷺ لتنظيم التعايش بين سكان المدينة المنورة؟', '["وثيقة المدينة", "صلح الحديبية", "حلف الفضول", "بيعة العقبة"]'::jsonb, '"وثيقة المدينة"'::jsonb, 'وثيقة المدينة المنورة تعتبر أول دستور ينظم الحقوق والواجبات والمواطنة المشتركة.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# الهجرة وبناء الدولة الإسلامية

## 1. أسس بناء المجتمع في المدينة:
1. **بناء المسجد النبوي الشريف:** مركزاً للعبادة والشورى والتعليم والقيادة.
2. **المؤاخاة بين المهاجرين والأنصار:** ضرب الأنصار أروع أمثلة الإيثار والبذل.
3. **وثيقة المدينة المنورة:** أول دستور مدني ينظم التعايش السلمي وحقوق المواطنة بين المسلمين واليهود وسائر سكان المدينة.

## 2. الدروس المستفادة:
- التخطيط والأخذ بالأسباب مع التوكل التام على الله.
- وحدة الصف والتعايش السلمي ركيزة استقرار المجتمعات.', 'الهجرة النبوية, بناء المسجد, المؤاخاة, وثيقة المدينة, السيرة النبوية', 1);

    -- Part 2: التربية الإسلامية - الجزء الثاني
    INSERT INTO parts (grade_subject_id, part_number, title)
    VALUES (v_gs_id, 2, 'التربية الإسلامية - الجزء الثاني')
    ON CONFLICT (grade_subject_id, part_number) DO UPDATE SET title = EXCLUDED.title
    RETURNING id INTO v_part_id;

    -- Register primary document: islam_9_2.pdf
    SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'كتب_الصف_التاسع/islam_9_2.pdf' AND part_id = v_part_id;
    IF v_doc_id IS NULL THEN
        INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
        VALUES (v_grade_id, v_subj_id, v_part_id, 'كتاب التربية الإسلامية - الجزء الثاني', 'كتب_الصف_التاسع/islam_9_2.pdf', true)
        RETURNING id INTO v_doc_id;
    ELSE
        UPDATE curriculum_documents SET title = 'كتاب التربية الإسلامية - الجزء الثاني', processed = true WHERE id = v_doc_id;
    END IF;

    -- Unit 5: الوحدة الخامسة: مجال الإيمان (الإيمان قول وعمل)
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'الوحدة الخامسة: مجال الإيمان (الإيمان قول وعمل)', 'الإيمان قول وعمل، الشهادتان، الولاء والبراء، والنفاق وخطر الكفر بالطاغوت.', 5, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: الإيمان قول وعمل وأثره في حياة الفرد والمجتمع
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الإيمان قول وعمل وأثره في حياة الفرد والمجتمع', 'أن يتعرف الطالب على حقيقة الإيمان وتكامله بين تصديق القلب وقول اللسان وعمل الجوارح.', '# الإيمان قول وعمل

## 1. حقيقة الإيمان عند أهل الحق:
الإيمان ليس مجرد أمنية بالقلب ولا كلمة باللسان فحسب، بل هو: **تصديق بالجنان (القلب)، وقول باللسان، وعمل بالأركان (الجوارح)**؛ يزيد بالطاعة وينقص بالمعصية.

## 2. ثمار الإيمان في الحياة:
- الطمأنينة والسكينة وراحة البال.
- الاستقامة والشجاعة ورفض الظلم والتبعية لغير الله.
- التكافل والتراحم والتعاون على البر والتقوى بين أفراد المجتمع.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'aqeedah', 'أركان الإيمان الثلاثة', 'القلب يصدق، واللسان يقر، والجوارح تعمل بمقتضى الأوامر والنواهي الشرعية.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تكامل الإيمان', 'هل يكفي التلفظ بالشهادتين دون أداء الصلاة والعمل الصالح ليكون الإيمان كاملاً؟', 'لا، لأن العمل ركن أساسي في الإيمان، والإيمان الحقيقي يثمر عملاً صالحاً والتزاماً بأوامر الله.', 'الإيمان قول وعمل.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هو التعريف الشرعي الصحيح للإيمان؟', '["تصديق بالقلب وقول باللسان وعمل بالجوارح", "قول باللسان فقط", "أمنيات في النفس دون عمل", "معرفة بالقلب دون طاعة"]'::jsonb, '"تصديق بالقلب وقول باللسان وعمل بالجوارح"'::jsonb, 'الإيمان مركب متكامل من الاعتقاد القلبي والإقرار اللساني والعمل الصالح بالجوارح.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# الإيمان قول وعمل

## 1. حقيقة الإيمان عند أهل الحق:
الإيمان ليس مجرد أمنية بالقلب ولا كلمة باللسان فحسب، بل هو: **تصديق بالجنان (القلب)، وقول باللسان، وعمل بالأركان (الجوارح)**؛ يزيد بالطاعة وينقص بالمعصية.

## 2. ثمار الإيمان في الحياة:
- الطمأنينة والسكينة وراحة البال.
- الاستقامة والشجاعة ورفض الظلم والتبعية لغير الله.
- التكافل والتراحم والتعاون على البر والتقوى بين أفراد المجتمع.', 'الإيمان قول وعمل, العقيدة, زيادة الإيمان, ثمار الإيمان, التربية الإسلامية ج2', 1);

    -- Lesson 2: الولاء والبراء والنفاق ومظاهره
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الولاء والبراء والنفاق ومظاهره', 'أن يميز الطالب بين ولاء المؤمنين لأولياء الله والبراءة من أعداء الدين، ويتعرف على خطر النفاق.', '# الولاء والبراء والنفاق

## 1. الولاء والبراء:
- **الولاء:** محبة الله ورسوله والمؤمنين ونصرتهم وتأييدهم.
- **البراء:** بغض الكفر والشرك وأعداء الله ومعاداتهم والبراءة من أفعالهم المنكرة.

## 2. النفاق وعلاماته:
النفاق هو إظهار الإسلام وإبطان الكفر أو الخيانة. قال ﷺ: «آيَةُ الْمُنَافِقِ ثَلَاثٌ: إِذَا حَدَّثَ كَذَبَ، وَإِذَا وَعَدَ أَخْلَفَ، وَإِذَا اؤْتُمِنَ خَانَ».
- المنافقون هم أشد الناس خطراً على الأمة الإسلامية لأنهم يطعنونها من الداخل.', 2, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'warning', 'خطر النفاق', 'المنافقون في الدرك الأسفل من النار لخداعهم وغدرهم بالمؤمنين.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'علامات المنافق', 'اذكر اثنتين من علامات المنافق كما بينها الحديث الشريف.', 'إذا حدث كذب، وإذا وعد أخلف، وإذا اؤتمن خان.', 'تنبيه للمسلم للحذر من هذه الصفات المذمومة.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'أي من الخصال التالية من صفات المنافقين التي حذر منها النبي ﷺ؟', '["الخيانة عند الأمانة وإخلاف الوعد", "الصدق في الحديث", "الوفاء بالعهود", "أداء الأمانات لأهلها"]'::jsonb, '"الخيانة عند الأمانة وإخلاف الوعد"'::jsonb, 'المنافق يخون إذا اؤتمن ويخلف إذا وعد ويكذب إذا حدث.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# الولاء والبراء والنفاق

## 1. الولاء والبراء:
- **الولاء:** محبة الله ورسوله والمؤمنين ونصرتهم وتأييدهم.
- **البراء:** بغض الكفر والشرك وأعداء الله ومعاداتهم والبراءة من أفعالهم المنكرة.

## 2. النفاق وعلاماته:
النفاق هو إظهار الإسلام وإبطان الكفر أو الخيانة. قال ﷺ: «آيَةُ الْمُنَافِقِ ثَلَاثٌ: إِذَا حَدَّثَ كَذَبَ، وَإِذَا وَعَدَ أَخْلَفَ، وَإِذَا اؤْتُمِنَ خَانَ».
- المنافقون هم أشد الناس خطراً على الأمة الإسلامية لأنهم يطعنونها من الداخل.', 'الولاء والبراء, النفاق, آية المنافق ثلاث, الكفر بالطاغوت, التربية الإسلامية ج2', 1);

    -- Unit 6: الوحدة السادسة: مجال الحديث الشريف (الدعوة إلى الخير والعمل)
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'الوحدة السادسة: مجال الحديث الشريف (الدعوة إلى الخير والعمل)', 'أحاديث الدعوة إلى الخير، فضل السعي والعمل، الكسب الحلال واغتنام الوقت.', 6, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: حديث فضل العمل والسعي والكسب الحلال
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'حديث فضل العمل والسعي والكسب الحلال', 'أن يتعرف الطالب على قيمة الكسب من عمل اليد والاستغناء عن سؤال الناس.', '# فضل العمل والكسب الحلال

عن المقدام رضي الله عنه عن رسول الله ﷺ قال: «مَا أَكَلَ أَحَدٌ طَعَامًا قَطُّ خَيْرًا مِنْ أَنْ يَأْكُلَ مِنْ عَمَلِ يَدِهِ، وَإِنَّ نَبِيَّ اللَّهِ دَاوُدَ عَلَيْهِ السَّلَامُ كَانَ يَأْكُلُ مِنْ عَمَلِ يَدِهِ».

## التوجيهات النبوية:
- الإسلام دين العمل والإنتاج وينهى عن التواكل والكسل والبطالة.
- كان جميع الأنبياء أصحاب مهن وحرف (فرعوا الغنم وصنعوا الدروع والنجارة).
- الكسب الحلال يبارك الله فيه ويستجيب به الدعاء.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'hadith_concept', 'شرف المهنة', 'المهن الحرفية واليدوية والزراعية شرف لأصحابها وسبيل لعزة الأوطان.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'قدوة الأنبياء', 'ما هي المهنة التي كان نبي الله داود عليه السلام يأكل من كسبها؟', 'كان يصنع الدروع الحديدية المقواة (الحدادة) ويبيعها ليأكل من عمل يده.', 'رغم أنه كان ملكاً ونبياً.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما أفضل طعام يأكله المسلم كما وصفه الرسول ﷺ؟', '["ما كان من كسب وعمل يده", "ما جمعه بغير تعب", "ما سأله من الناس", "ما ورثه دون عمل"]'::jsonb, '"ما كان من كسب وعمل يده"'::jsonb, 'خير الطعام ما كان بكسب اليد وعرق الجبين الحلال.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# فضل العمل والكسب الحلال

عن المقدام رضي الله عنه عن رسول الله ﷺ قال: «مَا أَكَلَ أَحَدٌ طَعَامًا قَطُّ خَيْرًا مِنْ أَنْ يَأْكُلَ مِنْ عَمَلِ يَدِهِ، وَإِنَّ نَبِيَّ اللَّهِ دَاوُدَ عَلَيْهِ السَّلَامُ كَانَ يَأْكُلُ مِنْ عَمَلِ يَدِهِ».

## التوجيهات النبوية:
- الإسلام دين العمل والإنتاج وينهى عن التواكل والكسل والبطالة.
- كان جميع الأنبياء أصحاب مهن وحرف (فرعوا الغنم وصنعوا الدروع والنجارة).
- الكسب الحلال يبارك الله فيه ويستجيب به الدعاء.', 'الحديث الشريف, عمل اليد, الكسب الحلال, نبي الله داود, إتقان العمل', 1);

    -- Unit 7: الوحدة السابعة: مجال الفقه الإسلامي (الأطعمة والأيمان والنذور)
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'الوحدة السابعة: مجال الفقه الإسلامي (الأطعمة والأيمان والنذور)', 'أحكام الأطعمة والأشربة واللباس وخصال الفطرة، وأحكام الأيمان والنذور واللقطة.', 7, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: الأطعمة والأشربة وآدابها وأحكام الذبائح
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الأطعمة والأشربة وآدابها وأحكام الذبائح', 'أن يتقن الطالب أحكام الحلال والحرام في المأكولات وشروط التذكية الشرعية وآداب الأكل والشرب.', '# أحكام الأطعمة والأشربة

## 1. الأصل في الأطعمة:
الأصل في الأطعمة والأشربة الإباحة والحل، إلا ما نص الشرع على تحريمه لضرره وخُبثه (الميتة، الدم المسفوح، لحم الخنزير، وما أهل لغير الله به، والخمر والمخدرات).

## 2. شروط الذكاة الشرعية (الذبح):
1. أن يكون الذابح مسلماً أو كتابياً عاقلاً.
2. التسمية عند الذبح («بسم الله والله أكبر»).
3. الذبح بآلة حادة قاطعة.
4. قطع الحلقوم والمريء والودجين.

## 3. آداب الأكل والشرب:
التسمية في أوله، والأكل باليمين ومما يليه، وحمد الله في آخره.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rules', 'شروط الذبح الحلال', 'لا تؤكل الميتة ولا المنخنقة ولا الموقوذة ولا ما ذبح لغير وجه الله.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حكم الذبيحة', 'ما حكم أكل شاة ماتت خنقاً دون ذبح شرعي؟', 'محرمة، لأنها ميتة منخنقة ولم تذكَّ الذكاة الشرعية.', 'حرم الله الميتة بنص القرآن الكريم.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هو الأصل العام في الأطعمة والأشربة في الشريعة الإسلامية؟', '["الإباحة والحل إلا ما دل الدليل على تحريمه", "التحريم حتى يثبت الحل", "الكراهة دائماً", "التوقف"]'::jsonb, '"الإباحة والحل إلا ما دل الدليل على تحريمه"'::jsonb, 'القاعدة الفقهية: الأصل في الأشياء والأطعمة الطاهرة الإباحة.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# أحكام الأطعمة والأشربة

## 1. الأصل في الأطعمة:
الأصل في الأطعمة والأشربة الإباحة والحل، إلا ما نص الشرع على تحريمه لضرره وخُبثه (الميتة، الدم المسفوح، لحم الخنزير، وما أهل لغير الله به، والخمر والمخدرات).

## 2. شروط الذكاة الشرعية (الذبح):
1. أن يكون الذابح مسلماً أو كتابياً عاقلاً.
2. التسمية عند الذبح («بسم الله والله أكبر»).
3. الذبح بآلة حادة قاطعة.
4. قطع الحلقوم والمريء والودجين.

## 3. آداب الأكل والشرب:
التسمية في أوله، والأكل باليمين ومما يليه، وحمد الله في آخره.', 'الأطعمة والأشربة, الذكاة الشرعية, الميتة, آداب الأكل, الفقه الإسلامي ج2', 1);

    -- Unit 8: الوحدة الثامنة: مجال السيرة النبوية (صلح الحديبية وفتح مكة ووفاة الرسول)
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'الوحدة الثامنة: مجال السيرة النبوية (صلح الحديبية وفتح مكة ووفاة الرسول)', 'صلح الحديبية، فتح مكة الأعظم، معركة حنين، غزوة تبوك، حجة الوداع وانتقال النبي ﷺ إلى الرفيق الأعلى.', 8, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: صلح الحديبية وفتح مكة الأعظم (8 هـ)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'صلح الحديبية وفتح مكة الأعظم (8 هـ)', 'أن يستخلص الطالب حكمة النبي ﷺ في صلح الحديبية وأسباب فتح مكة ومبدأ العفو عند المقدرة.', '# صلح الحديبية وفتح مكة

## 1. صلح الحديبية (6 هـ):
كان فتحاً مبيناً وهيأ لنشر الدعوة ومخاطبة ملوك العالم بالدخول في الإسلام، ودخل في الإسلام خلال سنتين أضعاف من دخلوا فيه من قبل.

## 2. فتح مكة الأعظم (8 هـ):
- **السبب:** نقض قريش للعهد بمساعدة بني بكر ضد خزاعة حليفة المسلمين.
- **الفتح والتطهير:** دخل النبي ﷺ مكة خاشعاً لله، وحطم 360 صنماً حول الكعبة وهو يتلو: ﴿وَقُلْ جَاءَ الْحَقُّ وَزَهَقَ الْبَاطِلُ ۚ إِنَّ الْبَاطِلَ كَانَ زَهُوقًا﴾.
- **العفو النبوي الشامل:** «اذهبوا فأنتم الطلقاء».', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'leadership', 'دروس العفو والتواضع', 'العفو عند المقدرة من شيم العظماء، ومكن للإسلام في قلوب أهل مكة وشبه الجزيرة العربية.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'الوفاء بالعهود', 'ما الذي ترتب على نقض قريش لصلح الحديبية؟', 'سقوط الهدنة وخروج جيش المسلمين لفتح مكة المكرمة وتطهير بيت الله الحرام.', 'الإسلام يوجب الوفاء بالعهود ولا يقبل الغدر.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما الكلمة الخالدة التي قالها النبي ﷺ لأهل مكة يوم الفتح؟', '["اذهبوا فأنتم الطلقاء", "اليوم يوم الملحمة", "لا صلح بيننا", "سأنفيكم من مكة"]'::jsonb, '"اذهبوا فأنتم الطلقاء"'::jsonb, 'ضرب النبي ﷺ أروع مثل تاريخي في العفو العام والتسامح.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# صلح الحديبية وفتح مكة

## 1. صلح الحديبية (6 هـ):
كان فتحاً مبيناً وهيأ لنشر الدعوة ومخاطبة ملوك العالم بالدخول في الإسلام، ودخل في الإسلام خلال سنتين أضعاف من دخلوا فيه من قبل.

## 2. فتح مكة الأعظم (8 هـ):
- **السبب:** نقض قريش للعهد بمساعدة بني بكر ضد خزاعة حليفة المسلمين.
- **الفتح والتطهير:** دخل النبي ﷺ مكة خاشعاً لله، وحطم 360 صنماً حول الكعبة وهو يتلو: ﴿وَقُلْ جَاءَ الْحَقُّ وَزَهَقَ الْبَاطِلُ ۚ إِنَّ الْبَاطِلَ كَانَ زَهُوقًا﴾.
- **العفو النبوي الشامل:** «اذهبوا فأنتم الطلقاء».', 'صلح الحديبية, فتح مكة, اذهبوا فأنتم الطلقاء, تحطيم الأصنام, السيرة ج2', 1);

    -- =======================================================================
    -- SUBJECT: التاريخ (history)
    -- =======================================================================
    SELECT id INTO v_subj_id FROM subjects WHERE code = 'history';
    IF v_subj_id IS NULL THEN
        RAISE EXCEPTION 'Subject history not found in subjects table.';
    END IF;
    -- Upsert grade_subjects
    INSERT INTO grade_subjects (grade_id, subject_id)
    VALUES (v_grade_id, v_subj_id)
    ON CONFLICT (grade_id, subject_id) DO UPDATE SET grade_id = EXCLUDED.grade_id
    RETURNING id INTO v_gs_id;

    -- Part 1: التاريخ - الجزء الأول
    INSERT INTO parts (grade_subject_id, part_number, title)
    VALUES (v_gs_id, 1, 'التاريخ - الجزء الأول')
    ON CONFLICT (grade_subject_id, part_number) DO UPDATE SET title = EXCLUDED.title
    RETURNING id INTO v_part_id;

    -- Register primary document: history_9_1.pdf
    SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'كتب_الصف_التاسع/history_9_1.pdf' AND part_id = v_part_id;
    IF v_doc_id IS NULL THEN
        INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
        VALUES (v_grade_id, v_subj_id, v_part_id, 'كتاب التاريخ - الجزء الأول', 'كتب_الصف_التاسع/history_9_1.pdf', true)
        RETURNING id INTO v_doc_id;
    ELSE
        UPDATE curriculum_documents SET title = 'كتاب التاريخ - الجزء الأول', processed = true WHERE id = v_doc_id;
    END IF;

    -- Unit 1: الوحدة الأولى: الدويلات المستقلة في اليمن في العصر الإسلامي
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'الوحدة الأولى: الدويلات المستقلة في اليمن في العصر الإسلامي', 'قيام الدويلات اليمنية المستقلة: الزيادية والصليحية والرسولية وازدهار العمارة والعلم.', 1, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: الدولة الصليحية ودور الملكة أروى بنت أحمد الصليحي
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الدولة الصليحية ودور الملكة أروى بنت أحمد الصليحي', 'أن يتعرف الطالب على تأسيس الدولة الصليحية ونقل العاصمة إلى جبلة وإنجازات الحرة الملكة أروى.', '# الدولة الصليحية والملكة أروى بنت أحمد

## 1. نشأة الدولة الصليحية:
أسسها علي بن محمد الصليحي في القرن الخامس الهجري (439هـ)، ووحد اليمن تحت راية واحدة من صنعاء إلى عدن وحضرموت.

## 2. عهد الملكة أروى بنت أحمد الصليحي (السيدة الحرة):
- حكمت قرابة نصف قرن، وكانت حاكمة حكيمة قديرة.
- نقلت عاصمة الدولة من صنعاء إلى مدينة **جِبلة** لخصوبة أراضيها وموقعها الحصين.
- شقت الطرق المعبدة وبنت الجسور وأصلحت المدرجات الزراعية.
- وسعت الجامع الكبير بصنعاء وجامع جبلة ووقفت الأوقاف الكثيرة على العلم وطلاب العلم.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'history_heritage', 'جبلة عاصمة العلم', 'دار العز وجامع السيدة أروى بجبلة معلمان تاريخيان بارزان يجسدان ازدهار تلك الحقبة.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'إنجازات الملكة أروى', 'إلى أي مدينة نقلت الملكة أروى عاصمة دولتها؟ ولماذا؟', 'نقلتها إلى مدينة جِبلة (في محافظة إب حالياً) لموقعها الاستراتيجي الحصين وخصوبة أراضيها الزراعية.', 'موقع جغرافي واقتصادي ملائم.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هي المدينة التي اتخذتها الملكة أروى بنت أحمد الصليحي عاصمة لدولتها؟', '["جِبلة", "زبيد", "صعدة", "تعز"]'::jsonb, '"جِبلة"'::jsonb, 'اتخذت الملكة أروى مدينة جبلة عاصمة للدولة الصليحية.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# الدولة الصليحية والملكة أروى بنت أحمد

## 1. نشأة الدولة الصليحية:
أسسها علي بن محمد الصليحي في القرن الخامس الهجري (439هـ)، ووحد اليمن تحت راية واحدة من صنعاء إلى عدن وحضرموت.

## 2. عهد الملكة أروى بنت أحمد الصليحي (السيدة الحرة):
- حكمت قرابة نصف قرن، وكانت حاكمة حكيمة قديرة.
- نقلت عاصمة الدولة من صنعاء إلى مدينة **جِبلة** لخصوبة أراضيها وموقعها الحصين.
- شقت الطرق المعبدة وبنت الجسور وأصلحت المدرجات الزراعية.
- وسعت الجامع الكبير بصنعاء وجامع جبلة ووقفت الأوقاف الكثيرة على العلم وطلاب العلم.', 'تاريخ اليمن, الدولة الصليحية, الملكة أروى بنت أحمد, جبلة, علي بن محمد الصليحي', 1);

    -- Lesson 2: الدولة الرسولية والنهضة العلمية والمعمارية في اليمن
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الدولة الرسولية والنهضة العلمية والمعمارية في اليمن', 'أن يستعرض الطالب ازدهار الزراعة والعمارة والمدارس الإسلامية في عهد بني رسول في تعز وزبيد.', '# الدولة الرسولية في اليمن (626 - 858 هـ)

## 1. مكانة الدولة الرسولية:
تعتبر أطول الدول الإسلامية حكماً في اليمن وأعظمها ازدهاراً في مجالات العلم والعمارة والزراعة، واتخذت من مدينة **تعز** عاصمة لها.

## 2. الإنجازات العلمية والثقافية:
- كان ملوك بني رسول علماء وألفوا كتباً في الطب والفلك والزراعة واللغة (مثل الملك الأشرف إسماعيل والملك المظفر).
- بنوا المدارس الشهيرة كالمدرسة الأشرفية والمظفرية والمعتبية في تعز، والتي لا تزال شواهدها المعمارية قائمة حتى اليوم بمآذنها وقبابها البيضاء الفريدة.
- ازدهرت حركة التجارة البحرية والأسطول اليمني عبر ميناء عدن ومخا.', 2, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'civilization', 'المدرسة الأشرفية', 'تعد درة العمارة الرسولية بمئذنتيها الرشيقتين وزخارفها الجصية الملونة.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'معالم تعز التاريخية', 'اذكر اثنين من أشهر المعالم المعمارية الرسولية في تعز.', 'المدرسة الأشرفية، والمدرسة المظفرية.', 'مؤسسات تعليمية ودينية شيدها ملوك بني رسول.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما المدينة التي اتخذها ملوك الدولة الرسولية عاصمة لدولتهم؟', '["تعز", "المكلا", "مأرب", "ذمار"]'::jsonb, '"تعز"'::jsonb, 'كانت تعز الحاضرة السياسية والثقافية لدولة بني رسول.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# الدولة الرسولية في اليمن (626 - 858 هـ)

## 1. مكانة الدولة الرسولية:
تعتبر أطول الدول الإسلامية حكماً في اليمن وأعظمها ازدهاراً في مجالات العلم والعمارة والزراعة، واتخذت من مدينة **تعز** عاصمة لها.

## 2. الإنجازات العلمية والثقافية:
- كان ملوك بني رسول علماء وألفوا كتباً في الطب والفلك والزراعة واللغة (مثل الملك الأشرف إسماعيل والملك المظفر).
- بنوا المدارس الشهيرة كالمدرسة الأشرفية والمظفرية والمعتبية في تعز، والتي لا تزال شواهدها المعمارية قائمة حتى اليوم بمآذنها وقبابها البيضاء الفريدة.
- ازدهرت حركة التجارة البحرية والأسطول اليمني عبر ميناء عدن ومخا.', 'الدولة الرسولية, تعز, المدرسة الأشرفية, المظفرية, تاريخ اليمن الإسلامي', 1);

    -- Unit 2: الوحدة الثانية: اليمن في العصر العثماني والمقاومة الوطنية
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'الوحدة الثانية: اليمن في العصر العثماني والمقاومة الوطنية', 'الوجود العثماني الأول والثاني في اليمن، وبسالة اليمنيين في مقاومة السيطرة الأجنبية.', 2, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: المقاومة اليمنية للوجود العثماني وصمود الشعب اليمني
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'المقاومة اليمنية للوجود العثماني وصمود الشعب اليمني', 'أن يتعرف الطالب على أسباب الوجود العثماني الأول ومقاومة اليمنيين حتى خروج العثمانيين.', '# اليمن ومقاومة الحكم العثماني

## 1. أسباب قدوم العثمانيين:
جاء العثمانيون إلى البحر الأحمر واليمن في القرن العاشر الهجري بهدف التصدي للغزو البرتغالي الذي كان يهدد سواحل اليمن وموانئها وخطوط التجارة الإسلامية.

## 2. اندلاع الثورات الشعبية:
رفض اليمنيون الضرائب الثقيلة والاستبداد، وخاضوا معارك ضارية في صنعاء والجبال حتى أجبروا القوات العثمانية على الانسحاب في عهد الأئمة القاسميين بعد معاهدات متعددة.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'patriotism', 'مقبرة الغزاة', 'أطلق المؤرخون العثمانيون على اليمن لقب «مقبرة الأناضول» لشدة بأس المقاتل اليمني ووعورة تضاريسه.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'أسباب المقاومة', 'لماذا ثار الشعب اليمني ضد الولاة العثمانيين؟', 'بسبب فرض الضرائب الجائرة وسوء الإدارة ومحاولة فرض السيطرة على القرار اليمني المستقل.', 'رفض الشعب اليمني للتبعية والاستبداد.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما اللقب الذي عرفت به اليمن في التاريخ العسكري العثماني نتيجة صمود مقاتليها ووعورة جبالها؟', '["مقبرة الأناضول (مقبرة الغزاة)", "أرض الذهب", "بوابة الهند", "واحة السلام"]'::jsonb, '"مقبرة الأناضول (مقبرة الغزاة)"'::jsonb, 'سُميت بمقبرة الأناضول لكثرة خسائر الجيوش الغازية أمام صمود المقاتلين اليمنيين.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# اليمن ومقاومة الحكم العثماني

## 1. أسباب قدوم العثمانيين:
جاء العثمانيون إلى البحر الأحمر واليمن في القرن العاشر الهجري بهدف التصدي للغزو البرتغالي الذي كان يهدد سواحل اليمن وموانئها وخطوط التجارة الإسلامية.

## 2. اندلاع الثورات الشعبية:
رفض اليمنيون الضرائب الثقيلة والاستبداد، وخاضوا معارك ضارية في صنعاء والجبال حتى أجبروا القوات العثمانية على الانسحاب في عهد الأئمة القاسميين بعد معاهدات متعددة.', 'اليمن والعثمانيون, الوجود العثماني الأول, مقبرة الأناضول, المقاومة اليمنية', 1);

    -- Part 2: التاريخ - الجزء الثاني
    INSERT INTO parts (grade_subject_id, part_number, title)
    VALUES (v_gs_id, 2, 'التاريخ - الجزء الثاني')
    ON CONFLICT (grade_subject_id, part_number) DO UPDATE SET title = EXCLUDED.title
    RETURNING id INTO v_part_id;

    -- Register primary document: history_9_2.pdf
    SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'كتب_الصف_التاسع/history_9_2.pdf' AND part_id = v_part_id;
    IF v_doc_id IS NULL THEN
        INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
        VALUES (v_grade_id, v_subj_id, v_part_id, 'كتاب التاريخ - الجزء الثاني', 'كتب_الصف_التاسع/history_9_2.pdf', true)
        RETURNING id INTO v_doc_id;
    ELSE
        UPDATE curriculum_documents SET title = 'كتاب التاريخ - الجزء الثاني', processed = true WHERE id = v_doc_id;
    END IF;

    -- Unit 3: الوحدة الثالثة: الثورة اليمنية المباركة (26 سبتمبر و 14 أكتوبر)
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'الوحدة الثالثة: الثورة اليمنية المباركة (26 سبتمبر و 14 أكتوبر)', 'ثورتا 26 سبتمبر ضد الحكم الإمامي و 14 أكتوبر ضد الاستعمار البريطاني.', 3, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: ثورة 26 سبتمبر 1962م ضد الحكم الإمامي المستبد
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'ثورة 26 سبتمبر 1962م ضد الحكم الإمامي المستبد', 'أن يحدد الطالب أسباب قيام ثورة 26 سبتمبر وأهدافها الستة وإعلان النظام الجمهوري في اليمن.', '# ثورة 26 سبتمبر 1962م الخالدة

## 1. أسباب قيام الثورة:
- التخلف والعزلة المفروضة على اليمن والجهل والفقر والمرض في ظل الحكم الإمامي.
- غياب العدالة والاستبداد السياسي ومصادرة الحريات.

## 2. اندلاع الثورة وأهدافها السامية:
انطلقت الثورة في صباح 26 سبتمبر 1962م في صنعاء بقيادة الضباط الأحرار، وأعلنت أهدافها الستة التاريخية:
1. التحرر من الاستبداد والاستعمار وإقامة حكم جمهوري عادل.
2. بناء جيش وطني قوي.
3. رفع المستوى الاقتصادي والاجتماعي.
4. إنشاء مجتمع ديمقراطي عادل.
5. العمل على تحقيق الوحدة الوطنية في نطاق الوحدة العربية.
6. احترام مواثيق الأمم المتحدة والحياد الإيجابي.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'revolution_goals', 'أهداف الثورة الستة', 'تمثل أهداف 26 سبتمبر البوصلة الدائمة للدولة اليمنية ومكاسبها الوطنية الكبرى.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'الهدف الأول للثورة', 'ما هو الهدف الأول لثورة 26 سبتمبر؟', 'التحرر من الاستبداد والاستعمار ومخلفاتهما وإقامة حكم جمهوري عادل وإزالة الفوارق بين الطبقات.', 'الأساس لإسقاط النظام الإمامي الرجعي.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'في أي عام انطلقت ثورة 26 سبتمبر المجيدة في شمال الوطن؟', '["1962م", "1963م", "1967م", "1990م"]'::jsonb, '"1962م"'::jsonb, 'انطلقت ثورة 26 سبتمبر عام 1962م وأعلنت قيام الجمهورية العربية اليمنية.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# ثورة 26 سبتمبر 1962م الخالدة

## 1. أسباب قيام الثورة:
- التخلف والعزلة المفروضة على اليمن والجهل والفقر والمرض في ظل الحكم الإمامي.
- غياب العدالة والاستبداد السياسي ومصادرة الحريات.

## 2. اندلاع الثورة وأهدافها السامية:
انطلقت الثورة في صباح 26 سبتمبر 1962م في صنعاء بقيادة الضباط الأحرار، وأعلنت أهدافها الستة التاريخية:
1. التحرر من الاستبداد والاستعمار وإقامة حكم جمهوري عادل.
2. بناء جيش وطني قوي.
3. رفع المستوى الاقتصادي والاجتماعي.
4. إنشاء مجتمع ديمقراطي عادل.
5. العمل على تحقيق الوحدة الوطنية في نطاق الوحدة العربية.
6. احترام مواثيق الأمم المتحدة والحياد الإيجابي.', 'ثورة 26 سبتمبر, أهداف الثورة, النظام الجمهوري, الضباط الأحرار, 1962م', 1);

    -- Lesson 2: ثورة 14 أكتوبر 1963م والكفاح المسلح حتى الاستقلال (30 نوفمبر 1967م)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'ثورة 14 أكتوبر 1963م والكفاح المسلح حتى الاستقلال (30 نوفمبر 1967م)', 'أن يستعرض الطالب شرارة 14 أكتوبر من ردفان ودور الفدائيين في عدن حتى نيل الاستقلال الوطني.', '# ثورة 14 أكتوبر والاستقلال الوطني

## 1. انطلاق الشرارة:
انطلقت الثورة المسلحة في 14 أكتوبر 1963م من جبال ردفان الشماء بقيادة الشهيد البطل راجح بن غالب لبوزة، ضد الاحتلال البريطاني الذي جثم على عدن وجنوب الوطن منذ عام 1839م.

## 2. العمل الفدائي وجلاء المستعمر:
خاض ثوار الجبهة القومية وجبهة التحرير ملاحم فدائية بطولية في شوارع عدن وكريتر والشيخ عثمان، مما أجبر بريطانيا على الانسحاب وتوقيع اتفاقية الاستقلال، ليرتفع علم الاستقلال في **30 نوفمبر 1967م** بعد 129 عاماً من الاحتلال.', 2, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'martyrs', 'شهداء ردفان وعدن', 'قدم الشعب اليمني قوافل من الشهداء في سبيل التحرر وطرد القواعد العسكرية الأجنبية.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'قائد الشرارة الأولى', 'من هو مفجر شرارة ثورة 14 أكتوبر الخالدة في جبال ردفان؟', 'الشهيد راجح بن غالب لبوزة.', 'استشهد في أول معركة ضد القوات الاستعمارية البريطانية.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'في أي تاريخ نال جنوب الوطن استقلاله التام وجلاء آخر جندي بريطاني عن عدن؟', '["30 نوفمبر 1967م", "14 أكتوبر 1963م", "26 سبتمبر 1962م", "22 مايو 1990م"]'::jsonb, '"30 نوفمبر 1967م"'::jsonb, 'يوم الجلاء الوطني والاستقلال المجيد في 30 نوفمبر 1967م.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# ثورة 14 أكتوبر والاستقلال الوطني

## 1. انطلاق الشرارة:
انطلقت الثورة المسلحة في 14 أكتوبر 1963م من جبال ردفان الشماء بقيادة الشهيد البطل راجح بن غالب لبوزة، ضد الاحتلال البريطاني الذي جثم على عدن وجنوب الوطن منذ عام 1839م.

## 2. العمل الفدائي وجلاء المستعمر:
خاض ثوار الجبهة القومية وجبهة التحرير ملاحم فدائية بطولية في شوارع عدن وكريتر والشيخ عثمان، مما أجبر بريطانيا على الانسحاب وتوقيع اتفاقية الاستقلال، ليرتفع علم الاستقلال في **30 نوفمبر 1967م** بعد 129 عاماً من الاحتلال.', 'ثورة 14 أكتوبر, ردفان, راجح لبوزة, الاستقلال الوطني, 30 نوفمبر 1967م', 1);

    -- Unit 4: الوحدة الرابعة: مسيرة التحرر وإعادة تحقيق الوحدة اليمنية (22 مايو 1990م)
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'الوحدة الرابعة: مسيرة التحرر وإعادة تحقيق الوحدة اليمنية (22 مايو 1990م)', 'واحدية الثورة اليمنية والخطوات التاريخية نحو إعادة تحقيق الوحدة اليمنية المباركة.', 4, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: إعادة تحقيق الوحدة اليمنية المباركة (22 مايو 1990م)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'إعادة تحقيق الوحدة اليمنية المباركة (22 مايو 1990م)', 'أن يتعرف الطالب على مسار الحوار والاتفاقيات التاريخية التي توجت برفع علم الجمهورية اليمنية في عدن.', '# الوحدة اليمنية المباركة (22 مايو 1990م)

## 1. حتمية الوحدة اليمنية:
ظل الشعب اليمني شعباً واحداً تجمعه الهوية والتاريخ واللغة والدين والمصير المشترك رغم محاولات الاستعمار والإمامة تكريس التجزئة والتشطير.

## 2. إعلان الجمهورية اليمنية:
في يوم تاريخي مشهود في **22 مايو 1990م**، أُعلن في مدينة عدن الباسلة إعادة تحقيق الوحدة اليمنية وقيام **الجمهورية اليمنية**، وارتفع العلم اليمني ذو الألوان الثلاثة (الأحمر والأبيض والأسود) ليرمز إلى التحرر والسلام ووحدة الشعب والأرض.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'unity', 'الوحدة اليمنية إنجاز قومي', 'تعتبر الوحدة اليمنية نقطة الضوء المضيئة في التاريخ العربي المعاصر كأول وحدة اندماجية ناجحة.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تاريخ الوحدة', 'في أي مدينة ورُفع علم الجمهورية اليمنية الموحدة في 22 مايو 1990م؟', 'في مدينة عدن العاصمة الاقتصادية والتجارية لليمن.', 'تتويجاً لنضال أجيال الشعب اليمني شمالاً وجنوباً.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'في أي تاريخ أعيد تحقيق الوحدة اليمنية المباركة وإعلان قيام الجمهورية اليمنية؟', '["22 مايو 1990م", "30 نوفمبر 1967م", "26 سبتمبر 1962م", "14 أكتوبر 1963م"]'::jsonb, '"22 مايو 1990م"'::jsonb, '22 مايو 1990م هو العيد الوطني للجمهورية اليمنية وإعادة تحقيق الوحدة.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# الوحدة اليمنية المباركة (22 مايو 1990م)

## 1. حتمية الوحدة اليمنية:
ظل الشعب اليمني شعباً واحداً تجمعه الهوية والتاريخ واللغة والدين والمصير المشترك رغم محاولات الاستعمار والإمامة تكريس التجزئة والتشطير.

## 2. إعلان الجمهورية اليمنية:
في يوم تاريخي مشهود في **22 مايو 1990م**، أُعلن في مدينة عدن الباسلة إعادة تحقيق الوحدة اليمنية وقيام **الجمهورية اليمنية**، وارتفع العلم اليمني ذو الألوان الثلاثة (الأحمر والأبيض والأسود) ليرمز إلى التحرر والسلام ووحدة الشعب والأرض.', 'الوحدة اليمنية, 22 مايو 1990م, عدن, الجمهورية اليمنية, واحدية الثورة', 1);

    -- =======================================================================
    -- SUBJECT: الجغرافيا (geography)
    -- =======================================================================
    SELECT id INTO v_subj_id FROM subjects WHERE code = 'geography';
    IF v_subj_id IS NULL THEN
        RAISE EXCEPTION 'Subject geography not found in subjects table.';
    END IF;
    -- Upsert grade_subjects
    INSERT INTO grade_subjects (grade_id, subject_id)
    VALUES (v_grade_id, v_subj_id)
    ON CONFLICT (grade_id, subject_id) DO UPDATE SET grade_id = EXCLUDED.grade_id
    RETURNING id INTO v_gs_id;

    -- Part 1: الجغرافيا - الجزء الأول (الفصل الدراسي الأول)
    INSERT INTO parts (grade_subject_id, part_number, title)
    VALUES (v_gs_id, 1, 'الجغرافيا - الجزء الأول (الفصل الدراسي الأول)')
    ON CONFLICT (grade_subject_id, part_number) DO UPDATE SET title = EXCLUDED.title
    RETURNING id INTO v_part_id;

    -- Register primary document: geography_9.pdf
    SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'كتب_الصف_التاسع/geography_9.pdf' AND part_id = v_part_id;
    IF v_doc_id IS NULL THEN
        INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
        VALUES (v_grade_id, v_subj_id, v_part_id, 'كتاب الجغرافيا - الجزء الأول (الفصل الدراسي الأول)', 'كتب_الصف_التاسع/geography_9.pdf', true)
        RETURNING id INTO v_doc_id;
    ELSE
        UPDATE curriculum_documents SET title = 'كتاب الجغرافيا - الجزء الأول (الفصل الدراسي الأول)', processed = true WHERE id = v_doc_id;
    END IF;

    -- Unit 1: الوحدة الأولى: موقع اليمن وتضاريسه وموارده الطبيعية
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'الوحدة الأولى: موقع اليمن وتضاريسه وموارده الطبيعية', 'الموقع الجغرافي والاستراتيجي لليمن وأهميته، والأقاليم التضاريسية والجزر اليمنية.', 1, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: الموقع الجغرافي وأهميته الاستراتيجية ومضيق باب المندب
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الموقع الجغرافي وأهميته الاستراتيجية ومضيق باب المندب', 'أن يحدد الطالب موقع اليمن الفلكي والجغرافي وأهمية إشرافه على مضيق باب المندب وطرق الملاحة الدولية.', '# الموقع الجغرافي لليمن وأهميته الاستراتيجية

## 1. الموقع الجغرافي:
تقع الجمهورية اليمنية في الركن الجنوبي الغربي من شبه الجزيرة العربية، ويحدها من الشمال المملكة العربية السعودية، ومن الشرق سلطنة عمان، ومن الجنوب البحر العربي وخليج عدن، ومن الغرب البحر الأحمر.

## 2. الأهمية الاستراتيجية:
- تتحكم اليمن في **مضيق باب المندب**، وهو أحد أهم المضايق المائية الاستراتيجية في العالم التي تربط بين المحيط الهندي والبحر الأبيض المتوسط عبر قناة السويس.
- تمتلك سواحل طويلة تمتد لأكثر من 2500 كيلومتر غنية بالموارد الطبيعية والموانئ الحيوية كعدن والحديدة والمكلا ونشطون.
- تحظى اليمن بموقع يربط بين قارات العالم القديم الثلاث (آسيا وإفريقيا وأوروبا).', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'geography', 'مضيق باب المندب', 'يعبر من خلاله نسبة كبرى من تجارة النفط العالمية وحاويات البضائع الدولية بين الشرق والغرب.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تحديد الأهمية', 'ما الممر المائي الدولي الذي تشرف عليه الجمهورية اليمنية وتتحكم في بوابته الجنوبية؟', 'مضيق باب المندب.', 'يربط البحر الأحمر بخليج عدن والبحر العربي.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'أي من المسطحات المائية التالية يحد الجمهورية اليمنية من جهة الغرب؟', '["البحر الأحمر", "الخليج العربي", "المحيط الأطلسي", "البحر الأبيض المتوسط"]'::jsonb, '"البحر الأحمر"'::jsonb, 'يحد اليمن من الغرب البحر الأحمر ومن الجنوب البحر العربي وخليج عدن.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# الموقع الجغرافي لليمن وأهميته الاستراتيجية

## 1. الموقع الجغرافي:
تقع الجمهورية اليمنية في الركن الجنوبي الغربي من شبه الجزيرة العربية، ويحدها من الشمال المملكة العربية السعودية، ومن الشرق سلطنة عمان، ومن الجنوب البحر العربي وخليج عدن، ومن الغرب البحر الأحمر.

## 2. الأهمية الاستراتيجية:
- تتحكم اليمن في **مضيق باب المندب**، وهو أحد أهم المضايق المائية الاستراتيجية في العالم التي تربط بين المحيط الهندي والبحر الأبيض المتوسط عبر قناة السويس.
- تمتلك سواحل طويلة تمتد لأكثر من 2500 كيلومتر غنية بالموارد الطبيعية والموانئ الحيوية كعدن والحديدة والمكلا ونشطون.
- تحظى اليمن بموقع يربط بين قارات العالم القديم الثلاث (آسيا وإفريقيا وأوروبا).', 'جغرافيا اليمن, مضيق باب المندب, البحر الأحمر, خليج عدن, الموقع الاستراتيجي', 1);

    -- Lesson 2: الأقاليم التضاريسية الكبرى والجزر اليمنية (سقطرى)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الأقاليم التضاريسية الكبرى والجزر اليمنية (سقطرى)', 'أن يصنف الطالب الأقاليم التضاريسية اليمنية ويتعرف على خصائص أرخبيل سقطرى البيئية الفريدة.', '# تضاريس اليمن وأرخبيل سقطرى

## 1. الأقاليم التضاريسية في اليمن:
1. **إقليم السهول الساحلية:** سهول تهامة على البحر الأحمر وسهول بحر العرب وأبين وتبن.
2. **إقليم المرتفعات الجبلية:** أعلى قمم شبه الجزيرة العربية (قمة جبل النبي شعيب 3666 متراً فوق سطح البحر).
3. **إقليم الهضاب الشرقية:** هضبة حضرموت والمهرة وشبوة.
4. **إقليم الصحراء (الربع الخالي):** رمال رملة السبعتين وصحراء الربع الخالي.

## 2. أرخبيل سقطرى جوهرة التنوع الحيوي:
- يقع في المحيط الهندي وقبالة خليج عدن.
- يصنف ضمن مواقع التراث العالمي الطبيعي لليونسكو بسبب تنوعه الحيوي الفريد.
- موطن لأندر الأشجار والنباتات والطيور في العالم، مثل **شجرة دم الأخوين** (شجرة دم التنين) التي لا توجد في أي مكان آخر على وجه الأرض.', 2, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'ecology', 'شجرة دم الأخوين', 'شجرة فريدة تأخذ شكل المظلة وتفرز مادة صمغية حمراء دوائية استخدمت منذ آلاف السنين في الطب والطلاء.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'أعلى قمة جبلية', 'ما هي أعلى قمة جبلية في اليمن وشبه الجزيرة العربية؟ وكم يبلغ ارتفاعها تقريباً؟', 'قمة جبل النبي شعيب في محافظة صنعاء بارتفاع يقارب 3666 متراً.', 'أعلى نقطة تضاريسية في شبه الجزيرة العربية وبلاد الشام.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما الجزيرة اليمنية الشهيرة المصنفة عالمياً باحتوائها على شجرة دم الأخوين النادرة؟', '["جزيرة سقطرى", "جزيرة كمران", "جزيرة ميون", "جزيرة حنيش"]'::jsonb, '"جزيرة سقطرى"'::jsonb, 'سقطرى تعد من أهم المحميات الطبيعية العالمية وشجرة دم الأخوين رمزها الفريد.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# تضاريس اليمن وأرخبيل سقطرى

## 1. الأقاليم التضاريسية في اليمن:
1. **إقليم السهول الساحلية:** سهول تهامة على البحر الأحمر وسهول بحر العرب وأبين وتبن.
2. **إقليم المرتفعات الجبلية:** أعلى قمم شبه الجزيرة العربية (قمة جبل النبي شعيب 3666 متراً فوق سطح البحر).
3. **إقليم الهضاب الشرقية:** هضبة حضرموت والمهرة وشبوة.
4. **إقليم الصحراء (الربع الخالي):** رمال رملة السبعتين وصحراء الربع الخالي.

## 2. أرخبيل سقطرى جوهرة التنوع الحيوي:
- يقع في المحيط الهندي وقبالة خليج عدن.
- يصنف ضمن مواقع التراث العالمي الطبيعي لليونسكو بسبب تنوعه الحيوي الفريد.
- موطن لأندر الأشجار والنباتات والطيور في العالم، مثل **شجرة دم الأخوين** (شجرة دم التنين) التي لا توجد في أي مكان آخر على وجه الأرض.', 'جبل النبي شعيب, سقطرى, شجرة دم الأخوين, تضاريس اليمن, سهول تهامة', 1);

    -- Unit 2: الوحدة الثانية: المناخ والموارد المائية في اليمن
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'الوحدة الثانية: المناخ والموارد المائية في اليمن', 'عناصر المناخ اليمني، تباين الأمطار، مصادر المياه الجوفية والسطحية، وسدود اليمن التاريخية والحديثة.', 2, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: عناصر المناخ وتوزيع الأمطار والموارد المائية في اليمن
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'عناصر المناخ وتوزيع الأمطار والموارد المائية في اليمن', 'أن يفسر الطالب تباين درجات الحرارة والأمطار في اليمن وأهمية السدود والحصاد المائي.', '# مناخ اليمن والموارد المائية

## 1. العوامل المؤثرة في مناخ اليمن:
- الموقع الفلكي المداري الحار.
- الارتفاع وتنوع التضاريس (حيث تنخفض الحرارة درجة واحدة مئوية كلما ارتفعنا 150 متراً).
- القرب والبعد من المسطحات المائية وهبوب الرياح الموسمية الصيفية الرطبة الممطرة.

## 2. الموارد المائية:
- مياه الأمطار: تسقط صيفاً وربيعاً في المرتفعات الجبلية.
- المياه السطحية (السيول والغيول): تتدفق في الأودية الكبرى مثل وادي تبن، وادي بنا، وادي سردد، وادي زبيد، ووادي حضرموت.
- المياه الجوفية وأهمية بناء السدود والحواجز المائية لتغذية الآبار ومنع انجراف التربة.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'hydrology', 'سدود الحصاد المائي', 'تمثل السدود مثل سد مأرب التاريخي والمعاصر شريان الحياة الزراعية في اليمن.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تأثير الارتفاع', 'لماذا يسود صنعاء مناخ معتدل صيفاً وبارد شتاءً رغم وقوعها في النطاق المداري؟', 'بسبب ارتفاعها الكبير عن مستوى سطح البحر (حوالي 2200 إلى 2400 متر).', 'الارتفاع التضاريسي يخفف درجات الحرارة.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'في أي فصل تسقط معظم الأمطار الغزيرة على المرتفعات الجبلية في اليمن؟', '["فصل الصيف", "فصل الشتاء", "فصل الخريف فقط", "لا تسقط أمطار"]'::jsonb, '"فصل الصيف"'::jsonb, 'تسقط أمطار اليمن بشكل رئيسي في الصيف بفعل الرياح الموسمية الجنوبية الغربية الرطبة.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# مناخ اليمن والموارد المائية

## 1. العوامل المؤثرة في مناخ اليمن:
- الموقع الفلكي المداري الحار.
- الارتفاع وتنوع التضاريس (حيث تنخفض الحرارة درجة واحدة مئوية كلما ارتفعنا 150 متراً).
- القرب والبعد من المسطحات المائية وهبوب الرياح الموسمية الصيفية الرطبة الممطرة.

## 2. الموارد المائية:
- مياه الأمطار: تسقط صيفاً وربيعاً في المرتفعات الجبلية.
- المياه السطحية (السيول والغيول): تتدفق في الأودية الكبرى مثل وادي تبن، وادي بنا، وادي سردد، وادي زبيد، ووادي حضرموت.
- المياه الجوفية وأهمية بناء السدود والحواجز المائية لتغذية الآبار ومنع انجراف التربة.', 'مناخ اليمن, الأمطار الموسمية, وادي حضرموت, وادي زبيد, سدود اليمن, الموارد المائية', 1);

    -- Part 2: الجغرافيا - الجزء الثاني (الفصل الدراسي الثاني)
    INSERT INTO parts (grade_subject_id, part_number, title)
    VALUES (v_gs_id, 2, 'الجغرافيا - الجزء الثاني (الفصل الدراسي الثاني)')
    ON CONFLICT (grade_subject_id, part_number) DO UPDATE SET title = EXCLUDED.title
    RETURNING id INTO v_part_id;

    -- Register primary document: geography_9.pdf
    SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'كتب_الصف_التاسع/geography_9.pdf' AND part_id = v_part_id;
    IF v_doc_id IS NULL THEN
        INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
        VALUES (v_grade_id, v_subj_id, v_part_id, 'كتاب الجغرافيا - الجزء الثاني (الفصل الدراسي الثاني)', 'كتب_الصف_التاسع/geography_9.pdf', true)
        RETURNING id INTO v_doc_id;
    ELSE
        UPDATE curriculum_documents SET title = 'كتاب الجغرافيا - الجزء الثاني (الفصل الدراسي الثاني)', processed = true WHERE id = v_doc_id;
    END IF;

    -- Unit 3: الوحدة الثالثة: السكان والأنشطة الاقتصادية في اليمن
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'الوحدة الثالثة: السكان والأنشطة الاقتصادية في اليمن', 'النمو السكاني وتوزيعه، الإنتاج الزراعي والمدرجات الجبلية، الثروة الحيوانية والسمكية.', 3, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: سكان اليمن وتوزيعهم الجغرافي والنشاط الزراعي
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'سكان اليمن وتوزيعهم الجغرافي والنشاط الزراعي', 'أن يحلل الطالب توزيع الكثافة السكانية في اليمن وأهم المحاصيل الزراعية (الحبوب، البن، الفواكه).', '# سكان اليمن والزراعة

## 1. التوزيع السكاني والكثافة:
- يتركز معظم سكان اليمن في المرتفعات الجبلية الغربية والوسطى (إب، تعز، صنعاء، ذمار) لاعتدال المناخ ووفرة الأمطار وخصوبة التربة.
- تقل الكثافة في المناطق الصحراوية والهضاب الشرقية.

## 2. النشاط الزراعي:
- تعتبر الزراعة النشاط الرئيسي لغالبية سكان الريف اليمني.
- **أهم المحاصيل:**
  - الحبوب الغذائية: الذرة الرفيعة والقمح والشعير.
  - البن اليمني الشهير عالمياً (بن مطري، حرازي، يافعي).
  - الفواكه والخضروات: العنب الصنعاني، الرمان الصعدي، المانجو التهامي، والتمور.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'economy', 'البن اليمني (الموكا)', 'ارتبط اسم قهوة الموكا عالمياً بميناء المخا اليمني التاريخي الذي صدّر أجود أنواع البن للعالم.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'شهرة البن اليمني', 'ما الميناء اليمني التاريخي الذي اشتهرت قهوة الموكا العالمية باسمه؟', 'ميناء المخا (Mocha) على البحر الأحمر.', 'مركز تصدير البن اليمني الأصيل.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'أين تتركز أعلى كثافة سكانية في الجمهورية اليمنية؟', '["المرتفعات الجبلية الغربية والوسطى", "صحراء الربع الخالي", "رمال السبعتين", "الهضاب الشرقية"]'::jsonb, '"المرتفعات الجبلية الغربية والوسطى"'::jsonb, 'لوفرة الأمطار واعتدال المناخ وصلاحية الأراضي للزراعة في إب وتعز وصنعاء.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# سكان اليمن والزراعة

## 1. التوزيع السكاني والكثافة:
- يتركز معظم سكان اليمن في المرتفعات الجبلية الغربية والوسطى (إب، تعز، صنعاء، ذمار) لاعتدال المناخ ووفرة الأمطار وخصوبة التربة.
- تقل الكثافة في المناطق الصحراوية والهضاب الشرقية.

## 2. النشاط الزراعي:
- تعتبر الزراعة النشاط الرئيسي لغالبية سكان الريف اليمني.
- **أهم المحاصيل:**
  - الحبوب الغذائية: الذرة الرفيعة والقمح والشعير.
  - البن اليمني الشهير عالمياً (بن مطري، حرازي، يافعي).
  - الفواكه والخضروات: العنب الصنعاني، الرمان الصعدي، المانجو التهامي، والتمور.', 'سكان اليمن, البن اليمني, ميناء المخا, المدرجات الزراعية, التوزيع السكاني', 1);

    -- Lesson 2: الثروة السمكية والحيوانية في اليمن
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الثروة السمكية والحيوانية في اليمن', 'أن يتعرف الطالب على غنى السواحل اليمنية بالأحياء البحرية وأهمية صيد الأسماك كرافد اقتصادي.', '# الثروة السمكية والحيوانية

## 1. الثروة السمكية:
- تمتلك اليمن شريطاً ساحلياً يزيد عن 2500 كم يطل على البحر الأحمر وبحر العرب والمحيط الهندي.
- مياه اليمن غنية بأكثر من 350 نوعاً من الأسماك والأحياء البحرية ذات القيمة العالية (الجمبري، الشروخ، التونة/الثمد، السردين، الديراك).
- يشكل الصيد البحري مصدر دخل أساسي لآلاف الأسر في المحافظات الساحلية كحضرموت والمهرة والحديدة وعدن.

## 2. الثروة الحيوانية:
تربية الأغنام والماعز والأبقار والإبل في السهول والمراعي الجبلية.', 2, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'marine', 'موانئ الصيد', 'يمثل خليج عدن وبحر العرب منطقة غنية بالتيارات الصاعدة المغذية للأسماك.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'أهم أنواع الأسماك', 'اذكر اثنين من أشهر أنواع الأسماك ذات القيمة الاقتصادية العالية في مياه اليمن.', 'سمك التونة (الثمد)، وسمك الديراك (الكنعد)، والجمبري.', 'تعد من أهم الصادرات السمكية اليمنية.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'كم يبلغ طول السواحل البحرية للجمهورية اليمنية تقريباً؟', '["أكثر من 2500 كيلومتر", "500 كيلومتر", "1000 كيلومتر", "150 كيلومتر"]'::jsonb, '"أكثر من 2500 كيلومتر"'::jsonb, 'تمتد سواحل اليمن على البحرين الأحمر والعربي بطول يزيد عن 2500 كم.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# الثروة السمكية والحيوانية

## 1. الثروة السمكية:
- تمتلك اليمن شريطاً ساحلياً يزيد عن 2500 كم يطل على البحر الأحمر وبحر العرب والمحيط الهندي.
- مياه اليمن غنية بأكثر من 350 نوعاً من الأسماك والأحياء البحرية ذات القيمة العالية (الجمبري، الشروخ، التونة/الثمد، السردين، الديراك).
- يشكل الصيد البحري مصدر دخل أساسي لآلاف الأسر في المحافظات الساحلية كحضرموت والمهرة والحديدة وعدن.

## 2. الثروة الحيوانية:
تربية الأغنام والماعز والأبقار والإبل في السهول والمراعي الجبلية.', 'الثروة السمكية في اليمن, خليج عدن, أسماك التونة, السواحل اليمنية, الجمبري', 1);

    -- Unit 4: الوحدة الرابعة: الثروة المعدنية والبيئة والتنمية المستدامة
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'الوحدة الرابعة: الثروة المعدنية والبيئة والتنمية المستدامة', 'النفط والغاز الطبيعي، المعادن والصناعة، المشكلات البيئية (التصحر وشحة المياه) وحماية البيئة.', 4, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: النفط والغاز والمعادن والمشكلات البيئية في اليمن
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'النفط والغاز والمعادن والمشكلات البيئية في اليمن', 'أن يتعرف الطالب على مناطق إنتاج النفط والغاز، والتحديات البيئية كالجفاف والتصحر وسبل التنمية المستدامة.', '# الثروة المعدنية وحماية البيئة

## 1. النفط والغاز والمعادن:
- حقول النفط والغاز في أحواض مأرب-الجوف (حوض مأرب)، وشبوة، والمسيلة بحضرموت.
- ميناء بلحاف لتصدير الغاز الطبيعي المسال (LNG)، وميناء رأس عيسى والضبة لتصدير النفط الخام.
- خامات المعادن: الذهب، الحديد، التيتانيوم، الحجر الجيري والجبس وخامات الإسمنت والرخام الصنعاني والتعزي.

## 2. المشكلات البيئية وسبل حلها:
- **شحة المياه:** هبوط مناسيب المياه الجوفية نتيجة الحفر العشوائي واستنزاف القات.
- **التصحر وانجراف التربة:** بفعل الرياح والرعي الجائر والسيول الجارفة.
- **الحلول:** التوسع في السدود، الطاقة الشمسية المتجددة، والتشجير ومكافحة التلوث.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'sustainability', 'التنمية المستدامة', 'الحفاظ على المياه للأجيال القادمة واجب وطني وأخلاقي ملح.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حقول النفط', 'أين تقع أهم أحواض إنتاج النفط والغاز في الجمهورية اليمنية؟', 'في مأرب (حوض مأرب الجوف)، والمسيلة بمحافظة حضرموت، وشبوة.', 'الروافد الأساسية للطاقة والإيرادات.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما أهم ميناء يمني مخصص لتصدير الغاز الطبيعي المسال (LNG) على بحر العرب؟', '["ميناء بلحاف (شبوة)", "ميناء الحديدة", "ميناء المخا", "ميناء الصليف"]'::jsonb, '"ميناء بلحاف (شبوة)"'::jsonb, 'ميناء بلحاف في شبوة مجهز بمنشآت إسالة وتصدير الغاز الطبيعي المسال.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# الثروة المعدنية وحماية البيئة

## 1. النفط والغاز والمعادن:
- حقول النفط والغاز في أحواض مأرب-الجوف (حوض مأرب)، وشبوة، والمسيلة بحضرموت.
- ميناء بلحاف لتصدير الغاز الطبيعي المسال (LNG)، وميناء رأس عيسى والضبة لتصدير النفط الخام.
- خامات المعادن: الذهب، الحديد، التيتانيوم، الحجر الجيري والجبس وخامات الإسمنت والرخام الصنعاني والتعزي.

## 2. المشكلات البيئية وسبل حلها:
- **شحة المياه:** هبوط مناسيب المياه الجوفية نتيجة الحفر العشوائي واستنزاف القات.
- **التصحر وانجراف التربة:** بفعل الرياح والرعي الجائر والسيول الجارفة.
- **الحلول:** التوسع في السدود، الطاقة الشمسية المتجددة، والتشجير ومكافحة التلوث.', 'النفط والغاز, حوض المسيلة, ميناء بلحاف, شحة المياه, التصحر في اليمن, الطاقة المتجددة', 1);

    -- =======================================================================
    -- SUBJECT: التربية الوطنية (national_edu)
    -- =======================================================================
    SELECT id INTO v_subj_id FROM subjects WHERE code = 'national_edu';
    IF v_subj_id IS NULL THEN
        RAISE EXCEPTION 'Subject national_edu not found in subjects table.';
    END IF;
    -- Upsert grade_subjects
    INSERT INTO grade_subjects (grade_id, subject_id)
    VALUES (v_grade_id, v_subj_id)
    ON CONFLICT (grade_id, subject_id) DO UPDATE SET grade_id = EXCLUDED.grade_id
    RETURNING id INTO v_gs_id;

    -- Part 1: التربية الوطنية - الجزء الأول (الفصل الدراسي الأول)
    INSERT INTO parts (grade_subject_id, part_number, title)
    VALUES (v_gs_id, 1, 'التربية الوطنية - الجزء الأول (الفصل الدراسي الأول)')
    ON CONFLICT (grade_subject_id, part_number) DO UPDATE SET title = EXCLUDED.title
    RETURNING id INTO v_part_id;

    -- Register primary document: national_education_9.pdf
    SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'كتب_الصف_التاسع/national_education_9.pdf' AND part_id = v_part_id;
    IF v_doc_id IS NULL THEN
        INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
        VALUES (v_grade_id, v_subj_id, v_part_id, 'كتاب التربية الوطنية - الجزء الأول (الفصل الدراسي الأول)', 'كتب_الصف_التاسع/national_education_9.pdf', true)
        RETURNING id INTO v_doc_id;
    ELSE
        UPDATE curriculum_documents SET title = 'كتاب التربية الوطنية - الجزء الأول (الفصل الدراسي الأول)', processed = true WHERE id = v_doc_id;
    END IF;

    -- Unit 1: الوحدة الأولى: مرحلة الشباب وعقل الإنسان وجسمه
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'الوحدة الأولى: مرحلة الشباب وعقل الإنسان وجسمه', 'مرحلة الشباب ومكانتها في بناء المجتمع، العقل السليم في الجسم السليم، والعادات الصحية.', 1, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: مرحلة الشباب والمسؤولية المجتمعية
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'مرحلة الشباب والمسؤولية المجتمعية', 'أن يتعرف الطالب على خصائص مرحلة الشباب وأهمية استثمار الطاقات في بناء الوطن وخدمة المجتمع.', '# مرحلة الشباب والمسؤولية المجتمعية

## 1. مفهوم مرحلة الشباب:
مرحلة الشباب هي أخصب مراحل العمر عطاءً وحيوية وقوة بدنية وفكرية. الشباب هم عماد التنمية وسياج الوطن المنيع.

## 2. واجبات الشاب نحو مجتمعه:
- التسلح بالعلم النافع والمعرفة الحديثة.
- ممارسة العمل التطوعي وخدمة الفئات المحتاجة.
- المحافظة على الممتلكات العامة والمرافق الوطنية.
- التمسك بالقيم الأخلاقية والهوية الإيمانية والوطنية.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'civics', 'طاقات الشباب', 'الاستثمار في تدريب وتأهيل الشباب هو العامل الحاسم في نهضة الأوطان ومواجهة التحديات الاقتصادية.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'المبادرة الشبابية', 'اذكر مثالاً لمبادرة تطوعية يستطيع طلاب الصف التاسع تنفيذها في مدرستهم.', 'حملة تشجير ونظافة للمدرسة والمقصف، أو تنظيم دوري رياضي وثقافي ينمي روح التعاون.', 'العمل الجماعي يغرس المسؤولية المجتمعية.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما أهم ما يميز مرحلة الشباب في حياة الإنسان؟', '["طاقة العطاء والقدرة على التغيير والبناء", "التواكل والكسل", "الاعتماد الكلي على الآخرين", "العزلة عن المجتمع"]'::jsonb, '"طاقة العطاء والقدرة على التغيير والبناء"'::jsonb, 'الشباب هم طاقة المجتمع الحيوية ومحرك نهضته.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# مرحلة الشباب والمسؤولية المجتمعية

## 1. مفهوم مرحلة الشباب:
مرحلة الشباب هي أخصب مراحل العمر عطاءً وحيوية وقوة بدنية وفكرية. الشباب هم عماد التنمية وسياج الوطن المنيع.

## 2. واجبات الشاب نحو مجتمعه:
- التسلح بالعلم النافع والمعرفة الحديثة.
- ممارسة العمل التطوعي وخدمة الفئات المحتاجة.
- المحافظة على الممتلكات العامة والمرافق الوطنية.
- التمسك بالقيم الأخلاقية والهوية الإيمانية والوطنية.', 'التربية الوطنية, مرحلة الشباب, المسؤولية المجتمعية, العمل التطوعي', 1);

    -- Lesson 2: عقل الإنسان وجسمه والعادات الصحية وطرق معالجتها
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'عقل الإنسان وجسمه والعادات الصحية وطرق معالجتها', 'أن يدرك الطالب أهمية الحفاظ على سلامة العقل والبدن والابتعاد عن العادات الضارة.', '# عقل الإنسان وجسمه والعادات الصحية

## 1. تكريم الإنسان بالعقل:
ميز الله الإنسان بالعقل وجعله مناط التكليف والمسؤولية، وأمر بالمحافظة على الضرورات الخمس: الدين، النفس، العقل، النسل، والمال.

## 2. العادات غير الصحية وأضرارها:
- تعاطي الشمة والتبغ والتدخين والقات.
- السهر المفرط وتناول الأغذية غير الصحية والمشروبات الضارة.
- إهدار ساعات الشباب الثمينة في مجالس القات بدلاً من القراءة والرياضة والإنتاج.', 2, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'health', 'العقل السليم في الجسم السليم', 'ممارسة الرياضة والنوم الكافي والتغذية المتوازنة ركائز النمو العقلي والجسدي.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'أضرار الشمة والتدخين', 'ما هي الأضرار الصحية المباشرة لتعاطي الشمة والتدخين على الفم والجسم؟', 'سرطانات اللثة والفم واللسان، أمراض القلب وتصلب الشرايين، والتهاب الجهاز التنفسي.', 'مواد سامة تدمر الأنسجة والخلايا.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما النعمة الكبرى التي ميز الله بها الإنسان وجعلها مناط التكليف وحرم ما يفسدها؟', '["نعمة العقل", "القوة العضلية فقط", "كثرة المال", "الطول"]'::jsonb, '"نعمة العقل"'::jsonb, 'العقل أعظم نعم الله على الإنسان ويجب حفظه من المسكرات والمخدرات والمفترات.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# عقل الإنسان وجسمه والعادات الصحية

## 1. تكريم الإنسان بالعقل:
ميز الله الإنسان بالعقل وجعله مناط التكليف والمسؤولية، وأمر بالمحافظة على الضرورات الخمس: الدين، النفس، العقل، النسل، والمال.

## 2. العادات غير الصحية وأضرارها:
- تعاطي الشمة والتبغ والتدخين والقات.
- السهر المفرط وتناول الأغذية غير الصحية والمشروبات الضارة.
- إهدار ساعات الشباب الثمينة في مجالس القات بدلاً من القراءة والرياضة والإنتاج.', 'عقل الإنسان وجسمه, أضرار الشمة والتدخين, حفظ العقل, التربية الوطنية ج1', 1);

    -- Unit 2: الوحدة الثانية: التكافل الاجتماعي والتحديات الأسرية
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'الوحدة الثانية: التكافل الاجتماعي والتحديات الأسرية', 'التكافل الاجتماعي في المجتمع اليمني، مواجهة المغالاة في المهور، وحماية الأطفال من الاستغلال.', 2, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: ظاهرة المغالاة في المهور وعمل الأطفال فوق طاقتهم
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'ظاهرة المغالاة في المهور وعمل الأطفال فوق طاقتهم', 'أن يحلل الطالب أسباب المغالاة في المهور وسبل تيسير الزواج، ومخاطر تشغيل الأطفال.', '# المغالاة في المهور وعمل الأطفال

## 1. ظاهرة المغالاة في المهور:
- **المشكلة:** فرض طلبات مالية باهظة وتكاليف عرس مرهقة على الشباب المقبلين على الزواج.
- **الآثار السلبية:** عزوف الشباب عن الزواج، زيادة العنوسة، الديون المرهقة، وتأخر بناء الأسرة المستقرة.
- **الحل الإسلامي والوطني:** تيسير المهور والابتعاد عن الإسراف والتفاخر، وتوقيع وثائق التيسير المجتمعية.

## 2. حماية الأطفال من العمل الشاق:
- حظر تشغيل الأطفال في الأعمال الخطرة والمرهقة التي تحرمهم من التعليم.
- واجب الأسرة والدولة كفالة حق الطفل في التعليم والصحة والرعاية الكريمة.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'social_issues', 'تيسير المهور بركة', 'قال رسول الله ﷺ: «أَعْظَمُ النِّسَاءِ بَرَكَةً أَيْسَرُهُنَّ مَؤُونَةً».', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'علاج ظاهرة المهور', 'ما هي الخطوة المجتمعية الإيجابية التي اتخذتها عدة قبائل وقرى يمنية لتيسير زواج الشباب؟', 'صياغة وتوقيع وثائق قبلية واجتماعية تحدد مهوراً ميسرة وتمنع مظاهر الإسراف في الأعراس.', 'مبادرة مجتمعية تحمي الشباب وتعزز العفاف.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما النتيجة الاجتماعية الخطيرة المترتبة على ظاهرة المغالاة في المهور؟', '["عزوف الشباب عن الزواج وزيادة الأعباء والديون", "زيادة الترابط الأسري", "ازدهار الاقتصاد", "تشجيع الشباب على العلم"]'::jsonb, '"عزوف الشباب عن الزواج وزيادة الأعباء والديون"'::jsonb, 'المغالاة في المهور عائق كبير أمام تكوين الأسر واستقرار المجتمع.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# المغالاة في المهور وعمل الأطفال

## 1. ظاهرة المغالاة في المهور:
- **المشكلة:** فرض طلبات مالية باهظة وتكاليف عرس مرهقة على الشباب المقبلين على الزواج.
- **الآثار السلبية:** عزوف الشباب عن الزواج، زيادة العنوسة، الديون المرهقة، وتأخر بناء الأسرة المستقرة.
- **الحل الإسلامي والوطني:** تيسير المهور والابتعاد عن الإسراف والتفاخر، وتوقيع وثائق التيسير المجتمعية.

## 2. حماية الأطفال من العمل الشاق:
- حظر تشغيل الأطفال في الأعمال الخطرة والمرهقة التي تحرمهم من التعليم.
- واجب الأسرة والدولة كفالة حق الطفل في التعليم والصحة والرعاية الكريمة.', 'المغالاة في المهور, تيسير الزواج, عمل الأطفال, التكافل الاجتماعي, التربية الوطنية', 1);

    -- Part 2: التربية الوطنية - الجزء الثاني (الفصل الدراسي الثاني)
    INSERT INTO parts (grade_subject_id, part_number, title)
    VALUES (v_gs_id, 2, 'التربية الوطنية - الجزء الثاني (الفصل الدراسي الثاني)')
    ON CONFLICT (grade_subject_id, part_number) DO UPDATE SET title = EXCLUDED.title
    RETURNING id INTO v_part_id;

    -- Register primary document: national_education_9.pdf
    SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'كتب_الصف_التاسع/national_education_9.pdf' AND part_id = v_part_id;
    IF v_doc_id IS NULL THEN
        INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
        VALUES (v_grade_id, v_subj_id, v_part_id, 'كتاب التربية الوطنية - الجزء الثاني (الفصل الدراسي الثاني)', 'كتب_الصف_التاسع/national_education_9.pdf', true)
        RETURNING id INTO v_doc_id;
    ELSE
        UPDATE curriculum_documents SET title = 'كتاب التربية الوطنية - الجزء الثاني (الفصل الدراسي الثاني)', processed = true WHERE id = v_doc_id;
    END IF;

    -- Unit 3: الوحدة الثالثة: الهوية الوطنية والمواطنة والتكامل العربي الإسلامي
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'الوحدة الثالثة: الهوية الوطنية والمواطنة والتكامل العربي الإسلامي', 'الهوية الإيمانية واليمانية، حقوق المواطن وواجباته، الحفاظ على الممتلكات العامة، والتكامل العربي الإسلامي.', 3, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: الهوية الوطنية الإيمانية والمواطنة الصالحة
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الهوية الوطنية الإيمانية والمواطنة الصالحة', 'أن يدرك الطالب معالم الهوية الإيمانية واليمانية ومسؤوليات المواطن الصالح في حماية الممتلكات العامة.', '# الهوية الإيمانية والمواطنة الصالحة

## 1. معالم الهوية اليمنية:
- الهوية الإيمانية المستمدة من القرآن الكريم وسنة رسوله ﷺ.
- التاريخ الحضاري العريق والاعتزاز بالموروث القيمي النبيل (الكرم، الشجاعة، النجدة، ونصرة المظلوم).

## 2. واجبات المواطنة الصالحة:
- احترام الدستور والقوانين وحماية سيادة الوطن.
- الحفاظ على الممتلكات العامة (المدارس، المستشفيات، الحدائق، والمرافق الخدمية).
- نبذ النعرات المناطقية والمذهبية والتمسك بالوحدة الوطنية والنسيج الاجتماعي الواحد.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'identity', 'الإيمان يمان والحكمة يمانية', 'وسام شرف نبوي خالد يضع على عاتق كل يمني مسؤولية تمثيل هذه القيم في سلوكه اليومي.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حماية الممتلكات العامة', 'لماذا يعتبر الاعتداء على المدرسة أو المستشفى العام جريمة في حق كل المواطنين؟', 'لأنها ملك عام لجميع أفراد الشعب بُنيت بأموالهم لخدمتهم وخدمة أجيالهم.', 'المال العام أشد حرمة من المال الخاص.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما التصرف السليم للمواطن الصالح تجاه أثاث المدرسة ومرافقها العامة؟', '["الحفاظ عليها كأمانة وطنية لخدمة جميع الطلاب", "إهمالها وتركها", "الكتابة على الجدران", "تخريبها"]'::jsonb, '"الحفاظ عليها كأمانة وطنية لخدمة جميع الطلاب"'::jsonb, 'المحافظة على المرافق العامة واجب وطني وديني وأخلاقي.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# الهوية الإيمانية والمواطنة الصالحة

## 1. معالم الهوية اليمنية:
- الهوية الإيمانية المستمدة من القرآن الكريم وسنة رسوله ﷺ.
- التاريخ الحضاري العريق والاعتزاز بالموروث القيمي النبيل (الكرم، الشجاعة، النجدة، ونصرة المظلوم).

## 2. واجبات المواطنة الصالحة:
- احترام الدستور والقوانين وحماية سيادة الوطن.
- الحفاظ على الممتلكات العامة (المدارس، المستشفيات، الحدائق، والمرافق الخدمية).
- نبذ النعرات المناطقية والمذهبية والتمسك بالوحدة الوطنية والنسيج الاجتماعي الواحد.', 'الهوية الوطنية, الهوية الإيمانية, المواطنة الصالحة, الممتلكات العامة, التربية الوطنية ج2', 1);

    -- Unit 4: الوحدة الرابعة: مكافحة الفساد والرشوة والغش والاحتكار
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part_id, 'الوحدة الرابعة: مكافحة الفساد والرشوة والغش والاحتكار', 'أشكال الفساد وسبل مكافحة الرشوة والغش والاحتكار، وإرساء قيم النزاهة والعدالة وسيادة القانون.', 4, true)
    ON CONFLICT (part_id, sort_order) DO UPDATE SET title = EXCLUDED.title, description = EXCLUDED.description, is_published = true
    RETURNING id INTO v_unit_id;

    -- Lesson 1: مكافحة الرشوة والغش والاحتكار وترسيخ النزاهة
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'مكافحة الرشوة والغش والاحتكار وترسيخ النزاهة', 'أن يتعرف الطالب على خطورة الرشوة والغش والاحتكار على الاقتصاد والعدالة، وواجب كل مواطن في محاربة الفساد.', '# مكافحة الفساد: الرشوة، الغش، والاحتكار

## 1. جرائم الفساد وأضرارها:
- **الرشوة:** دفع مال لإحقاق باطل أو إبطال حق. قال رسول الله ﷺ: «لَعَنَ اللَّهُ الرَّاشِي وَالْمُرْتَشِي».
- **الغش:** في الامتحانات، وفي السلع والموازين ومواصفات المشاريع العامة («من غشنا فليس منا»).
- **الاحتكار:** حبس السلع الضرورية لرفع أسعارها واستغلال حاجة المواطنين.

## 2. وسائل مكافحة الفساد:
- الامتناع التام عن التعامل بالرشوة أو الغش.
- إبلاغ الجهات الرقابية والقضائية المختصة عن المخالفات.
- غرس ثقافة النزاهة والرقابة الذاتية والوازع الديني في المدارس والجامعات والمؤسسات.', 1, true)
    ON CONFLICT (unit_id, sort_order) DO UPDATE SET title = EXCLUDED.title, learning_objectives = EXCLUDED.learning_objectives, content = EXCLUDED.content, is_published = true
    RETURNING id INTO v_lesson_id;
    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'anti_corruption', 'النزاهة أساس النهضة', 'لا تبنى الدول إلا على أساس النزاهة وتكافؤ الفرص وسيادة القانون على الجميع.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'أثر الغش في الامتحانات', 'لماذا يعتبر الغش في الاختبارات المدرسية مدمراً لمستقبل الوطن؟', 'لأنه يخرج كوادر غير مؤهلة في الطب والهندسة والتعليم، مما يعرض أرواح الناس ومشاريع التنمية للخطر.', 'التعليم السليم ركيزة التقدم الحقيقي.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما الحديث النبوي الشريف الذي يبين الموقف الإسلامي الصارم من جريمة الرشوة؟', '["لعن الله الراشي والمرتشي", "الصلح سيد الأحكام", "لا ضرر ولا ضرار", "يسروا ولا تعسروا"]'::jsonb, '"لعن الله الراشي والمرتشي"'::jsonb, 'اللعن يدل على أن الرشوة من كبائر الذنوب لما فيها من إفساد الذمم وضياع الحقوق.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# مكافحة الفساد: الرشوة، الغش، والاحتكار

## 1. جرائم الفساد وأضرارها:
- **الرشوة:** دفع مال لإحقاق باطل أو إبطال حق. قال رسول الله ﷺ: «لَعَنَ اللَّهُ الرَّاشِي وَالْمُرْتَشِي».
- **الغش:** في الامتحانات، وفي السلع والموازين ومواصفات المشاريع العامة («من غشنا فليس منا»).
- **الاحتكار:** حبس السلع الضرورية لرفع أسعارها واستغلال حاجة المواطنين.

## 2. وسائل مكافحة الفساد:
- الامتناع التام عن التعامل بالرشوة أو الغش.
- إبلاغ الجهات الرقابية والقضائية المختصة عن المخالفات.
- غرس ثقافة النزاهة والرقابة الذاتية والوازع الديني في المدارس والجامعات والمؤسسات.', 'مكافحة الفساد, محاربة الرشوة, الغش في الامتحانات, الاحتكار, النزاهة, سيادة القانون', 1);

    RAISE NOTICE 'Grade 9 complete curriculum ingestion finished successfully!';
END $$;