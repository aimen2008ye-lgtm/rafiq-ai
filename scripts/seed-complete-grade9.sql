\encoding UTF8
BEGIN;

-- جلب grade_subject_id للصف التاسع مادة الرياضيات
DO $$
DECLARE
    v_grade_subject_id integer;
    v_part1_id integer;
    v_part2_id integer;
    v_unit_id integer;
    v_lesson_id integer;
BEGIN
    SELECT gs.id INTO v_grade_subject_id
    FROM grade_subjects gs
    JOIN grades g ON g.id = gs.grade_id
    JOIN subjects s ON s.id = gs.subject_id
    WHERE g.sort_order = 9 AND s.code = 'math';

    SELECT id INTO v_part1_id FROM parts WHERE grade_subject_id = v_grade_subject_id AND part_number = 1;
    SELECT id INTO v_part2_id FROM parts WHERE grade_subject_id = v_grade_subject_id AND part_number = 2;

    -- ==========================================
    -- الوحدة: المجموعات والعلاقات
    -- ==========================================
    SELECT id INTO v_unit_id FROM units WHERE part_id = v_part1_id AND sort_order = 1;
    IF v_unit_id IS NULL THEN
        INSERT INTO units (part_id, title, description, sort_order, is_published)
        VALUES (v_part1_id, 'المجموعات والعلاقات', 'دراسة التعبير عن المجموعات، العمليات على المجموعات (الفرق والمتممة)، العلاقات (المتعدية والتكافؤ)، والتطبيق والتطبيق الخطي ومجموعة الأعداد الحقيقية.', 1, true)
        RETURNING id INTO v_unit_id;
    ELSE
        UPDATE units SET title = 'المجموعات والعلاقات', description = 'دراسة التعبير عن المجموعات، العمليات على المجموعات (الفرق والمتممة)، العلاقات (المتعدية والتكافؤ)، والتطبيق والتطبيق الخطي ومجموعة الأعداد الحقيقية.', is_published = true WHERE id = v_unit_id;
    END IF;

    -- الدرس: مجموعة الفرق والمجموعة المتممة
    SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 2;
    IF v_lesson_id IS NULL THEN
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
        RETURNING id INTO v_lesson_id;
    ELSE
        UPDATE lessons SET title = 'مجموعة الفرق والمجموعة المتممة', learning_objectives = 'أن يتعرف الطالب على مفهوم فرق مجموعتين ومتممة مجموعة بالنسبة لمجموعة شاملة، وأن يمثل ذلك بأشكال فن، وأن يحل مسائل متنوعة عليها.', content = '# مجموعة الفرق والمجموعة المتممة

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
4. شَ = ∅ ، ∅َ = ش', is_published = true WHERE id = v_lesson_id;
    END IF;

    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'introduction', 'تمهيد لمفهوم الفرق بين مجموعتين', 'عندما نقارن بين مجموعتين، نحتاج أحياناً لمعرفة العناصر التي تنفرد بها إحدى المجموعتين دون الأخرى. هذا ما يعبر عنه رياضياً بالفرق.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'explanation', 'تعريف مجموعة الفرق وخصائصها', 'س - ص تعني استبعاد عناصر ص المشتركة من س. إذا لم تكن هناك عناصر مشتركة، فإن س - ص = س.', 2, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'explanation', 'تعريف المجموعة المتممة بالنسبة للمجموعة الشاملة', 'المتممة هي كل ما يحتاجه س ليكتمل ويصبح مساوياً للمجموعة الشاملة ش.', 3, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'summary', 'خلاصة الدرس', 'س - ص = {العناصر الموجودة في س فقط}. ومتممة س (سَ) = ش - س. ودائماً س ∩ سَ = ∅.', 4, true);
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'حساب س - ص و ص - س', 'إذا كانت س = {أ، ب، ج، د} ، ص = {ج، د، هـ، و}، فأوجد: ١) س - ص ، ٢) ص - س.', '١) س - ص = {أ، ب}
٢) ص - س = {هـ، و}', 'العناصر المشتركة بين المجموعتين هي {ج، د}، عند حساب س - ص نحذف المشترك من س، وعند حساب ص - س نحذف المشترك من ص.', 'easy', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'إيجاد متممة مجموعة', 'إذا كانت ش = {١، ٢، ٣، ٤، ٥، ٦، ٧، ٨، ٩} هي مجموعة الأرقام، وكانت س = {٢، ٤، ٦، ٨} هي مجموعة الأرقام الزوجية، فأوجد سَ.', 'سَ = ش - س = {١، ٣، ٥، ٧، ٩}', 'سَ هي مجموعة العناصر في ش غير الموجودة في س، وهي تمثل الأعداد الفردية في المجموعة الشاملة.', 'medium', 2, true);
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'short_answer', 'إذا كانت س = {٣، ٥، ٧} ، ص = {١، ٣، ٥}، فما هي عناصر س - ص؟', NULL, '"{٧}"', 'العنصر ٧ موجود في س وغير موجود في ص، بينما ٣ و ٥ مشتركان.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'ما حاصل تقاطع أي مجموعة س مع متممتها سَ (س ∩ سَ)؟', '[{"id": "A", "text": "المجموعة الخالية ∅"}, {"id": "B", "text": "المجموعة الشاملة ش"}, {"id": "C", "text": "المجموعة س نفسها"}]', '"المجموعة الخالية ∅"', 'لا يوجد أي عنصر مشترك بين مجموعة ومتممتها لأن سَ تحتوي فقط العناصر التي لا تنتمي إلى س.', 'easy', 2, true);
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: مجموعة الفرق والمجموعة المتممة\nالأهداف: أن يتعرف الطالب على مفهوم فرق مجموعتين ومتممة مجموعة بالنسبة لمجموعة شاملة، وأن يمثل ذلك بأشكال فن، وأن يحل مسائل متنوعة عليها.\nالمحتوى: # مجموعة الفرق والمجموعة المتممة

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
4. شَ = ∅ ، ∅َ = ش', 'مجموعة الفرق والمجموعة المتممة');

    -- الدرس: العلاقة المتعدية
    SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 3;
    IF v_lesson_id IS NULL THEN
        INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
        VALUES (v_unit_id, 'العلاقة المتعدية', 'أن يتعرف الطالب على مفهوم العلاقة المتعدية على مجموعة، وأن يميز بين العلاقات المتعدية وغير المتعدية بيانياً وسهمياً وقرائنياً.', '# العلاقة المتعدية

## تعريف العلاقة المتعدية
لتكن ع علاقة معرفة على مجموعة س. نقول إن العلاقة ع **متعدية** إذا تحقق الشرط التالي لجميع العناصر أ ، ب ، جـ ∈ س:
**إذا كان (أ ، ب) ∈ ع وكان (ب ، جـ) ∈ ع ، فإن (أ ، جـ) ∈ ع.**

### متى تكون العلاقة غير متعدية؟
تكون العلاقة ع غير متعدية إذا وجد زوجان في العلاقة من الشكل (أ ، ب) و (ب ، جـ) ولكن الزوج (أ ، جـ) غير موجود في ع.', 3, true)
        RETURNING id INTO v_lesson_id;
    ELSE
        UPDATE lessons SET title = 'العلاقة المتعدية', learning_objectives = 'أن يتعرف الطالب على مفهوم العلاقة المتعدية على مجموعة، وأن يميز بين العلاقات المتعدية وغير المتعدية بيانياً وسهمياً وقرائنياً.', content = '# العلاقة المتعدية

## تعريف العلاقة المتعدية
لتكن ع علاقة معرفة على مجموعة س. نقول إن العلاقة ع **متعدية** إذا تحقق الشرط التالي لجميع العناصر أ ، ب ، جـ ∈ س:
**إذا كان (أ ، ب) ∈ ع وكان (ب ، جـ) ∈ ع ، فإن (أ ، جـ) ∈ ع.**

### متى تكون العلاقة غير متعدية؟
تكون العلاقة ع غير متعدية إذا وجد زوجان في العلاقة من الشكل (أ ، ب) و (ب ، جـ) ولكن الزوج (أ ، جـ) غير موجود في ع.', is_published = true WHERE id = v_lesson_id;
    END IF;

    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'explanation', 'شرط التعدي', 'لكي تكون العلاقة متعدية، يجب أن نفحص كل انتقال من عنصر أ إلى ب، ومن ب إلى جـ، والتأكد من وجود رابط مباشر من أ إلى جـ.', 1, true);
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'فحص تعدي علاقة', 'لتكن س = {١، ٢، ٣} ، وكانت ع = {(١، ٢)، (٢، ٣)، (١، ٣)}. هل العلاقة ع متعدية؟', 'نعم، العلاقة متعدية. لأن (١، ٢) ∈ ع و (٢، ٣) ∈ ع والزوج (١، ٣) موجود في ع.', 'الشرط محقق لجميع الأزواج المرتبطة.', 'easy', 1, true);
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'إذا كانت ع علاقة على س = {١، ٢، ٣} حيث ع = {(١، ٢)، (٢، ٣)}. هل ع متعدية؟', '[{"id": "A", "text": "ليست متعدية لأن الزوج (١، ٣) غير موجود"}, {"id": "B", "text": "متعدية"}, {"id": "C", "text": "علاقة تكافؤ"}]', '"ليست متعدية لأن الزوج (١، ٣) غير موجود"', 'لوجود (١، ٢) و (٢، ٣) وعدم وجود (١، ٣).', 'medium', 1, true);
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: العلاقة المتعدية\nالأهداف: أن يتعرف الطالب على مفهوم العلاقة المتعدية على مجموعة، وأن يميز بين العلاقات المتعدية وغير المتعدية بيانياً وسهمياً وقرائنياً.\nالمحتوى: # العلاقة المتعدية

## تعريف العلاقة المتعدية
لتكن ع علاقة معرفة على مجموعة س. نقول إن العلاقة ع **متعدية** إذا تحقق الشرط التالي لجميع العناصر أ ، ب ، جـ ∈ س:
**إذا كان (أ ، ب) ∈ ع وكان (ب ، جـ) ∈ ع ، فإن (أ ، جـ) ∈ ع.**

### متى تكون العلاقة غير متعدية؟
تكون العلاقة ع غير متعدية إذا وجد زوجان في العلاقة من الشكل (أ ، ب) و (ب ، جـ) ولكن الزوج (أ ، جـ) غير موجود في ع.', 'العلاقة المتعدية');

    -- الدرس: علاقة التكافؤ
    SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 4;
    IF v_lesson_id IS NULL THEN
        INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
        VALUES (v_unit_id, 'علاقة التكافؤ', 'أن يدرك الطالب شروط علاقة التكافؤ الثلاثة (انعكاسية، تناظرية، متعدية) وأن يطبقها على مجموعات رياضية.', '# علاقة التكافؤ

## شروط علاقة التكافؤ
تسمى العلاقة ع المعرفة على المجموعة س **علاقة تكافؤ** إذا حققت الشروط الثلاثة معاً:
1. **انعكاسية:** (أ ، أ) ∈ ع لكل أ ∈ س.
2. **تناظرية:** إذا كان (أ ، ب) ∈ ع فإن (ب ، أ) ∈ ع.
3. **متعدية:** إذا كان (أ ، ب) ∈ ع و (ب ، جـ) ∈ ع فإن (أ ، جـ) ∈ ع.

إذا اختل شرط واحد منها، فإن العلاقة لا تعتبر علاقة تكافؤ.', 4, true)
        RETURNING id INTO v_lesson_id;
    ELSE
        UPDATE lessons SET title = 'علاقة التكافؤ', learning_objectives = 'أن يدرك الطالب شروط علاقة التكافؤ الثلاثة (انعكاسية، تناظرية، متعدية) وأن يطبقها على مجموعات رياضية.', content = '# علاقة التكافؤ

## شروط علاقة التكافؤ
تسمى العلاقة ع المعرفة على المجموعة س **علاقة تكافؤ** إذا حققت الشروط الثلاثة معاً:
1. **انعكاسية:** (أ ، أ) ∈ ع لكل أ ∈ س.
2. **تناظرية:** إذا كان (أ ، ب) ∈ ع فإن (ب ، أ) ∈ ع.
3. **متعدية:** إذا كان (أ ، ب) ∈ ع و (ب ، جـ) ∈ ع فإن (أ ، جـ) ∈ ع.

إذا اختل شرط واحد منها، فإن العلاقة لا تعتبر علاقة تكافؤ.', is_published = true WHERE id = v_lesson_id;
    END IF;

    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'explanation', 'الشروط الثلاثة مجتمعة', 'علاقة التكافؤ تشبه مفهوم «التساوي» أو «التطابق»، ولذلك يلزم أن تكون انعكاسية وتناظرية ومتعدية في آن واحد.', 1, true);
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'علاقة التساوي على الأعداد', 'بيّن لماذا تعتبر علاقة التساوي (=) على مجموعة الأعداد الصحيحة علاقة تكافؤ.', '١) انعكاسية لأن أ = أ دائماً.
٢) تناظرية: إذا كان أ = ب فإن ب = أ.
٣) متعدية: إذا كان أ = ب و ب = جـ فإن أ = جـ.
إذن علاقة التساوي هي علاقة تكافؤ.', 'تحققت الشروط الثلاثة بالكامل.', 'easy', 1, true);
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'كم شرطاً يجب أن تحققه العلاقة لتكون علاقة تكافؤ؟', '[{"id": "A", "text": "٣ شروط (انعكاسية، تناظرية، متعدية)"}, {"id": "B", "text": "شرطان فقط"}, {"id": "C", "text": "شرط واحد"}]', '"٣ شروط (انعكاسية، تناظرية، متعدية)"', 'يجب أن تكون انعكاسية وتناظرية ومتعدية معاً.', 'easy', 1, true);
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: علاقة التكافؤ\nالأهداف: أن يدرك الطالب شروط علاقة التكافؤ الثلاثة (انعكاسية، تناظرية، متعدية) وأن يطبقها على مجموعات رياضية.\nالمحتوى: # علاقة التكافؤ

## شروط علاقة التكافؤ
تسمى العلاقة ع المعرفة على المجموعة س **علاقة تكافؤ** إذا حققت الشروط الثلاثة معاً:
1. **انعكاسية:** (أ ، أ) ∈ ع لكل أ ∈ س.
2. **تناظرية:** إذا كان (أ ، ب) ∈ ع فإن (ب ، أ) ∈ ع.
3. **متعدية:** إذا كان (أ ، ب) ∈ ع و (ب ، جـ) ∈ ع فإن (أ ، جـ) ∈ ع.

إذا اختل شرط واحد منها، فإن العلاقة لا تعتبر علاقة تكافؤ.', 'علاقة التكافؤ');

    -- الدرس: التطبيق
    SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 5;
    IF v_lesson_id IS NULL THEN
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
        RETURNING id INTO v_lesson_id;
    ELSE
        UPDATE lessons SET title = 'التطبيق', learning_objectives = 'أن يتعرف الطالب على مفهوم التطبيق (الدالة)، ومجال التطبيق والمجال المقابل والمدى، وأنواع التطبيقات (متباين، شامل، تقابل).', content = '# التطبيق (الدالة)

## تعريف التطبيق
تسمى العلاقة ت من المجموعة س إلى المجموعة ص **تطبيقاً** إذا ارتبط كل عنصر من عناصر المجموعة س بعنصر واحد فقط من عناصر المجموعة ص.
- ت: س ← ص
- **س:** تسمى المجال.
- **ص:** تسمى المجال المقابل.
- **المدى:** هو مجموعة صور عناصر المجال في المجال المقابل، والمدى دائماً مجموعة جزئية من المجال المقابل (المدى ⊆ ص).

## أنواع التطبيقات:
1. **التطبيق الشامل:** إذا كان المدى = المجال المقابل ص.
2. **التطبيق المتباين:** إذا ارتبطت العناصر المختلفة بصور مختلفة (أي إذا كان س١ ≠ س٢ فإن ت(س١) ≠ ت(س٢)).
3. **تطبيق التقابل:** إذا كان التطبيق شاملاً ومتبايناً معاً.', is_published = true WHERE id = v_lesson_id;
    END IF;

    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'explanation', 'المجال والمدى والمجال المقابل', 'الشرط الأساسي للتطبيق هو ألا يخرج من أي عنصر في س أكثر من سهم واحد، وألا يترك أي عنصر في س دون سهم.', 1, true);
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'تحديد مدى التطبيق', 'إذا كانت س = {١، ٢، ٣} ، ص = {٢، ٤، ٦، ٨} ، وكان التطبيق ت(س) = ٢س. أوجد مدى التطبيق وبيّن هل هو شامل؟', 'ت(١) = ٢×١ = ٢
ت(٢) = ٢×٢ = ٤
ت(٣) = ٢×٣ = ٦
المدى = {٢، ٤، ٦}.
بما أن المدى {٢، ٤، ٦} ≠ المجال المقابل ص {٢، ٤، ٦، ٨} (العنصر ٨ ليس له أصل)، فإن التطبيق ليس شاملاً.', 'التطبيق يكون شاملاً فقط عندما يغطي المدى كل عناصر المجال المقابل.', 'medium', 1, true);
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'متى يسمى التطبيق تطبيق تقابل؟', '[{"id": "A", "text": "إذا كان شاملاً ومتبايناً في نفس الوقت"}, {"id": "B", "text": "إذا كان خطياً"}, {"id": "C", "text": "إذا كان مداه يساوي صفراً"}]', '"إذا كان شاملاً ومتبايناً في نفس الوقت"', 'التقابل يجمع صفتي الشمول والتباين معاً.', 'easy', 1, true);
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: التطبيق\nالأهداف: أن يتعرف الطالب على مفهوم التطبيق (الدالة)، ومجال التطبيق والمجال المقابل والمدى، وأنواع التطبيقات (متباين، شامل، تقابل).\nالمحتوى: # التطبيق (الدالة)

## تعريف التطبيق
تسمى العلاقة ت من المجموعة س إلى المجموعة ص **تطبيقاً** إذا ارتبط كل عنصر من عناصر المجموعة س بعنصر واحد فقط من عناصر المجموعة ص.
- ت: س ← ص
- **س:** تسمى المجال.
- **ص:** تسمى المجال المقابل.
- **المدى:** هو مجموعة صور عناصر المجال في المجال المقابل، والمدى دائماً مجموعة جزئية من المجال المقابل (المدى ⊆ ص).

## أنواع التطبيقات:
1. **التطبيق الشامل:** إذا كان المدى = المجال المقابل ص.
2. **التطبيق المتباين:** إذا ارتبطت العناصر المختلفة بصور مختلفة (أي إذا كان س١ ≠ س٢ فإن ت(س١) ≠ ت(س٢)).
3. **تطبيق التقابل:** إذا كان التطبيق شاملاً ومتبايناً معاً.', 'التطبيق');

    -- الدرس: مجموعة الأعداد الحقيقية
    SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 6;
    IF v_lesson_id IS NULL THEN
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
        RETURNING id INTO v_lesson_id;
    ELSE
        UPDATE lessons SET title = 'مجموعة الأعداد الحقيقية', learning_objectives = 'أن يميز الطالب بين الأعداد النسبية وغير النسبية، وأن يتعرف على الأعداد الحقيقية وتمثيلها على خط الأعداد وفتراتها.', content = '# مجموعة الأعداد الحقيقية (ح)

## مكونات مجموعة الأعداد الحقيقية
تتكون مجموعة الأعداد الحقيقية ح من اتحاد مجموعتين رئيسيتين:
**ح = ن ∪ نَ**
حيث:
1. **ن (الأعداد النسبية):** هي الأعداد التي يمكن كتابتها على صورة أ / ب حيث أ ، ب عددان صحيحان و ب ≠ ٠ (تشمل الأعداد الطبيعية، الصحيحة، والكسور العشرية المنتهية والدورية).
2. **نَ (الأعداد غير النسبية):** هي الأعداد التي لا يمكن كتابتها على صورة كسر اعتيادي، مثل الجذور الصماء (√٢ ، √٣ ، √٥) والنسبة التقريبية ط (π).

## خواص ح:
- ن ∩ نَ = ∅
- خط الأعداد يمتلئ تماماً بنقاط تمثل الأعداد الحقيقية دون أي فجوات.', is_published = true WHERE id = v_lesson_id;
    END IF;

    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'explanation', 'الفرق بين العدد النسبي وغير النسبي', 'الكسر الدوري أو المنتهي نسبي، بينما الجذر الأصم مثل √٥ هو عدد غير نسبي.', 1, true);
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'تصنيف الأعداد', 'صنف الأعداد التالية إلى نسبية وغير نسبية: ٣/٤ ، √٩ ، √٧ ، ٠٫٥.', '- ٣/٤ : عدد نسبي
- √٩ = ٣ : عدد نسبي
- √٧ : عدد غير نسبي (جذر أصم)
- ٠٫٥ = ١/٢ : عدد نسبي', '√٩ له قيمة صحيحة تامة (٣) ولذلك هو نسبي، بينما ٧ ليس مربعاً كاملاً ولذلك √٧ غير نسبي.', 'easy', 1, true);
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'أي من الأعداد التالية يعتبر عدداً غير نسبي؟', '[{"id": "A", "text": "√٣"}, {"id": "B", "text": "√٤"}, {"id": "C", "text": "٢/٥"}]', '"√٣"', '√٣ جذر أصم لا يمكن كتابته في صورة أ/ب.', 'easy', 1, true);
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: مجموعة الأعداد الحقيقية\nالأهداف: أن يميز الطالب بين الأعداد النسبية وغير النسبية، وأن يتعرف على الأعداد الحقيقية وتمثيلها على خط الأعداد وفتراتها.\nالمحتوى: # مجموعة الأعداد الحقيقية (ح)

## مكونات مجموعة الأعداد الحقيقية
تتكون مجموعة الأعداد الحقيقية ح من اتحاد مجموعتين رئيسيتين:
**ح = ن ∪ نَ**
حيث:
1. **ن (الأعداد النسبية):** هي الأعداد التي يمكن كتابتها على صورة أ / ب حيث أ ، ب عددان صحيحان و ب ≠ ٠ (تشمل الأعداد الطبيعية، الصحيحة، والكسور العشرية المنتهية والدورية).
2. **نَ (الأعداد غير النسبية):** هي الأعداد التي لا يمكن كتابتها على صورة كسر اعتيادي، مثل الجذور الصماء (√٢ ، √٣ ، √٥) والنسبة التقريبية ط (π).

## خواص ح:
- ن ∩ نَ = ∅
- خط الأعداد يمتلئ تماماً بنقاط تمثل الأعداد الحقيقية دون أي فجوات.', 'مجموعة الأعداد الحقيقية');

    -- الدرس: التطبيق الخطي
    SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 7;
    IF v_lesson_id IS NULL THEN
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
        RETURNING id INTO v_lesson_id;
    ELSE
        UPDATE lessons SET title = 'التطبيق الخطي', learning_objectives = 'أن يتعرف الطالب على صورة التطبيق الخطي ت(س) = أ س + ب وتمثيله بيانياً بمستقيم في المستوى الإحداثي.', content = '# التطبيق الخطي

## تعريف التطبيق الخطي
التطبيق الخطي هو تطبيق من ح إلى ح قاعدته على الصورة:
**ت(س) = أ س + ب**
حيث أ ، ب ∈ ح ، أ ≠ ٠.

### التمثيل البياني للتطبيق الخطي:
التمثيل البياني للتطبيق الخطي هو دائماً **خط مستقيم** في المستوى الإحداثي.
- إذا كانت ب = ٠ (أي ت(س) = أ س)، فإن الخط المستقيم يمر بنقطة الأصل (٠، ٠).
- لإيجاد رسم المستقيم، يكفي إيجاد نقطتين (قيمتين لـ س وحساب ت(س)).', is_published = true WHERE id = v_lesson_id;
    END IF;

    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'explanation', 'قاعدة التطبيق الخطي', 'ت(س) = أ س + ب، وسمي خطياً لأن تمثيله البياني خط مستقيم من الدرجة الأولى.', 1, true);
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'رسم تطبيق خطي', 'مثل بيانياً التطبيق الخطي ت(س) = ٢س - ١.', 'نختار قيمتين لـ س:
عند س = ٠: ت(٠) = ٢(٠) - ١ = -١ ← النقطة الأولى: (٠، -١)
عند س = ١: ت(١) = ٢(١) - ١ = ١ ← النقطة الثانية: (١، ١)
نعين النقطتين ونصل بينهما بخط مستقيم مسطري.', 'أي نقطتين على المستوى تكفيان لرسم الخط المستقيم بدقة.', 'medium', 1, true);
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'ما هو التمثيل البياني للتطبيق الخطي ت(س) = أ س + ب؟', '[{"id": "A", "text": "خط مستقيم"}, {"id": "B", "text": "منحنى قطع مكافئ"}, {"id": "C", "text": "دائرة"}]', '"خط مستقيم"', 'معادلة الدرجة الأولى تُمثل دائماً بخط مستقيم.', 'easy', 1, true);
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: التطبيق الخطي\nالأهداف: أن يتعرف الطالب على صورة التطبيق الخطي ت(س) = أ س + ب وتمثيله بيانياً بمستقيم في المستوى الإحداثي.\nالمحتوى: # التطبيق الخطي

## تعريف التطبيق الخطي
التطبيق الخطي هو تطبيق من ح إلى ح قاعدته على الصورة:
**ت(س) = أ س + ب**
حيث أ ، ب ∈ ح ، أ ≠ ٠.

### التمثيل البياني للتطبيق الخطي:
التمثيل البياني للتطبيق الخطي هو دائماً **خط مستقيم** في المستوى الإحداثي.
- إذا كانت ب = ٠ (أي ت(س) = أ س)، فإن الخط المستقيم يمر بنقطة الأصل (٠، ٠).
- لإيجاد رسم المستقيم، يكفي إيجاد نقطتين (قيمتين لـ س وحساب ت(س)).', 'التطبيق الخطي');

    -- ==========================================
    -- الوحدة: تحليل المقادير الجبرية
    -- ==========================================
    SELECT id INTO v_unit_id FROM units WHERE part_id = v_part1_id AND sort_order = 2;
    IF v_unit_id IS NULL THEN
        INSERT INTO units (part_id, title, description, sort_order, is_published)
        VALUES (v_part1_id, 'تحليل المقادير الجبرية', 'تحليل المقادير الجبرية: العامل المشترك، الفرق بين مربعين، المقدار الثلاثي البسيط وغير البسيط، إكمال المربع، مجموع مكعبين والفرق بينهما، والكسور الجبرية.', 2, true)
        RETURNING id INTO v_unit_id;
    ELSE
        UPDATE units SET title = 'تحليل المقادير الجبرية', description = 'تحليل المقادير الجبرية: العامل المشترك، الفرق بين مربعين، المقدار الثلاثي البسيط وغير البسيط، إكمال المربع، مجموع مكعبين والفرق بينهما، والكسور الجبرية.', is_published = true WHERE id = v_unit_id;
    END IF;

    -- الدرس: مراجعة طرق التحليل (العامل المشترك والفرق بين مربعين)
    SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 1;
    IF v_lesson_id IS NULL THEN
        INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
        VALUES (v_unit_id, 'مراجعة طرق التحليل (العامل المشترك والفرق بين مربعين)', 'أن يتذكر الطالب التحليل بإخراج العامل المشترك الأكبر (ع. م. أ) والفرق بين مربعين س² - ص² = (س - ص)(س + ص).', '# مراجعة طرق التحليل الجبري

## أولاً: التحليل بإخراج العامل المشترك الأكبر
هو عكس عملية الضرب بتوزيع الضرب على الجمع.
**مثال:** ٦س² + ٩س = ٣س(٢س + ٣)

## ثانياً: تحليل الفرق بين مربعين
**القاعدة:**
س² - ص² = (س - ص)(س + ص)
حيث يتكون المقدار من حدين مربعين بينهما إشارة طرح.', 1, true)
        RETURNING id INTO v_lesson_id;
    ELSE
        UPDATE lessons SET title = 'مراجعة طرق التحليل (العامل المشترك والفرق بين مربعين)', learning_objectives = 'أن يتذكر الطالب التحليل بإخراج العامل المشترك الأكبر (ع. م. أ) والفرق بين مربعين س² - ص² = (س - ص)(س + ص).', content = '# مراجعة طرق التحليل الجبري

## أولاً: التحليل بإخراج العامل المشترك الأكبر
هو عكس عملية الضرب بتوزيع الضرب على الجمع.
**مثال:** ٦س² + ٩س = ٣س(٢س + ٣)

## ثانياً: تحليل الفرق بين مربعين
**القاعدة:**
س² - ص² = (س - ص)(س + ص)
حيث يتكون المقدار من حدين مربعين بينهما إشارة طرح.', is_published = true WHERE id = v_lesson_id;
    END IF;

    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'explanation', 'قاعدة الفرق بين مربعين', 'نفتح قوسين: أحدهما سالب والآخر موجب، ونأخذ الجذر التربيعي لكل من الحدين.', 1, true);
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'تحليل فرق بين مربعين', 'حلل المقدار: س² - ٢٥', 'س² - ٢٥ = (س - ٥)(س + ٥)', 'جذر س² هو س، وجذر ٢٥ هو ٥.', 'easy', 1, true);
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'short_answer', 'حلل المقدار: ص² - ٤٩', NULL, '"(ص - ٧)(ص + ٧)"', 'جذر ٤٩ هو ٧، إذن القوسان هما (ص - ٧)(ص + ٧).', 'easy', 1, true);
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: مراجعة طرق التحليل (العامل المشترك والفرق بين مربعين)\nالأهداف: أن يتذكر الطالب التحليل بإخراج العامل المشترك الأكبر (ع. م. أ) والفرق بين مربعين س² - ص² = (س - ص)(س + ص).\nالمحتوى: # مراجعة طرق التحليل الجبري

## أولاً: التحليل بإخراج العامل المشترك الأكبر
هو عكس عملية الضرب بتوزيع الضرب على الجمع.
**مثال:** ٦س² + ٩س = ٣س(٢س + ٣)

## ثانياً: تحليل الفرق بين مربعين
**القاعدة:**
س² - ص² = (س - ص)(س + ص)
حيث يتكون المقدار من حدين مربعين بينهما إشارة طرح.', 'مراجعة طرق التحليل (العامل المشترك والفرق بين مربعين)');

    -- الدرس: تحليل المقدار الثلاثي البسيط وغير البسيط
    SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 2;
    IF v_lesson_id IS NULL THEN
        INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
        VALUES (v_unit_id, 'تحليل المقدار الثلاثي البسيط وغير البسيط', 'أن يتمكن الطالب من تحليل المقدار الثلاثي س² + ب س + جـ و أ س² + ب س + جـ.', '# تحليل المقدار الثلاثي

## المقدار الثلاثي البسيط (معامل س² = ١)
الصورة العامة: س² + ب س + جـ
- نبحث عن عددين حاصل ضربهما = جـ ومجموعهما = ب.
- **مثال:** س² + ٥س + ٦ = (س + ٢)(س + ٣) لأن ٢ × ٣ = ٦ و ٢ + ٣ = ٥.', 2, true)
        RETURNING id INTO v_lesson_id;
    ELSE
        UPDATE lessons SET title = 'تحليل المقدار الثلاثي البسيط وغير البسيط', learning_objectives = 'أن يتمكن الطالب من تحليل المقدار الثلاثي س² + ب س + جـ و أ س² + ب س + جـ.', content = '# تحليل المقدار الثلاثي

## المقدار الثلاثي البسيط (معامل س² = ١)
الصورة العامة: س² + ب س + جـ
- نبحث عن عددين حاصل ضربهما = جـ ومجموعهما = ب.
- **مثال:** س² + ٥س + ٦ = (س + ٢)(س + ٣) لأن ٢ × ٣ = ٦ و ٢ + ٣ = ٥.', is_published = true WHERE id = v_lesson_id;
    END IF;

    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'explanation', 'قاعدة إشارات الأقواس', 'إذا كانت إشارة الحد الأخير موجبة، فإن إشارتي القوسين متشابهتان ومثل إشارة الحد الأوسط.', 1, true);
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'تحليل مقدار ثلاثي بسيط', 'حلل: س² - ٧س + ١٢', '(س - ٣)(س - ٤)', 'العددان هما -٣ و -٤ لأن حاصل ضربهما +١٢ ومجموعهما -٧.', 'medium', 1, true);
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'short_answer', 'حلل المقدار: س² + ٦س + ٨', NULL, '"(س + ٢)(س + ٤)"', '٢ × ٤ = ٨ و ٢ + ٤ = ٦.', 'easy', 1, true);
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: تحليل المقدار الثلاثي البسيط وغير البسيط\nالأهداف: أن يتمكن الطالب من تحليل المقدار الثلاثي س² + ب س + جـ و أ س² + ب س + جـ.\nالمحتوى: # تحليل المقدار الثلاثي

## المقدار الثلاثي البسيط (معامل س² = ١)
الصورة العامة: س² + ب س + جـ
- نبحث عن عددين حاصل ضربهما = جـ ومجموعهما = ب.
- **مثال:** س² + ٥س + ٦ = (س + ٢)(س + ٣) لأن ٢ × ٣ = ٦ و ٢ + ٣ = ٥.', 'تحليل المقدار الثلاثي البسيط وغير البسيط');

    -- الدرس: مجموع مكعبين والفرق بينهما
    SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 3;
    IF v_lesson_id IS NULL THEN
        INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
        VALUES (v_unit_id, 'مجموع مكعبين والفرق بينهما', 'أن يطبق الطالب قاعدة تحليل مجموع مكعبين س³ + ص³ والفرق بينهما س³ - ص³.', '# مجموع مكعبين والفرق بينهما

## القاعدة:
1. **مجموع مكعبين:**
   س³ + ص³ = (س + ص)(س² - س ص + ص²)
2. **الفرق بين مكعبين:**
   س³ - ص³ = (س - ص)(س² + س ص + ص²)

**ملاحظة ذهبية:** القوس الصغير يحمل نفس إشارة المقدار، والقوس الكبير الحد الأوسط فيه يحمل عكس الإشارة.', 3, true)
        RETURNING id INTO v_lesson_id;
    ELSE
        UPDATE lessons SET title = 'مجموع مكعبين والفرق بينهما', learning_objectives = 'أن يطبق الطالب قاعدة تحليل مجموع مكعبين س³ + ص³ والفرق بينهما س³ - ص³.', content = '# مجموع مكعبين والفرق بينهما

## القاعدة:
1. **مجموع مكعبين:**
   س³ + ص³ = (س + ص)(س² - س ص + ص²)
2. **الفرق بين مكعبين:**
   س³ - ص³ = (س - ص)(س² + س ص + ص²)

**ملاحظة ذهبية:** القوس الصغير يحمل نفس إشارة المقدار، والقوس الكبير الحد الأوسط فيه يحمل عكس الإشارة.', is_published = true WHERE id = v_lesson_id;
    END IF;

    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'explanation', 'طريقة تذكر القوسين', 'القوس الأصغر هو الجذور التكعيبية، والقوس الأكبر: (مربع الأول) عكس الإشارة (الأول × الثاني) + (مربع الثاني).', 1, true);
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'تحليل مجموع مكعبين', 'حلل: س³ + ٨', 'س³ + ٨ = (س + ٢)(س² - ٢س + ٤)', 'الجذر التكعيبي لـ ٨ هو ٢، مربع الأول س²، عكس الإشارة -٢س، مربع الثاني +٤.', 'medium', 1, true);
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'short_answer', 'حلل المقدار: ص³ - ٢٧', NULL, '"(ص - ٣)(ص² + ٣ص + ٩)"', 'الجذر التكعيبي لـ ٢٧ هو ٣.', 'medium', 1, true);
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: مجموع مكعبين والفرق بينهما\nالأهداف: أن يطبق الطالب قاعدة تحليل مجموع مكعبين س³ + ص³ والفرق بينهما س³ - ص³.\nالمحتوى: # مجموع مكعبين والفرق بينهما

## القاعدة:
1. **مجموع مكعبين:**
   س³ + ص³ = (س + ص)(س² - س ص + ص²)
2. **الفرق بين مكعبين:**
   س³ - ص³ = (س - ص)(س² + س ص + ص²)

**ملاحظة ذهبية:** القوس الصغير يحمل نفس إشارة المقدار، والقوس الكبير الحد الأوسط فيه يحمل عكس الإشارة.', 'مجموع مكعبين والفرق بينهما');

    -- ==========================================
    -- الوحدة: المعادلات
    -- ==========================================
    SELECT id INTO v_unit_id FROM units WHERE part_id = v_part1_id AND sort_order = 3;
    IF v_unit_id IS NULL THEN
        INSERT INTO units (part_id, title, description, sort_order, is_published)
        VALUES (v_part1_id, 'المعادلات', 'معادلات الدرجة الأولى ذات متغيرين، نظام معادلتين خطيتين، معادلات الدرجة الثانية في متغير واحد، وحل المسائل التطبيقية.', 3, true)
        RETURNING id INTO v_unit_id;
    ELSE
        UPDATE units SET title = 'المعادلات', description = 'معادلات الدرجة الأولى ذات متغيرين، نظام معادلتين خطيتين، معادلات الدرجة الثانية في متغير واحد، وحل المسائل التطبيقية.', is_published = true WHERE id = v_unit_id;
    END IF;

    -- الدرس: معادلة الدرجة الأولى ذات متغيرين
    SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 1;
    IF v_lesson_id IS NULL THEN
        INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
        VALUES (v_unit_id, 'معادلة الدرجة الأولى ذات متغيرين', 'أن يتعرف الطالب على الصورة العامة أ س + ب ص = جـ وتمثيل حلولها بيانياً كأزواج مرتبة.', '# معادلة الدرجة الأولى ذات متغيرين

## الصورة العامة:
**أ س + ب ص = جـ**
حيث أ ، ب ، جـ أعداد حقيقية، أ و ب لا يساويان الصفر معاً.
- للمعادلة من هذا النوع **عدد لا نهائي من الحلول** على صورة أزواج مرتبة (س، ص).
- بيانياً: تمثل بخط مستقيم في المستوى الإحداثي.', 1, true)
        RETURNING id INTO v_lesson_id;
    ELSE
        UPDATE lessons SET title = 'معادلة الدرجة الأولى ذات متغيرين', learning_objectives = 'أن يتعرف الطالب على الصورة العامة أ س + ب ص = جـ وتمثيل حلولها بيانياً كأزواج مرتبة.', content = '# معادلة الدرجة الأولى ذات متغيرين

## الصورة العامة:
**أ س + ب ص = جـ**
حيث أ ، ب ، جـ أعداد حقيقية، أ و ب لا يساويان الصفر معاً.
- للمعادلة من هذا النوع **عدد لا نهائي من الحلول** على صورة أزواج مرتبة (س، ص).
- بيانياً: تمثل بخط مستقيم في المستوى الإحداثي.', is_published = true WHERE id = v_lesson_id;
    END IF;

    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'explanation', 'طريقة إيجاد الأزواج المرتبة', 'نعوض بقيمة اختيارية للمتغير س ثم نحسب قيمة ص المقابلة.', 1, true);
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'إيجاد حلول معادلة', 'أوجد حلين للمعادلة: س + ص = ٥', 'إذا كانت س = ١ فإن ص = ٤ ← الزوج (١، ٤)
إذا كانت س = ٢ فإن ص = ٣ ← الزوج (٢، ٣)', 'مجموع العددين في كل زوج يساوي ٥.', 'easy', 1, true);
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'كم حلاً يوجد لمعادلة الدرجة الأولى ذات المتغيرين في ح × ح؟', '[{"id": "A", "text": "عدد لا نهائي من الحلول"}, {"id": "B", "text": "حل واحد فقط"}, {"id": "C", "text": "حلان فقط"}]', '"عدد لا نهائي من الحلول"', 'لأن كل نقطة على الخط المستقيم الممثل للمعادلة هي حل لها.', 'easy', 1, true);
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: معادلة الدرجة الأولى ذات متغيرين\nالأهداف: أن يتعرف الطالب على الصورة العامة أ س + ب ص = جـ وتمثيل حلولها بيانياً كأزواج مرتبة.\nالمحتوى: # معادلة الدرجة الأولى ذات متغيرين

## الصورة العامة:
**أ س + ب ص = جـ**
حيث أ ، ب ، جـ أعداد حقيقية، أ و ب لا يساويان الصفر معاً.
- للمعادلة من هذا النوع **عدد لا نهائي من الحلول** على صورة أزواج مرتبة (س، ص).
- بيانياً: تمثل بخط مستقيم في المستوى الإحداثي.', 'معادلة الدرجة الأولى ذات متغيرين');

    -- الدرس: نظام معادلتين خطيتين من الدرجة الأولى في متغيرين
    SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 2;
    IF v_lesson_id IS NULL THEN
        INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
        VALUES (v_unit_id, 'نظام معادلتين خطيتين من الدرجة الأولى في متغيرين', 'أن يحل الطالب نظام معادلتين خطيتين بطريقتي الحذف والتعويض.', '# حل نظام معادلتين خطيتين في متغيرين

## طرق الحل الجبرية:
1. **طريقة الحذف:** نساوي معاملات أحد المتغيرين بالضرب ثم نجمع أو نطرح المعادلتين للتخلص من متغير واحد.
2. **طريقة التعويض:** نفصل أحد المتغيرين في طرف (مثلاً ص = ...) ونعوض به في المعادلة الأخرى.', 2, true)
        RETURNING id INTO v_lesson_id;
    ELSE
        UPDATE lessons SET title = 'نظام معادلتين خطيتين من الدرجة الأولى في متغيرين', learning_objectives = 'أن يحل الطالب نظام معادلتين خطيتين بطريقتي الحذف والتعويض.', content = '# حل نظام معادلتين خطيتين في متغيرين

## طرق الحل الجبرية:
1. **طريقة الحذف:** نساوي معاملات أحد المتغيرين بالضرب ثم نجمع أو نطرح المعادلتين للتخلص من متغير واحد.
2. **طريقة التعويض:** نفصل أحد المتغيرين في طرف (مثلاً ص = ...) ونعوض به في المعادلة الأخرى.', is_published = true WHERE id = v_lesson_id;
    END IF;

    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'explanation', 'خطوات طريقة الحذف', 'نرتب المعادلتين، نجعل معامل س أو ص متساوياً في المقدار ومتعاكساً في الإشارة، ثم نجمع.', 1, true);
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'حل نظام بالحذف', 'حل النظام: س + ص = ٧ ، س - ص = ٣', 'بجمع المعادلتين:
٢س = ١٠  ←  س = ٥
بالتعويض في الأولى:
٥ + ص = ٧  ←  ص = ٢
إذن مجموعة الحل م.ح = {(٥، ٢)}', 'بالجمع اختفى المتغير ص لأن ص + (-ص) = ٠.', 'medium', 1, true);
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'short_answer', 'إذا كان س + ص = ٩ و س - ص = ١، فما قيمة س؟', NULL, '"٥"', 'بالجمع: ٢س = ١٠ ومنها س = ٥.', 'easy', 1, true);
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: نظام معادلتين خطيتين من الدرجة الأولى في متغيرين\nالأهداف: أن يحل الطالب نظام معادلتين خطيتين بطريقتي الحذف والتعويض.\nالمحتوى: # حل نظام معادلتين خطيتين في متغيرين

## طرق الحل الجبرية:
1. **طريقة الحذف:** نساوي معاملات أحد المتغيرين بالضرب ثم نجمع أو نطرح المعادلتين للتخلص من متغير واحد.
2. **طريقة التعويض:** نفصل أحد المتغيرين في طرف (مثلاً ص = ...) ونعوض به في المعادلة الأخرى.', 'نظام معادلتين خطيتين من الدرجة الأولى في متغيرين');

    -- ==========================================
    -- الوحدة: حساب المثلثات
    -- ==========================================
    SELECT id INTO v_unit_id FROM units WHERE part_id = v_part1_id AND sort_order = 4;
    IF v_unit_id IS NULL THEN
        INSERT INTO units (part_id, title, description, sort_order, is_published)
        VALUES (v_part1_id, 'حساب المثلثات', 'مبرهنة فيثاغورس، النسب المثلثية للزاوية الحادة (الجيب وجيب التمام والظل)، والنسب المثلثية للزوايا الخاصة ٣٠°، ٦٠°، ٤٥°.', 4, true)
        RETURNING id INTO v_unit_id;
    ELSE
        UPDATE units SET title = 'حساب المثلثات', description = 'مبرهنة فيثاغورس، النسب المثلثية للزاوية الحادة (الجيب وجيب التمام والظل)، والنسب المثلثية للزوايا الخاصة ٣٠°، ٦٠°، ٤٥°.', is_published = true WHERE id = v_unit_id;
    END IF;

    -- الدرس: النسب المثلثية للزاوية الحادة (جا، جتا، ظا)
    SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 1;
    IF v_lesson_id IS NULL THEN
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
        RETURNING id INTO v_lesson_id;
    ELSE
        UPDATE lessons SET title = 'النسب المثلثية للزاوية الحادة (جا، جتا، ظا)', learning_objectives = 'أن يعرف الطالب تعريف جيب الزاوية (جا) وجيب التمام (جتا) والظل (ظا) في المثلث القائم.', content = '# النسب المثلثية الأساسية للزاوية الحادة

في أي مثلث قائم الزاوية، بالنسبة لأي زاوية حادة هـ:
1. **جيب الزاوية (جا هـ):**
   جا هـ = الضلع المقابل / الوتر
2. **جيب تمام الزاوية (جتا هـ):**
   جتا هـ = الضلع المجاور / الوتر
3. **ظل الزاوية (ظا هـ):**
   ظا هـ = الضلع المقابل / الضلع المجاور = جا هـ / جتا هـ

### مبرهنة فيثاغورس:
الوتر² = (المقابل)² + (المجاور)²', is_published = true WHERE id = v_lesson_id;
    END IF;

    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'explanation', 'حساب أطوال الأضلاع', 'الوتر هو دائماً أطول ضلع ويقع في مقابلة الزاوية القائمة ٩٠°.', 1, true);
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'إيجاد النسب لمثلث ٣، ٤، ٥', 'في مثلث قائم أ ب جـ قائم في ب، فيه أ ب = ٣ سم ، ب جـ = ٤ سم ، أ جـ = ٥ سم. أوجد جا أ ، جتا أ ، ظا أ.', 'جا أ = المقابل / الوتر = ٤ / ٥
جتا أ = المجاور / الوتر = ٣ / ٥
ظا أ = المقابل / المجاور = ٤ / ٣', 'الضلع المقابل للزاوية أ هو ب جـ (٤)، والمجاور هو أ ب (٣)، والوتر أ جـ (٥).', 'easy', 1, true);
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'ما هو قانون جيب الزاوية (جا هـ) في المثلث القائم؟', '[{"id": "A", "text": "المقابل / الوتر"}, {"id": "B", "text": "المجاور / الوتر"}, {"id": "C", "text": "المقابل / المجاور"}]', '"المقابل / الوتر"', 'الجيب هو نسبة الضلع المقابل إلى الوتر.', 'easy', 1, true);
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: النسب المثلثية للزاوية الحادة (جا، جتا، ظا)\nالأهداف: أن يعرف الطالب تعريف جيب الزاوية (جا) وجيب التمام (جتا) والظل (ظا) في المثلث القائم.\nالمحتوى: # النسب المثلثية الأساسية للزاوية الحادة

في أي مثلث قائم الزاوية، بالنسبة لأي زاوية حادة هـ:
1. **جيب الزاوية (جا هـ):**
   جا هـ = الضلع المقابل / الوتر
2. **جيب تمام الزاوية (جتا هـ):**
   جتا هـ = الضلع المجاور / الوتر
3. **ظل الزاوية (ظا هـ):**
   ظا هـ = الضلع المقابل / الضلع المجاور = جا هـ / جتا هـ

### مبرهنة فيثاغورس:
الوتر² = (المقابل)² + (المجاور)²', 'النسب المثلثية للزاوية الحادة (جا، جتا، ظا)');

    -- ==========================================
    -- الوحدة: الهندسة (الدائرة)
    -- ==========================================
    SELECT id INTO v_unit_id FROM units WHERE part_id = v_part2_id AND sort_order = 1;
    IF v_unit_id IS NULL THEN
        INSERT INTO units (part_id, title, description, sort_order, is_published)
        VALUES (v_part2_id, 'الهندسة (الدائرة)', 'القطاع الدائري، الزاوية المحيطية والمركزية، الشكل الرباعي الدائري، مماس الدائرة، والأوضاع النسبية لدائرتين.', 1, true)
        RETURNING id INTO v_unit_id;
    ELSE
        UPDATE units SET title = 'الهندسة (الدائرة)', description = 'القطاع الدائري، الزاوية المحيطية والمركزية، الشكل الرباعي الدائري، مماس الدائرة، والأوضاع النسبية لدائرتين.', is_published = true WHERE id = v_unit_id;
    END IF;

    -- الدرس: القطاع الدائري ومساحته
    SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 1;
    IF v_lesson_id IS NULL THEN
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
        RETURNING id INTO v_lesson_id;
    ELSE
        UPDATE lessons SET title = 'القطاع الدائري ومساحته', learning_objectives = 'أن يتعرف الطالب على تعريف القطاع الدائري، وحساب مساحته وطول قوسه بمعلومية نصف القطر وزاوية القطاع.', content = '# القطاع الدائري

## تعريف القطاع الدائري:
هو جزء من سطح الدائرة محصور بين نصفي قطرين وقوس من الدائرة.

## القوانين الأساسية:
1. **طول قوس القطاع (ل):**
   ل = (هـ° / ٣٦٠°) × ٢ ط نق
2. **مساحة القطاع الدائري (م):**
   م = (هـ° / ٣٦٠°) × ط نق²
   أو: م = ١/٢ × ل × نق', is_published = true WHERE id = v_lesson_id;
    END IF;

    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'explanation', 'العلاقة بين زاوية القطاع ومحيط الدائرة', 'النسبة هـ° / ٣٦٠° تمثل الكسر الذي يشغله القطاع من الدائرة الكاملة.', 1, true);
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'حساب مساحة قطاع دائري', 'أوجد مساحة قطاع دائري طول نصف قطر دائرته ٦ سم وطول قوسه ٥ سم.', 'م = ١/٢ × ل × نق
م = ١/٢ × ٥ × ٦ = ١٥ سم².', 'استخدمنا القانون المباشر م = ١/٢ ل نق.', 'easy', 1, true);
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'short_answer', 'احسب مساحة قطاع دائري طول قوسه ٤ سم ونصف قطر دائرته ١٠ سم.', NULL, '"٢٠"', 'م = ١/٢ × ٤ × ١٠ = ٢٠ سم².', 'easy', 1, true);
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: القطاع الدائري ومساحته\nالأهداف: أن يتعرف الطالب على تعريف القطاع الدائري، وحساب مساحته وطول قوسه بمعلومية نصف القطر وزاوية القطاع.\nالمحتوى: # القطاع الدائري

## تعريف القطاع الدائري:
هو جزء من سطح الدائرة محصور بين نصفي قطرين وقوس من الدائرة.

## القوانين الأساسية:
1. **طول قوس القطاع (ل):**
   ل = (هـ° / ٣٦٠°) × ٢ ط نق
2. **مساحة القطاع الدائري (م):**
   م = (هـ° / ٣٦٠°) × ط نق²
   أو: م = ١/٢ × ل × نق', 'القطاع الدائري ومساحته');

    -- الدرس: الزاوية المحيطية والزاوية المركزية
    SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 2;
    IF v_lesson_id IS NULL THEN
        INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
        VALUES (v_unit_id, 'الزاوية المحيطية والزاوية المركزية', 'أن يتعرف الطالب على مبرهنة الزاوية المحيطية وعلاقتها بالزاوية المركزية المشتركة معها في نفس القوس.', '# الزاوية المحيطية والمركزية

## المبرهنة الأساسية:
**قياس الزاوية المحيطية يساوي نصف قياس الزاوية المركزية المشتركة معها في القوس نفسه.**
- قياس الزاوية المحيطية = ١/٢ × قياس الزاوية المركزية.
- قياس الزاوية المركزية = ٢ × قياس الزاوية المحيطية.

### نتائج مهمة:
1. الزوايا المحيطية المرسومة على القوس نفسه متساوية في القياس.
2. الزاوية المحيطية المرسومة في نصف دائرة تكون **قائمة (٩٠°)**.', 2, true)
        RETURNING id INTO v_lesson_id;
    ELSE
        UPDATE lessons SET title = 'الزاوية المحيطية والزاوية المركزية', learning_objectives = 'أن يتعرف الطالب على مبرهنة الزاوية المحيطية وعلاقتها بالزاوية المركزية المشتركة معها في نفس القوس.', content = '# الزاوية المحيطية والمركزية

## المبرهنة الأساسية:
**قياس الزاوية المحيطية يساوي نصف قياس الزاوية المركزية المشتركة معها في القوس نفسه.**
- قياس الزاوية المحيطية = ١/٢ × قياس الزاوية المركزية.
- قياس الزاوية المركزية = ٢ × قياس الزاوية المحيطية.

### نتائج مهمة:
1. الزوايا المحيطية المرسومة على القوس نفسه متساوية في القياس.
2. الزاوية المحيطية المرسومة في نصف دائرة تكون **قائمة (٩٠°)**.', is_published = true WHERE id = v_lesson_id;
    END IF;

    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'explanation', 'الزاوية في نصف دائرة', 'إذا كان القوس نصف دائرة (١٨٠°)، فإن الزاوية المركزية ١٨٠° والمحيطية تكون نصفها أي ٩٠°.', 1, true);
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'إيجاد قياس زاوية محيطية', 'إذا كان قياس الزاوية المركزية أ م ب = ٨٠°، فما قياس الزاوية المحيطية أ جـ ب المشتركة معها في القوس أ ب؟', 'قياس الزاوية المحيطية = ١/٢ × ٨٠° = ٤٠°.', 'قياس المحيطية يساوي دائماً نصف المركزية المشتركة في القوس.', 'easy', 1, true);
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'ما قياس الزاوية المحيطية المرسومة في نصف دائرة؟', '[{"id": "A", "text": "٩٠° (زاوية قائمة)"}, {"id": "B", "text": "٤٥°"}, {"id": "C", "text": "٦٠°"}]', '"٩٠° (زاوية قائمة)"', 'لأنها تقابل قوساً قياسه ١٨٠° ونصف الـ ١٨٠° هو ٩٠°.', 'easy', 1, true);
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: الزاوية المحيطية والزاوية المركزية\nالأهداف: أن يتعرف الطالب على مبرهنة الزاوية المحيطية وعلاقتها بالزاوية المركزية المشتركة معها في نفس القوس.\nالمحتوى: # الزاوية المحيطية والمركزية

## المبرهنة الأساسية:
**قياس الزاوية المحيطية يساوي نصف قياس الزاوية المركزية المشتركة معها في القوس نفسه.**
- قياس الزاوية المحيطية = ١/٢ × قياس الزاوية المركزية.
- قياس الزاوية المركزية = ٢ × قياس الزاوية المحيطية.

### نتائج مهمة:
1. الزوايا المحيطية المرسومة على القوس نفسه متساوية في القياس.
2. الزاوية المحيطية المرسومة في نصف دائرة تكون **قائمة (٩٠°)**.', 'الزاوية المحيطية والزاوية المركزية');

    -- ==========================================
    -- الوحدة: الهندسة الإحداثية والتحويلات الهندسية
    -- ==========================================
    SELECT id INTO v_unit_id FROM units WHERE part_id = v_part2_id AND sort_order = 2;
    IF v_unit_id IS NULL THEN
        INSERT INTO units (part_id, title, description, sort_order, is_published)
        VALUES (v_part2_id, 'الهندسة الإحداثية والتحويلات الهندسية', 'البعد بين نقطتين، منتصف قطعة مستقيمة، الانعكاس، الانسحاب، الدوران، والتكبير في المستوى الإحداثي.', 2, true)
        RETURNING id INTO v_unit_id;
    ELSE
        UPDATE units SET title = 'الهندسة الإحداثية والتحويلات الهندسية', description = 'البعد بين نقطتين، منتصف قطعة مستقيمة، الانعكاس، الانسحاب، الدوران، والتكبير في المستوى الإحداثي.', is_published = true WHERE id = v_unit_id;
    END IF;

    -- الدرس: البعد بين نقطتين في المستوى الإحداثي
    SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 1;
    IF v_lesson_id IS NULL THEN
        INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
        VALUES (v_unit_id, 'البعد بين نقطتين في المستوى الإحداثي', 'أن يحسب الطالب المسافة بين أي نقطتين أ(س١، ص١) و ب(س٢، ص٢) باستخدام قانون البعد.', '# قانون البعد بين نقطتين

لتكن النقطتان أ(س١، ص١) و ب(س٢، ص٢) في المستوى الإحداثي:
**البعد (أ ب) = √[ (س٢ - س١)² + (ص٢ - ص١)² ]**

وهذا القانون مشتق مباشرة من مبرهنة فيثاغورس.', 1, true)
        RETURNING id INTO v_lesson_id;
    ELSE
        UPDATE lessons SET title = 'البعد بين نقطتين في المستوى الإحداثي', learning_objectives = 'أن يحسب الطالب المسافة بين أي نقطتين أ(س١، ص١) و ب(س٢، ص٢) باستخدام قانون البعد.', content = '# قانون البعد بين نقطتين

لتكن النقطتان أ(س١، ص١) و ب(س٢، ص٢) في المستوى الإحداثي:
**البعد (أ ب) = √[ (س٢ - س١)² + (ص٢ - ص١)² ]**

وهذا القانون مشتق مباشرة من مبرهنة فيثاغورس.', is_published = true WHERE id = v_lesson_id;
    END IF;

    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'explanation', 'خطوات التطبيق', 'نحسب فرق السينات ونربعه، ونحسب فرق الصادات ونربعه، ثم نجمعهما ونأخذ الجذر التربيعي للناتج.', 1, true);
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'حساب المسافة بين نقطتين', 'أوجد البعد بين النقطتين أ(١، ٢) و ب(٤، ٦).', 'أ ب = √[ (٤ - ١)² + (٦ - ٢)² ]
= √[ (٣)² + (٤)² ]
= √[ ٩ + ١٦ ] = √٢٥ = ٥ وحدات طول.', 'طبقنا قانون فرق السينات تربيع زائد فرق الصادات تربيع تحت الجذر.', 'easy', 1, true);
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'short_answer', 'احسب البعد بين النقطتين (٠، ٠) و (٣، ٤).', NULL, '"٥"', '√[ ٩ + ١٦ ] = √٢٥ = ٥.', 'easy', 1, true);
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: البعد بين نقطتين في المستوى الإحداثي\nالأهداف: أن يحسب الطالب المسافة بين أي نقطتين أ(س١، ص١) و ب(س٢، ص٢) باستخدام قانون البعد.\nالمحتوى: # قانون البعد بين نقطتين

لتكن النقطتان أ(س١، ص١) و ب(س٢، ص٢) في المستوى الإحداثي:
**البعد (أ ب) = √[ (س٢ - س١)² + (ص٢ - ص١)² ]**

وهذا القانون مشتق مباشرة من مبرهنة فيثاغورس.', 'البعد بين نقطتين في المستوى الإحداثي');

    -- الدرس: إحداثيات منتصف قطعة مستقيمة
    SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 2;
    IF v_lesson_id IS NULL THEN
        INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
        VALUES (v_unit_id, 'إحداثيات منتصف قطعة مستقيمة', 'أن يحسب الطالب إحداثيات نقطة المنتصف لقطعة مستقيمة طرفاها أ و ب.', '# منتصف قطعة مستقيمة

إحداثيات نقطة المنتصف م للقطعة المستقيمة الواصلة بين أ(س١، ص١) و ب(س٢، ص٢) هي:
**م = ( (س١ + س٢) / ٢  ،  (ص١ + ص٢) / ٢ )**', 2, true)
        RETURNING id INTO v_lesson_id;
    ELSE
        UPDATE lessons SET title = 'إحداثيات منتصف قطعة مستقيمة', learning_objectives = 'أن يحسب الطالب إحداثيات نقطة المنتصف لقطعة مستقيمة طرفاها أ و ب.', content = '# منتصف قطعة مستقيمة

إحداثيات نقطة المنتصف م للقطعة المستقيمة الواصلة بين أ(س١، ص١) و ب(س٢، ص٢) هي:
**م = ( (س١ + س٢) / ٢  ،  (ص١ + ص٢) / ٢ )**', is_published = true WHERE id = v_lesson_id;
    END IF;

    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'explanation', 'المتوسط الحسابي للإحداثيات', 'نقطة المنتصف هي ببساطة المتوسط الحسابي للسينات والمتوسط الحسابي للصادات.', 1, true);
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'إيجاد نقطة المنتصف', 'أوجد إحداثيات منتصف القطعة أ ب حيث أ(٢، ٤) و ب(٦، ٨).', 'م = ( (٢ + ٦)/٢ ، (٤ + ٨)/٢ ) = ( ٨/٢ ، ١٢/٢ ) = (٤، ٦).', 'جمعنا السينات وقسمنا على ٢، وجمعنا الصادات وقسمنا على ٢.', 'easy', 1, true);
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'short_answer', 'ما إحداثيات منتصف القطعة بين (٠، ٠) و (٦، ٤)؟', NULL, '"(٣، ٢)"', '٦/٢ = ٣ و ٤/٢ = ٢، إذن النقطة هي (٣، ٢).', 'easy', 1, true);
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: إحداثيات منتصف قطعة مستقيمة\nالأهداف: أن يحسب الطالب إحداثيات نقطة المنتصف لقطعة مستقيمة طرفاها أ و ب.\nالمحتوى: # منتصف قطعة مستقيمة

إحداثيات نقطة المنتصف م للقطعة المستقيمة الواصلة بين أ(س١، ص١) و ب(س٢، ص٢) هي:
**م = ( (س١ + س٢) / ٢  ،  (ص١ + ص٢) / ٢ )**', 'إحداثيات منتصف قطعة مستقيمة');

    -- ==========================================
    -- الوحدة: الإحصاء
    -- ==========================================
    SELECT id INTO v_unit_id FROM units WHERE part_id = v_part2_id AND sort_order = 3;
    IF v_unit_id IS NULL THEN
        INSERT INTO units (part_id, title, description, sort_order, is_published)
        VALUES (v_part2_id, 'الإحصاء', 'مقاييس النزعة المركزية: المتوسط الحسابي، المنوال، الوسيط، والتكرار المتجمع الصاعد والهابط.', 3, true)
        RETURNING id INTO v_unit_id;
    ELSE
        UPDATE units SET title = 'الإحصاء', description = 'مقاييس النزعة المركزية: المتوسط الحسابي، المنوال، الوسيط، والتكرار المتجمع الصاعد والهابط.', is_published = true WHERE id = v_unit_id;
    END IF;

    -- الدرس: المتوسط الحسابي والمنوال والوسيط
    SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 1;
    IF v_lesson_id IS NULL THEN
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
        RETURNING id INTO v_lesson_id;
    ELSE
        UPDATE lessons SET title = 'المتوسط الحسابي والمنوال والوسيط', learning_objectives = 'أن يحسب الطالب مقاييس النزعة المركزية الثلاثة لمجموعة بيانات ويميز استخداماتها.', content = '# مقاييس النزعة المركزية

## ١. المتوسط الحسابي (س̄):
المتوسط الحسابي = مجموع القيم / عدد القيم
**س̄ = (∑ س) / ن**

## ٢. المنوال:
هو القيمة **الأكثر تكراراً** (أو شيوعاً) بين القيم.
- قد يكون للبيانات منوال واحد، أو أكثر من منوال، أو لا يوجد منوال.

## ٣. الوسيط:
هو القيمة التي تتوسط القيم تماماً بعد **ترتيبها تصاعدياً أو تنازلياً**.
- إذا كان عدد القيم ن فردياً: رتبة الوسيط = (ن + ١) / ٢.
- إذا كان عدد القيم ن زوجياً: نأخذ متوسط القيمتين اللتين في المنتصف.', is_published = true WHERE id = v_lesson_id;
    END IF;

    DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'explanation', 'أهمية الترتيب في الوسيط', 'الخطوة الإلزامية الأولى لحساب الوسيط هي دائماً ترتيب الأعداد تصاعدياً من الأصغر للأكبر.', 1, true);
    DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'حساب المقاييس لمجموعة قيم', 'للقيم التالية: ٥ ، ٧ ، ٣ ، ٧ ، ٨. احسب: ١) المتوسط الحسابي ، ٢) المنوال ، ٣) الوسيط.', '١) المتوسط = (٥ + ٧ + ٣ + ٧ + ٨) / ٥ = ٣٠ / ٥ = ٦.
٢) المنوال = ٧ (لأنه تكرر مرتين).
٣) الترتيب التصاعدي: ٣ ، ٥ ، ٧ ، ٧ ، ٨. القيمة التي في المنتصف هي ٧، إذن الوسيط = ٧.', 'تم تطبيق القواعد الثلاث بدقة بعد الترتيب.', 'medium', 1, true);
    DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'short_answer', 'ما هو منوال الأعداد: ٤ ، ٩ ، ٤ ، ٦ ، ٤ ، ٧؟', NULL, '"٤"', 'العدد ٤ هو الأكثر تكراراً (تكرر ٣ مرات).', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'short_answer', 'احسب المتوسط الحسابي للأعداد: ١٠ ، ٢٠ ، ٣٠.', NULL, '"٢٠"', 'مجموعها ٦٠ مقسوماً على عددها ٣ يساوي ٢٠.', 'easy', 2, true);
    DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
    INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: المتوسط الحسابي والمنوال والوسيط\nالأهداف: أن يحسب الطالب مقاييس النزعة المركزية الثلاثة لمجموعة بيانات ويميز استخداماتها.\nالمحتوى: # مقاييس النزعة المركزية

## ١. المتوسط الحسابي (س̄):
المتوسط الحسابي = مجموع القيم / عدد القيم
**س̄ = (∑ س) / ن**

## ٢. المنوال:
هو القيمة **الأكثر تكراراً** (أو شيوعاً) بين القيم.
- قد يكون للبيانات منوال واحد، أو أكثر من منوال، أو لا يوجد منوال.

## ٣. الوسيط:
هو القيمة التي تتوسط القيم تماماً بعد **ترتيبها تصاعدياً أو تنازلياً**.
- إذا كان عدد القيم ن فردياً: رتبة الوسيط = (ن + ١) / ٢.
- إذا كان عدد القيم ن زوجياً: نأخذ متوسط القيمتين اللتين في المنتصف.', 'المتوسط الحسابي والمنوال والوسيط');

END $$;
COMMIT;