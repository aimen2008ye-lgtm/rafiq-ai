-- ===========================================================================
-- Complete 36 Official Ministry Lessons for Arabic Language - Part 2 (Grade 9)
-- Units 13 to 24 across Reading, Texts, Grammar, Morphology, and Dictation
-- Matching official textbook: كتب_الصف_التاسع/arabic_9_2.pdf
-- ===========================================================================
\encoding UTF8

DO $$
DECLARE
    v_grade_id integer;
    v_subj_id integer;
    v_gs_id integer;
    v_part2_id integer;
    v_doc2_id integer;
    v_unit_id integer;
    v_lesson_id integer;
BEGIN
    SELECT id INTO v_grade_id FROM grades WHERE sort_order = 9;
    IF v_grade_id IS NULL THEN
        RAISE EXCEPTION 'Grade 9 not found in grades table.';
    END IF;

    SELECT id INTO v_subj_id FROM subjects WHERE code = 'arabic';
    IF v_subj_id IS NULL THEN
        RAISE EXCEPTION 'Subject arabic not found in subjects table.';
    END IF;

    INSERT INTO grade_subjects (grade_id, subject_id)
    VALUES (v_grade_id, v_subj_id)
    ON CONFLICT (grade_id, subject_id) DO UPDATE SET grade_id = EXCLUDED.grade_id
    RETURNING id INTO v_gs_id;

    -- Part 2
    INSERT INTO parts (grade_subject_id, part_number, title)
    VALUES (v_gs_id, 2, 'اللغة العربية - الجزء الثاني')
    ON CONFLICT (grade_subject_id, part_number) DO UPDATE SET title = EXCLUDED.title
    RETURNING id INTO v_part2_id;

    -- Document Part 2
    SELECT id INTO v_doc2_id FROM curriculum_documents WHERE file_url = 'كتب_الصف_التاسع/arabic_9_2.pdf' AND part_id = v_part2_id;
    IF v_doc2_id IS NULL THEN
        INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
        VALUES (v_grade_id, v_subj_id, v_part2_id, 'كتاب اللغة العربية - الجزء الثاني', 'كتب_الصف_التاسع/arabic_9_2.pdf', true)
        RETURNING id INTO v_doc2_id;
    ELSE
        UPDATE curriculum_documents SET title = 'كتاب اللغة العربية - الجزء الثاني', processed = true WHERE id = v_doc2_id;
    END IF;

    -- Clean old units and chunks for Part 2 cleanly
    DELETE FROM curriculum_chunks WHERE document_id = v_doc2_id;
    DELETE FROM units WHERE part_id = v_part2_id;


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part2_id, 'الوحدة الثالثة عشرة: الهُوِيَّةُ الإِيمَانِيَّةُ', 'الرقابة الإلهية (قراءة وفهم)، والمجرد والمزيد صرفياً، وتطبيقات همزتي الوصل والقطع.', 1, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الرقابة الإلهية (قراءة وفهم واستيعاب)', 'أن يستشعر الطالب عظمة مراقبة الله في السر والعلن وأثر الضمير الحي في استقامة المجتمع.', '# الرقابة الإلهية وأثرها في السلوك

## محاور النص القرائي:
1. استشعار معية الله وإحاطته الشاملة: ﴿وهو معكم أين ما كنتم﴾.
2. الرقابة الذاتية الإيمانية أقوى من كل أجهزة الرقابة والقوانين الوضعية.
3. أثر الرقابة الإلهية في نزاهة الموظف، وأمانة التاجر، وإخلاص الطالب، وصيانة المال العام.
4. تجنب المعاصي في الخلوات وجزاء من خاف مقام ربه جنتان.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'reading_comprehension', 'ثمار الرقابة الإلهية', 'الضمير الحي المتصل بالله يمنع الفساد من جذوره قبل وقوعه.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'أثر المراقبة', 'كيف تحمي الرقابة الإلهية المجتمع من الرشوة وخيانة الأمانة؟', 'لأن المؤمن يدرك أن الله يراه ومطلع على سريرته، فلا يرتكب الحرام وإن غابت عيون الناس.', 'الوازع الإيماني هو الحصن المنيع للنزاهة.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هو أقوى رادع يمنع الإنسان من ارتكاب الذنوب في الخلوات؟', '["استشعار الرقابة الإلهية ومخافة الله", "الخوف من العقاب الدنيوي فقط", "رأي الأصدقاء", "القوانين وحدها"]'::jsonb, '"استشعار الرقابة الإلهية ومخافة الله"'::jsonb, 'مراقبة الله تعالى في السر أعظم مظاهر الإيمان وصدق التقوى.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# الرقابة الإلهية وأثرها في السلوك

## محاور النص القرائي:
1. استشعار معية الله وإحاطته الشاملة: ﴿وهو معكم أين ما كنتم﴾.
2. الرقابة الذاتية الإيمانية أقوى من كل أجهزة الرقابة والقوانين الوضعية.
3. أثر الرقابة الإلهية في نزاهة الموظف، وأمانة التاجر، وإخلاص الطالب، وصيانة المال العام.
4. تجنب المعاصي في الخلوات وجزاء من خاف مقام ربه جنتان.', 'الرقابة الإلهية, الهوية الإيمانية, الأمانة, الضمير الحي, وهو معكم أينما كنتم', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'النحو والصرف: الفعل المجرد والفعل المزيد', 'أن يميز الطالب بين الفعل المجرد (ثلاثي ورباعي) والفعل المزيد بحرف أو حرفين أو ثلاثة أحرف.', '# الفعل المجرد والفعل المزيد

## 1. الفعل المجرد:
ما كانت جميع حروفه أصلية لا يسقط منها حرف في تصاريف الكلمة:
- **ثلاثي مجرد:** كتبَ، خرجَ، علمَ.
- **رباعي مجرد:** دحرجَ، زلزلَ، بعثرَ.

## 2. الفعل المزيد:
ما زاد على حروفه الأصلية حرف أو أكثر من حروف الزيادة (سألتمونيها):
- **ثلاثي مزيد بحرف:** أخرجَ (الهمزة)، شاركَ (الألف)، قدَّمَ (التضعيف).
- **ثلاثي مزيد بحرفين:** انطلقَ (الألف والنون)، اجتمعَ (الألف والتاء)، تعلَّمَ (التاء والتضعيف).
- **ثلاثي مزيد بثلاثة أحرف:** استخرجَ (الهمزة والسين والتاء).
- **رباعي مزيد بحرف:** تدحرجَ، تزلزلَ.', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'morphology_rule', 'مقياس التجرد والزيادة', 'يحكم على تجرد الفعل أو زيادته في صيغة الماضي للغائب المفرد (هو).', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تجريد الفعل', 'حدد نوع الفعل (يستغفرون) من حيث التجرد والزيادة.', 'نأتي بالماضي المفرد: (استغفرَ)، حروفه الأصلية: (غ، ف، ر)، إذاً هو فعل ثلاثي مزيد بثلاثة أحرف (الهمزة والسين والتاء).', 'الضمائر وأحرف المضارعة لا تعد من أحرف الزيادة الصرفية.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'أي من الأفعال التالية يعتبر فعلاً ثلاثياً مجرداً؟', '["جلسَ", "أكرمَ", "انطلقَ", "استعملَ"]'::jsonb, '"جلسَ"'::jsonb, 'جلسَ جميع حروفه أصلية ولا تسقط في أي تصريف.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# الفعل المجرد والفعل المزيد

## 1. الفعل المجرد:
ما كانت جميع حروفه أصلية لا يسقط منها حرف في تصاريف الكلمة:
- **ثلاثي مجرد:** كتبَ، خرجَ، علمَ.
- **رباعي مجرد:** دحرجَ، زلزلَ، بعثرَ.

## 2. الفعل المزيد:
ما زاد على حروفه الأصلية حرف أو أكثر من حروف الزيادة (سألتمونيها):
- **ثلاثي مزيد بحرف:** أخرجَ (الهمزة)، شاركَ (الألف)، قدَّمَ (التضعيف).
- **ثلاثي مزيد بحرفين:** انطلقَ (الألف والنون)، اجتمعَ (الألف والتاء)، تعلَّمَ (التاء والتضعيف).
- **ثلاثي مزيد بثلاثة أحرف:** استخرجَ (الهمزة والسين والتاء).
- **رباعي مزيد بحرف:** تدحرجَ، تزلزلَ.', 'الفعل المجرد والمزيد, ثلاثي مجرد, رباعي مجرد, حروف الزيادة, سألتمونيها, صرف تاسع', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الإملاء: تطبيقات على همزتي الوصل والقطع', 'أن يطبق الطالب قواعد همزتي الوصل والقطع على الأفعال المجردة والمزيدة بدقة تامة.', '# تطبيقات همزتي الوصل والقطع في الأفعال

## ضوابط الهمزة في الأفعال:
- **ماضي وأمر ومصدر الثلاثي:** قطع (أخذَ، أمراً) / وأمر الثلاثي وصل (اكتبْ).
- **الرباعي (ماضيه وأمره ومصدره):** قطع دائماً (أكرمَ، أَكْرِمْ، إكراماً).
- **الخماسي والسداسي (ماضيهما وأمرهما ومصدرهما):** وصل دائماً (انطلقَ، انطلِقْ، انطلاقاً / استغفرَ، استغفِرْ، استغفاراً).', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'spelling_drill', 'الربط الصرفي الإملائي', 'الرباعي قطع كله، والخماسي والسداسي وصل كله.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'همزة الرباعي', 'ما نوع الهمزة في كلمة (إتقان)؟ ولماذا؟', 'همزة قطع؛ لأنها مصدر للفعل الرباعي (أتقنَ).', 'مصادر الأفعال الرباعية همزتها قطع مكسورة.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما نوع الهمزة في أمر الفعل السداسي (استغفرْ)؟', '["همزة وصل", "همزة قطع", "همزة متوسطة", "همزة ممدودة"]'::jsonb, '"همزة وصل"'::jsonb, 'أمر الفعل السداسي يكتب بهمزة وصل دائماً.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# تطبيقات همزتي الوصل والقطع في الأفعال

## ضوابط الهمزة في الأفعال:
- **ماضي وأمر ومصدر الثلاثي:** قطع (أخذَ، أمراً) / وأمر الثلاثي وصل (اكتبْ).
- **الرباعي (ماضيه وأمره ومصدره):** قطع دائماً (أكرمَ، أَكْرِمْ، إكراماً).
- **الخماسي والسداسي (ماضيهما وأمرهما ومصدرهما):** وصل دائماً (انطلقَ، انطلِقْ، انطلاقاً / استغفرَ، استغفِرْ، استغفاراً).', 'همزة الوصل والقطع, همزة الخماسي والسداسي, همزة الرباعي, إملاء تاسع', 1);


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part2_id, 'الوحدة الرابعة عشرة: مَعَ الرَّسُولِ وَالرِّسَالَةِ', 'ثقافة الاتباع (نصوص وتذوق)، والجامد والمشتق صرفياً، وتطبيقات الهمزة المتوسطة إملائياً.', 2, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'ثقافة الاتباع (نصوص وتذوق)', 'أن يتعرف الطالب على وجوب اتباع النبي ﷺ والاقتداء بسنته وأخلاقه وصدق محبته عملياً.', '# ثقافة الاتباع والاقتداء بالنبي ﷺ

## مضامين النص:
- الاتباع دليل صدق المحبة: ﴿قل إن كنتم تحبون الله فاتبعوني يحببكم الله﴾.
- التمسك بالمنهج النبوي في الشجاعة والرحمة والعدل والوفاء بالعهود.
- نبذ الابتداع ومخالفة الهدي النبوي الشريف.
- مكانة الرسول القدوة في بناء الأمة الواعية المنتصرة.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'literary_value', 'الاتباع العملي', 'المحبة ليست مشاعر مجردة بل عمل واستقامة على صراط الرسول ﷺ.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'دليل المحبة', 'ما الدليل القرآني على أن اتباع النبي ﷺ شرط لمحبة الله للعبد؟', 'قوله تعالى: ﴿قُلْ إِن كُنتُمْ تُحِبُّونَ اللَّهَ فَاتَّبِعُونِي يُحْبِبْكُمُ اللَّهُ وَيَغْفِرْ لَكُمْ ذُنُوبَكُمْ﴾.', 'تلازم الاتباع ونيل المحبة والمغفرة.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هو المقياس الحقيقي لصدق محبة المسلم لرسول الله ﷺ؟', '["اتباع سنته والعمل بأخلاقه وتوجيهاته", "الادعاء باللسان فقط", "كثرة الكلام بلا عمل", "ترك التكاليف"]'::jsonb, '"اتباع سنته والعمل بأخلاقه وتوجيهاته"'::jsonb, 'الاتباع الصادق هو البرهان العملي للمحبة.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# ثقافة الاتباع والاقتداء بالنبي ﷺ

## مضامين النص:
- الاتباع دليل صدق المحبة: ﴿قل إن كنتم تحبون الله فاتبعوني يحببكم الله﴾.
- التمسك بالمنهج النبوي في الشجاعة والرحمة والعدل والوفاء بالعهود.
- نبذ الابتداع ومخالفة الهدي النبوي الشريف.
- مكانة الرسول القدوة في بناء الأمة الواعية المنتصرة.', 'ثقافة الاتباع, مع الرسول والرسالة, فاتبعوني يحببكم الله, الاقتداء بالنبي', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'النحو والصرف: الاسم الجامد والاسم المشتق', 'أن يميز الطالب بين الاسم الجامد (ذات ومصدر) والاسم المشتق وأبرز المشتقات.', '# الاسم الجامد والاسم المشتق

## 1. الاسم الجامد:
ما لم يؤخذ من غيره، وهو نوعان:
- **اسم ذات:** ما يدرك بالحواس وله جرم (شمس، قمر، حجر، رجل).
- **اسم معنى (المصدر الأصلي):** ما يدرك بالعقل ويدل على حدث مجرد من الزمان (عدل، شجاعة، فهم، صدق).

## 2. الاسم المشتق:
ما أخذ من غيره (من المصدر أو الفعل) ليدل على شيء موصوف بصفة:
- المشتقات: اسم الفاعل، اسم المفعول، صيغ المبالغة، الصفة المشبهة، اسم التفضيل، اسما الزمان والمكان، واسم الآلة.', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'morphology_rule', 'أصل المشتقات', 'المصدر هو أصل المشتقات عند جمهور البصريين لأنه يدل على الحدث المجرد.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'الجامد والمشتق', 'بين الجامد والمشتق في: «شجاعةُ القائدِ ظاهرةٌ».', 'شجاعة: اسم جامد (اسم معنى/مصدر). القائد: اسم مشتق (اسم فاعل). ظاهرة: اسم مشتق (اسم فاعل).', 'الجامد لم يؤخذ من غيره والمشتق مأخوذ من غيره.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'أي من الكلمات التالية يعتبر اسماً جامداً يدل على ذات؟', '["جبل", "كاتب", "مكتوب", "عالم"]'::jsonb, '"جبل"'::jsonb, 'جبل اسم جامد يدل على ذات مجسمة تدرك بالحواس.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# الاسم الجامد والاسم المشتق

## 1. الاسم الجامد:
ما لم يؤخذ من غيره، وهو نوعان:
- **اسم ذات:** ما يدرك بالحواس وله جرم (شمس، قمر، حجر، رجل).
- **اسم معنى (المصدر الأصلي):** ما يدرك بالعقل ويدل على حدث مجرد من الزمان (عدل، شجاعة، فهم، صدق).

## 2. الاسم المشتق:
ما أخذ من غيره (من المصدر أو الفعل) ليدل على شيء موصوف بصفة:
- المشتقات: اسم الفاعل، اسم المفعول، صيغ المبالغة، الصفة المشبهة، اسم التفضيل، اسما الزمان والمكان، واسم الآلة.', 'الجامد والمشتق, اسم ذات, اسم معنى, المصدر, المشتقات, صرف تاسع', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الإملاء: تطبيقات وتدريبات على الهمزة المتوسطة', 'أن يتقن الطالب قاعدة أقوى الحركات في رسم الهمزة المتوسطة (على نبرة، واو، ألف، سطر).', '# رسم الهمزة المتوسطة وقاعدة أقوى الحركات

## سلم الحركات من حيث القوة:
1. **الكسرة** (أقوى الحركات وتناسبها الياء/النبرة: ئـ).
2. **الضمة** (وتناسبها الواو: ؤ).
3. **الفتحة** (وتناسبها الألف: أ).
4. **السكون** (أضعف الحركات).

## القاعدة العامة:
ننظر إلى حركة الهمزة وحركة الحرف الذي قبلها، ونكتب الهمزة على حرف يناسب أقوى الحركتين (سُئِل، يُؤْمِن، يَأْكُل).', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'spelling_rule', 'مقارنة الحركتين', 'الكسرة تغلب سائر الحركات دوماً، تليها الضمة، ثم الفتحة.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'كتابة سُئل', 'لماذا كتبت الهمزة على نبرة في كلمة (سُئِلَ)؟', 'لأن الهمزة مكسورة وما قبلها مضموم، والكسرة أقوى من الضمة فيناسبها الياء (النبرة).', 'تطبيق قاعدة أقوى الحركات.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما الحرف الذي تكتب عليه الهمزة في كلمة (يَـ...ـمَل) إذا كانت ساكنة بعد فتح؟', '["على الألف (يَأْمَل)", "على الواو", "على نبرة", "على السطر"]'::jsonb, '"على الألف (يَأْمَل)"'::jsonb, 'الفتحة أقوى من السكون فيناسبها الألف.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# رسم الهمزة المتوسطة وقاعدة أقوى الحركات

## سلم الحركات من حيث القوة:
1. **الكسرة** (أقوى الحركات وتناسبها الياء/النبرة: ئـ).
2. **الضمة** (وتناسبها الواو: ؤ).
3. **الفتحة** (وتناسبها الألف: أ).
4. **السكون** (أضعف الحركات).

## القاعدة العامة:
ننظر إلى حركة الهمزة وحركة الحرف الذي قبلها، ونكتب الهمزة على حرف يناسب أقوى الحركتين (سُئِل، يُؤْمِن، يَأْكُل).', 'الهمزة المتوسطة, أقوى الحركات, الكسرة والضمة, رسم الهمزة, إملاء تاسع', 1);


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part2_id, 'الوحدة الخامسة عشرة: الصِّنَاعَةُ', 'صناعة الأدوية (قراءة وتحليل)، والميزان الصرفي، وإملاء اختباري وتطبيقات.', 3, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'صناعة الأدوية (قراءة وتحليل)', 'أن يتعرف الطالب على أهمية الصناعات الدوائية الوطنية في تحقيق الأمن الدوائي والاكتفاء الذاتي والتنمية الاقتصادية.', '# صناعة الأدوية والأمن القومي

## محاور الدرس:
1. أهمية قطاع الدواء كركيزة أساسية من ركائز السيادة الوطنية والصحة العامة.
2. مراحل تصنيع الدواء: البحث العلمي، استخلاص المواد الفعالة من الأعشاب الطبية، الاختبارات المعملية، والرقابة على الجودة.
3. مقومات نجاح الصناعة الدوائية في اليمن: الكوادر الصيدلانية، الثروة النباتية المتنوعة، وتشجيع الاستثمار المحلي.
4. تحديات الحصار ومسؤولية دعم المنتج الوطني لتقليص فاتورة الاستيراد.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'industrial_awareness', 'الأمن الدوائي', 'الدواء والغذاء صنوان لا غنى عنهما لحرية القرار واستقلال الشعوب.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'التنوع النباتي', 'كيف تسهم الطبيعة اليمنية في دعم الصناعات الدوائية؟', 'باحتوائها على مئات الأنواع من النباتات والأعشاب الطبية النادرة ذات الخصائص العلاجية العالية.', 'ثروة طبيعية واعدة للصناعات الدوائية.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما الهدف الاستراتيجي الأهم لتشجيع مصانع الأدوية المحلية؟', '["تحقيق الاكتفاء الذاتي والأمن الدوائي للوطن", "زيادة الاستيراد", "رفع الأسعار", "الاعتماد على الخارج"]'::jsonb, '"تحقيق الاكتفاء الذاتي والأمن الدوائي للوطن"'::jsonb, 'الأمن الدوائي جزء لا يتجزأ من الأمن القومي.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# صناعة الأدوية والأمن القومي

## محاور الدرس:
1. أهمية قطاع الدواء كركيزة أساسية من ركائز السيادة الوطنية والصحة العامة.
2. مراحل تصنيع الدواء: البحث العلمي، استخلاص المواد الفعالة من الأعشاب الطبية، الاختبارات المعملية، والرقابة على الجودة.
3. مقومات نجاح الصناعة الدوائية في اليمن: الكوادر الصيدلانية، الثروة النباتية المتنوعة، وتشجيع الاستثمار المحلي.
4. تحديات الحصار ومسؤولية دعم المنتج الوطني لتقليص فاتورة الاستيراد.', 'صناعة الأدوية, الأمن الدوائي, المنتج الوطني, الأعشاب الطبية, الصناعة في اليمن', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'النحو والصرف: الميزان الصرفي وضوابطه', 'أن يتقن الطالب وزن الكلمات المجردة والمزيدة بـ (فَعَلَ) ومعرفة الحروف الزائدة والمحذوفة.', '# الميزان الصرفي

## 1. أصل الميزان الصرفي:
وضع علماء الصرف كلمة (فَعَلَ) ميزاناً للكلمات الثلاثية:
- الفاء تقابل الحرف الأصلي الأول (فاء الكلمة).
- العين تقابل الحرف الأصلي الثاني (عين الكلمة).
- اللام تقابل الحرف الأصلي الثالث (لام الكلمة).

## 2. قواعد الوزن:
- **الثلاثي المجرد:** كَتَبَ (فَعَلَ)، كَرُمَ (فَعُلَ)، حَسِبَ (فَعِلَ).
- **الرباعي المجرد:** يزاد لام ثانية: دَحْرَجَ (فَعْلَلَ).
- **المزيد:** ينزل الحرف الزائد بنفس حركته وموقعه في الميزان: انْطَلَقَ (انْفَعَلَ)، اسْتَخْرَجَ (اسْتَفْعَلَ).
- **المحذوف:** يحذف ما يقابله في الميزان: قُلْ (فُلْ)، قِفْ (عِلْ)، اسْعَ (افْعَ).', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'morphology_rule', 'مراعاة الحذف في الميزان', 'إذا حذف حرف أصلي من الكلمة حذف نظيره من الميزان: وَصَلَ (فَعَلَ) -> صِلْ (عِلْ).', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'وزن كلمة فيها حذف', 'زن الكلمات التالية بميزان الصرف: (اسْتَقَامَ، قِفْ).', 'اسْتَقَامَ: اسْتَفَالَ (لأن أصلها استقوم). قِفْ: عِلْ (لأن فاء الكلمة الواو حذفت: وقف).', 'تطبيق دقيق لقواعد الزيادة والحذف في الميزان.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما الوزن الصرفي الصحيح لفعل الأمر (قُلْ)؟', '["فُلْ", "فَعْلْ", "عِلْ", "عَفْ"]'::jsonb, '"فُلْ"'::jsonb, 'أصلها (قَوَلَ)، حذفت عين الكلمة (الواو) فصار الوزن (فُلْ).', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# الميزان الصرفي

## 1. أصل الميزان الصرفي:
وضع علماء الصرف كلمة (فَعَلَ) ميزاناً للكلمات الثلاثية:
- الفاء تقابل الحرف الأصلي الأول (فاء الكلمة).
- العين تقابل الحرف الأصلي الثاني (عين الكلمة).
- اللام تقابل الحرف الأصلي الثالث (لام الكلمة).

## 2. قواعد الوزن:
- **الثلاثي المجرد:** كَتَبَ (فَعَلَ)، كَرُمَ (فَعُلَ)، حَسِبَ (فَعِلَ).
- **الرباعي المجرد:** يزاد لام ثانية: دَحْرَجَ (فَعْلَلَ).
- **المزيد:** ينزل الحرف الزائد بنفس حركته وموقعه في الميزان: انْطَلَقَ (انْفَعَلَ)، اسْتَخْرَجَ (اسْتَفْعَلَ).
- **المحذوف:** يحذف ما يقابله في الميزان: قُلْ (فُلْ)، قِفْ (عِلْ)، اسْعَ (افْعَ).', 'الميزان الصرفي, فعل وفعلل, وزن الكلمات, الحروف الزائدة والمحذوفة, صرف تاسع', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الإملاء: تطبيقات إملائية اختبارية', 'أن يطبق الطالب قواعد الهمزات والميزان الصرفي في قطعة إملائية موجهة.', '# تدريبات إملائية اختبارية

- كتابة قطعة إملائية تتناول موضوع النهضة الصناعية وتشتمل على همزات متوسطة ووصل وقطع.
- التدرب على تصويب الأخطاء الإملائية وتبرير الرسم وفق القواعد.
- ضبط الكلمات بالشكل التام وتطبيق علامات الترقيم.', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'test_drill', 'الكتابة السليمة', 'الجمع بين دقة الرسم الإملائي وضبط الحركات الصرفية.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تبرير همزة', 'علل كتابة الهمزة في كلمة (مُؤْتَمَر).', 'همزة متوسطة ساكنة بعد ضم، والضمة أقوى من السكون فيناسبها الواو.', 'قاعدة أقوى الحركات في الهمزة المتوسطة.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما سبب كتابة الهمزة على الواو في كلمة (مُؤْمِن)؟', '["لأنها ساكنة بعد ضم والضمة أقوى من السكون", "لأنها مفتوحة", "لأنها متطرفة", "للزينة"]'::jsonb, '"لأنها ساكنة بعد ضم والضمة أقوى من السكون"'::jsonb, 'الضمة تقتضي كتابة الهمزة المتوسطة على الواو.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# تدريبات إملائية اختبارية

- كتابة قطعة إملائية تتناول موضوع النهضة الصناعية وتشتمل على همزات متوسطة ووصل وقطع.
- التدرب على تصويب الأخطاء الإملائية وتبرير الرسم وفق القواعد.
- ضبط الكلمات بالشكل التام وتطبيق علامات الترقيم.', 'إملاء اختباري, الهمزة على الواو, مؤتمر, مؤمن, تطبيقات إملائية', 1);


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part2_id, 'الوحدة السادسة عشرة: قِيَمٌ أَخْلاقِيَّةٌ', 'قصيدة النخلة الحمقاء (نصوص وتذوق)، ومصادر الأفعال الثلاثية والرباعية، والألف اللينة في الأسماء.', 4, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'النخلة الحمقاء (نصوص وتذوق شعري)', 'أن يحلل الطالب الرمزية الشعرية في قصيدة إيليا أبي ماضي حول سوء عاقبة الأنانية والبخل في الحياة.', '# قصيدة النخلة الحمقاء (إيليا أبو ماضي)

## الرمزية وفكرة النص:
- **الرمز:** النخلة الحمقاء رمز للإنسان الأناني البخيل الذي يرفض أن يقدم خيره وظله وثمره للآخرين.
- **الحماقة والقرار الخاطئ:** قررت النخلة ألا تجود بثمرها ولا ظلها لئلا يستفيد غيرها.
- **العاقبة الحتمية:** لما جف بستانها ولم تعد تؤتي نفعاً، قطعها الحطاب وألقاها في النار حطباً تأكله النيران.
- **الحكمة:** الحياة أخذ وعطاء، ومن عاش لنفسه فقط مات مذموماً لا يذكره أحد بخير.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'symbolic_poetry', 'مغزى القصيدة', 'البخل والأنانية يؤديان إلى الهلاك والعزلة، وقيمة الإنسان بما يقدمه لمجتمعه.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'الرمزية في النص', 'إلى ماذا ترمز (النخلة الحمقاء) في القصيدة؟', 'ترمز إلى الشخص البخيل الأناني الذي يحبس فضل ماله وعلمه عن الناس.', 'توظيف الرمز الشعري لنقل موعظة أخلاقية بليغة.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ماذا كان مصير النخلة الحمقاء في نهاية القصيدة بسبب بخلها وأنانيتها؟', '["قطعها الحطاب وألقاها في النار حطباً يابساً", "أصبحت أطول نخلة", "سقيت بالماء", "كوفئت بالبقاء"]'::jsonb, '"قطعها الحطاب وألقاها في النار حطباً يابساً"'::jsonb, 'جزاء من منع خيره عن محيطه أن يقطع ويلقى حطباً.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# قصيدة النخلة الحمقاء (إيليا أبو ماضي)

## الرمزية وفكرة النص:
- **الرمز:** النخلة الحمقاء رمز للإنسان الأناني البخيل الذي يرفض أن يقدم خيره وظله وثمره للآخرين.
- **الحماقة والقرار الخاطئ:** قررت النخلة ألا تجود بثمرها ولا ظلها لئلا يستفيد غيرها.
- **العاقبة الحتمية:** لما جف بستانها ولم تعد تؤتي نفعاً، قطعها الحطاب وألقاها في النار حطباً تأكله النيران.
- **الحكمة:** الحياة أخذ وعطاء، ومن عاش لنفسه فقط مات مذموماً لا يذكره أحد بخير.', 'النخلة الحمقاء, إيليا أبو ماضي, نصوص وتذوق, قيم أخلاقية, الرمزية الشعرية, نبذ البخل', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'النحو والصرف: مصادر الأفعال الثلاثية والرباعية', 'أن يميز الطالب بين المصادر السماعية والقياسية للأفعال الثلاثية وأوزان مصادر الأفعال الرباعية القياسية.', '# مصادر الأفعال الثلاثية والرباعية

## 1. مصادر الأفعال الثلاثية (سماعية وقياسية دلالية):
- ما دل على حرفة: فِعَالَة (زراعة، تجارة، نجارة).
- ما دل على امتناع: فِعَال (إباء، نفار).
- ما دل على اضطراب وحركة: فَعَلَان (طيران، غليان).
- ما دل على مرض: فُعَال (زكام، صداع).
- ما دل على لون: فُعْلَة (حمرة، خضرة).
- ما دل على صوت: فُعَال أو فَعِيل (نباح، صهيل).

## 2. مصادر الأفعال الرباعية (قياسية كلها):
- أَفْعَلَ -> إِفْعَال (أكرمَ -> إكراماً).
- فَعَّلَ -> تَفْعِيل (علَّمَ -> تعليماً).
- فَاعَلَ -> مُفَاعَلَة وفِعَال (قاتلَ -> مقاتلة وقِتالاً).
- فَعْلَلَ -> فَعْلَلَة وفِعْلَال (دحرجَ -> دحرجة، زلزلَ -> زلزلة وزِلزالاً).', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'morphology_rule', 'قياسية الرباعي', 'مصادر الرباعي كلها قياسية تخضع لقواعد صرفية منضبطة بحسب وزن الفعل.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'صياغة مصدر رباعي', 'هات المصدر من الفعلين: (أَحْسَنَ، جَادَلَ).', 'أَحْسَنَ: إِحْسَاناً (على وزن إفعال). جَادَلَ: مُجَادَلَةً وجِدَالاً (على وزن مفاعلة وفعال).', 'تطبيق أوزان مصادر الرباعي القياسية.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما وزن مصدر الفعل الثلاثي الدال على حركة واضطراب مثل (غَلَى وغَلَيَان)؟', '["فَعَلَان", "فُعَال", "فِعَالَة", "فُعْلَة"]'::jsonb, '"فَعَلَان"'::jsonb, 'ما دل على حركة واضطراب يأتي مصدره على وزن فَعَلَان (غليان، فيضان).', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# مصادر الأفعال الثلاثية والرباعية

## 1. مصادر الأفعال الثلاثية (سماعية وقياسية دلالية):
- ما دل على حرفة: فِعَالَة (زراعة، تجارة، نجارة).
- ما دل على امتناع: فِعَال (إباء، نفار).
- ما دل على اضطراب وحركة: فَعَلَان (طيران، غليان).
- ما دل على مرض: فُعَال (زكام، صداع).
- ما دل على لون: فُعْلَة (حمرة، خضرة).
- ما دل على صوت: فُعَال أو فَعِيل (نباح، صهيل).

## 2. مصادر الأفعال الرباعية (قياسية كلها):
- أَفْعَلَ -> إِفْعَال (أكرمَ -> إكراماً).
- فَعَّلَ -> تَفْعِيل (علَّمَ -> تعليماً).
- فَاعَلَ -> مُفَاعَلَة وفِعَال (قاتلَ -> مقاتلة وقِتالاً).
- فَعْلَلَ -> فَعْلَلَة وفِعْلَال (دحرجَ -> دحرجة، زلزلَ -> زلزلة وزِلزالاً).', 'مصادر الأفعال الثلاثية, مصادر الأفعال الرباعية, إفعال وتفعيل, فعال ومفاعلة, صرف تاسع', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الإملاء: تطبيقات على الألف اللينة في أواخر الأسماء', 'أن يتعرف الطالب على قواعد رسم الألف اللينة المتطرفة في الأسماء الثلاثية وغير الثلاثية (ممدودة ومقصورة).', '# الألف اللينة في أواخر الأسماء

## 1. في الأسماء الثلاثية المعربة:
- تكتب **ممدودة (ا):** إذا كان أصلها واواً (عَصَا -> أصلها عصو، رِضَا).
- تكتب **مقصورة (ى):** إذا كان أصلها ياءً (فَتَى -> أصلها فتي، هُدَى).
- يعرف الأصل بالتثنية (عصوان، فتيان) أو الجمع (حصيات).

## 2. في الأسماء غير الثلاثية:
- تكتب **مقصورة (ى)** دائماً: (مستشفى، كبرى، مصطفى).
- إلا إذا سبقت الألف بياء فتكتب **ممدودة (ا)** تفادياً لاجتماع ياءين: (دنيا، قضايا، هدايا)، ما عدا اسم العلم (يَحْيَى) للتفريق بينه وبين الفعل (يَحْيَا).', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'spelling_rule', 'يحيى ويحيا', 'يحيى (بالياء/الألف المقصورة) علم لشخص، ويحيا (بالألف الممدودة) فعل مضارع.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'ألف عصا وفتى', 'لماذا رسمت الألف ممدودة في (عَصَا) ومقصورة في (فَتَى)؟', 'في (عصا) ممدودة لأن أصلها واو (المثنى: عصوان)، وفي (فتى) مقصورة لأن أصلها ياء (المثنى: فتيان).', 'الرجوع للمثنى يكشف أصل الألف في الاسم الثلاثي.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'كيف تكتب الألف اللينة المتطرفة في الاسم الزائد عن ثلاثة أحرف إذا سبقت بياء مثل (هدايـ...)؟', '["ممدودة (هدايا)", "مقصورة (هدايى)", "على واو", "محذوفة"]'::jsonb, '"ممدودة (هدايا)"'::jsonb, 'تكتب ممدودة إذا سبقت بياء كراهية توالي ياءين.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# الألف اللينة في أواخر الأسماء

## 1. في الأسماء الثلاثية المعربة:
- تكتب **ممدودة (ا):** إذا كان أصلها واواً (عَصَا -> أصلها عصو، رِضَا).
- تكتب **مقصورة (ى):** إذا كان أصلها ياءً (فَتَى -> أصلها فتي، هُدَى).
- يعرف الأصل بالتثنية (عصوان، فتيان) أو الجمع (حصيات).

## 2. في الأسماء غير الثلاثية:
- تكتب **مقصورة (ى)** دائماً: (مستشفى، كبرى، مصطفى).
- إلا إذا سبقت الألف بياء فتكتب **ممدودة (ا)** تفادياً لاجتماع ياءين: (دنيا، قضايا، هدايا)، ما عدا اسم العلم (يَحْيَى) للتفريق بينه وبين الفعل (يَحْيَا).', 'الألف اللينة في الأسماء, الألف الممدودة والمقصورة, عصا وفتى, دنيا وهدايا, يحيى ويحيا', 1);


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part2_id, 'الوحدة السابعة عشرة: قِيَمٌ اجْتِمَاعِيَّةٌ', 'خلق التواضع (قراءة وتحليل)، وتطبيقات نحوية شاملة، وإملاء اختباري وتطبيقات.', 5, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'التواضع (قراءة وتحليل)', 'أن يتعرف الطالب على فضل التواضع وآثاره في تأليف القلوب، ونبذ الكبر والغرور والتعالي.', '# التواضع: تاج الأخلاق الفاضلة

## محاور الدرس:
1. مفهوم التواضع: خفض الجناح ولين الجانب وقبول الحق واحترام سائر الناس دون تعالٍ بنسب أو مال أو منصب.
2. التواضع في سيرة النبي ﷺ: كان يخصف نعله ويرقع ثوبه ويجالس الفقراء ويأكل مع الخادم.
3. ثمار التواضع: المحبة في قلوب الخلق، والرفعة عند الخالق: «من تواضع لله رفعه».
4. الفرق بين التواضع المحمود والذل والمهانة المذمومة.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'ethical_values', 'التواضع رفعة', 'التواضع الحقيقي يصدر عن قوة وثقة بالله، والتكبر يصدر عن نقص ومرض نفسي.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'من تواضع لله رفعه', 'ما معنى الحديث النبوي الشريف: «وما تواضع أحد لله إلا رفعه»؟', 'أي رفعه الله قدراً في الدنيا بقلوب الخلق، وأعلى درجته وثوابه في جنات الآخرة.', 'الجزاء من جنس العمل.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما الفرق الجوهري بين التواضع المأمور به في الإسلام والذلة؟', '["التواضع احترام وخفض جناح مع عزة نفس، والذلة خنوع وهوان", "كلاهما واحد", "التواضع ضعف", "الذلة مستحبة"]'::jsonb, '"التواضع احترام وخفض جناح مع عزة نفس، والذلة خنوع وهوان"'::jsonb, 'المؤمن عزيز النفس متواضع مع إخوانه.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# التواضع: تاج الأخلاق الفاضلة

## محاور الدرس:
1. مفهوم التواضع: خفض الجناح ولين الجانب وقبول الحق واحترام سائر الناس دون تعالٍ بنسب أو مال أو منصب.
2. التواضع في سيرة النبي ﷺ: كان يخصف نعله ويرقع ثوبه ويجالس الفقراء ويأكل مع الخادم.
3. ثمار التواضع: المحبة في قلوب الخلق، والرفعة عند الخالق: «من تواضع لله رفعه».
4. الفرق بين التواضع المحمود والذل والمهانة المذمومة.', 'التواضع, قيم اجتماعية, من تواضع لله رفعه, عزة النفس, الأخلاق الإسلامية', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'النحو والصرف: تطبيقات نحوية على المصادر والمشتقات', 'أن يدمج الطالب بين صياغة المصادر والمشتقات وإعرابها في جمل ومقاطع لغوية متكاملة.', '# تطبيقات نحوية وصرفية مدمجة

- استخراج المصادر الثلاثية والرباعية وتحديد أفعالها وأوزانها.
- التمييز بين الأسماء الجامدة والأسماء المشتقة.
- إعراب المصادر والمشتقات بحسب موقعها الإعرابي في الجملة.', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'practical_drill', 'التطبيق العملي', 'المصادر والمشتقات تعرب كأي اسم بحسب موقعها في الجملة (مبتدأ، فاعل، مفعول).', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'إعراب المصدر', 'أعرب كلمة (إكرامُ) في: «إكرامُ الضيفِ واجبٌ».', 'إكرامُ: مبتدأ مرفوع وعلامة رفعه الضمة الظاهرة على آخره.', 'المصدر اسم يعرب بحسب موقعه.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما نوع الكلمة (انتصار) من حيث الصرف؟', '["مصدر لفعل خماسي", "اسم فاعل", "اسم جامد ذات", "اسم آلة"]'::jsonb, '"مصدر لفعل خماسي"'::jsonb, 'انتصار مصدر للفعل الخماسي (انتصرَ).', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# تطبيقات نحوية وصرفية مدمجة

- استخراج المصادر الثلاثية والرباعية وتحديد أفعالها وأوزانها.
- التمييز بين الأسماء الجامدة والأسماء المشتقة.
- إعراب المصادر والمشتقات بحسب موقعها الإعرابي في الجملة.', 'تطبيقات نحوية, إعراب المصدر, مشتقات ومصادر, مراجعة صرفية', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الإملاء: تطبيقات وتدريبات اختبارية', 'أن يتدرب الطالب على رسم الألف اللينة في الأسماء الثلاثية وغير الثلاثية وكتابة الهمزات.', '# قطعة إملائية وتدريبات اختبارية

- كتابة قطعة إملائية تشتمل على كلمات: عصا، فتى، هدى، مستشفى، قضايا، يحيى.
- التدرب على التمييز السمعي وكتابة التنوين والألف اللينة.
- استخراج الأخطاء الإملائية الشائعة في كتابة الألف المتطرفة وتصويبها.', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'spelling_exercise', 'الدقة الإملائية', 'تثنية الاسم الثلاثي تكشف أصل ألفه مباشرة دون تردد.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تصويب ألف متطرفة', 'صوب الخطأ: «رأيتُ الفتا في المستشفا».', 'الصواب: «رأيتُ الفتى في المستشفى» (كلاهما يكتب بألف مقصورة).', 'فتى أصلها ياء، والمستشفى زائد عن ثلاثة أحرف غير مسبوق بياء.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'أي من الكلمات التالية كتبت كتابة إملائية صحيحة؟', '["مستشفى", "مستشفا", "مستشفئ", "مستشفة"]'::jsonb, '"مستشفى"'::jsonb, 'اسم غير ثلاثي ولم يسبق بياء فتكتب ألفه مقصورة.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# قطعة إملائية وتدريبات اختبارية

- كتابة قطعة إملائية تشتمل على كلمات: عصا، فتى، هدى، مستشفى، قضايا، يحيى.
- التدرب على التمييز السمعي وكتابة التنوين والألف اللينة.
- استخراج الأخطاء الإملائية الشائعة في كتابة الألف المتطرفة وتصويبها.', 'إملاء اختباري, تطبيقات الألف اللينة, مستشفى, فتى وعصا, تصويب كتابي', 1);


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part2_id, 'الوحدة الثامنة عشرة: مُدُنٌ أَثَرِيَّةٌ', 'مدينة براقش التاريخية (قراءة وتحليل)، ومصادر الأفعال الخماسية والسداسية، والألف اللينة في الأفعال.', 6, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'مدينة براقش (قراءة وتحليل تاريخي)', 'أن يتعرف الطالب على تاريخ مدينة براقش عاصمة الدولة المعينية، وهندستها المعمارية، وأسوارها الشامخة في الجوف.', '# مدينة براقش: درة الحضارة المعينية

## محاور الدرس:
1. **الموقع التاريخي:** تقع في وادي الفرضة بمحافظة الجوف اليمنية، وكانت العاصمة الدينية والسياسية للدولة المعينية العريقة.
2. **السور العظيم:** سور دفاعي ضخم مبني بالحجارة المهندمة المنحوتة بدقة وهندسة معمارية خارقة تقاوم الزلازل والحروب.
3. **النقوش والآثار المسندية:** كتابات بخط المسند اليمني القديم تسجل التجارة وطريق اللبان والبخور والمعاهدات الدولية.
4. **الواجب الوطني:** حماية هذه المدن الأثرية من النهب والعبث والاعتزاز بالإرث الحضاري اليمني العظيم.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'archaeological_study', 'عبقرية المعماري اليمني', 'أثبتت التنقيبات أن براقش ظلت مأهولة لأكثر من ألف عام قبل الميلاد بنظام مائي ودفاعي متطور.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'أهمية براقش', 'ما الدولة اليمنية القديمة التي اتخذت من براقش مركزاً دينياً وحضارياً مهماً؟', 'الدولة المعينية القديمة.', 'من أقدم وأعرق الممالك اليمنية التاريخية.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'في أي محافظة يمنية تقع مدينة (براقش) الأثرية التاريخية؟', '["محافظة الجوف", "محافظة صنعاء", "محافظة حضرموت", "محافظة إب"]'::jsonb, '"محافظة الجوف"'::jsonb, 'تقع مدينة براقش التاريخية وسورها الشهير في محافظة الجوف.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# مدينة براقش: درة الحضارة المعينية

## محاور الدرس:
1. **الموقع التاريخي:** تقع في وادي الفرضة بمحافظة الجوف اليمنية، وكانت العاصمة الدينية والسياسية للدولة المعينية العريقة.
2. **السور العظيم:** سور دفاعي ضخم مبني بالحجارة المهندمة المنحوتة بدقة وهندسة معمارية خارقة تقاوم الزلازل والحروب.
3. **النقوش والآثار المسندية:** كتابات بخط المسند اليمني القديم تسجل التجارة وطريق اللبان والبخور والمعاهدات الدولية.
4. **الواجب الوطني:** حماية هذه المدن الأثرية من النهب والعبث والاعتزاز بالإرث الحضاري اليمني العظيم.', 'مدينة براقش, مدن أثرية, محافظة الجوف, الدولة المعينية, خط المسند, الآثار اليمنية', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'النحو والصرف: مصادر الأفعال الخماسية والسداسية', 'أن يستنتج الطالب القواعد القياسية لصياغة مصادر الأفعال الخماسية والسداسية (المبدوءة بهمزة وصل أو تاء زائدة).', '# مصادر الأفعال الخماسية والسداسية

## 1. الأفعال المبدوءة بهمزة وصل:
تأتي مصادرها على وزن ماضيها مع **كسر الحرف الثالث وزيادة ألف قبل الآخر**:
- خماسي: انْطَلَقَ -> انْطِلَاق، احْتَرَمَ -> احْتِرَام، اصْفَرَّ -> اصْفِرَار.
- سداسي: اسْتَغْفَرَ -> اسْتِغْفَار، اسْتَخْرَجَ -> اسْتِخْرَاج، اطْمَأَنَّ -> اطْمِئْنَان.

## 2. الأفعال الخماسية المبدوءة بتاء زائدة:
تأتي مصادرها على وزن ماضيها مع **ضم ما قبل الآخر**:
- تَعَلَّمَ -> تَعَلُّم، تَقَدَّمَ -> تَقَدُّم، تَدَحْرَجَ -> تَدَحْرُج، تَشَاوَرَ -> تَشَاوُر.
- فإن كان آخره ألفاً قلبت ياءً وكسر ما قبلها: تَمَادَى -> تَمَادِياً، تَحَدَّى -> تَحَدِّياً.', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'morphology_rule', 'قاعدة التاء والهمزة', 'المبدوء بتاء يضم ما قبل آخره، والمبدوء بهمزة يكسر ثالثه ويزاد ألف قبل آخره.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'صياغة المصادر', 'هات المصدر من الأفعال: (تَكَاتَفَ، اسْتَفَادَ).', 'تَكَاتَفَ: تَكَاتُفاً (ضم ما قبل الآخر). اسْتَفَادَ: اسْتِفَادَةً (بإضافة تاء مربوطة عوضاً عن الألف المحذوفة).', 'تطبيق قواعد مصادر الخماسي والسداسي.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما المصدر الصريح الصحيح للفعل الخماسي (تَعَلَّمَ)؟', '["تَعَلُّم", "تَعْلِيم", "إِعْلَام", "اسْتِعْلَام"]'::jsonb, '"تَعَلُّم"'::jsonb, 'خماسي مبدوء بتاء زائدة فيكون مصدره على وزن ماضيه بضم ما قبل الآخر: تَعَلُّم.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# مصادر الأفعال الخماسية والسداسية

## 1. الأفعال المبدوءة بهمزة وصل:
تأتي مصادرها على وزن ماضيها مع **كسر الحرف الثالث وزيادة ألف قبل الآخر**:
- خماسي: انْطَلَقَ -> انْطِلَاق، احْتَرَمَ -> احْتِرَام، اصْفَرَّ -> اصْفِرَار.
- سداسي: اسْتَغْفَرَ -> اسْتِغْفَار، اسْتَخْرَجَ -> اسْتِخْرَاج، اطْمَأَنَّ -> اطْمِئْنَان.

## 2. الأفعال الخماسية المبدوءة بتاء زائدة:
تأتي مصادرها على وزن ماضيها مع **ضم ما قبل الآخر**:
- تَعَلَّمَ -> تَعَلُّم، تَقَدَّمَ -> تَقَدُّم، تَدَحْرَجَ -> تَدَحْرُج، تَشَاوَرَ -> تَشَاوُر.
- فإن كان آخره ألفاً قلبت ياءً وكسر ما قبلها: تَمَادَى -> تَمَادِياً، تَحَدَّى -> تَحَدِّياً.', 'مصادر الأفعال الخماسية, مصادر الأفعال السداسية, استغفار وانطلاق, تعلم وتدحرج, صرف تاسع', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الإملاء: تطبيقات على الألف اللينة في أواخر الأفعال', 'أن يتقن الطالب رسم الألف اللينة المتطرفة في الأفعال الثلاثية وغير الثلاثية (دعا، رمى، استعلى).', '# الألف اللينة في أواخر الأفعال

## 1. في الأفعال الثلاثية:
- ترسم **ممدودة (ا):** إذا كان أصلها واواً: (دَعَا -> يَدْعُو، سَمَا -> يَسْمُو، غَزَا -> يَغْزُو).
- ترسم **مقصورة (ى):** إذا كان أصلها ياءً: (رَمَى -> يَرْمِي، سَعَى -> يَسْعَى/سَعْياً، قَضَى -> يَقْضِي).
- يعرف أصل الألف في الفعل بالمضارع (يدعو، يرمي) أو بإسناده لتاء الفاعل (دعوتُ، رميتُ).

## 2. في الأفعال غير الثلاثية:
- ترسم **مقصورة (ى)** دائماً: (أعطى، اهتدى، استعلى، ارتقى).
- إلا إذا سبقت بياء فترسم **ممدودة (ا)**: (استحيا، أحيا).', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'spelling_rule', 'إسناد تاء الفاعل', 'إذا أشكل عليك المضارع فأسند الفعل إلى تاء الفاعل: سَعَى -> سَعَيْتُ (ياء، فتكتب مقصورة).', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'دعا وقضى', 'علل كتابة الألف ممدودة في (دَعَا) ومقصورة في (قَضَى).', 'في (دعا) ممدودة لأن أصلها واو (يدعو، دعوتُ)، وفي (قضى) مقصورة لأن أصلها ياء (يقضي، قضيتُ).', 'معرفة أصل حرف العلة في الأفعال الثلاثية.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'كيف تكتب الألف اللينة في نهاية الفعل الثلاثي (رَجَـ...) الذي مضارعه (يَرْجُو)؟', '["ممدودة: رَجَا", "مقصورة: رَجَى", "بالياء: رجي", "بالتاء: رجات"]'::jsonb, '"ممدودة: رَجَا"'::jsonb, 'أصلها واو (يرجو، رجوتُ) فترسم ممدودة: رَجَا.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# الألف اللينة في أواخر الأفعال

## 1. في الأفعال الثلاثية:
- ترسم **ممدودة (ا):** إذا كان أصلها واواً: (دَعَا -> يَدْعُو، سَمَا -> يَسْمُو، غَزَا -> يَغْزُو).
- ترسم **مقصورة (ى):** إذا كان أصلها ياءً: (رَمَى -> يَرْمِي، سَعَى -> يَسْعَى/سَعْياً، قَضَى -> يَقْضِي).
- يعرف أصل الألف في الفعل بالمضارع (يدعو، يرمي) أو بإسناده لتاء الفاعل (دعوتُ، رميتُ).

## 2. في الأفعال غير الثلاثية:
- ترسم **مقصورة (ى)** دائماً: (أعطى، اهتدى، استعلى، ارتقى).
- إلا إذا سبقت بياء فترسم **ممدودة (ا)**: (استحيا، أحيا).', 'الألف اللينة في الأفعال, دعا ورمى, أصل الألف واو وياء, تاء الفاعل, إملاء تاسع', 1);


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part2_id, 'الوحدة التاسعة عشرة: فُنُونٌ تُرَاثِيَّةٌ', 'زخرفة المساجد في اليمن (قراءة وتحليل)، وطرق الكشف في المعاجم، وإملاء اختباري.', 7, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'زخرفة المساجد في اليمن (قراءة وتذوق فني)', 'أن يتعرف الطالب على روائع العمارة الإسلامية في اليمن والزخارف الجصية والخشبية في الجوامع التاريخية.', '# فن الزخرفة في العمارة الإسلامية اليمنية

## محاور الدرس:
1. **الجامع الكبير بصنعاء وجامع الجند:** شواهد خالدة على فن العمارة الإسلامية المتقدمة منذ عصر النبوة والرسالة.
2. **الزخارف الخشبية والجصية (القمرية والشمسية):** إبداع الخط العربي، الأشكال الهندسية، والزخارف النباتية المجردة المعبرة عن تنزيه الخالق.
3. **المصندقات الخشبية في السقوف:** نقوش ملونة بديعة تحتفظ برونقها منذ قرون.
4. **الرسالة الروحية للعمارة:** خلق بيئة من الخشوع والسكينة والجمال للمصلين والذاكرين.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'art_heritage', 'القمرية اليمنية', 'الزجاج المعشق بالجص الأبيض رمز عالمي للهندسة المعمارية والجمال اليمني الأصيل.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'الجامع الكبير بصنعاء', 'بأمر من بني الجامع الكبير في صنعاء؟ وما ميزته المعمارية؟', 'بني بأمر رسول الله ﷺ في السنة السادسة للهجرة، ويتميز بمصندقاته الخشبية الأثرية ونقوشه الإسلامية المبكرة.', 'من أقدم وأقدس مساجد العالم الإسلامي.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما الفن المعماري التراثي الشهير في واجهات ونوافذ البيوت والمساجد اليمنية المصنوع من الجص والزجاج الملون؟', '["القمرية", "الفسيفساء فقط", "الرخام المستورد", "الحديد المشغول"]'::jsonb, '"القمرية"'::jsonb, 'القمريات اليمنية علامة تراثية فريدة في العمارة الإسلامية.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# فن الزخرفة في العمارة الإسلامية اليمنية

## محاور الدرس:
1. **الجامع الكبير بصنعاء وجامع الجند:** شواهد خالدة على فن العمارة الإسلامية المتقدمة منذ عصر النبوة والرسالة.
2. **الزخارف الخشبية والجصية (القمرية والشمسية):** إبداع الخط العربي، الأشكال الهندسية، والزخارف النباتية المجردة المعبرة عن تنزيه الخالق.
3. **المصندقات الخشبية في السقوف:** نقوش ملونة بديعة تحتفظ برونقها منذ قرون.
4. **الرسالة الروحية للعمارة:** خلق بيئة من الخشوع والسكينة والجمال للمصلين والذاكرين.', 'زخرفة المساجد, الجامع الكبير بصنعاء, القمرية اليمنية, العمارة الإسلامية, فنون تراثية', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'النحو والصرف: الكشف في المعاجم اللغوية', 'أن يتقن الطالب خطوات الكشف عن معاني الكلمات في المعاجم القديمة والحديثة (معاجم الأوائل ومعاجم الأواخر).', '# طرق الكشف في المعاجم اللغوية

## خطوات تجريد الكلمة قبل البحث:
1. تجريد الكلمة من أحرف الزيادة والضمائر وأل التعريف (استغفار -> غفر).
2. رد الجمع إلى المفرد (مساجد -> مسجد -> سجد).
3. رد الحرف المحذوف (قِفْ -> وقف، عِدة -> وعد).
4. رد حرف العلة إلى أصله الواو أو الياء بالمضارع أو المصدر (قال -> يقول -> قول / باع -> يبيع -> بيع).
5. فك التضعيف في المضاعف (شدَّ -> شدد).

## أنواع المعاجم وطريقة البحث فيها:
### أ) معاجم تأخذ بأوائل الكلمات (المعجم الوسيط، المنجد، أساس البلاغة):
- نبحث في: **باب الحرف الأول**، ثم **فصل الحرف الثاني**، مع مراعاة الثالث.

### ب) معاجم تأخذ بأواخر الكلمات (لسان العرب، القاموس المحيط، تاج العروس):
- نبحث في: **باب الحرف الأخير**، ثم **فصل الحرف الأول**، مع مراعاة الثاني.', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'dictionary_rule', 'القاموس المحيط ولسان العرب', 'الباب للحرف الأخير، والفصل للحرف الأول: (كتب) -> باب الباء فصل الكاف.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'كشف كلمة استقامة', 'كيف تكشف عن كلمة (اسْتِقَامَة) في القاموس المحيط وفي المعجم الوسيط؟', 'نجردها لأصلها الثلاثي: (قَوَمَ).
- في القاموس المحيط: باب الميم، فصل القاف، مع الواو.
- في المعجم الوسيط: باب القاف، فصل الواو، مع الميم.', 'تطبيق منهجي للنوعين من المعاجم.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'في أي باب وفصل تكشف عن كلمة (مَكَاتِب) في معجم (لسان العرب)؟', '["باب الباء فصل الكاف (الأصل: كتب)", "باب الكاف فصل الباء", "باب الميم فصل الكاف", "باب التاء فصل الباء"]'::jsonb, '"باب الباء فصل الكاف (الأصل: كتب)"'::jsonb, 'لسان العرب يأخذ بأواخر الكلمات (الباب للأخير والفصل للأول).', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# طرق الكشف في المعاجم اللغوية

## خطوات تجريد الكلمة قبل البحث:
1. تجريد الكلمة من أحرف الزيادة والضمائر وأل التعريف (استغفار -> غفر).
2. رد الجمع إلى المفرد (مساجد -> مسجد -> سجد).
3. رد الحرف المحذوف (قِفْ -> وقف، عِدة -> وعد).
4. رد حرف العلة إلى أصله الواو أو الياء بالمضارع أو المصدر (قال -> يقول -> قول / باع -> يبيع -> بيع).
5. فك التضعيف في المضاعف (شدَّ -> شدد).

## أنواع المعاجم وطريقة البحث فيها:
### أ) معاجم تأخذ بأوائل الكلمات (المعجم الوسيط، المنجد، أساس البلاغة):
- نبحث في: **باب الحرف الأول**، ثم **فصل الحرف الثاني**، مع مراعاة الثالث.

### ب) معاجم تأخذ بأواخر الكلمات (لسان العرب، القاموس المحيط، تاج العروس):
- نبحث في: **باب الحرف الأخير**، ثم **فصل الحرف الأول**، مع مراعاة الثاني.', 'الكشف في المعاجم, لسان العرب, القاموس المحيط, المعجم الوسيط, باب وفصل, صرف تاسع', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الإملاء: تطبيقات وتدريبات اختبارية', 'أن يوظف الطالب مهارات المعاجم ورسم الكلمات في تطبيقات إملائية عملية.', '# تدريبات إملائية ومعجمية

- كتابة قطعة إملائية تشتمل على كلمات متعددة الأصول وجذور معجمية مختلفة.
- التدرب على تفكيك الكلمات المشددة وإعادة كتابتها إملائياً.
- مراجعة مواضع همزات الوصل والقطع في الجذور ومشتقاتها.', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'test_drill', 'الربط الصوتي والمعجمي', 'إدراك البنية الجذرية يعين القارئ والكاتب على تجنب الأخطاء الإملائية.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'أصل كلمة اتصل', 'ما الجذر المعجمي لكلمة (اتَّصل)؟', 'الجذر: (وَصَلَ)، قلبت الواو تاء وأدغمت في تاء الافتعال.', 'إعلال وإبدال معجمي.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما الأصل الثلاثي المجرد لكلمة (تَضَامُن)؟', '["ضمن", "ضام", "تمن", "دمن"]'::jsonb, '"ضمن"'::jsonb, 'حروف الزيادة هي التاء والألف، والأصل المجرد: ضَمِنَ.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# تدريبات إملائية ومعجمية

- كتابة قطعة إملائية تشتمل على كلمات متعددة الأصول وجذور معجمية مختلفة.
- التدرب على تفكيك الكلمات المشددة وإعادة كتابتها إملائياً.
- مراجعة مواضع همزات الوصل والقطع في الجذور ومشتقاتها.', 'إملاء اختباري, الأصل الثلاثي, المعاجم والتطبيقات, مهارات لغوية', 1);


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part2_id, 'الوحدة العشرون: شَخْصِيَّاتٌ خَالِدَةٌ', 'سيد التابعين أويس القرني (قراءة)، واسم الفاعل وصيغ المبالغة، وتطبيقات الحذف إملائياً.', 8, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'سيد التابعين: أويس القرني (قراءة وتحليل)', 'أن يتعرف الطالب على سيرة الزاهد البار بأمه أويس القرني اليمني وشهادة النبي ﷺ له بالبر والدعاء المستجاب.', '# أويس بن عامر القرني: سيد التابعين

## محاور الدرس:
1. **النشأة والنسب:** من قبيلة مراد اليمنية ثم قرن، عاش في عهد النبي ﷺ ولم يره لمنعه ببره العظيم بأمه العجوز ورعايتها.
2. **البشارة النبوية المعجزة:** قال النبي ﷺ لعمر وعلي: «يأتي عليكم أويس بن عامر مع أمداد أهل اليمن، كان به برص فبرأ منه إلا موضع درهم، له والدة هو بها بار، لو أقسم على الله لأبره، فإن استطعت أن يستغفر لك فافعل».
3. **اللقاء التاريخي:** لقيه أمير المؤمنين عمر بن الخطاب في موسم الحج وسأله الاستغفار.
4. **الزهد والشهادة:** رفض الأموال والشهرة وعاش مستوراً، واستشهد مجاهداً في معركة صفين مدافعاً عن الحق.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'biography', 'بر الوالدين رفعة', 'بلغ أويس القرني أعلى المراتب ببره الصادق بأمه، فضرب أروع مثل في البر.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'شهادة النبي ﷺ لأويس', 'لماذا طلب عمر بن الخطاب من أويس القرني أن يستغفر له؟', 'تنفيذاً لوصية رسول الله ﷺ الذي أخبرهم أن أويساً مستجاب الدعوة لبره العظيم بأمه.', 'مكانة عظيمة نالها رجل من خيار أهل اليمن.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما الفضيلة العظيمة التي كانت سبباً في علو منزلة أويس القرني واستجابة دعائه كما أخبر النبي ﷺ؟', '["بره العظيم بأمه ورعايته لها", "كثرة ماله", "سفره للتجارة", "منصبه وقوته"]'::jsonb, '"بره العظيم بأمه ورعايته لها"'::jsonb, '«له والدة هو بها بار لو أقسم على الله لأبره».', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# أويس بن عامر القرني: سيد التابعين

## محاور الدرس:
1. **النشأة والنسب:** من قبيلة مراد اليمنية ثم قرن، عاش في عهد النبي ﷺ ولم يره لمنعه ببره العظيم بأمه العجوز ورعايتها.
2. **البشارة النبوية المعجزة:** قال النبي ﷺ لعمر وعلي: «يأتي عليكم أويس بن عامر مع أمداد أهل اليمن، كان به برص فبرأ منه إلا موضع درهم، له والدة هو بها بار، لو أقسم على الله لأبره، فإن استطعت أن يستغفر لك فافعل».
3. **اللقاء التاريخي:** لقيه أمير المؤمنين عمر بن الخطاب في موسم الحج وسأله الاستغفار.
4. **الزهد والشهادة:** رفض الأموال والشهرة وعاش مستوراً، واستشهد مجاهداً في معركة صفين مدافعاً عن الحق.', 'أويس القرني, سيد التابعين, أمداد أهل اليمن, بر الوالدين, عمر بن الخطاب, شخصيات خالدة', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'النحو والصرف: اسم الفاعل وصيغ المبالغة', 'أن يتعرف الطالب على صياغة اسم الفاعل من الثلاثي وغير الثلاثي وأوزان صيغ المبالغة الخمسة القياسية.', '# اسم الفاعل وصيغ المبالغة

## 1. اسم الفاعل:
اسم مشتق يدل على من قام بالفعل أو اتصف به:
- **من الثلاثي:** على وزن **فَاعِل** (كَتَبَ -> كَاتِب، قَامَ -> قَائِم، دَعَا -> دَاعٍ/الدَّاعِي).
- **من غير الثلاثي:** على وزن مضارعه بإبدال حرف المضارعة **ميماً مضمومة وكسر ما قبل الآخر** (انْطَلَقَ -> يَنْطَلِقُ -> مُنْطَلِق، أَحْسَنَ -> مُحْسِن).

## 2. صيغ المبالغة:
أسماء مشتقة تدل على من يقوم بالفعل بكثرة وشدة، وأوزانها القياسية الخمسة:
1. **فَعَّال:** غَفَّار، كَذَّاب.
2. **مِفْعَال:** مِقْدَام، مِعْوَان.
3. **فَعُول:** غَفُور، شَكُور.
4. **فَعِيل:** سَمِيع، رَحِيم.
5. **فَعِل:** حَذِر، فَطِن.', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'morphology_rule', 'العمل النحوي', 'يعمل اسم الفاعل وصيغ المبالغة عمل فعلهما؛ فيرفعان فاعلاً وينصبان مفعولاً به بشروط.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'صياغة اسم الفاعل والمبالغة', 'صغ اسم الفاعل وصيغة المبالغة من الفعل (غَفَرَ).', 'اسم الفاعل: غَافِر. صيغة المبالغة: غَفَّار أو غَفُور.', 'اسم الفاعل يدل على الحدث والفاعل، والمبالغة تدل على الكثرة والزيادة.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما وزن صيغة المبالغة في كلمة (مِقْدَام)؟', '["مِفْعَال", "فَعَّال", "فَعُول", "فَعِيل"]'::jsonb, '"مِفْعَال"'::jsonb, 'مقدام على وزن مفعال تدل على كثرة الشجاعة والإقدام.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# اسم الفاعل وصيغ المبالغة

## 1. اسم الفاعل:
اسم مشتق يدل على من قام بالفعل أو اتصف به:
- **من الثلاثي:** على وزن **فَاعِل** (كَتَبَ -> كَاتِب، قَامَ -> قَائِم، دَعَا -> دَاعٍ/الدَّاعِي).
- **من غير الثلاثي:** على وزن مضارعه بإبدال حرف المضارعة **ميماً مضمومة وكسر ما قبل الآخر** (انْطَلَقَ -> يَنْطَلِقُ -> مُنْطَلِق، أَحْسَنَ -> مُحْسِن).

## 2. صيغ المبالغة:
أسماء مشتقة تدل على من يقوم بالفعل بكثرة وشدة، وأوزانها القياسية الخمسة:
1. **فَعَّال:** غَفَّار، كَذَّاب.
2. **مِفْعَال:** مِقْدَام، مِعْوَان.
3. **فَعُول:** غَفُور، شَكُور.
4. **فَعِيل:** سَمِيع، رَحِيم.
5. **فَعِل:** حَذِر، فَطِن.', 'اسم الفاعل, صيغ المبالغة, فعال ومفعال, فعول وفعيل وفعل, مشتقات تاسع', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الإملاء: تطبيقات على الحذف (الألف - الواو - الياء)', 'أن يراجع الطالب حالات حذف حروف العلة من الأسماء والأفعال وتطبيقات الاسم المنقوص.', '# مراجعة شاملة لقواعد الحذف

- حذف الألف في الكلمات الشائعة (لكن، الرحمن، هذا، أولئك).
- حذف الياء من الاسم المنقوص عند التنوين رفعاً وجراً (هذا قاضٍ عادلٌ، سلّمتُ على قاضٍ).
- حذف حرف العلة من الأفعال في الجزم والأمر (لم يسعَ، ادعُ، اقضِ).
- التدريب على كتابة جمل تشتمل على كلمات محذوفة الأحرف وضبطها إملائياً.', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'spelling_rule', 'تنوين المنقوص', 'تحذف ياء المنقوص إذا كان نكرة مرفوعة أو مجرورة، وتثبت في النصب (رأيتُ قاضياً) ومع الـ (القاضي).', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'ياء المنقوص', 'أكمل الجملة بالرسم الصحيح: «كانَ عليٌّ ......... بالحق». (قاضي / قاضٍ).', '«كانَ عليٌّ قَاضِياً بالحق» (تثبت الياء لأنها منصوبة خبر كان).', 'لا تحذف ياء المنقوص في حالة النصب.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما الرسم الصحيح لكلمة (محامي) في جملة: «جاءَ ......... بارعٌ»؟', '["مُحَامٍ", "مُحَامِي", "محامين", "محاميٌ"]'::jsonb, '"مُحَامٍ"'::jsonb, 'تحذف ياء الاسم المنقوص نكرة في حالة الرفع لأنه فاعل ويعوض عنها بتنوين الكسر.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# مراجعة شاملة لقواعد الحذف

- حذف الألف في الكلمات الشائعة (لكن، الرحمن، هذا، أولئك).
- حذف الياء من الاسم المنقوص عند التنوين رفعاً وجراً (هذا قاضٍ عادلٌ، سلّمتُ على قاضٍ).
- حذف حرف العلة من الأفعال في الجزم والأمر (لم يسعَ، ادعُ، اقضِ).
- التدريب على كتابة جمل تشتمل على كلمات محذوفة الأحرف وضبطها إملائياً.', 'حذف حروف العلة, الاسم المنقوص, قاض ومحام, تطبيقات إملائية, إملاء تاسع', 1);


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part2_id, 'الوحدة الحادية والعشرون: أَحْدَاثٌ وَمُنَاسَبَاتٌ', 'المولد النبوي الشريف (نصوص وتذوق)، واسم المفعول، وتطبيقات زيادة الحروف إملائياً.', 9, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'المولد النبوي الشريف (نصوص وتذوق)', 'أن يتذوق الطالب المعاني الشعرية في مدح النبي ﷺ والابتهاج بذكرى مولده ونور رسالته الهادية للبشرية.', '# ذكرى المولد النبوي الشريف (نور الهداية)

## مضامين النص الشعري:
- إشراق فجر الإنسانية بمولد الصادق الأمين محمد ﷺ ونهاية عصور الظلام والجهالة.
- الاحتفاء بالمولد النبوي مظهر من مظاهر التعظيم والمحبة وتجديد العهد والولاء لرسول الله.
- أصالة اليمنيين وأنصار رسول الله في نصرته والابتهاج بذكراه على مر القرون.
- الصورة الشعرية المعبرة عن الرحمة المهداة: ﴿وما أرسلناك إلا رحمة للعالمين﴾.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'poetic_tasting', 'جماليات المدح النبوي', 'تجلت في القصيدة المحبة الصادقة والأوصاف النورانية لخاتم الأنبياء والمرسلين.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'الرحمة المهداة', 'ما الدلالة البلاغية لتشبيه مولد النبي ﷺ بانبثاق الفجر في الظلام؟', 'تجسيد لتبديد ظلمات الشرك والجهل والظلم بنور التوحيد والعدل والرحمة.', 'صورة بيانية تبرز عظمة التحول الحضاري والإنساني بالرسالة المحمدية.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هو المقصد الأساسي من الاحتفاء بذكرى المولد النبوي الشريف؟', '["تجديد العهد باتباع الرسول ﷺ والاقتداء بسيرته وأخلاقه", "الاحتفال الشكلي المجرد", "إضاعة الوقت", "العطلة فقط"]'::jsonb, '"تجديد العهد باتباع الرسول ﷺ والاقتداء بسيرته وأخلاقه"'::jsonb, 'الهدف الأسمى هو ترسيخ الاقتداء بالمنهج النبوي القرآني في واقع الحياة.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# ذكرى المولد النبوي الشريف (نور الهداية)

## مضامين النص الشعري:
- إشراق فجر الإنسانية بمولد الصادق الأمين محمد ﷺ ونهاية عصور الظلام والجهالة.
- الاحتفاء بالمولد النبوي مظهر من مظاهر التعظيم والمحبة وتجديد العهد والولاء لرسول الله.
- أصالة اليمنيين وأنصار رسول الله في نصرته والابتهاج بذكراه على مر القرون.
- الصورة الشعرية المعبرة عن الرحمة المهداة: ﴿وما أرسلناك إلا رحمة للعالمين﴾.', 'المولد النبوي, نصوص وتذوق, مدح النبي, أحداث ومناسبات, الرحمة المهداة', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'النحو والصرف: اسم المفعول وصياغته', 'أن يتعرف الطالب على صياغة اسم المفعول من الفعل الثلاثي المبني للمجهول ومن غير الثلاثي.', '# اسم المفعول

## 1. تعريفه:
اسم مشتق من الفعل المبني للمجهول ليدل على من وقع عليه فعل الفاعل.

## 2. صياغته:
- **من الثلاثي:** على وزن **مَفْعُول** (كُتِبَ -> مَكْتُوب، حُمِدَ -> مَحْمُود، قُرِئَ -> مَقْرُوء).
  - الأجوف (معتل الوسط): يُرد أصل العلة مع حذف واو مفعول (قِيلَ -> مَقُول، بِيعَ -> مَبِيع).
  - الناقص (معتل الآخر): تدغم واو مفعول في العلة (دُعِيَ -> مَدْعُوّ، رُمِيَ -> مَرْمِيّ).
- **من غير الثلاثي:** على وزن مضارعه بإبدال حرف المضارعة **ميماً مضمومة وفتح ما قبل الآخر** (أُكْرِمَ -> يُكْرَمُ -> مُكْرَم، اسْتُخْرِجَ -> مُسْتَخْرَج).', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'morphology_rule', 'الفرق بين اسم الفاعل والمفعول', 'اسم الفاعل كسر ما قبل الآخر (مُعَلِّم)، واسم المفعول فتح ما قبل الآخر (مُعَلَّم).', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'صياغة اسم مفعول أجوف', 'صغ اسم المفعول من الفعلين: (قَالَ، بَاعَ).', 'قَالَ -> مَقُول. بَاعَ -> مَبِيع (بحذف واو مفعول ورد العلة لأصلها).', 'صياغة اسم المفعول من الأفعال الجوفاء الثلاثية.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما اسم المفعول المشتق من الفعل غير الثلاثي (أُتْقِنَ)؟', '["مُتْقَن (بفتح القاف)", "مُتْقِن (بكسر القاف)", "مَتْقُون", "تَقِين"]'::jsonb, '"مُتْقَن (بفتح القاف)"'::jsonb, 'من غير الثلاثي بميم مضمومة وفتح ما قبل الآخر: مُتْقَن.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# اسم المفعول

## 1. تعريفه:
اسم مشتق من الفعل المبني للمجهول ليدل على من وقع عليه فعل الفاعل.

## 2. صياغته:
- **من الثلاثي:** على وزن **مَفْعُول** (كُتِبَ -> مَكْتُوب، حُمِدَ -> مَحْمُود، قُرِئَ -> مَقْرُوء).
  - الأجوف (معتل الوسط): يُرد أصل العلة مع حذف واو مفعول (قِيلَ -> مَقُول، بِيعَ -> مَبِيع).
  - الناقص (معتل الآخر): تدغم واو مفعول في العلة (دُعِيَ -> مَدْعُوّ، رُمِيَ -> مَرْمِيّ).
- **من غير الثلاثي:** على وزن مضارعه بإبدال حرف المضارعة **ميماً مضمومة وفتح ما قبل الآخر** (أُكْرِمَ -> يُكْرَمُ -> مُكْرَم، اسْتُخْرِجَ -> مُسْتَخْرَج).', 'اسم المفعول, مفعول, ميم مضمومة وفتح ما قبل الآخر, مقول ومبيع, مشتقات تاسع', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الإملاء: تطبيقات على زيادة بعض الحروف (الألف والواو)', 'أن يراجع الطالب قواعد زيادة الحروف في الكلمات وتطبيقها في جمل مفيدة.', '# تدريبات إملائية على زيادة الحروف

- مراجعة مواضع زيادة الألف (الألف الفارقة بعد واو الجماعة، وتنوين النصب، ومائة).
- مراجعة مواضع زيادة الواو (عمرو، أولئك، أولو، أولات).
- التمييز بين: «هم مهندسو المصنع» و«هم أتقنوا عملهم».
- التمييز بين: «رأيتُ عمراً» و«رأيتُ عمرَ» منعاً للخلط الإملائي.', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'spelling_drill', 'واو الجماعة وواو الجمع', 'واو الجماعة في الأفعال تلحقها الألف الفارقة، وواو جمع المذكر السالم في الأسماء لا تلحقها ألف.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'الواو في الأفعال والأسماء', 'صوب الخطأ: «معلموا المدرسة أخلصوا في عملهم».', 'الصواب: «معلمو المدرسة (بدون ألف بعد الواو لأنها جمع مذكر سالم) أخلصوا (بألف فارقة لأنها واو جماعة في فعل)».', 'قاعدة الألف الفارقة الدقيقة.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'في أي كلمة من الكلمات التالية يجب وضع الألف الفارقة بعد الواو؟', '["كتبوا (فعل ماضٍ متصل بواو الجماعة)", "معلمو المدرسة", "يدعو المؤمن ربه", "أبو بكر"]'::jsonb, '"كتبوا (فعل ماضٍ متصل بواو الجماعة)"'::jsonb, 'الألف الفارقة تلحق واو الجماعة في الأفعال فقط للتفريق بينها وبين واو العلة والجمع.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# تدريبات إملائية على زيادة الحروف

- مراجعة مواضع زيادة الألف (الألف الفارقة بعد واو الجماعة، وتنوين النصب، ومائة).
- مراجعة مواضع زيادة الواو (عمرو، أولئك، أولو، أولات).
- التمييز بين: «هم مهندسو المصنع» و«هم أتقنوا عملهم».
- التمييز بين: «رأيتُ عمراً» و«رأيتُ عمرَ» منعاً للخلط الإملائي.', 'زيادة الحروف, الألف الفارقة, واو عمرو, أولئك, تدريبات إملائية', 1);


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part2_id, 'الوحدة الثانية والعشرون: قَضَايَا مُعَاصِرَةٌ', 'الصمود الأسطوري للشعب اليمني (قراءة وتحليل)، واسم التفضيل، وعلامات الترقيم إملائياً.', 10, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الصمود الأسطوري للشعب اليمني (قراءة وتحليل)', 'أن يحلل الطالب ملحمة الصمود والثبات اليماني في وجه الحصار والعدوان والتكافل المجتمعي وبناء القوة.', '# الصمود الأسطوري للشعب اليمني في وجه التحديات

## محاور الدرس:
1. **أصالة الشعب اليمني وصبره:** ثبات الشعب الصامد في وجه أعتى تحالف عسكري وحصار اقتصادي جائر.
2. **التلاحم بين الشعب والجيش واللجان:** التضحية في الجبهات وتقديم قوافل الشهداء دفاعاً عن سيادة الوطن واستقلاله.
3. **التكافل الاجتماعي أثناء الأزمات:** مبادرات التراحم والتعاون الشعبي لإغاثة المتضررين ومواجهة الغلاء والحصار.
4. **بناء القدرات العسكرية والتصنيع الحربي:** الاعتماد على العقل والجهد الذاتي في تطوير منظومات الدفاع الجوي والصواريخ والطائرات المسيرة كرمز للكرامة الوطنية.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'national_values', 'معجزة الصمود', 'أثبت اليمنيون أن قوة الإيمان وعدالة القضية تهزم الترسانات العسكرية والمالية الضخمة.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'عوامل الصمود', 'اذكر اثنين من العوامل الأساسية التي صنعت الصمود الأسطوري لليمنيين.', 'الإيمان بالله والتوكل عليه، والتلاحم الشعبي والتكافل بين أبناء المجتمع، وروح التضحية والفداء.', 'ركائز النصر والثبات الإيماني والوطني.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هو الدرس التاريخي العظيم الذي قدمه الشعب اليمني للعالم من خلال صموده الأسطوري؟', '["أن إرادة الشعوب الحرة المؤمنة لا تكسر بالمال أو السلاح", "الاستسلام للظروف", "الاعتماد على المساعدات الخارجية", "ترك العمل والإنتاج"]'::jsonb, '"أن إرادة الشعوب الحرة المؤمنة لا تكسر بالمال أو السلاح"'::jsonb, 'الشعوب المؤمنة بحقها في السيادة تصنع المستحيل بصمودها.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# الصمود الأسطوري للشعب اليمني في وجه التحديات

## محاور الدرس:
1. **أصالة الشعب اليمني وصبره:** ثبات الشعب الصامد في وجه أعتى تحالف عسكري وحصار اقتصادي جائر.
2. **التلاحم بين الشعب والجيش واللجان:** التضحية في الجبهات وتقديم قوافل الشهداء دفاعاً عن سيادة الوطن واستقلاله.
3. **التكافل الاجتماعي أثناء الأزمات:** مبادرات التراحم والتعاون الشعبي لإغاثة المتضررين ومواجهة الغلاء والحصار.
4. **بناء القدرات العسكرية والتصنيع الحربي:** الاعتماد على العقل والجهد الذاتي في تطوير منظومات الدفاع الجوي والصواريخ والطائرات المسيرة كرمز للكرامة الوطنية.', 'الصمود الأسطوري, قضايا معاصرة, الثبات اليماني, التصنيع الحربي, التكافل الاجتماعي', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'النحو والصرف: اسم التفضيل وشروطه وحالاته', 'أن يتعرف الطالب على صياغة اسم التفضيل على وزن (أَفْعَل) وشروط صياغته وحالات استعماله ومطابقته.', '# اسم التفضيل

## 1. تعريفه وأركانه:
اسم مشتق على وزن **أَفْعَل** يدل على أن شيئين اشتركا في صفة، وزاد أحدهما على الآخر فيها:
- أركان أسلوب التفضيل: **المفضل** + **اسم التفضيل** + **المفضل عليه** (العلمُ أنفعُ من المالِ).

## 2. شروط صياغة اسم التفضيل المباشرة (7 شروط):
ثلاثي، تام، مثبت، متصرف، مبني للمعلوم، قابل للتفاوت، ليس الوصف منه على أفعل فعلاء (مثل: أحمر حمراء، أعور عوراء).

## 3. الصياغة غير المباشرة:
إذا فقد الفعل شرطاً نأتي باسم تفضيل مساعد (أكثر، أشد، أعظم) + المصدر الصريح منصوباً على التمييز: «اليمنُ أشدُّ صموداً».

## 4. أسماء تفضيل حذفت همزتها:
(خَيْر، شَرّ، حَبّ)، مثل: «الصلاةُ خيرٌ من النومِ».', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'morphology_rule', 'إعراب التمييز بعد التفضيل', 'الاسم النكرة المنصوب الواقع بعد اسم التفضيل يعرب دائماً تمييزاً منصوباً: (أكثرُ مالاً، أشدُّ صبراً).', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'صياغة تفضيل غير مباشر', 'صغ اسم التفضيل من الفعل (ازْدَحَمَ) في جملة مفيدة.', '«الشارعُ أكثرُ ازدحاماً في الصباحِ» (اسم مساعد + المصدر الصريح تمييزاً).', 'لأن الفعل غير ثلاثي فلا يصاغ منه التفضيل مباشرة.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما إعراب كلمة (علماً) في قوله تعالى: ﴿وَفَوْقَ كُلِّ ذِي عِلْمٍ عَلِيمٌ﴾ وفي جملة: «هو أكثرُ منك علماً»؟', '["تمييز منصوب وعلامة نصبه الفتحة", "مفعول به", "حال", "مضاف إليه"]'::jsonb, '"تمييز منصوب وعلامة نصبه الفتحة"'::jsonb, 'الاسم النكرة المنصوب بعد اسم التفضيل (أكثر) يعرب تمييزاً.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# اسم التفضيل

## 1. تعريفه وأركانه:
اسم مشتق على وزن **أَفْعَل** يدل على أن شيئين اشتركا في صفة، وزاد أحدهما على الآخر فيها:
- أركان أسلوب التفضيل: **المفضل** + **اسم التفضيل** + **المفضل عليه** (العلمُ أنفعُ من المالِ).

## 2. شروط صياغة اسم التفضيل المباشرة (7 شروط):
ثلاثي، تام، مثبت، متصرف، مبني للمعلوم، قابل للتفاوت، ليس الوصف منه على أفعل فعلاء (مثل: أحمر حمراء، أعور عوراء).

## 3. الصياغة غير المباشرة:
إذا فقد الفعل شرطاً نأتي باسم تفضيل مساعد (أكثر، أشد، أعظم) + المصدر الصريح منصوباً على التمييز: «اليمنُ أشدُّ صموداً».

## 4. أسماء تفضيل حذفت همزتها:
(خَيْر، شَرّ، حَبّ)، مثل: «الصلاةُ خيرٌ من النومِ».', 'اسم التفضيل, أفعل التفضيل, شروط التفضيل, أكثر وأشد, خير وشر, تمييز منصوب', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الإملاء: تطبيقات على علامات الترقيم واستخداماتها', 'أن يوظف الطالب علامات الترقيم (الفاصلة، النقطة، النقطتان، علامتا الاستفهام والتعجب، القوسان) في الكتابة التعبيرية.', '# علامات الترقيم ومواضع استعمالها

1. **الفاصلة (،):** بين الجمل المعطوفة والقصيرة وبين أقسام الشيء وبعد المنادى.
2. **الفاصلة المنقوطة (؛):** بين جملتين إحداهما سبب للأخرى.
3. **النقطة (.):** في نهاية المعنى التام ونهاية الفقرة.
4. **النقطتان الرأسيتان (:):** بعد القول ومشتقاته وبين الشيء وأقسامه.
5. **علامة الاستفهام (؟):** في نهاية جملة الاستفهام.
6. **علامة التعجب والتأثر (!):** بعد جمل التعجب والاستغاثة والتحذير.
7. **علامة التنصيص (« »):** يوضع بينهما الكلام المنقول بنصه دون تغيير (كالحديث النبوي الشريف).
8. **القوسان ( ):** للكلمات التفسيرية والأرقام.', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'punctuation_rule', 'أهمية الترقيم', 'علامات الترقيم تمثل نبرات الصوت وتحدد العلاقات الدلالية بين الجمل والفقرات.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'الفاصلة المنقوطة', 'ما هي علامة الترقيم المناسبة بين الجملتين: «اجتهد الطالب في دراسته ...... فنال المرتبة الأولى»؟', 'الفاصلة المنقوطة (؛).', 'لأن الجملة الثانية نتيجة مسببة عن الأولى.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'أي علامات الترقيم توضع مباشرة بعد فعل القول مثل: «قال الحكيم ......»؟', '["النقطتان الرأسيتان (:)", "الفاصلة (،)", "علامة الاستفهام (؟)", "النقطة (.)"]'::jsonb, '"النقطتان الرأسيتان (:)"'::jsonb, 'توضع النقطتان الرأسيتان بعد القول وما في معناه لبيان ما سيقال.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# علامات الترقيم ومواضع استعمالها

1. **الفاصلة (،):** بين الجمل المعطوفة والقصيرة وبين أقسام الشيء وبعد المنادى.
2. **الفاصلة المنقوطة (؛):** بين جملتين إحداهما سبب للأخرى.
3. **النقطة (.):** في نهاية المعنى التام ونهاية الفقرة.
4. **النقطتان الرأسيتان (:):** بعد القول ومشتقاته وبين الشيء وأقسامه.
5. **علامة الاستفهام (؟):** في نهاية جملة الاستفهام.
6. **علامة التعجب والتأثر (!):** بعد جمل التعجب والاستغاثة والتحذير.
7. **علامة التنصيص (« »):** يوضع بينهما الكلام المنقول بنصه دون تغيير (كالحديث النبوي الشريف).
8. **القوسان ( ):** للكلمات التفسيرية والأرقام.', 'علامات الترقيم, الفاصلة المنقوطة, النقطتان الرأسيتان, علامة التنصيص, إملاء تاسع', 1);


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part2_id, 'الوحدة الثالثة والعشرون: مِنْ مَخْلُوقَاتِ اللَّهِ فِي الكَوْنِ', 'الفضاء الخارجي (قراءة علمية وتحليل)، واسما الزمان والمكان، وتطبيقات المد والتنوين إملائياً.', 11, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الفضاء الخارجي وبديع صنع الله (قراءة وتحليل)', 'أن يتعرف الطالب على آيات الله الكونية في اتساع المجرات، النجوم، الكواكب، ورحلات ارتياد الفضاء.', '# الفضاء الخارجي: آفاق الكون المذهلة

## محاور الدرس:
1. **اتساع الكون وعظمته:** مليارات المجرات تسبح في فضاء لامتناهٍ: ﴿والسماء بنيناها بأيد وإنا لموسعون﴾.
2. **المجموعة الشمسية والكواكب:** كواكب تدور بدقة متناهية حول الشمس دون تصادم ولا خلل: ﴿صنع الله الذي أتقن كل شيء﴾.
3. **رحلات ارتياد الفضاء والأقمار الاصطناعية:** تسخير العلم لاستكشاف أسرار الفلك وتحسين الاتصالات ومراقبة المناخ والطقس.
4. **الغاية الإيمانية:** كلما تعمق الإنسان في علم الفلك ازداد خشية وتواضعاً أمام عظمة الخالق الجليل: ﴿إنما يخشى الله من عباده العلماء﴾.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'scientific_reading', 'الإعجاز الكوني', 'الكون المعجز ناطق بربوبية الله وحكمته المطلقة في تسيير الأفلاك.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'اتساع الكون', 'ما هي الحقيقة الكونية التي أشار إليها القرآن الكريم قبل أربعة عشر قرناً في قوله: ﴿وإنا لموسعون﴾؟', 'حقيقة التمدد والاتساع المستمر للكون والفضاء الخارجي التي أثبتها علم الفلك الحديث.', 'إعجاز علمي قرآني باهر.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما النتيجة الإيمانية الطبيعية التي يتوصل إليها العالم عند دراسة أسرار الكون والفضاء الخارجي؟', '["ازدياد الخشية واليقين بعظمة الخالق وقدرته", "الشك في الوجود", "الغرور بالعلم فقط", "الابتعاد عن الإيمان"]'::jsonb, '"ازدياد الخشية واليقين بعظمة الخالق وقدرته"'::jsonb, '﴿إنما يخشى الله من عباده العلماء﴾.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# الفضاء الخارجي: آفاق الكون المذهلة

## محاور الدرس:
1. **اتساع الكون وعظمته:** مليارات المجرات تسبح في فضاء لامتناهٍ: ﴿والسماء بنيناها بأيد وإنا لموسعون﴾.
2. **المجموعة الشمسية والكواكب:** كواكب تدور بدقة متناهية حول الشمس دون تصادم ولا خلل: ﴿صنع الله الذي أتقن كل شيء﴾.
3. **رحلات ارتياد الفضاء والأقمار الاصطناعية:** تسخير العلم لاستكشاف أسرار الفلك وتحسين الاتصالات ومراقبة المناخ والطقس.
4. **الغاية الإيمانية:** كلما تعمق الإنسان في علم الفلك ازداد خشية وتواضعاً أمام عظمة الخالق الجليل: ﴿إنما يخشى الله من عباده العلماء﴾.', 'الفضاء الخارجي, مخلوقات الله في الكون, وإنا لموسعون, المجرات والكواكب, الإعجاز العلمي', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'النحو والصرف: اسما الزمان والمكان وصياغتهما', 'أن يتعرف الطالب على صياغة اسمي الزمان والمكان من الثلاثي على وزني (مَفْعَل ومَفْعِل) ومن غير الثلاثي.', '# اسما الزمان والمكان

## 1. تعريفهما:
اسمان مشتقان يدلان على زمان أو مكان وقوع الفعل.

## 2. صياغتهما من الفعل الثلاثي:
### أ) على وزن (مَفْعَل) بفتح العين في حالتين:
1. إذا كان الفعل معتل الآخر (ناقصاً): سَعَى -> مَسْعَى، رَعَى -> مَرْعَى، مَأْوَى.
2. إذا كان صحيحاً وعينه في المضارع مفتوحة أو مضمومة: لَعِبَ يَلْعَبُ -> مَلْعَب، كَتَبَ يَكْتُبُ -> مَكْتَب، دَخَلَ يَدْخُلُ -> مَدْخَل.

### ب) على وزن (مَفْعِل) بكسر العين في حالتين:
1. إذا كان معتل الأول بالواو صحيح الآخر (مثالاً واوياً): وَعَدَ -> مَوْعِد، وَقَفَ -> مَوْقِف، وَضَعَ -> مَوْضِع.
2. إذا كان صحيحاً وعينه في المضارع مكسورة: جَلَسَ يَجْلِسُ -> مَجْلِس، هَبَطَ يَهْبِطُ -> مَهْبِط.

## 3. صياغتهما من غير الثلاثي:
على نفس صياغة اسم المفعول تماماً: بإبدال حرف المضارعة ميماً مضمومة وفتح ما قبل الآخر: (الْتَقَى -> يَلْتَقِي -> مُلْتَقَى، اسْتَوْدَعَ -> مُسْتَوْدَع). والقرينة في الجملة هي التي تميز بينهما.', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'morphology_rule', 'القرينة المميزة', '«الصباح ملتقى الطلاب» (زمان)، «المكتبة ملتقى الطلاب» (مكان)، «السر ملتقى به» (مفعول).', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'صياغة اسما الزمان والمكان', 'صغ اسم المكان من الأفعال: (جَلَسَ، وَقَفَ، هَبَطَ).', 'جَلَسَ: مَجْلِس (مَفْعِل). وَقَفَ: مَوْقِف (مَفْعِل). هَبَطَ: مَهْبِط (مَفْعِل).', 'كسرت العين لأنها مكسورة في المضارع أو لأن الفعل مثال واوي.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما وزن اسم المكان من الفعل الثلاثي معتل الآخر (سَعَى)؟', '["مَفْعَل: مَسْعَى", "مَفْعِل: مَسْعِي", "مُفَاعَل", "فَعْلَلَة"]'::jsonb, '"مَفْعَل: مَسْعَى"'::jsonb, 'كل فعل ثلاثي معتل الآخر يصاغ منه اسما الزمان والمكان على وزن مَفْعَل بفتح العين.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# اسما الزمان والمكان

## 1. تعريفهما:
اسمان مشتقان يدلان على زمان أو مكان وقوع الفعل.

## 2. صياغتهما من الفعل الثلاثي:
### أ) على وزن (مَفْعَل) بفتح العين في حالتين:
1. إذا كان الفعل معتل الآخر (ناقصاً): سَعَى -> مَسْعَى، رَعَى -> مَرْعَى، مَأْوَى.
2. إذا كان صحيحاً وعينه في المضارع مفتوحة أو مضمومة: لَعِبَ يَلْعَبُ -> مَلْعَب، كَتَبَ يَكْتُبُ -> مَكْتَب، دَخَلَ يَدْخُلُ -> مَدْخَل.

### ب) على وزن (مَفْعِل) بكسر العين في حالتين:
1. إذا كان معتل الأول بالواو صحيح الآخر (مثالاً واوياً): وَعَدَ -> مَوْعِد، وَقَفَ -> مَوْقِف، وَضَعَ -> مَوْضِع.
2. إذا كان صحيحاً وعينه في المضارع مكسورة: جَلَسَ يَجْلِسُ -> مَجْلِس، هَبَطَ يَهْبِطُ -> مَهْبِط.

## 3. صياغتهما من غير الثلاثي:
على نفس صياغة اسم المفعول تماماً: بإبدال حرف المضارعة ميماً مضمومة وفتح ما قبل الآخر: (الْتَقَى -> يَلْتَقِي -> مُلْتَقَى، اسْتَوْدَعَ -> مُسْتَوْدَع). والقرينة في الجملة هي التي تميز بينهما.', 'اسما الزمان والمكان, مفعل ومفعل, موقف ومجلس, مسعى ومكتب, ملتقى ومستودع', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الإملاء: تطبيقات وتدريبات على المد والتنوين', 'أن يميز الطالب بين النون الساكنة والتنوين كتابة، وضوابط رسم مدة الألف (آ).', '# رسم المد والتنوين إملائياً

## 1. التنوين والنون الساكنة:
- **التنوين:** نون ساكنة تلحق آخر الاسم المعرب لفظاً لا خطاً (كتابٌ، كتاباً، كتابٍ).
- **النون الساكنة:** حرف أصلي من بنية الكلمة يثبت لفظاً وخطاً ووقفاً (من، عن، وطن، مؤمن).
- القاعدة الذهبية: احذف الصوت عند الوقف؛ فإن بقي المعنى فهو تنوين (كتاب -> كتابٌ)، وإن اختل المعنى فهو نون أصلية (وطن -> وطـ!).

## 2. همزة المد (آ):
تكتب همزة ممدودة إذا اجتمعت همزة مفتوحة بعدها ألف أو همزة ساكنة: (أَأْكل -> آكُل، قُرْآن، مَآل).', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'spelling_rule', 'تنوين النصب', 'يلحقه ألف زائدة (رجلاً) إلا إذا انتهت الكلمة بتاء مربوطة (مدرسةً) أو همزة قبلها ألف (سماءً).', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تنوين سماء وماء', 'لماذا لا تزاد ألف تنوين النصب في كلمة (سَمَاءً)؟', 'لأن الهمزة المتطرفة سبقت بألف مد، فلا تحصر الهمزة بين ألفين في الرسم الإملائي.', 'قاعدة تنوين الأسماء المنتهية بهمزة قبلها ألف.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'أي الكلمات التالية كتبت كتابة إملائية صحيحة بتنوين النصب؟', '["ماءً", "ماءاً", "ماءن", "مأً"]'::jsonb, '"ماءً"'::jsonb, 'لا تزاد ألف تنوين النصب بعد همزة مسبوقة بألف.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# رسم المد والتنوين إملائياً

## 1. التنوين والنون الساكنة:
- **التنوين:** نون ساكنة تلحق آخر الاسم المعرب لفظاً لا خطاً (كتابٌ، كتاباً، كتابٍ).
- **النون الساكنة:** حرف أصلي من بنية الكلمة يثبت لفظاً وخطاً ووقفاً (من، عن، وطن، مؤمن).
- القاعدة الذهبية: احذف الصوت عند الوقف؛ فإن بقي المعنى فهو تنوين (كتاب -> كتابٌ)، وإن اختل المعنى فهو نون أصلية (وطن -> وطـ!).

## 2. همزة المد (آ):
تكتب همزة ممدودة إذا اجتمعت همزة مفتوحة بعدها ألف أو همزة ساكنة: (أَأْكل -> آكُل، قُرْآن، مَآل).', 'المد والتنوين, همزة المد, تنوين النصب, النون الساكنة والتنوين, إملاء تاسع', 1);


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part2_id, 'الوحدة الرابعة والعشرون: نَوَادِرُ وَفُكَاهَاتٌ', 'طرائف عربية (قراءة وأدب وفكاهة)، وتطبيقات شاملة على المشتقات والمصادر، ومراجعة إملائية عامة.', 12, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'طرائف عربية وأدب الفكاهة الهادفة (قراءة وتحليل)', 'أن يستمتع الطالب بالذكاء اللغوي وسرعة البديهة وأدب الفكاهة المهذبة في التراث العربي (أشعب، جحا، بهلول).', '# طرائف عربية: حكمة في ثوب ابتسامة

## محاور الدرس:
1. **أدب الفكاهة والتندر في التراث العربي:** فكاهة راقية تقوم على سرعة البديهة والذكاء والرد المفحم اللطيف، لا على السخرية الجارحة ولا الكذب.
2. **نوادر الشعراء والظرفاء والأعراب:** حكايات طريفة مع الخلفاء والولاة تكشف ذكاء العربي وحضور حجته ولطف معشره.
3. **أثر الفكاهة الهادفة:** ترويح النفس وتجديد النشاط: «روّحوا عن القلوب ساعة بعد ساعة، فإن القلوب إذا كلّت عميت».
4. **الضوابط الأخلاقية للفكاهة والمزاح:** الصدق، وعدم إيذاء الآخرين، وتجنب السخرية والتنابز بالألقاب.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'literary_wit', 'سرعة البديهة', 'الفكاهة العربية مرآة للثقافة واللغة والذكاء الفطري وحسن التخلص.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'طرفة وسرعة بديهة', 'سأل رجلٌ أعرابياً: إلى أين تذهب؟ فقال: إلى المسجد لأصلي. فقال: وماذا تصنع بصلاتك؟ قال: أشتري بها الجنة وأستعيذ من النار. فما الدرس المستفاد؟', 'حضور البديهة والجمع بين الجد واليقين في جواب موجز بليغ.', 'فصاحة الأعراب وعمق فهمهم.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هو الضابط الأخلاقي الأهم للمزاح والفكاهة في الهدي الإسلامي؟', '["أن يكون صدقاً بلا كذب ولا سخرية ولا إيذاء للناس", "أن يكون بالكذب للضحك", "السخرية من الضعفاء", "رفع الصوت دائماً"]'::jsonb, '"أن يكون صدقاً بلا كذب ولا سخرية ولا إيذاء للناس"'::jsonb, 'كان النبي ﷺ يمزح ولا يقول إلا حقاً.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# طرائف عربية: حكمة في ثوب ابتسامة

## محاور الدرس:
1. **أدب الفكاهة والتندر في التراث العربي:** فكاهة راقية تقوم على سرعة البديهة والذكاء والرد المفحم اللطيف، لا على السخرية الجارحة ولا الكذب.
2. **نوادر الشعراء والظرفاء والأعراب:** حكايات طريفة مع الخلفاء والولاة تكشف ذكاء العربي وحضور حجته ولطف معشره.
3. **أثر الفكاهة الهادفة:** ترويح النفس وتجديد النشاط: «روّحوا عن القلوب ساعة بعد ساعة، فإن القلوب إذا كلّت عميت».
4. **الضوابط الأخلاقية للفكاهة والمزاح:** الصدق، وعدم إيذاء الآخرين، وتجنب السخرية والتنابز بالألقاب.', 'طرائف عربية, نوادر وفكاهات, سرعة البديهة, الترويح عن القلوب, أدب الفكاهة', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'النحو والصرف: تطبيقات شاملة على المشتقات والمصادر', 'أن يستعرض الطالب منظومة المشتقات والمصادر كاملة (اسم الفاعل، اسم المفعول، صيغ المبالغة، التفضيل، الزمان والمكان، المصادر) ويميز بينها في النصوص.', '# مراجعة شاملة: خريطة المشتقات والمصادر الصرفية

## جدول تلخيص المشتقات:
1. **اسم الفاعل:** من قام بالفعل (كاتب، مُجْتَهِد).
2. **اسم المفعول:** من وقع عليه الفعل (مكتوب، مُحْتَرَم).
3. **صيغ المبالغة:** الكثرة والشدة (غفار، مقدام، شكور، رحيم، حذر).
4. **اسم التفضيل:** زيادة في الصفة على وزن أفعل (أعظم، أنفع، خير).
5. **اسما الزمان والمكان:** مفعل ومفعل ومن غير الثلاثي كمستخرج (مجلس، موقف، مطلع، ملتقى).
6. **المصادر:** الحدث المجرد (إكرام، تعليم، انطلاق، استغفار، تعلم).

## تدريبات وزارية:
تحليل قطعة نصية شاملة واستخراج جميع المشتقات والمصادر مع بيان نوعها وأوزانها وإعرابها.', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'comprehensive_review', 'الخريطة الصرفية للشهادة', 'القدرة على تصنيف أي مشتق وتحديد فعله ووزنه بدقة وسرعة.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'سؤال امتحاني وزاري', 'صنف الكلمات التالية إلى مشتقاتها: (مُحْسِن، مَكْتُوب، مَوْعِد، أَكْبَر، صَبُور).', '- مُحْسِن: اسم فاعل.
- مَكْتُوب: اسم مفعول.
- مَوْعِد: اسم زمان أو مكان.
- أَكْبَر: اسم تفضيل.
- صَبُور: صيغة مبالغة.', 'التمييز الدقيق بين صيغ المشتقات الصرفية في منهج الصف التاسع.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما نوع المشتق في كلمة (مُسْتَشْفَى) في جملة: «بُنِيَ هذا المستشفى لعلاج المرضى»؟', '["اسم مكان مشتق من غير الثلاثي", "اسم فاعل", "صيغة مبالغة", "اسم تفضيل"]'::jsonb, '"اسم مكان مشتق من غير الثلاثي"'::jsonb, 'مستشفى يدل على مكان الاستشفاء وهو مشتق من غير الثلاثي بميم مضمومة وفتح ما قبل الآخر.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# مراجعة شاملة: خريطة المشتقات والمصادر الصرفية

## جدول تلخيص المشتقات:
1. **اسم الفاعل:** من قام بالفعل (كاتب، مُجْتَهِد).
2. **اسم المفعول:** من وقع عليه الفعل (مكتوب، مُحْتَرَم).
3. **صيغ المبالغة:** الكثرة والشدة (غفار، مقدام، شكور، رحيم، حذر).
4. **اسم التفضيل:** زيادة في الصفة على وزن أفعل (أعظم، أنفع، خير).
5. **اسما الزمان والمكان:** مفعل ومفعل ومن غير الثلاثي كمستخرج (مجلس، موقف، مطلع، ملتقى).
6. **المصادر:** الحدث المجرد (إكرام، تعليم، انطلاق، استغفار، تعلم).

## تدريبات وزارية:
تحليل قطعة نصية شاملة واستخراج جميع المشتقات والمصادر مع بيان نوعها وأوزانها وإعرابها.', 'مراجعة المشتقات, اسم الفاعل والمفعول, صيغ المبالغة, اسم التفضيل, الزمان والمكان, صرف تاسع', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الإملاء: مراجعة إملائية شاملة لمنهج الصف التاسع كاملاً', 'أن يتقن الطالب جميع قواعد الإملاء المقررة في الصف التاسع (الهمزات، الحذف، الزيادة، الألف اللينة، علامات الترقيم) ويطبقها في اختبارات ختامية.', '# المراجعة الإملائية النهائية للشهادة الأساسية

## القواعد الكلية للإملاء في الصف التاسع:
1. **الهمزات:** الوصل والقطع في الأفعال والأسماء، الهمزة المتوسطة وقاعدة أقوى الحركات، الهمزة المتطرفة.
2. **الحذف:** حذف ألف الوصل (البسملة، ابن، الـ)، حذف الألف من وسط الكلمة (لكن، الرحمن، هذا)، حذف ألف ما الاستفهامية، حذف العلة وتنوين المنقوص.
3. **الزيادة:** الألف الفارقة، واو عمرو، أولئك وأولو، ألف تنوين النصب.
4. **الألف اللينة المتطرفة:** في الأسماء والأفعال الثلاثية وغير الثلاثية (الممدودة والمقصورة).
5. **علامات الترقيم:** الفاصلة، الفاصلة المنقوطة، النقطتان، علامتا التعجب والاستفهام، علامة التنصيص.

## نماذج من قطع الإملاء الوزارية للاختبار النهائي.', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'final_dictation', 'وصايا الاختبار الوزاري', 'التأني وضبط الحركات الصامتة والمتحركة يضمن الدرجة الكاملة في فرع الإملاء.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تدريب امتحاني شامل', 'اكتب العبارة التالية إملاءً صحيحاً: «يا بني، اسعَ في الخيرِ، ولا ترجُ إلا اللهَ، واعلم أنك مسئولٌ عن وقتكَ».', '«يا بني، اسعَ (بحذف الألف لأنها أمر معتل)، ولا ترجُ (بحذف الواو لأنها مضارع مجزوم بلا الناهية)، إلا اللهَ، واعلم (همزة وصل) أنك مسؤولٌ (أو مسئول على نبرة) عن وقتكَ».', 'تطبيق شامل لعدة قواعد إملائية في سياق واحد.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما الكتابة الإملائية الصحيحة لفعل الأمر من الفعل (قَضَى) الموجه للمفرد المذكر؟', '["اقْضِ (بحذف الياء وكسر الضاد)", "اقضي (بالياء)", "إقضي", "أقضِ"]'::jsonb, '"اقْضِ (بحذف الياء وكسر الضاد)"'::jsonb, 'فعل أمر مبني على حذف حرف العلة، وهمزته همزة وصل: اقْضِ.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# المراجعة الإملائية النهائية للشهادة الأساسية

## القواعد الكلية للإملاء في الصف التاسع:
1. **الهمزات:** الوصل والقطع في الأفعال والأسماء، الهمزة المتوسطة وقاعدة أقوى الحركات، الهمزة المتطرفة.
2. **الحذف:** حذف ألف الوصل (البسملة، ابن، الـ)، حذف الألف من وسط الكلمة (لكن، الرحمن، هذا)، حذف ألف ما الاستفهامية، حذف العلة وتنوين المنقوص.
3. **الزيادة:** الألف الفارقة، واو عمرو، أولئك وأولو، ألف تنوين النصب.
4. **الألف اللينة المتطرفة:** في الأسماء والأفعال الثلاثية وغير الثلاثية (الممدودة والمقصورة).
5. **علامات الترقيم:** الفاصلة، الفاصلة المنقوطة، النقطتان، علامتا التعجب والاستفهام، علامة التنصيص.

## نماذج من قطع الإملاء الوزارية للاختبار النهائي.', 'مراجعة إملائية شاملة, قواعد الإملاء تاسع, الامتحانات الوزارية, الهمزات والحذف والزيادة', 1);


    RAISE NOTICE 'Arabic Part 2 completed: 12 Units (Units 13-24) and 36 official Ministry lessons successfully populated.';
END $$;
