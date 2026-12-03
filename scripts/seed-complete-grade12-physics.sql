-- ============================================================================
-- COMPLETE GRADE 12 PHYSICS SEED (51 Lessons across 9 Units)
-- Extracted directly from official Yemeni textbook 'physics_12.pdf'
-- ============================================================================

DO $PHYSICS12_SEED$
DECLARE
    v_grade_id integer;
    v_subj_id integer;
    v_gs_id integer;
    v_part1_id integer;
    v_part2_id integer;
    v_unit_id integer;
    v_lesson_id integer;
    v_doc1_id integer;
    v_doc2_id integer;
BEGIN
    -- 1. Identify Grade 12 and Subject physics
    SELECT id INTO v_grade_id FROM grades WHERE sort_order = 12;
    IF v_grade_id IS NULL THEN
        RAISE EXCEPTION 'Grade 12 not found in grades table.';
    END IF;
    SELECT id INTO v_subj_id FROM subjects WHERE code = 'physics';
    IF v_subj_id IS NULL THEN
        RAISE EXCEPTION 'Subject physics not found in subjects table.';
    END IF;

    -- 2. Upsert grade_subjects
    INSERT INTO grade_subjects (grade_id, subject_id)
    VALUES (v_grade_id, v_subj_id)
    ON CONFLICT (grade_id, subject_id) DO UPDATE SET grade_id = EXCLUDED.grade_id
    RETURNING id INTO v_gs_id;

    -- Delete previous parts for clean sync
    DELETE FROM parts WHERE grade_subject_id = v_gs_id;

    -- 3. Insert Part 1: كمية التحرك والمقذوفات، التيار المتردد، الإلكترونيات، والأجهزة الإلكترونية
    INSERT INTO parts (grade_subject_id, part_number, title)
    VALUES (v_gs_id, 1, 'الجزء الأول: كمية التحرك والمقذوفات، التيار المتردد، الإلكترونيات، والأجهزة الإلكترونية')
    RETURNING id INTO v_part1_id;

    -- Register document for Part 1
    SELECT id INTO v_doc1_id FROM curriculum_documents WHERE file_url = 'كتب_الصف_الثالث_الثانوي/physics_12.pdf' AND part_id = v_part1_id;
    IF v_doc1_id IS NULL THEN
        INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
        VALUES (v_grade_id, v_subj_id, v_part1_id, 'كتاب الفيزياء - الجزء الأول (الميكانيكا والموجات والتيار المتردد والإلكترونيات)', 'كتب_الصف_الثالث_الثانوي/physics_12.pdf', true)
        RETURNING id INTO v_doc1_id;
    END IF;

    -- Unit 1: الوحدة الأولى: كمية التحرك والمقذوفات
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part1_id, 'الوحدة الأولى: كمية التحرك والمقذوفات', 'كمية التحرك الخطي، التصادم في بعدين، الصواريخ ذاتية الدفع، سرعة الإفلات، حركة الأقمار الصناعية، كمية التحرك الزاوي، وحركة المقذوفات في مجال الجاذبية.', 1, true)
    RETURNING id INTO v_unit_id;

    -- Lesson 1: كمية التحرك الخطي والدفع
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'كمية التحرك الخطي والدفع', 'أن يعرف الطالب كمية التحرك الخطي ك = ك × ع، والدفع ق × ز = Δك، وقانون حفظ كمية التحرك الخطي.', '# كمية التحرك الخطي والدفع

## 1. كمية التحرك الخطي ($p$):
كمية متجهة تعرف بأنها حاصل ضرب كتلة الجسم في سرعته المتجهة:
$$p = m \cdot v$$
- وحدة القياس: كجم · م / ث (أو نيوتن · ثانية).
- اتجاه كمية التحرك هو نفس اتجاه السرعة.

## 2. الدفع والتغير في كمية التحرك:
وفق قانون نيوتن الثاني:
$$F = \frac{\Delta p}{\Delta t} \implies I = F \cdot \Delta t = \Delta p = m(v_2 - v_1)$$

## 3. مبدأ حفظ كمية التحرك الخطي:
في أي نظام مغلق ومعزول (محصلة القوى الخارجية المؤثرة عليه تساوي صفراً)، تظل كمية التحرك الكلية للنظام ثابتة لا تتغير قبل وبعد التفاعل:
$$\sum p_{\text{before}} = \sum p_{\text{after}}$$', 1, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'law', 'قانون حفظ كمية التحرك', 'كمية تحرك نظام معزول قبل التصادم تساوي كمية تحركه بعد التصادم مباشرة.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب كمية التحرك', 'سيارة كتلتها 1000 كجم تتحرك بسرعة 20 م/ث، احسب كمية تحركها الخطي.', 'ك = ك × ع = 1000 × 20 = 20000 كجم · م/ث في اتجاه حركة السيارة.', 'تطبيق قانون كمية التحرك الخطي p = m v.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هي وحدة قياس كمية التحرك الخطي في النظام الدولي للوحدات؟', '["كجم · م / ث (نيوتن · ث)", "جول", "نيوتن / م", "كجم / ث"]'::jsonb, '"كجم · م / ث (نيوتن · ث)"'::jsonb, 'حاصل ضرب الكتلة (كجم) في السرعة (م/ث) يكافئ نيوتن في ثانية.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# كمية التحرك الخطي والدفع

## 1. كمية التحرك الخطي ($p$):
كمية متجهة تعرف بأنها حاصل ضرب كتلة الجسم في سرعته المتجهة:
$$p = m \cdot v$$
- وحدة القياس: كجم · م / ث (أو نيوتن · ثانية).
- اتجاه كمية التحرك هو نفس اتجاه السرعة.

## 2. الدفع والتغير في كمية التحرك:
وفق قانون نيوتن الثاني:
$$F = \frac{\Delta p}{\Delta t} \implies I = F \cdot \Delta t = \Delta p = m(v_2 - v_1)$$

## 3. مبدأ حفظ كمية التحرك الخطي:
في أي نظام مغلق ومعزول (محصلة القوى الخارجية المؤثرة عليه تساوي صفراً)، تظل كمية التحرك الكلية للنظام ثابتة لا تتغير قبل وبعد التفاعل:
$$\sum p_{\text{before}} = \sum p_{\text{after}}$$', 'الفيزياء, الثالث الثانوي, كمية التحرك الخطي, الدفع, حفظ كمية التحرك, نيوتن الثاني', 1);

    -- Lesson 2: التصادم في بعدين وحفظ كمية التحرك
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'التصادم في بعدين وحفظ كمية التحرك', 'أن يحلل الطالب التصادمات في بعدين بمركبات كمية التحرك السينية والصادية ويقارن بين التصادم المرن وغير المرن.', '# التصادم في بعدين

## 1. أنواع التصادمات:
- **التصادم المرن (Elastic):** تُحفظ فيه كمية التحرك الخطية والطاقة الحركية الكلية معاً (مثل تصادم كرات البلياردو والغازات).
- **التصادم غير المرن (Inelastic):** تُحفظ فيه كمية التحرك فقط، بينما يُفقد جزء من الطاقة الحركية في صورة حرارة أو تشوه.
- **عديم المرونة التام:** يلتحم الجسمان بعد التصادم ويتحركان كجسم واحد.

## 2. معادلات التصادم في بعدين:
نحلل كمية التحرك إلى مركبتين متعامدتين:
- على المحور السيني: $\sum p_{1x} + p_{2x} = \sum p''_{1x} + p''_{2x}$
- على المحور الصادي: $\sum p_{1y} + p_{2y} = \sum p''_{1y} + p''_{2y}$', 2, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'تحليل كمية التحرك', 'كمية التحرك كمية متجهة تحفظ مركباتها مستقلاً على المحاور المتعامدة.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'التحام جسمين بعد تصادم', 'جسم كتلته 2 كجم يتحرك بسرعة 6 م/ث اصطدم بآخر ساكن كتلته 4 كجم والتحما معاً. ما سرعتهما المشتركة؟', 'ك₁ ع₁ + ك₂ ع₂ = (ك₁ + ك₂) ع''
(2)(6) + (4)(0) = (2 + 4) ع'' => 12 = 6 ع'' => ع'' = 2 م/ث.', 'تطبيق حفظ كمية التحرك في تصادم عديم المرونة تام.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'في التصادم المرن التام بين جسمين، أي الكميات التالية تظل محفوظة؟', '["كمية التحرك الخطي والطاقة الحركية معاً", "كمية التحرك فقط", "الطاقة الحركية فقط", "السرعة المتجهة لكل جسم"]'::jsonb, '"كمية التحرك الخطي والطاقة الحركية معاً"'::jsonb, 'التصادم المرن يتميز بحفظ الطاقة الحركية للنظام بالإضافة لكمية التحرك.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# التصادم في بعدين

## 1. أنواع التصادمات:
- **التصادم المرن (Elastic):** تُحفظ فيه كمية التحرك الخطية والطاقة الحركية الكلية معاً (مثل تصادم كرات البلياردو والغازات).
- **التصادم غير المرن (Inelastic):** تُحفظ فيه كمية التحرك فقط، بينما يُفقد جزء من الطاقة الحركية في صورة حرارة أو تشوه.
- **عديم المرونة التام:** يلتحم الجسمان بعد التصادم ويتحركان كجسم واحد.

## 2. معادلات التصادم في بعدين:
نحلل كمية التحرك إلى مركبتين متعامدتين:
- على المحور السيني: $\sum p_{1x} + p_{2x} = \sum p''_{1x} + p''_{2x}$
- على المحور الصادي: $\sum p_{1y} + p_{2y} = \sum p''_{1y} + p''_{2y}$', 'التصادم في بعدين, التصادم المرن, التصادم غير المرن, حفظ الطاقة الحركية', 1);

    -- Lesson 3: الصواريخ ذاتية الدفع وحركة الاندفاع
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الصواريخ ذاتية الدفع وحركة الاندفاع', 'أن يفسر الطالب مبدأ عمل الصاروخ وفق قانون نيوتن الثالث وحفظ كمية التحرك بنفث الغازات المحترقة بسرعة هائلة.', '# الصواريخ ذاتية الدفع

## 1. فكرة عمل الصاروخ:
تعتمد حركة الصاروخ على **قانون نيوتن الثالث (لكل فعل رد فعل مساوٍ له في المقدار ومضاد له في الاتجاه)** وقانون حفظ كمية التحرك.
- عندما تحترق حجرة الوقود، تنفث كميات هائلة من الغازات للخلف بسرعة فائقة ($v_g$)، فيكتسب الصاروخ كمية تحرك مساوية ومضادة للأمام تسمى **قوة الدفع**.

## 2. معادلة كمية تحرك الصاروخ:
$$\Delta p_{\text{rocket}} + \Delta p_{\text{gases}} = 0 \implies m \cdot \Delta v = -v_g \cdot \Delta m$$
- تسارع الصاروخ يزداد باستمرار أثناء الرحلة لسببين:
  1. تناقص كتلة الصاروخ بسبب استهلاك الوقود.
  2. تناقص قوة الجاذبية الأرضية بالارتفاع.', 3, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'application', 'مراحل الصاروخ', 'الصواريخ الحاملة للأقمار الصناعية تتكون من عدة مراحل للتخلص من الوزن الزائد بعد نفاد الوقود.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب قوة الدفع', 'صاروخ ينفث غازات بمعدل 50 كجم/ثانية وبسرعة خروج 2000 م/ث. احسب قوة دفع الصاروخ.', 'قوة الدفع = (Δك / Δز) × ع = 50 × 2000 = 100000 نيوتن (100 كيلو نيوتن).', 'معدل تدفق الكتلة مضروباً في سرعة نفث الغازات.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'يعتمد اندفاع الصاروخ في الفضاء الخارجي الفارغ على تطبيق مباشر لـ:', '["قانون حفظ كمية التحرك ورد الفعل", "مقاومة الهواء للصاروخ", "ضغط الهواء المحيط", "الجاذبية الشمسية"]'::jsonb, '"قانون حفظ كمية التحرك ورد الفعل"'::jsonb, 'الصاروخ لا يحتاج هواء ليدفعه بل يندفع برد فعل الغازات المنفوثة منه للخلف وفق حفظ كمية التحرك.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# الصواريخ ذاتية الدفع

## 1. فكرة عمل الصاروخ:
تعتمد حركة الصاروخ على **قانون نيوتن الثالث (لكل فعل رد فعل مساوٍ له في المقدار ومضاد له في الاتجاه)** وقانون حفظ كمية التحرك.
- عندما تحترق حجرة الوقود، تنفث كميات هائلة من الغازات للخلف بسرعة فائقة ($v_g$)، فيكتسب الصاروخ كمية تحرك مساوية ومضادة للأمام تسمى **قوة الدفع**.

## 2. معادلة كمية تحرك الصاروخ:
$$\Delta p_{\text{rocket}} + \Delta p_{\text{gases}} = 0 \implies m \cdot \Delta v = -v_g \cdot \Delta m$$
- تسارع الصاروخ يزداد باستمرار أثناء الرحلة لسببين:
  1. تناقص كتلة الصاروخ بسبب استهلاك الوقود.
  2. تناقص قوة الجاذبية الأرضية بالارتفاع.', 'الصواريخ ذاتية الدفع, قوة الدفع, نفث الغازات, نيوتن الثالث, الفضاء الخارجي', 1);

    -- Lesson 4: سرعة الإفلات من الجاذبية (سرعة الهروب)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'سرعة الإفلات من الجاذبية (سرعة الهروب)', 'أن يستنتج الطالب قانون سرعة الإفلات من سطح كوكب $v_e = \sqrt{2GM/R}$ ويحسب قيمتها لسطح الأرض والقمر.', '# سرعة الإفلات من الجاذبية

## 1. تعريف سرعة الإفلات (Escape Velocity $v_e$):
هي أقل سرعة ابتدائية ينطلق بها جسم من سطح كوكب (أو جرم سماوي) ليفلت نهائياً من مجال جاذبيته دون أن تتبعه قوة دافعة أخرى.

## 2. استنتاج القانون:
لكي يصل الجسم إلى ما لا نهاية ($r = \infty$) وتتلاشى طاقته:
$$\text{Total Energy} = E_k + E_p = \frac{1}{2} m v_e^2 - \frac{G M m}{R} = 0$$
$$v_e = \sqrt{\frac{2 G M}{R}} = \sqrt{2 g_0 R}$$
- على سطح الأرض: $R = 6400$ كم، $g_0 = 9.8$ م/ث²:
$$v_e \approx \sqrt{2 \times 9.8 \times 6.4 \times 10^6} \approx 11.2 \text{ km/s}$$
- سرعة الإفلات **لا تعتمد على كتلة الجسم المنطلق**.', 4, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'law', 'قانون سرعة الإفلات', 'سرعة الهروب تساوي الجذر التربيعي لـ (2 ج ك / نق) ولا تعتمد على كتلة المقذوف إطلاقاً.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب سرعة الهروب', 'كوكب نصف قطره يساوي نصف نصف قطر الأرض وكتلته تساوي كتلة الأرض، كم تكون سرعة الإفلات من سطحه مقارنة بالأرض؟', '$v_e \propto \frac{1}{\sqrt{R}}$.
إذا قل نصف القطر إلى النصف (R/2)، تصبح السرعة: $v''_e = \sqrt{2} v_e$ (تزداد بمقدار جذر 2).', 'علاقة التناسب العكسي مع الجذر التربيعي لنصف القطر.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'تبلغ سرعة الإفلات من الجاذبية الأرضية عند سطح الأرض حوالي:', '["11.2 كم / ث", "8 كم / ث", "30 كم / ث", "3 × 10⁸ م / ث"]'::jsonb, '"11.2 كم / ث"'::jsonb, 'القيمة المحسوبة القياسية لسرعة الهروب من سطح الأرض هي 11.2 كم/ث.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# سرعة الإفلات من الجاذبية

## 1. تعريف سرعة الإفلات (Escape Velocity $v_e$):
هي أقل سرعة ابتدائية ينطلق بها جسم من سطح كوكب (أو جرم سماوي) ليفلت نهائياً من مجال جاذبيته دون أن تتبعه قوة دافعة أخرى.

## 2. استنتاج القانون:
لكي يصل الجسم إلى ما لا نهاية ($r = \infty$) وتتلاشى طاقته:
$$\text{Total Energy} = E_k + E_p = \frac{1}{2} m v_e^2 - \frac{G M m}{R} = 0$$
$$v_e = \sqrt{\frac{2 G M}{R}} = \sqrt{2 g_0 R}$$
- على سطح الأرض: $R = 6400$ كم، $g_0 = 9.8$ م/ث²:
$$v_e \approx \sqrt{2 \times 9.8 \times 6.4 \times 10^6} \approx 11.2 \text{ km/s}$$
- سرعة الإفلات **لا تعتمد على كتلة الجسم المنطلق**.', 'سرعة الإفلات, سرعة الهروب, الجاذبية الأرضية, طاقة الوضع التثاقلية', 1);

    -- Lesson 5: حركة الأقمار الصناعية حول الأرض
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'حركة الأقمار الصناعية حول الأرض', 'أن يحسب الطالب السرعة المدارية للقمر الصناعي والزمن الدوري وارتفاع القمر الصناعي المتزامن مع الأرض (الجيومستقر).', '# الأقمار الصناعية والسرعة المدارية

## 1. شرط الحركة المدارية الدائرية:
تتزن قوة الجذب المركزي للجاذبية الأرضية مع القوة الطاردة المركزية:
$$\frac{G M m}{r^2} = \frac{m v^2}{r} \implies v = \sqrt{\frac{G M}{r}} = \sqrt{\frac{g_0 R^2}{R + h}}$$

## 2. الزمن الدوري للقمر الصناعي ($T$):
$$T = \frac{2\pi r}{v} = \frac{2\pi r^{3/2}}{\sqrt{G M}} \implies T^2 \propto r^3$$

## 3. القمر الصناعي المتزامن مع الأرض (Geostationary Satellite):
قمر يدور في مستوى خط الاستواء بزمن دوري مساوٍ لزمن دوران الأرض حول نفسها ($T = 24$ ساعة)، فيبدو ثابتاً فوق نقطة جغرافية محددة. يبلغ ارتفاعه المداري حوالي $36000$ كم ويستخدم في الاتصالات والبث التلفزيوني.', 5, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'application', 'أقمار الاتصالات', 'الأقمار الجيومستقرة تتيح استقبال القنوات الفضائية والإنترنت بواسطة هوائيات دش ثابتة.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب السرعة المدارية', 'احسب السرعة المدارية لقمر صناعي يدور قريباً جداً من سطح الأرض (h ≈ 0)، باعتبار g = 9.8 م/ث² و R = 6400 كم.', '$v = \sqrt{g R} = \sqrt{9.8 \times 6.4 \times 10^6} \approx 7920$ م/ث $\approx 8$ كم/ث.', 'السرعة المدارية السطحية الأولى.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'الزمن الدوري للقمر الصناعي المستخدم في البث التلفزيوني والاتصالات (المتزامن) يساوي:', '["24 ساعة", "12 ساعة", "90 دقيقة", "365 يوماً"]'::jsonb, '"24 ساعة"'::jsonb, 'يجب أن يتطابق زمن دورانه مع زمن دوران الأرض حول محورها (24 ساعة) ليبقى ثابتاً في السماء.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# الأقمار الصناعية والسرعة المدارية

## 1. شرط الحركة المدارية الدائرية:
تتزن قوة الجذب المركزي للجاذبية الأرضية مع القوة الطاردة المركزية:
$$\frac{G M m}{r^2} = \frac{m v^2}{r} \implies v = \sqrt{\frac{G M}{r}} = \sqrt{\frac{g_0 R^2}{R + h}}$$

## 2. الزمن الدوري للقمر الصناعي ($T$):
$$T = \frac{2\pi r}{v} = \frac{2\pi r^{3/2}}{\sqrt{G M}} \implies T^2 \propto r^3$$

## 3. القمر الصناعي المتزامن مع الأرض (Geostationary Satellite):
قمر يدور في مستوى خط الاستواء بزمن دوري مساوٍ لزمن دوران الأرض حول نفسها ($T = 24$ ساعة)، فيبدو ثابتاً فوق نقطة جغرافية محددة. يبلغ ارتفاعه المداري حوالي $36000$ كم ويستخدم في الاتصالات والبث التلفزيوني.', 'الأقمار الصناعية, السرعة المدارية, الزمن الدوري, القمر المتزامن, المدار الجيومستقر', 1);

    -- Lesson 6: كمية التحرك الزاوي وعزم القصور الذاتي
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'كمية التحرك الزاوي وعزم القصور الذاتي', 'أن يتعرف الطالب على كمية التحرك الزاوي ل = عزم القصور × السرعة الزاوية، ومبدأ حفظ كمية التحرك الزاوي وتطبيقاته.', '# كمية التحرك الزاوي (Angular Momentum)

## 1. التعريف الرياضي ($L$):
لحركة دائرية لجسم كتلته $m$ ونصف قطر مساره $r$ وبسرعة خطية $v$:
$$L = r \times p = m v r = I \cdot \omega$$
حيث:
- $I$ هو **عزم القصور الذاتي** للمجسم ($I = \sum m r^2$).
- $\omega$ هي **السرعة الزاوية** (راديان/ثانية).
- وحدة القياس: كجم · م² / ثانية.

## 2. مبدأ حفظ كمية التحرك الزاوي:
إذا كان العزم الخارجي المحصل المؤثر على نظام يساوي صفراً ($\tau_{\text{ext}} = 0$)، فإن كمية التحرك الزاوي للنظام تظل ثابتة:
$$I_1 \omega_1 = I_2 \omega_2 = \text{Constant}$$
- تطبيق: متزلج الجليد عندما يضم ذراعيه يقلل عزم قصوره الذاتي $I$ فتزداد سرعة دورانه الزاوية $\omega$ تلقائياً.', 6, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'law', 'قانون حفظ كمية التحرك الزاوي', 'I₁ ω₁ = I₂ ω₂ عندما يكون العزم الخارجي معدوماً.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تطبيق دوران المتزلج', 'متزلج يدور بسرعة زاوية 2 راد/ث وعزم قصوره الذاتي 4 كجم·م². ضم ذراعيه فأصبح عزم قصوره 2 كجم·م². ما سرعته الزاوية الجديدة؟', 'I₁ ω₁ = I₂ ω₂ => 4 × 2 = 2 × ω₂ => ω₂ = 8 / 2 = 4 راد/ثانية.', 'انخفاض عزم القصور للنصف يضاعف السرعة الزاوية لمرتين.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'عندما يضم لاعب الجمباز أو المتزلج ذراعيه إلى جسمه أثناء الدوران الحر، فإن سرعته الدورانية الزاوية:', '["تزداد", "تنقص", "تظل ثابتة", "تنعدم"]'::jsonb, '"تزداد"'::jsonb, 'ضم الذراعين يقلل عزم القصور الذاتي I، وتزداد السرعة الزاوية ω للحفاظ على كمية التحرك الزاوي ثابتة.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# كمية التحرك الزاوي (Angular Momentum)

## 1. التعريف الرياضي ($L$):
لحركة دائرية لجسم كتلته $m$ ونصف قطر مساره $r$ وبسرعة خطية $v$:
$$L = r \times p = m v r = I \cdot \omega$$
حيث:
- $I$ هو **عزم القصور الذاتي** للمجسم ($I = \sum m r^2$).
- $\omega$ هي **السرعة الزاوية** (راديان/ثانية).
- وحدة القياس: كجم · م² / ثانية.

## 2. مبدأ حفظ كمية التحرك الزاوي:
إذا كان العزم الخارجي المحصل المؤثر على نظام يساوي صفراً ($\tau_{\text{ext}} = 0$)، فإن كمية التحرك الزاوي للنظام تظل ثابتة:
$$I_1 \omega_1 = I_2 \omega_2 = \text{Constant}$$
- تطبيق: متزلج الجليد عندما يضم ذراعيه يقلل عزم قصوره الذاتي $I$ فتزداد سرعة دورانه الزاوية $\omega$ تلقائياً.', 'كمية التحرك الزاوي, عزم القصور الذاتي, السرعة الزاوية, حفظ العزم الزاوي', 1);

    -- Lesson 7: حركة المقذوفات بزاوية في مجال الجاذبية
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'حركة المقذوفات بزاوية في مجال الجاذبية', 'أن يحلل الطالب حركة المقذوف إلى حركتين مستقلتين (أفقية بسرعة ثابتة ورأسية بعجلة جاذبية منتظمة)، ويحسب زمن الصعود وأقصى ارتفاع والمدى الأفقي.', '# حركة المقذوفات في مجال الجاذبية

## 1. تحليل السرعة الابتدائية ($v_0$) بزاوية $\theta$:
- المركبة الأفقية (سرعة منتظمة لا تتغير): $v_{0x} = v_0 \cos\theta$
- المركبة الرأسية (حركة بعجلة الجاذبية $-g$): $v_{0y} = v_0 \sin\theta$

## 2. القوانين الأساسية للمقذوفات:
- **زمن الوصول لأقصى ارتفاع ($t_h$):**
$$t_h = \frac{v_0 \sin\theta}{g}$$
- **زمن التحليق الكلي ($T$):**
$$T = 2 t_h = \frac{2 v_0 \sin\theta}{g}$$
- **أقصى ارتفاع رأسي ($H$):**
$$H = \frac{v_0^2 \sin^2\theta}{2g}$$
- **أقصى مدى أفقي ($R$):**
$$R = v_{0x} \cdot T = \frac{v_0^2 \sin(2\theta)}{g}$$
- يكون المدى الأفقي أقصى ما يمكن عندما تطلق القذيفة بزاوية $\theta = 45^\circ$.', 7, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'زاوية أقصى مدى أفقي', 'الزاوية 45 درجة تعطي أقصى مدى أفقي لأن جا(2 × 45) = جا(90) = 1 وهي القيمة العظمى.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب أقصى ارتفاع لمدفع', 'قذيفة أطلقت بسرعة 100 م/ث وبزاوية 30 درجة فوق الأفقي. احسب أقصى ارتفاع تبلغه (g = 10 م/ث²).', 'v₀y = 100 × sin(30°) = 100 × 0.5 = 50 م/ث.
$H = \frac{v_{0y}^2}{2g} = \frac{50^2}{2 \times 10} = \frac{2500}{20} = 125$ متراً.', 'تطبيق قانون أقصى ارتفاع للمقذوف.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'للحصول على أقصى مدى أفقي ممكن لمقذوف يطلق بنفس السرعة الابتدائية، يجب إطلاقه بزاوية قياسها:', '["45 درجة", "30 درجة", "60 درجة", "90 درجة"]'::jsonb, '"45 درجة"'::jsonb, 'المدى الأفقي يعتمد على sin(2θ)، وقيمتها العظمى تحدث عند 2θ = 90° أي θ = 45°.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# حركة المقذوفات في مجال الجاذبية

## 1. تحليل السرعة الابتدائية ($v_0$) بزاوية $\theta$:
- المركبة الأفقية (سرعة منتظمة لا تتغير): $v_{0x} = v_0 \cos\theta$
- المركبة الرأسية (حركة بعجلة الجاذبية $-g$): $v_{0y} = v_0 \sin\theta$

## 2. القوانين الأساسية للمقذوفات:
- **زمن الوصول لأقصى ارتفاع ($t_h$):**
$$t_h = \frac{v_0 \sin\theta}{g}$$
- **زمن التحليق الكلي ($T$):**
$$T = 2 t_h = \frac{2 v_0 \sin\theta}{g}$$
- **أقصى ارتفاع رأسي ($H$):**
$$H = \frac{v_0^2 \sin^2\theta}{2g}$$
- **أقصى مدى أفقي ($R$):**
$$R = v_{0x} \cdot T = \frac{v_0^2 \sin(2\theta)}{g}$$
- يكون المدى الأفقي أقصى ما يمكن عندما تطلق القذيفة بزاوية $\theta = 45^\circ$.', 'حركة المقذوفات, أقصى ارتفاع, المدى الأفقي, زمن التحليق, زاوية الإطلاق 45', 1);

    -- Unit 2: الوحدة الثانية: التيار المتردد (المتناوب)
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part1_id, 'الوحدة الثانية: التيار المتردد (المتناوب)', 'توليد التيار المتردد، الدينامو، الأميتر الحراري، قانون أوم في دوائر التيار المتردد، المفاعلة السعوية، المفاعلة الحثية، دائرة RLC، دائرة الرنين، والدائرة المهتزة.', 2, true)
    RETURNING id INTO v_unit_id;

    -- Lesson 1: مفهوم التيار المتردد الجيبي والقيمة الفعالة
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'مفهوم التيار المتردد الجيبي والقيمة الفعالة', 'أن يتعرف الطالب على التيار المتناوب الجيبي، والتردد، والزمن الدوري، والقيمة اللحظية والعظمى، والقيمة الفعالة للتيار والجهد.', '# مفهوم التيار المتردد الجيبي

## 1. التعريف:
هو تيار كهربي يتغير اتجاهه دورياً كل نصف دورة، وتتغير شدته لحظياً من الصفر إلى نهاية عظمى ثم إلى الصفر وفق منحنى جيبي:
$$i(t) = I_0 \sin(\omega t) = I_0 \sin(2\pi f t)$$
$$v(t) = V_0 \sin(\omega t) = V_0 \sin(2\pi f t)$$

## 2. القيمة الفعالة للتيار المتردد ($I_{\text{eff}}$ / $I_{\text{rms}}$):
هي شدة التيار المستمر الذي يولد نفس كمية الطاقة الحرارية في نفس المقاومة في نفس الزمن:
$$I_{\text{eff}} = \frac{I_0}{\sqrt{2}} \approx 0.707 I_0$$
$$V_{\text{eff}} = \frac{V_0}{\sqrt{2}} \approx 0.707 V_0$$
- أجهزة القياس الشائعة (الفولتميتر والأميتر) تقيس **القيم الفعالة** وليس القيم العظمى.', 1, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'concept', 'القيمة الفعالة RMS', 'القدرة الحرارية المتولدة تعتمد على مربع التيار لذلك تحسب كمتوسط جذر التربيع.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب القيمة العظمى للجهد المنزلي', 'جهد المنازل في اليمن 220 فولت (قيمة فعالة). ما هي القيمة العظمى لهذا الجهد؟', '$V_0 = V_{\text{eff}} \times \sqrt{2} = 220 \times 1.414 \approx 311$ فولت.', 'الجهد الفعال يضرب في جذر 2 لاستخراج الذروة العظمى.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'القراءات التي تسجلها أجهزة قياس التيار والجهد المتردد في الدوائر الكهربائية تدل على:', '["القيم الفعالة", "القيم العظمى", "القيم المتوسطة", "القيم اللحظية"]'::jsonb, '"القيم الفعالة"'::jsonb, 'أجهزة القياس مصاغة لمعايرة التأثير الحراري الفعال للتيار المتردد.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# مفهوم التيار المتردد الجيبي

## 1. التعريف:
هو تيار كهربي يتغير اتجاهه دورياً كل نصف دورة، وتتغير شدته لحظياً من الصفر إلى نهاية عظمى ثم إلى الصفر وفق منحنى جيبي:
$$i(t) = I_0 \sin(\omega t) = I_0 \sin(2\pi f t)$$
$$v(t) = V_0 \sin(\omega t) = V_0 \sin(2\pi f t)$$

## 2. القيمة الفعالة للتيار المتردد ($I_{\text{eff}}$ / $I_{\text{rms}}$):
هي شدة التيار المستمر الذي يولد نفس كمية الطاقة الحرارية في نفس المقاومة في نفس الزمن:
$$I_{\text{eff}} = \frac{I_0}{\sqrt{2}} \approx 0.707 I_0$$
$$V_{\text{eff}} = \frac{V_0}{\sqrt{2}} \approx 0.707 V_0$$
- أجهزة القياس الشائعة (الفولتميتر والأميتر) تقيس **القيم الفعالة** وليس القيم العظمى.', 'التيار المتردد, القيمة الفعالة, القيمة العظمى, التردد, المنحنى الجيبي', 1);

    -- Lesson 2: مولد التيار المتردد (الدينامو)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'مولد التيار المتردد (الدينامو)', 'أن يشرح الطالب تركيب المولد الكهربي (الملف، المجال المغناطيسي، الحلقتين المنزلقتين، الفرشاتين) واستنتاج ق د ك التأثيرية اللحظية والعظمى.', '# مولد التيار المتردد (الدينامو)

## 1. فكرة العمل:
تعتمد على ظاهرة **الحث الكهرومغناطيسي لفاراداي** بتحويل الطاقة الميكانيكية الحركية إلى طاقة كهربائية بتدوير ملف في مجال مغناطيسي منتظم.

## 2. القوة الدافعة الكهربائية التأثيرية المتولدة ($E$ أو $\mathcal{E}$):
$$\mathcal{E} = N B A \omega \sin(\omega t) = \mathcal{E}_{\text{max}} \sin(\omega t)$$
حيث:
- $N$: عدد لفات الملف.
- $B$: كثافة الفيض المغناطيسي (تسلا).
- $A$: مساحة وجه الملف (م²).
- $\omega = 2\pi f$: السرعة الزاوية لدوران الملف.

## 3. مواضع الملف أثناء الدوران:
- عندما يكون مستوى الملف عمودياً على المجال المغناطيسي: الفيض قيمة عظمى، لكن $\mathcal{E} = 0$ (الوضع الصفري).
- عندما يكون مستوى الملف موازياً للمجال: $\mathcal{E}$ تصبح **نهاية عظمى** ($\mathcal{E}_{\text{max}} = N B A \omega$).', 2, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'ق د ك العظمى للدينامو', 'E_max = N B A ω = 2 π f N B A.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب ق د ك العظمى للدينامو', 'ملف دينامو مساحته 0.02 م² وعدد لفاته 100 لفة يدور بتردد 50 هرتز في مجال كثافته 0.1 تسلا. احسب ق د ك العظمى.', 'ω = 2 π f = 2 × 3.14 × 50 = 314 راد/ث.
E_max = N B A ω = 100 × 0.1 × 0.02 × 314 = 62.8 فولت.', 'تطبيق قانون القوة الدافعة العظمى للدينامو.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'تكون القوة الدافعة الكهربية المستحثة في ملف الدينامو نهاية عظمى عندما يكون مستوى الملف:', '["موازياً لخطوط المجال المغناطيسي", "عمودياً على خطوط المجال", "يميل بزاوية 45 درجة", "ساكناً تماماً"]'::jsonb, '"موازياً لخطوط المجال المغناطيسي"'::jsonb, 'عندما يكون موازياً للمجال تقطع أضلاع الملف خطوط الفيض بأكبر سرعة عمودية.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# مولد التيار المتردد (الدينامو)

## 1. فكرة العمل:
تعتمد على ظاهرة **الحث الكهرومغناطيسي لفاراداي** بتحويل الطاقة الميكانيكية الحركية إلى طاقة كهربائية بتدوير ملف في مجال مغناطيسي منتظم.

## 2. القوة الدافعة الكهربائية التأثيرية المتولدة ($E$ أو $\mathcal{E}$):
$$\mathcal{E} = N B A \omega \sin(\omega t) = \mathcal{E}_{\text{max}} \sin(\omega t)$$
حيث:
- $N$: عدد لفات الملف.
- $B$: كثافة الفيض المغناطيسي (تسلا).
- $A$: مساحة وجه الملف (م²).
- $\omega = 2\pi f$: السرعة الزاوية لدوران الملف.

## 3. مواضع الملف أثناء الدوران:
- عندما يكون مستوى الملف عمودياً على المجال المغناطيسي: الفيض قيمة عظمى، لكن $\mathcal{E} = 0$ (الوضع الصفري).
- عندما يكون مستوى الملف موازياً للمجال: $\mathcal{E}$ تصبح **نهاية عظمى** ($\mathcal{E}_{\text{max}} = N B A \omega$).', 'الدينامو, مولد التيار المتردد, الحث الكهرومغناطيسي, ق د ك المستحثة, التردد', 1);

    -- Lesson 3: الأميتر الحراري (ذو السلك الساخن)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الأميتر الحراري (ذو السلك الساخن)', 'أن يوضح الطالب تركيب الأميتر الحراري (سلك البلاتين والإيريديوم)، وفكرة عمله الحرارية ومزاياه وعيوبه والتدريج غير المنتظم.', '# الأميتر الحراري

## 1. فكرة العمل:
يعتمد على **التأثير الحراري للتيار الكهربي** (قانون جول: $Q = I^2 R t$).
- يقيس القيمة الفعالة للتيار المتردد، ويصلح أيضاً لقياس شدة التيار المستمر.

## 2. تركيبه:
- سلك رفيع مشدود من سبيكة **البلاتين - الإيريديوم** (تتمدد بالحرارة بنسبة محسوسة ولا تتأكسد).
- سلك من البرونز الفسفوري متصل بخيط حرير يلتف حول بكرة متصلة بمؤشر خفيف وزنبرك شد.

## 3. خصائص الأميتر الحراري:
- **تدريجه غير منتظم:** تتناسب زاوية انحراف المؤشر مع **مربع شدة التيار** ($\theta \propto I^2$)، لذلك تتقارب الأقسام في البداية وتتباعد كلما زادت شدة التيار.
- **عيوبه:** بطء حركة المؤشر عند التسخين والتبريد، والتأثر بحرارة الجو المحيط (الخطأ الصفري، ويعالج بتثبيت السلك على صفيحة لها نفس معامل التمدد).', 3, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'concept', 'سر عدم انتظام التدريج', 'كمية الحرارة تتناسب مع مربع شدة التيار (I²) وليس مع التيار مباشرة.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'انحراف تدريج الأميتر الحراري', 'إذا انحرف مؤشر الأميتر الحراري بزاوية 4 درجات عند مرور تيار شدته 1 أمبير، فكم تكون زاوية انحرافه عند مرور تيار 3 أمبير؟', 'بما أن زاوية الانحراف تتناسب طردياً مع مربع التيار: $\theta \propto I^2$.
$\frac{\theta_2}{\theta_1} = \frac{I_2^2}{I_1^2} = \frac{3^2}{1^2} = 9 \implies \theta_2 = 4 \times 9 = 36$ درجة.', 'تطبيق قانون التناسب التربيعي مع شدة التيار.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'تدريج الأميتر الحراري غير منتظم لأن كمية الحرارة المتولدة في سلكه تتناسب طردياً مع:', '["مربع شدة التيار (I²)", "شدة التيار (I) مباشرة", "الجذر التربيعي للتيار", "مقاومة السلك فقط"]'::jsonb, '"مربع شدة التيار (I²)"'::jsonb, 'تطبيق قانون جول للحرارة H = I² R t، فالانحراف نسبي مع مربع التيار.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# الأميتر الحراري

## 1. فكرة العمل:
يعتمد على **التأثير الحراري للتيار الكهربي** (قانون جول: $Q = I^2 R t$).
- يقيس القيمة الفعالة للتيار المتردد، ويصلح أيضاً لقياس شدة التيار المستمر.

## 2. تركيبه:
- سلك رفيع مشدود من سبيكة **البلاتين - الإيريديوم** (تتمدد بالحرارة بنسبة محسوسة ولا تتأكسد).
- سلك من البرونز الفسفوري متصل بخيط حرير يلتف حول بكرة متصلة بمؤشر خفيف وزنبرك شد.

## 3. خصائص الأميتر الحراري:
- **تدريجه غير منتظم:** تتناسب زاوية انحراف المؤشر مع **مربع شدة التيار** ($\theta \propto I^2$)، لذلك تتقارب الأقسام في البداية وتتباعد كلما زادت شدة التيار.
- **عيوبه:** بطء حركة المؤشر عند التسخين والتبريد، والتأثر بحرارة الجو المحيط (الخطأ الصفري، ويعالج بتثبيت السلك على صفيحة لها نفس معامل التمدد).', 'الأميتر الحراري, سلك البلاتين والإيريديوم, التدريج غير المنتظم, التأثير الحراري', 1);

    -- Lesson 4: تطبيقات قانون أوم في دوائر التيار المتردد (مقاومة أومية نقية)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'تطبيقات قانون أوم في دوائر التيار المتردد (مقاومة أومية نقية)', 'أن يحلل الطالب دائرة تيار متردد تحتوي على مقاومة أومية عديمة الحث (R) ويثبت اتفاق الجهد والتيار في الطور.', '# دائرة تيار متردد تحتوي مقاومة أومية نقية (R)

## 1. العلاقة بين الجهد والتيار:
عند توصيل مصدر تيار متردد مع مقاومة أومية صرفة $R$:
$$v = V_0 \sin(\omega t)$$
$$i = \frac{v}{R} = \frac{V_0}{R} \sin(\omega t) = I_0 \sin(\omega t)$$

## 2. اتفاق الطور:
- **فرق الطور:** $\phi = 0$.
- الجهد والتيار **متفقان في الطور تماماً**؛ يبلغان الصفر معاً، ويصلان للقيمة العظمى الموجبة والسالبة في نفس اللحظة.

## 3. القدرة الكهربائية المستهلكة:
تستهلك الطاقة الكهربائية كاملة في المقاومة على شكل حرارة:
$$P = I_{\text{eff}}^2 R = V_{\text{eff}} I_{\text{eff}}$$
- معامل القدرة: $\cos\phi = \cos 0 = 1$ (أقصى قدرة مستهلكة).', 4, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'اتفاق الطور في المقاومة', 'زاوية الطور بين الجهد والتيار في المقاومة الأومية الصرفة تساوي صفراً دائماً.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب التيار في مقاومة أومية', 'وصلت مقاومة مقدارها 50 أوم بمصدر تيار متردد جهده الفعال 100 فولت. احسب القيمة الفعالة للتيار والقدرة المستهلكة.', 'I_eff = V_eff / R = 100 / 50 = 2 أمبير.
P = I_eff² × R = (2)² × 50 = 4 × 50 = 200 واط.', 'تطبيق قانون أوم وقانون القدرة الحرارية المستهلكة.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'في دائرة تيار متردد تحتوي على مقاومة أومية عديمة الحث فقط، تكون زاوية الطور بين الجهد والتيار مساوية لـ:', '["صفر (متفقان في الطور)", "90 درجة (الجهد يسبق)", "90 درجة (التيار يسبق)", "180 درجة"]'::jsonb, '"صفر (متفقان في الطور)"'::jsonb, 'في المقاومة الأومية النقية ينمو الجهد والتيار معاً وينعدمان معاً (زاوية الطور = 0).', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# دائرة تيار متردد تحتوي مقاومة أومية نقية (R)

## 1. العلاقة بين الجهد والتيار:
عند توصيل مصدر تيار متردد مع مقاومة أومية صرفة $R$:
$$v = V_0 \sin(\omega t)$$
$$i = \frac{v}{R} = \frac{V_0}{R} \sin(\omega t) = I_0 \sin(\omega t)$$

## 2. اتفاق الطور:
- **فرق الطور:** $\phi = 0$.
- الجهد والتيار **متفقان في الطور تماماً**؛ يبلغان الصفر معاً، ويصلان للقيمة العظمى الموجبة والسالبة في نفس اللحظة.

## 3. القدرة الكهربائية المستهلكة:
تستهلك الطاقة الكهربائية كاملة في المقاومة على شكل حرارة:
$$P = I_{\text{eff}}^2 R = V_{\text{eff}} I_{\text{eff}}$$
- معامل القدرة: $\cos\phi = \cos 0 = 1$ (أقصى قدرة مستهلكة).', 'المقاومة الأومية, اتفاق الطور, معامل القدرة, قانون أوم في التيار المتردد', 1);

    -- Lesson 5: مكثف متصل بمصدر تيار متردد والمفاعلة السعوية
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'مكثف متصل بمصدر تيار متردد والمفاعلة السعوية', 'أن يفسر الطالب تقدم التيار على الجهد بربع دورة في المكثف، ويستنتج قانون المفاعلة السعوية X_c = 1 / (2π f C).', '# دائرة تيار متردد تحتوي على مكثف نقي (C)

## 1. سلوك المكثف مع التيار المتردد:
المكثف يشحن ويفرغ بصفة مستمرة مع تغير قطبية المنبع المتردد، فيمر تيار كهربي في الدائرة ذهاباً وإياباً دون أن تعبر الإلكترونات العازل.
- **علاقة الطور:** يتقدم التيار على الجهد بمقدار ربع دورة (زاوية طور $\phi = 90^\circ = \frac{\pi}{2}$):
$$v = V_0 \sin(\omega t) \implies i = I_0 \sin(\omega t + \frac{\pi}{2}) = I_0 \cos(\omega t)$$

## 2. المفاعلة السعوية ($X_C$):
الممانعة التي يبديها المكثف لمرور التيار المتردد بسبب سعته وتخزين الشحنات:
$$X_C = \frac{1}{\omega C} = \frac{1}{2\pi f C}$$
- وحدة القياس: **أوم ($\Omega$)**.
- تتناسب $X_C$ **عكسياً مع التردد ($f$) ومع السعة ($C$)**.
- عند الترددات العالية جداً ($f \to \infty$): $X_C \to 0$ (يعمل المكثف كسلك توصيل مغلق).
- مع التيار المستمر ($f = 0$): $X_C = \infty$ (يقطع المكثف التيار المستمر تماماً بعد شحنه).', 5, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'قانون المفاعلة السعوية', 'X_c = 1 / (2 π f C)، علاقة عكسية تامة مع التردد.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب المفاعلة السعوية', 'مكثف سعته 100 ميكروفاراد موصل بمصدر تيار متردد تردده 50 هرتز. احسب مفاعلته السعوية (π = 3.14).', 'C = 100 × 10^-6 = 10^-4 فاراد.
$X_C = \frac{1}{2\pi f C} = \frac{1}{2 \times 3.14 \times 50 \times 10^{-4}} = \frac{1}{0.0314} \approx 31.85$ أوم.', 'تطبيق قانون المفاعلة السعوية.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'في دائرة تيار متردد تحوي مكثفاً نقياً فقط، العلاقة الطورية بين الجهد والتيار هي:', '["التيار يسبق الجهد بربع دورة (90 درجة)", "الجهد يسبق التيار بربع دورة", "الجهد والتيار متفقان في الطور", "الجهد يسبق بنصف دورة"]'::jsonb, '"التيار يسبق الجهد بربع دورة (90 درجة)"'::jsonb, 'الشحنة والتيار يسبقان الجهد بربع دورة (90 درجة) أثناء شحن لوحي المكثف.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# دائرة تيار متردد تحتوي على مكثف نقي (C)

## 1. سلوك المكثف مع التيار المتردد:
المكثف يشحن ويفرغ بصفة مستمرة مع تغير قطبية المنبع المتردد، فيمر تيار كهربي في الدائرة ذهاباً وإياباً دون أن تعبر الإلكترونات العازل.
- **علاقة الطور:** يتقدم التيار على الجهد بمقدار ربع دورة (زاوية طور $\phi = 90^\circ = \frac{\pi}{2}$):
$$v = V_0 \sin(\omega t) \implies i = I_0 \sin(\omega t + \frac{\pi}{2}) = I_0 \cos(\omega t)$$

## 2. المفاعلة السعوية ($X_C$):
الممانعة التي يبديها المكثف لمرور التيار المتردد بسبب سعته وتخزين الشحنات:
$$X_C = \frac{1}{\omega C} = \frac{1}{2\pi f C}$$
- وحدة القياس: **أوم ($\Omega$)**.
- تتناسب $X_C$ **عكسياً مع التردد ($f$) ومع السعة ($C$)**.
- عند الترددات العالية جداً ($f \to \infty$): $X_C \to 0$ (يعمل المكثف كسلك توصيل مغلق).
- مع التيار المستمر ($f = 0$): $X_C = \infty$ (يقطع المكثف التيار المستمر تماماً بعد شحنه).', 'المكثف, المفاعلة السعوية, سعة المكثف, تقدم التيار, التيار المستمر والمكثف', 1);

    -- Lesson 6: ملف حثي متصل بمصدر تيار متردد والمفاعلة الحثية
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'ملف حثي متصل بمصدر تيار متردد والمفاعلة الحثية', 'أن يفسر الطالب تقدم الجهد على التيار بربع دورة في الملف النقي بسبب الحث الذاتي، ويحسب المفاعلة الحثية X_L = 2π f L.', '# دائرة تيار متردد تحتوي على ملف حثي نقي (L)

## 1. سلوك الملف النقي:
عند مرور تيار متردد في ملف حثي عديم المقاومة الأومية ($R = 0$)، تتولد فيه قوة دافعة كهربائية مستحثة عكسية تقاوم نمو التيار وفق **قانون لنز**.
- **علاقة الطور:** يتقدم الجهد على التيار بربع دورة (زاوية طور $\phi = 90^\circ$):
$$v = V_0 \sin(\omega t + \frac{\pi}{2}) \implies i = I_0 \sin(\omega t)$$

## 2. المفاعلة الحثية للملف ($X_L$):
الممانعة التي يبديها الملف لمرور التيار المتردد بسبب حثه الذاتي:
$$X_L = \omega L = 2\pi f L$$
- وحدة القياس: **أوم ($\Omega$)**.
- تتناسب $X_L$ **طردياً مع تردد التيار ($f$) ومع معامل الحث الذاتي ($L$)**.
- عند الترددات العالية جداً: تصبح $X_L$ كبيرة جداً وتفتح الدائرة.
- مع التيار المستمر ($f = 0$): $X_L = 0$ (يسلك الملف مسلك سلك عادي عديم المقاومة).', 6, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'قانون المفاعلة الحثية', 'X_L = 2 π f L، علاقة طردية خطية مع التردد ومعامل الحث.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب المفاعلة الحثية', 'ملف حثه الذاتي 0.2 هنري متصل بمصدر تيار متردد تردده 50 هرتز. احسب المفاعلة الحثية للملف.', '$X_L = 2\pi f L = 2 \times 3.14 \times 50 \times 0.2 = 62.8$ أوم.', 'تطبيق قانون المفاعلة الحثية المباشر.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'عند مضاعفة تردد التيار المتردد المار في ملف حثي إلى الضعف، فإن مفاعلته الحثية (XL):', '["تتضاعف إلى الضعف", "تقل إلى النصف", "تزداد 4 مرات", "لا تتغير"]'::jsonb, '"تتضاعف إلى الضعف"'::jsonb, 'المفاعلة الحثية تتناسب طردياً مع التردد XL = 2π f L.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# دائرة تيار متردد تحتوي على ملف حثي نقي (L)

## 1. سلوك الملف النقي:
عند مرور تيار متردد في ملف حثي عديم المقاومة الأومية ($R = 0$)، تتولد فيه قوة دافعة كهربائية مستحثة عكسية تقاوم نمو التيار وفق **قانون لنز**.
- **علاقة الطور:** يتقدم الجهد على التيار بربع دورة (زاوية طور $\phi = 90^\circ$):
$$v = V_0 \sin(\omega t + \frac{\pi}{2}) \implies i = I_0 \sin(\omega t)$$

## 2. المفاعلة الحثية للملف ($X_L$):
الممانعة التي يبديها الملف لمرور التيار المتردد بسبب حثه الذاتي:
$$X_L = \omega L = 2\pi f L$$
- وحدة القياس: **أوم ($\Omega$)**.
- تتناسب $X_L$ **طردياً مع تردد التيار ($f$) ومع معامل الحث الذاتي ($L$)**.
- عند الترددات العالية جداً: تصبح $X_L$ كبيرة جداً وتفتح الدائرة.
- مع التيار المستمر ($f = 0$): $X_L = 0$ (يسلك الملف مسلك سلك عادي عديم المقاومة).', 'الملف الحثي, المفاعلة الحثية, الحث الذاتي, تقدم الجهد, الهنري', 1);

    -- Lesson 7: دائرة مقاومة وملف ومكثف معاً على التوالي (RLC) والمعاوقة الكلية
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'دائرة مقاومة وملف ومكثف معاً على التوالي (RLC) والمعاوقة الكلية', 'أن يحسب الطالب المعاوقة الكلية Z لدائرة RLC على التوالي وزاوية الطور وتحديد الخواص الحثية أو السعوية أو الأومية.', '# دائرة التيار المتردد متوالية الربط (R - L - C)

## 1. مخطط المتجهات الطورية للجهود:
- جهد المقاومة $V_R$ متفق في الطور مع التيار.
- جهد الملف $V_L$ يسبق التيار بزاوية $90^\circ$.
- جهد المكثف $V_C$ يتأخر عن التيار بزاوية $90^\circ$.
- الجهد الكلي للمصدر يعطى بالجمع المتجهي وليس الجبري:
$$V = \sqrt{V_R^2 + (V_L - V_C)^2}$$

## 2. المعاوقة الكلية للدائرة ($Z$):
$$Z = \sqrt{R^2 + (X_L - X_C)^2}$$
- قانون أوم الكلي للدائرة: $V = I \cdot Z$.

## 3. زاوية الطور ($\phi$):
$$\tan\phi = \frac{X_L - X_C}{R} = \frac{V_L - V_C}{V_R}$$
- إذا كان $X_L > X_C$: زاوية الطور موجبة والدائرة لها **خواص حثية** (الجهد يسبق التيار).
- إذا كان $X_L < X_C$: زاوية الطور سالبة والدائرة لها **خواص سعوية** (التيار يسبق الجهد).
- إذا كان $X_L = X_C$: زاوية الطور صفراً والدائرة في **حالة رنين (خواص أومية)**.', 7, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'المعاوقة الكلية Z', 'Z = جذر (R² + (XL - XC)²)، وهي المحصلة الكلية لجميع أنواع المقاومات والمفاعلات.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب المعاوقة الكلية', 'دائرة RLC موصلة على التوالي فيها: R = 40 أوم، XL = 100 أوم، XC = 70 أوم. احسب المعاوقة الكلية Z للدائرة.', 'Z = $\sqrt{R^2 + (X_L - X_C)^2} = \sqrt{40^2 + (100 - 70)^2} = \sqrt{40^2 + 30^2} = \sqrt{1600 + 900} = \sqrt{2500} = 50$ أوم.', 'تطبيق قانون فيثاغورس للمعاوقة في دائرة RLC.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'في دائرة RLC على التوالي، إذا كانت المفاعلة الحثية أكبر من المفاعلة السعوية (XL > XC)، فإن الدائرة تمتلك خواصاً:', '["حثية (الجهد يتقدم على التيار)", "سعوية (التيار يتقدم على الجهد)", "أومية نقية", "مغناطيسية سالبة"]'::jsonb, '"حثية (الجهد يتقدم على التيار)"'::jsonb, 'تغلب المفاعلة الحثية يجعل الجهد الكلي يسبق التيار بزاوية طور موجبة.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# دائرة التيار المتردد متوالية الربط (R - L - C)

## 1. مخطط المتجهات الطورية للجهود:
- جهد المقاومة $V_R$ متفق في الطور مع التيار.
- جهد الملف $V_L$ يسبق التيار بزاوية $90^\circ$.
- جهد المكثف $V_C$ يتأخر عن التيار بزاوية $90^\circ$.
- الجهد الكلي للمصدر يعطى بالجمع المتجهي وليس الجبري:
$$V = \sqrt{V_R^2 + (V_L - V_C)^2}$$

## 2. المعاوقة الكلية للدائرة ($Z$):
$$Z = \sqrt{R^2 + (X_L - X_C)^2}$$
- قانون أوم الكلي للدائرة: $V = I \cdot Z$.

## 3. زاوية الطور ($\phi$):
$$\tan\phi = \frac{X_L - X_C}{R} = \frac{V_L - V_C}{V_R}$$
- إذا كان $X_L > X_C$: زاوية الطور موجبة والدائرة لها **خواص حثية** (الجهد يسبق التيار).
- إذا كان $X_L < X_C$: زاوية الطور سالبة والدائرة لها **خواص سعوية** (التيار يسبق الجهد).
- إذا كان $X_L = X_C$: زاوية الطور صفراً والدائرة في **حالة رنين (خواص أومية)**.', 'دائرة RLC, المعاوقة الكلية Z, زاوية الطور, خواص حثية, خواص سعوية', 1);

    -- Lesson 8: دائرة الرنين الكهربائي
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'دائرة الرنين الكهربائي', 'أن يشرح الطالب شروط وخصائص دائرة الرنين الكهربي ويستنتج قانون تردد الرنين f_0 = 1 / (2π √(LC)) وتطبيقاتها الإذاعية.', '# دائرة الرنين الكهربائي

## 1. شرط الرنين:
تحدث حالة الرنين في دائرة RLC عندما تتساوى المفاعلة الحثية مع المفاعلة السعوية تماماً:
$$X_L = X_C$$

## 2. خصائص دائرة الرنين:
1. المعاوقة الكلية أقل ما يمكن وتساوي المقاومة الأومية الصرفة فقط: $Z = R$.
2. شدة التيار المار في الدائرة تبلغ **قيمتها العظمى القصوى**: $I = \frac{V}{R}$.
3. فرق الجهد والتيار متفقان في الطور (زاوية الطور $\phi = 0$).
4. معامل القدرة في الدائرة يساوي الواحد الصحيح: $\cos\phi = 1$.

## 3. قانون تردد الرنين ($f_0$):
$$2\pi f_0 L = \frac{1}{2\pi f_0 C} \implies f_0 = \frac{1}{2\pi \sqrt{L C}}$$', 8, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'formula', 'تردد الرنين', 'f_0 = 1 / (2 π جذر(L C)). يعتمد فقط على معامل الحث وسعة المكثف.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب تردد الرنين', 'دائرة رنين معامل حث ملفها L = 1/π² هنري وسعة مكثفها C = 100 ميكروفاراد. احسب تردد الرنين.', 'LC = (1/π²) × (100 × 10^-6) = 10^-4 / π².
√(LC) = 10^-2 / π = 0.01 / π.
$f_0 = \frac{1}{2\pi \times (0.01 / \pi)} = \frac{1}{2 \times 0.01} = \frac{1}{0.02} = 50$ هرتز.', 'تطبيق قانون تردد الرنين المباشر.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'عند حدوث الرنين الكهربي في دائرة تيار متردد، تكون شدة التيار المار في الدائرة:', '["أكبر ما يمكن", "أقل ما يمكن", "تساوي صفراً", "تساوي تيار الملف فقط"]'::jsonb, '"أكبر ما يمكن"'::jsonb, 'لأن المعاوقة الكلية Z تكون عند حدها الأدنى Z = R.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# دائرة الرنين الكهربائي

## 1. شرط الرنين:
تحدث حالة الرنين في دائرة RLC عندما تتساوى المفاعلة الحثية مع المفاعلة السعوية تماماً:
$$X_L = X_C$$

## 2. خصائص دائرة الرنين:
1. المعاوقة الكلية أقل ما يمكن وتساوي المقاومة الأومية الصرفة فقط: $Z = R$.
2. شدة التيار المار في الدائرة تبلغ **قيمتها العظمى القصوى**: $I = \frac{V}{R}$.
3. فرق الجهد والتيار متفقان في الطور (زاوية الطور $\phi = 0$).
4. معامل القدرة في الدائرة يساوي الواحد الصحيح: $\cos\phi = 1$.

## 3. قانون تردد الرنين ($f_0$):
$$2\pi f_0 L = \frac{1}{2\pi f_0 C} \implies f_0 = \frac{1}{2\pi \sqrt{L C}}$$', 'دائرة الرنين, تردد الرنين, الموالفة, المعاوقة الصغرى, أقصى تيار', 1);

    -- Lesson 9: الدائرة المهتزة وتبادل الطاقة الكهرومغناطيسية
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الدائرة المهتزة وتبادل الطاقة الكهرومغناطيسية', 'أن يشرح الطالب تركيب الدائرة المهتزة (LC) وتبادل الطاقة بين المجال الكهربائي للمكثف والمجال المغناطيسي للملف، وظاهرة الاضمحلال.', '# الدائرة المهتزة (Oscillatory Circuit)

## 1. تركيب الدائرة المهتزة:
تتكون من مكثف مشحون موصل بملف حثي عديم المقاومة الأومية.

## 2. آلية تبادل الطاقة:
1. في البداية: المكثف مشحون بالكامل وتكون الطاقة مخزونة كلياً في صورة **مجال كهربائي** بين لوحي المكثف ($E = \frac{1}{2} C V^2$) والتيار صفر.
2. عند غلق الدائرة: يبدأ المكثف بالتفريغ، ويمر تيار يتولد عنه **مجال مغناطيسي** في الملف ($E = \frac{1}{2} L I^2$).
3. عند تمام التفريغ: تصبح الطاقة الكهربائية صفراً وتتحول كلياً إلى طاقة مغناطيسية في الملف.
4. يشحن المكثف بالاتجاه المعاكس وهكذا يستمر التبادل التوافقي للطاقة.

## 3. اضمحلال الاهتزازات (Damped Oscillations):
في الدوائر الحقيقية يوجد سلك ذو مقاومة، فيفقد جزء من الطاقة كحرارة وتتلاشى سعة الاهتزاز تدريجياً. وللحفاظ على استمرارها نغذي الدائرة بنبضات طاقة دورية تعويضية.', 9, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'concept', 'تبادل الطاقة LC', 'طاقة كهربائية في المكثف <==> طاقة مغناطيسية في الملف.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'شكل الطاقة في الدائرة المهتزة', 'أين تكون الطاقة مخزنة في الدائرة المهتزة عندما تكون شحنة المكثف مساوية للصفر؟', 'عندما تنعدم شحنة المكثف تكون الطاقة الكهربية صفراً، وتكون الطاقة بأكملها مخزونة في صورة مجال مغناطيسي داخل الملف الحثي ويكون التيار أقصى ما يمكن.', 'قانون حفظ الطاقة وتبادلها التوافقي في دائرة LC.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'في الدائرة المهتزة غير المضمحلة، تخزن الطاقة في المكثف على شكل:', '["مجال كهربائي", "مجال مغناطيسي", "طاقة حرارية", "طاقة نووية"]'::jsonb, '"مجال كهربائي"'::jsonb, 'يخزن المكثف الطاقة بين لوحيه كشحنات ينشأ عنها مجال كهربائي منتظم.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# الدائرة المهتزة (Oscillatory Circuit)

## 1. تركيب الدائرة المهتزة:
تتكون من مكثف مشحون موصل بملف حثي عديم المقاومة الأومية.

## 2. آلية تبادل الطاقة:
1. في البداية: المكثف مشحون بالكامل وتكون الطاقة مخزونة كلياً في صورة **مجال كهربائي** بين لوحي المكثف ($E = \frac{1}{2} C V^2$) والتيار صفر.
2. عند غلق الدائرة: يبدأ المكثف بالتفريغ، ويمر تيار يتولد عنه **مجال مغناطيسي** في الملف ($E = \frac{1}{2} L I^2$).
3. عند تمام التفريغ: تصبح الطاقة الكهربائية صفراً وتتحول كلياً إلى طاقة مغناطيسية في الملف.
4. يشحن المكثف بالاتجاه المعاكس وهكذا يستمر التبادل التوافقي للطاقة.

## 3. اضمحلال الاهتزازات (Damped Oscillations):
في الدوائر الحقيقية يوجد سلك ذو مقاومة، فيفقد جزء من الطاقة كحرارة وتتلاشى سعة الاهتزاز تدريجياً. وللحفاظ على استمرارها نغذي الدائرة بنبضات طاقة دورية تعويضية.', 'الدائرة المهتزة, تبادل الطاقة, المجال الكهربائي, المجال المغناطيسي, الاضمحلال', 1);

    -- Lesson 10: المفاعلة الحثية في عدة ملفات متصلة معاً (توالي وتوازي)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'المفاعلة الحثية في عدة ملفات متصلة معاً (توالي وتوازي)', 'أن يحسب الطالب المفاعلة الحثية الكلية ومعامل الحث المكافئ لمجموعة ملفات متصلة على التوالي والتوازي.', '# توصيل الملفات الحثية في دوائر التيار المتردد

## 1. التوصيل على التوالي:
يمر نفس التيار في جميع الملفات:
$$L_{\text{eq}} = L_1 + L_2 + L_3 + \dots$$
$$X_{L_{\text{eq}}} = X_{L_1} + X_{L_2} + X_{L_3} + \dots$$
(تزداد المفاعلة الحثية الكلية بالربط على التوالي).

## 2. التوصيل على التوازي:
يكون فرق الجهد ثابتاً عبر جميع الملفات ويتوزع التيار:
$$\frac{1}{L_{\text{eq}}} = \frac{1}{L_1} + \frac{1}{L_2} + \frac{1}{L_3} + \dots$$
$$\frac{1}{X_{L_{\text{eq}}}} = \frac{1}{X_{L_1}} + \frac{1}{X_{L_2}} + \dots$$
- لملفين فقط على التوازي:
$$X_{L_{\text{eq}}} = \frac{X_{L_1} \cdot X_{L_2}}{X_{L_1} + X_{L_2}}$$
(تقل المفاعلة الحثية الكلية وتكون أصغر من أصغر مفاعلة).', 10, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'قوانين توصيل الملفات', 'قوانين توصيل الملفات الحثية تماثل تماماً قوانين توصيل المقاومات الأومية.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'ملفان على التوازي', 'ملفان مفاعلتاهما الحثيتان 30 أوم و 60 أوم وصلا على التوازي بمصدر تيار متردد. احسب المفاعلة المكافئة.', 'XL_eq = (30 × 60) / (30 + 60) = 1800 / 90 = 20 أوم.', 'حاصل الضرب على حاصل الجمع للملفات المتوازية.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'عند توصيل ثلاثة ملفات حثية متماثلة مفاعلة كل منها 15 أوم على التوازي، فإن المفاعلة الكلية المكافئة تساوي:', '["5 أوم", "45 أوم", "15 أوم", "30 أوم"]'::jsonb, '"5 أوم"'::jsonb, 'في التوصيل المتماثل على التوازي: XL_eq = XL / n = 15 / 3 = 5 أوم.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# توصيل الملفات الحثية في دوائر التيار المتردد

## 1. التوصيل على التوالي:
يمر نفس التيار في جميع الملفات:
$$L_{\text{eq}} = L_1 + L_2 + L_3 + \dots$$
$$X_{L_{\text{eq}}} = X_{L_1} + X_{L_2} + X_{L_3} + \dots$$
(تزداد المفاعلة الحثية الكلية بالربط على التوالي).

## 2. التوصيل على التوازي:
يكون فرق الجهد ثابتاً عبر جميع الملفات ويتوزع التيار:
$$\frac{1}{L_{\text{eq}}} = \frac{1}{L_1} + \frac{1}{L_2} + \frac{1}{L_3} + \dots$$
$$\frac{1}{X_{L_{\text{eq}}}} = \frac{1}{X_{L_1}} + \frac{1}{X_{L_2}} + \dots$$
- لملفين فقط على التوازي:
$$X_{L_{\text{eq}}} = \frac{X_{L_1} \cdot X_{L_2}}{X_{L_1} + X_{L_2}}$$
(تقل المفاعلة الحثية الكلية وتكون أصغر من أصغر مفاعلة).', 'توصيل الملفات, الحث المكافئ, التوالي والتوازي, المفاعلة الحثية المكافئة', 1);

    -- Unit 3: الوحدة الثالثة: الإلكترونيات
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part1_id, 'الوحدة الثالثة: الإلكترونيات', 'أشباه الموصلات النقية وغير النقية، الوصلة الثنائية (الدايود)، تقويم التيار المتردد، تركيب الترانزستور، واستخداماته في التكبير والمفاتيح.', 3, true)
    RETURNING id INTO v_unit_id;

    -- Lesson 1: أشباه الموصلات النقية وغير النقية (نوع p ونوع n)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'أشباه الموصلات النقية وغير النقية (نوع p ونوع n)', 'أن يقارن الطالب بين الموصلات والعوازل وأشباه الموصلات النقية وغير النقية (المطعمة بشوائب ثلاثية أو خماسية).', '# أشباه الموصلات النقية والمعالجة

## 1. أشباه الموصلات النقية (السيليكون والجرمانيوم):
عناصر رباعية التكافؤ، تشارك كل ذرة بأربعة إلكترونات تكافؤ مكونة روابط تساهمية قوية:
- عند الصفر المطلق ($0$ كلفن): عازلة تماماً لعدم وجود إلكترونات حرة.
- برفع درجة الحرارة: تنكسر بعض الروابط وتتحرر إلكترونات مخلفة وراءها فجوات موجبة (أزواج إلكترون - فجوة).

## 2. أشباه الموصلات غير النقية (التطعيم - Doping):
- **البلورة السالبة (نوع N - Negative):** تطعيم السيليكون بذرات خماسية التكافؤ (مثل الفسفور أو الأنتيمون). حاملات الشحنة السائدة هي **الإلكترونات الحرة** وتسمى الشائبة ذرة مانحة.
- **البلورة الموجبة (نوع P - Positive):** تطعيم السيليكون بذرات ثلاثية التكافؤ (مثل البورون أو الألومنيوم). حاملات الشحنة السائدة هي **الفجوات الموجبة** وتسمى الشائبة ذرة متقبلة.
- كلتا البلورتين (N و P) **متعادلة كهربائياً كلياً**.', 1, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'concept', 'التعادل الكهربائي للبلورة', 'البلورة P والبلورة N متعادلتان كهربائياً لأن عدد الشحنات الموجبة الكلي يساوي عدد الشحنات السالبة الكلي.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تحديد نوع البلورة', 'ما نوع البلورة شبه الموصلة الناتجة عن تطعيم الجرمانيوم بذرات الزرنيخ خماسي التكافؤ؟', 'بما أن الزرنيخ خماسي التكافؤ، فإنه يمنح إلكتروناً إضافياً حراً فتصبح البلورة سالبة من النوع N (n-type).', 'تأثير شوائب الذرات المانحة.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'حاملات الشحنة الأغلبية السائدة في بلورة شبه الموصل من النوع الموجب (P-type) هي:', '["الفجوات الموجبة", "الإلكترونات الحرة", "الأيونات السالبة", "البروتونات"]'::jsonb, '"الفجوات الموجبة"'::jsonb, 'الشوائب الثلاثية تحدث نقصاً في الإلكترونات ينشأ عنه فجوات موجبة تسود التوصيل.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# أشباه الموصلات النقية والمعالجة

## 1. أشباه الموصلات النقية (السيليكون والجرمانيوم):
عناصر رباعية التكافؤ، تشارك كل ذرة بأربعة إلكترونات تكافؤ مكونة روابط تساهمية قوية:
- عند الصفر المطلق ($0$ كلفن): عازلة تماماً لعدم وجود إلكترونات حرة.
- برفع درجة الحرارة: تنكسر بعض الروابط وتتحرر إلكترونات مخلفة وراءها فجوات موجبة (أزواج إلكترون - فجوة).

## 2. أشباه الموصلات غير النقية (التطعيم - Doping):
- **البلورة السالبة (نوع N - Negative):** تطعيم السيليكون بذرات خماسية التكافؤ (مثل الفسفور أو الأنتيمون). حاملات الشحنة السائدة هي **الإلكترونات الحرة** وتسمى الشائبة ذرة مانحة.
- **البلورة الموجبة (نوع P - Positive):** تطعيم السيليكون بذرات ثلاثية التكافؤ (مثل البورون أو الألومنيوم). حاملات الشحنة السائدة هي **الفجوات الموجبة** وتسمى الشائبة ذرة متقبلة.
- كلتا البلورتين (N و P) **متعادلة كهربائياً كلياً**.', 'أشباه الموصلات, السيليكون, التطعيم, بلورة نوع N, بلورة نوع P, الفجوات الموجبة', 1);

    -- Lesson 2: الوصلة الثنائية (الدايود - Diode)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الوصلة الثنائية (الدايود - Diode)', 'أن يشرح الطالب تركيب الوصلة الثنائية ومنطقة النضوب (الحاجز الجهدي) وطريقتي التوصيل الأمامي والعكسي.', '# الوصلة الثنائية (الدايود)

## 1. التكوين ومنطقة النضوب:
عند تلاصق بلورة شبه موصل P مع بلورة N، تنتشر الإلكترونات من N إلى P وتنتشر الفجوات من P إلى N:
- تنشأ طبقة خالية من حاملات الشحنة تسمى **منطقة النضوب (الاستنزاف)**.
- يتكون فرق جهد داخلي يسمى **حاجز الجهد** (0.7 فولت للسيليكون، 0.3 فولت للجرمانيوم) يوقف انتقال الشحنات الإضافية.

## 2. طرق توصيل الوصلة الثنائية:
- **الانحياز الأمامي (Forward Bias):** يوصل القطب الموجب للبطارية بالبلورة P والسالب بالبلورة N. يقل حاجز الجهد وتضيق منطقة النضوب ويمر تيار كهربائي كبير.
- **الانحياز العكسي (Reverse Bias):** يوصل الموجب بالبلورة N والسالب بالبلورة P. يتسع حاجز الجهد ولا يمر تيار (مقاومة لا نهائية تقريباً).', 2, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'مبدأ عمل الدايود', 'يمرر التيار في الاتجاه الأمامي ويمنعه في الاتجاه العكسي (صمام إلكتروني).', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'فحص انحياز دايود', 'وصل دايود من السيليكون بجهد أمامي 0.5 فولت، هل يمر تيار في الدائرة؟ ولماذا؟', 'لا يمر تيار محسوس، لأن الجهد المطبق (0.5 فولت) أقل من جهد الحاجز للسيليكون (0.7 فولت) الذي يجب التغلب عليه أولاً لبدء التوصيل.', 'شرط التغلب على حاجز الجهد في السيليكون.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'في التوصيل الأمامي للوصلة الثنائية (الدايود)، يوصل القطب الموجب للمصدر الكهربي بـ:', '["البلورة الموجبة P", "البلورة السالبة N", "منطقة النضوب", "أي قطب"]'::jsonb, '"البلورة الموجبة P"'::jsonb, 'توصيل الموجب بـ P والسالب بـ N يقلل حاجز الجهد ويسمح بمرور التيار.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# الوصلة الثنائية (الدايود)

## 1. التكوين ومنطقة النضوب:
عند تلاصق بلورة شبه موصل P مع بلورة N، تنتشر الإلكترونات من N إلى P وتنتشر الفجوات من P إلى N:
- تنشأ طبقة خالية من حاملات الشحنة تسمى **منطقة النضوب (الاستنزاف)**.
- يتكون فرق جهد داخلي يسمى **حاجز الجهد** (0.7 فولت للسيليكون، 0.3 فولت للجرمانيوم) يوقف انتقال الشحنات الإضافية.

## 2. طرق توصيل الوصلة الثنائية:
- **الانحياز الأمامي (Forward Bias):** يوصل القطب الموجب للبطارية بالبلورة P والسالب بالبلورة N. يقل حاجز الجهد وتضيق منطقة النضوب ويمر تيار كهربائي كبير.
- **الانحياز العكسي (Reverse Bias):** يوصل الموجب بالبلورة N والسالب بالبلورة P. يتسع حاجز الجهد ولا يمر تيار (مقاومة لا نهائية تقريباً).', 'الوصلة الثنائية, الدايود, منطقة النضوب, حاجز الجهد, التوصيل الأمامي والعكسي', 1);

    -- Lesson 3: استخدام الوصلة الثنائية في تقويم التيار المتردد
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'استخدام الوصلة الثنائية في تقويم التيار المتردد', 'أن يقارن الطالب بين التقويم النصف موجي والتقويم الموجي الكامل (دائرة القنطرة) للتيار المتردد باستخدام الوصلات الثنائية وتنعيم التيار بالمكثف.', '# تقويم التيار المتردد (Rectification)

## 1. مفهوم التقويم:
تحويل التيار المتردد (المتغير الشدة والاتجاه) إلى تيار موحد الاتجاه (مستمر).

## 2. أنواع التقويم:
- **التقويم نصف الموجي (Half-Wave):** باستخدام دايود واحد. يمرر نصف الدورة الموجب فقط ويحجب نصف الدورة السالب، فينتج تيار نابض متقطع.
- **التقويم الموجي الكامل (Full-Wave):** باستخدام محول ذي نقطة وسطية مع دايودين أو دائرة قنطرة الدايودات الأربعة (Bridge Rectifier). يحول نصفي الدورة الموجب والسالب في نفس الاتجاه لإنتاج تيار نبضي مستمر متصل.

## 3. تنعيم التيار (Filtering):**
يوصل مكثف ذو سعة كبيرة على التوازي مع مقاومة الحمل لتخزين الشحنات أثناء الذروة وتفريغها أثناء الهبوط، فيتحول التيار النبضي إلى تيار شبه مستمر ثابت الشدة.', 3, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'application', 'شواحن الهواتف والأجهزة', 'تحتوي جميع شواحن الأجهزة الإلكترونية على محول وقنطرة دايودات ومكثف تنعيم لتحويل 220 فولت متردد إلى 5 فولت مستمر.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تردد التيار المقوم', 'تيار متردد تردده 50 هرتز قُوّم تقويماً موجياً كاملاً، فما تردد النبضات الناتجة؟', 'في التقويم الموجي الكامل يستغل كل نصف دورة، فيتضاعف التردد: ف = 2 × 50 = 100 هرتز.', 'مضاعفة النبضات في التقويم الكامل.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'للحصول على تيار مقوم تقويماً موجياً كاملاً بواسطة قنطرة الدايودات، يلزم استخدام:', '["أربع وصلات ثنائية (دايودات)", "وصلة واحدة فقط", "وصلتان ثنائيتان", "ثلاث وصلات"]'::jsonb, '"أربع وصلات ثنائية (دايودات)"'::jsonb, 'قنطرة التقويم تتكون من 4 دايودات متصلة بانتظام لتمرير نصفي الموجة في نفس الاتجاه.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# تقويم التيار المتردد (Rectification)

## 1. مفهوم التقويم:
تحويل التيار المتردد (المتغير الشدة والاتجاه) إلى تيار موحد الاتجاه (مستمر).

## 2. أنواع التقويم:
- **التقويم نصف الموجي (Half-Wave):** باستخدام دايود واحد. يمرر نصف الدورة الموجب فقط ويحجب نصف الدورة السالب، فينتج تيار نابض متقطع.
- **التقويم الموجي الكامل (Full-Wave):** باستخدام محول ذي نقطة وسطية مع دايودين أو دائرة قنطرة الدايودات الأربعة (Bridge Rectifier). يحول نصفي الدورة الموجب والسالب في نفس الاتجاه لإنتاج تيار نبضي مستمر متصل.

## 3. تنعيم التيار (Filtering):**
يوصل مكثف ذو سعة كبيرة على التوازي مع مقاومة الحمل لتخزين الشحنات أثناء الذروة وتفريغها أثناء الهبوط، فيتحول التيار النبضي إلى تيار شبه مستمر ثابت الشدة.', 'تقويم التيار, التقويم النصف موجي, التقويم الموجي الكامل, قنطرة التقويم, تنعيم التيار', 1);

    -- Lesson 4: تركيب الترانزستور (npn و pnp) وقوانين التيارات
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'تركيب الترانزستور (npn و pnp) وقوانين التيارات', 'أن يتعرف الطالب على مناطق الترانزستور (الباعث، القاعدة، المجمع) ورمزه الاصطلاحي وقانون التيارات I_E = I_B + I_C.', '# تركيب الترانزستور وقوانين التيارات

## 1. أنواع الترانزستور ثنائي القطبية (BJT):
- **نوع N-P-N:** بلورة رقيقة موجبة (قاعدة) محصورة بين بلورتين سالبتين (باعث ومجمع).
- **نوع P-N-P:** بلورة رقيقة سالبة محصورة بين بلورتين موجبتين.

## 2. أطراف الترانزستور الثلاثة:
1. **الباعث (Emitter - E):** متوسط الحجم وغني بالشوائب (يبعث حاملات الشحنة).
2. **القاعدة (Base - B):** شريحة رقيقة جداً وقليلة الشوائب (تسمح بعبور معظم الشحنات نحو المجمع).
3. **المجمع (Collector - C):** كبير الحجم ومتوسط الشوائب (يجمع الشحنات ويتحمل الحرارة).

## 3. قانون التيارات في الترانزستور:
$$I_E = I_B + I_C$$
تيار الباعث يساوي مجموع تيار القاعدة الصغير جداً وتيار المجمع الكبير.
- نسبة تيار القاعدة لا تتعدى 1% إلى 5% من تيار الباعث، بينما يذهب 95% إلى 99% للمجمع.', 4, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'قاعدة السهم في رمز الترانزستور', 'السهم في رمز الترانزستور يشير دائماً من المنطقة الموجبة P إلى السالبة N على طرف الباعث E.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب تيار القاعدة', 'إذا كان تيار الباعث في ترانزستور 10 مللي أمبير وتيار المجمع 9.8 مللي أمبير، فاحسب تيار القاعدة.', 'I_B = I_E - I_C = 10 - 9.8 = 0.2 مللي أمبير.', 'تطبيق قانون تيارات الترانزستور IE = IB + IC.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'السهم المرسوم على طرف الباعث في الرمز التخطيطي للترانزستور نوع NPN يشير إلى:', '["الخارج (من القاعدة نحو الباعث)", "الداخل (من الباعث نحو القاعدة)", "المجمع مباشرة", "الأرضي"]'::jsonb, '"الخارج (من القاعدة نحو الباعث)"'::jsonb, 'يشير السهم دائماً من P إلى N، وفي NPN القاعدة هي P والباعث N فيشير للخارج.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# تركيب الترانزستور وقوانين التيارات

## 1. أنواع الترانزستور ثنائي القطبية (BJT):
- **نوع N-P-N:** بلورة رقيقة موجبة (قاعدة) محصورة بين بلورتين سالبتين (باعث ومجمع).
- **نوع P-N-P:** بلورة رقيقة سالبة محصورة بين بلورتين موجبتين.

## 2. أطراف الترانزستور الثلاثة:
1. **الباعث (Emitter - E):** متوسط الحجم وغني بالشوائب (يبعث حاملات الشحنة).
2. **القاعدة (Base - B):** شريحة رقيقة جداً وقليلة الشوائب (تسمح بعبور معظم الشحنات نحو المجمع).
3. **المجمع (Collector - C):** كبير الحجم ومتوسط الشوائب (يجمع الشحنات ويتحمل الحرارة).

## 3. قانون التيارات في الترانزستور:
$$I_E = I_B + I_C$$
تيار الباعث يساوي مجموع تيار القاعدة الصغير جداً وتيار المجمع الكبير.
- نسبة تيار القاعدة لا تتعدى 1% إلى 5% من تيار الباعث، بينما يذهب 95% إلى 99% للمجمع.', 'الترانزستور, الباعث, القاعدة, المجمع, NPN, PNP, تيارات الترانزستور', 1);

    -- Lesson 5: استخدامات الترانزستور (كمكبر وكمفتاح إلكتروني)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'استخدامات الترانزستور (كمكبر وكمفتاح إلكتروني)', 'أن يشرح الطالب طريقة استخدام الترانزستور كمكبر للجهد والقدرة بطريقة الباعث المشترك، واستخدامه كمفتاح إلكتروني في الحواسيب والمنطق الرقمي.', '# استخدامات الترانزستور

## 1. الترانزستور كمكبر في دائرة الباعث المشترك:
- يوصل باعث الترانزستور مشتركاً بين دائرة الدخل ودائرة الخرج.
- نوصل وصلة (الباعث - القاعدة) بانحياز **أمامي** بجهد صغير وتيار دخل $I_B$.
- نوصل وصلة (الباعث - المجمع) بانحياز **عكسي** بجهد كبير وتيار خرج $I_C$.
- **معامل تكبير التيار ($\beta$):**
$$\beta = \frac{\Delta I_C}{\Delta I_B}$$
تغير صغير جداً في تيار القاعدة يحدث تغيراً هائلاً في تيار المجمع، مما يكبر الإشارة الضعيفة.

## 2. الترانزستور كمفتاح إلكتروني (Switch):
- **حالة التوصيل (ON - التشغيل):** عند تغذية القاعدة بجهد كافٍ، يتشبع الترانزستور ويمر أقصى تيار بين المجمع والباعث، ويمثل المنطق (1).
- **حالة القطع (OFF - الإيقاف):** عند غياب جهد القاعدة، ينعدم التيار تماماً، ويمثل المنطق (0).
- تشكل هذه المفاتيح الإلكترونية السريعة أساس المعالجات الرقمية ورقائق السيليكون في الحواسيب والهواتف الذكية.', 5, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'application', 'أساس الثورة الرقمية', 'المعالج الحديث في الحاسوب يحتوي مليارات الترانزستورات تعمل كمفاتيح منطقية سريعة.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب معامل تكبير التيار', 'أدى تغير في تيار القاعدة مقداره 20 ميكروأمبير إلى تغير في تيار المجمع مقداره 2 مللي أمبير. احسب معامل التكبير بيتا.', 'ΔIB = 20 × 10^-6 أمبير، ΔIC = 2 × 10^-3 أمبير.
β = ΔIC / ΔIB = (2 × 10^-3) / (20 × 10^-6) = 100 مرة.', 'قسمة تيار الخرج على تيار الدخل.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'عند استخدام الترانزستور كمفتاح إلكتروني في حالة إغلاق وتشغيل (ON)، يكون الترانزستور في حالة:', '["تشبع كامل ويمر أقصى تيار", "قطع وينعدم التيار", "تذبذب عشوائي", "انحياز عكسي لكلا الوصلتين"]'::jsonb, '"تشبع كامل ويمر أقصى تيار"'::jsonb, 'في حالة التشبع يمر أقصى تيار ممكن بين المجمع والباعث كأن المفتاح مغلق.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# استخدامات الترانزستور

## 1. الترانزستور كمكبر في دائرة الباعث المشترك:
- يوصل باعث الترانزستور مشتركاً بين دائرة الدخل ودائرة الخرج.
- نوصل وصلة (الباعث - القاعدة) بانحياز **أمامي** بجهد صغير وتيار دخل $I_B$.
- نوصل وصلة (الباعث - المجمع) بانحياز **عكسي** بجهد كبير وتيار خرج $I_C$.
- **معامل تكبير التيار ($\beta$):**
$$\beta = \frac{\Delta I_C}{\Delta I_B}$$
تغير صغير جداً في تيار القاعدة يحدث تغيراً هائلاً في تيار المجمع، مما يكبر الإشارة الضعيفة.

## 2. الترانزستور كمفتاح إلكتروني (Switch):
- **حالة التوصيل (ON - التشغيل):** عند تغذية القاعدة بجهد كافٍ، يتشبع الترانزستور ويمر أقصى تيار بين المجمع والباعث، ويمثل المنطق (1).
- **حالة القطع (OFF - الإيقاف):** عند غياب جهد القاعدة، ينعدم التيار تماماً، ويمثل المنطق (0).
- تشكل هذه المفاتيح الإلكترونية السريعة أساس المعالجات الرقمية ورقائق السيليكون في الحواسيب والهواتف الذكية.', 'تكبير الإشارة, الترانزستور كمكبر, الترانزستور كمفتاح, معامل التكبير بيتا, المعالجات الرقمية', 1);

    -- Unit 4: الوحدة الرابعة: الأجهزة الإلكترونية
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part1_id, 'الوحدة الرابعة: الأجهزة الإلكترونية', 'التوصيل الكهربائي في الغازات، أنبوبة أشعة الكاثود، كاشف الذبذبات (الأوسيلوسكوب)، الرادار، إرسال واستقبال الموجات اللاسلكية، والتلفاز وعملية إرسال الصور.', 4, true)
    RETURNING id INTO v_unit_id;

    -- Lesson 1: التوصيل الكهربائي في الغازات وأشعة المهبط
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'التوصيل الكهربائي في الغازات وأشعة المهبط', 'أن يشرح الطالب شروط التوصيل الكهربائي في الغازات (ضغط منخفض جداً وفرق جهد عالٍ) وخواص أشعة المهبط (الكاثود).', '# التوصيل الكهربائي في الغازات وأشعة المهبط

## 1. شروط توصيل الغازات للكهرباء:
الغازات في الظروف العادية عازلة تماماً للكهرباء. لكي تصبح موصلة يجب توفر شرطين:
1. **تفريغ الغاز إلى ضغط منخفض جداً** (حوالي 0.01 إلى 0.001 ملم زئبق).
2. **تطبيق فرق جهد كهربائي عالٍ جداً** بين القطبين (يصل إلى 10000 فولت أو أكثر).

## 2. أشعة المهبط (أشعة الكاثود):**
سيل من الجسيمات المادية متناهية الصغر وسالبة الشحنة (إلكترونات) تنطلق من المهبط نحو المصعد داخل أنبوبة التفريغ الكهربي.

## 3. أهم خواص أشعة الكاثود:
1. تسير في خطوط مستقيمة عمودية على سطح المهبط وتحدث ظلاً للأجسام المعترضة لها.
2. لها تأثير حراري (تسخن الأجسام التي تصطدم بها).
3. تتأثر بالمجالين الكهربائي والمغناطيسي وتنحرف نحوهما دلالة على أنها شحنات سالبة.
4. تحدث وميضاً فلورياً عند اصطدامها بجدران الأنبوبة أو شاشات كبريتيد الخارصين.', 1, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'concept', 'طبيعة أشعة الكاثود', 'أثبت طومسون أنها جسيمات إلكترونات سالبة الشحنة ولها كتلة وكمية تحرك وليست مجرد ضوء عادي.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'انحراف أشعة المهبط', 'ماذا يحدث لأشعة المهبط عندما تمر بين لوحي مكثف مشحون؟ ولماذا؟', 'تنحرف حزمة أشعة المهبط نحو اللوح الموجب للمكثف، لأنها تتكون من إلكترونات سالبة الشحنة تتجاذب مع اللوح الموجب وتتنافر مع السالب.', 'تأثير المجال الكهربائي على الشحنات السالبة المتحركة.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'لكي يصبح الغاز داخل أنبوبة التفريغ موصلاً للتيار الكهربائي، يلزم:', '["ضغط منخفض جداً وفرق جهد عالٍ", "ضغط مرتفع وفرق جهد منخفض", "ضغط جوي عادي", "تسخين الغاز فقط"]'::jsonb, '"ضغط منخفض جداً وفرق جهد عالٍ"'::jsonb, 'الضغط المنخفض يتيح للإلكترونات الحركة بحرية والجهد العالي يمنحها طاقة تأيين كافية.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# التوصيل الكهربائي في الغازات وأشعة المهبط

## 1. شروط توصيل الغازات للكهرباء:
الغازات في الظروف العادية عازلة تماماً للكهرباء. لكي تصبح موصلة يجب توفر شرطين:
1. **تفريغ الغاز إلى ضغط منخفض جداً** (حوالي 0.01 إلى 0.001 ملم زئبق).
2. **تطبيق فرق جهد كهربائي عالٍ جداً** بين القطبين (يصل إلى 10000 فولت أو أكثر).

## 2. أشعة المهبط (أشعة الكاثود):**
سيل من الجسيمات المادية متناهية الصغر وسالبة الشحنة (إلكترونات) تنطلق من المهبط نحو المصعد داخل أنبوبة التفريغ الكهربي.

## 3. أهم خواص أشعة الكاثود:
1. تسير في خطوط مستقيمة عمودية على سطح المهبط وتحدث ظلاً للأجسام المعترضة لها.
2. لها تأثير حراري (تسخن الأجسام التي تصطدم بها).
3. تتأثر بالمجالين الكهربائي والمغناطيسي وتنحرف نحوهما دلالة على أنها شحنات سالبة.
4. تحدث وميضاً فلورياً عند اصطدامها بجدران الأنبوبة أو شاشات كبريتيد الخارصين.', 'التوصيل في الغازات, أشعة المهبط, أنبوبة التفريغ, أشعة الكاثود, طومسون', 1);

    -- Lesson 2: أنبوبة أشعة الكاثود (CRT)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'أنبوبة أشعة الكاثود (CRT)', 'أن يوضح الطالب تركيب أنبوبة أشعة الكاثود (المدفع الإلكتروني، نظام الألواح الحارفة، والشاشة الفلورية) واستخداماتها في شاشات العرض.', '# أنبوبة أشعة الكاثود (Cathode Ray Tube - CRT)

## 1. أجزاء أنبوبة أشعة الكاثود:
1. **المدفع الإلكتروني (Electron Gun):**
   - فتيلة تسخين ومهبط (كاثود) يبعث الإلكترونات بالتأثير الكهروحراري.
   - شبكة تحكم ذات جهد سالب للتحكم في شدة إضاءة النقطة على الشاشة.
   - مصاعد موجبة (أنودات) لتسريع وتركيز حزمة الإلكترونات في شعاع دقيق.
2. **نظام ألواح الانحراف (Deflection Plates):**
   - زوج ألواح رأسية (Y) لتحريك الشعاع رأسياً لأعلى وأسفل.
   - زوج ألواح أفقية (X) لتحريك الشعاع أفقياً لليمين واليسار لمسح الشاشة.
3. **الشاشة الفلورية الفوسفورية:**
   - شاشة زجاجية مطلية بمادة كبريتيد الخارصين تصدر وميضاً ضوئياً في النقطة التي يصطدم بها شعاع الإلكترونات.', 2, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'application', 'شاشات العرض التقليدية', 'شكلت أنبوبة CRT الأساس لشاشات التلفزيون وشاشات الرادار لعدة عقود.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'وظيفة شبكة التحكم', 'ما وظيفة شبكة التحكم في أنبوبة أشعة الكاثود؟', 'التحكم في عدد الإلكترونات المارة إلى الشاشة، وبالتالي التحكم في شدة إضاءة النقطة الضوئية على الشاشة بتغيير جهدها السالب.', 'التنافر مع الإلكترونات لتعديل شدة الشعاع.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'المكون المسؤول عن التحكم في شدة إضاءة الشاشة في أنبوبة أشعة الكاثود هو:', '["شبكة التحكم ذات الجهد السالب", "ألواح الانحراف الرأسي", "الشاشة الفلورية", "فتيلة التسخين"]'::jsonb, '"شبكة التحكم ذات الجهد السالب"'::jsonb, 'الجهد السالب لشبكة التحكم ينظم كمية الإلكترونات الواصلة للشاشة.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# أنبوبة أشعة الكاثود (Cathode Ray Tube - CRT)

## 1. أجزاء أنبوبة أشعة الكاثود:
1. **المدفع الإلكتروني (Electron Gun):**
   - فتيلة تسخين ومهبط (كاثود) يبعث الإلكترونات بالتأثير الكهروحراري.
   - شبكة تحكم ذات جهد سالب للتحكم في شدة إضاءة النقطة على الشاشة.
   - مصاعد موجبة (أنودات) لتسريع وتركيز حزمة الإلكترونات في شعاع دقيق.
2. **نظام ألواح الانحراف (Deflection Plates):**
   - زوج ألواح رأسية (Y) لتحريك الشعاع رأسياً لأعلى وأسفل.
   - زوج ألواح أفقية (X) لتحريك الشعاع أفقياً لليمين واليسار لمسح الشاشة.
3. **الشاشة الفلورية الفوسفورية:**
   - شاشة زجاجية مطلية بمادة كبريتيد الخارصين تصدر وميضاً ضوئياً في النقطة التي يصطدم بها شعاع الإلكترونات.', 'أنبوبة أشعة الكاثود, CRT, المدفع الإلكتروني, ألواح الانحراف, الشاشة الفلورية', 1);

    -- Lesson 3: كاشف الذبذبات (الأوسيلوسكوب - Oscilloscope)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'كاشف الذبذبات (الأوسيلوسكوب - Oscilloscope)', 'أن يشرح الطالب طريقة استخدام الأوسيلوسكوب في عرض الإشارات الكهربائية وقياس التردد وسعة الجهد وزمن الدورة واكتشاف الأعطال.', '# كاشف الذبذبات (الأوسيلوسكوب)

## 1. التعريف والوظيفة:
جهاز إلكتروني يعتمد على أنبوبة أشعة الكاثود لرسم منحنيات تغير الجهد مع الزمن بيانياً على شاشته.
- يستخدم لقياس:
  1. سعة فرق الجهد الكهربائي (القمة والقمة للقمة).
  2. الزمن الدوري والتردد للإشارات المترددة.
  3. دراسة شكل الموجات (جيبية، مربعة، سن المنشار) واكتشاف التشوهات في الإشارات الصوتية واللاسلكية.

## 2. دائرة قاعدة الزمن (مولد سن المنشار):**
توصل بألواح الانحراف الأفقي (X) لتحريك الشعاع الإلكتروني أفقياً عبر الشاشة بسرعة منتظمة من اليسار إلى اليمين ثم إعادته بسرعة فائقة للبدء من جديد (المسح الزمني).', 3, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'application', 'أهمية الأوسيلوسكوب للمهندس والفني', 'يعتبر عين مهندس الإلكترونيات التي يرى بها سلوك الإشارات المتناهية الصغر داخل الدوائر المعقدة.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب تردد إشارة من الأوسيلوسكوب', 'موجة جيبية على شاشة الأوسيلوسكوب تشغل دورتها الكاملة 4 مربعات أفقية، ومعايرة قاعدة الزمن 0.005 ثانية/مربع. احسب تردد الموجة.', 'الزمن الدوري T = 4 × 0.005 = 0.02 ثانية.
التردد f = 1 / T = 1 / 0.02 = 50 هرتز.', 'حساب التردد كمقلوب للزمن الدوري.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'الموجة المطبقة على ألواح الانحراف الأفقي في الأوسيلوسكوب لمسح الشاشة زمنياً هي موجة:', '["سن المنشار", "موجة جيبية", "موجة مربعة", "تيار مستمر ثابت"]'::jsonb, '"سن المنشار"'::jsonb, 'موجة سن المنشار تزيد الجهد خطياً ليمسح الشعاع الشاشة ثم تهبط رأسياً ليعود البداية.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# كاشف الذبذبات (الأوسيلوسكوب)

## 1. التعريف والوظيفة:
جهاز إلكتروني يعتمد على أنبوبة أشعة الكاثود لرسم منحنيات تغير الجهد مع الزمن بيانياً على شاشته.
- يستخدم لقياس:
  1. سعة فرق الجهد الكهربائي (القمة والقمة للقمة).
  2. الزمن الدوري والتردد للإشارات المترددة.
  3. دراسة شكل الموجات (جيبية، مربعة، سن المنشار) واكتشاف التشوهات في الإشارات الصوتية واللاسلكية.

## 2. دائرة قاعدة الزمن (مولد سن المنشار):**
توصل بألواح الانحراف الأفقي (X) لتحريك الشعاع الإلكتروني أفقياً عبر الشاشة بسرعة منتظمة من اليسار إلى اليمين ثم إعادته بسرعة فائقة للبدء من جديد (المسح الزمني).', 'الأوسيلوسكوب, كاشف الذبذبات, قاعدة الزمن, موجة سن المنشار, قياس التردد', 1);

    -- Lesson 4: نظام الرادار (الكشف وتحديد المدى بالموجات اللاسلكية)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'نظام الرادار (الكشف وتحديد المدى بالموجات اللاسلكية)', 'أن يشرح الطالب مبدأ عمل الرادار بالموجات الدقيقة (الميكروويف) وحساب مسافة الهدف باستخدام قانون الصدى d = (c × t) / 2.', '# نظام الرادار (RADAR)

## 1. مفهوم الرادار (Radio Detection And Ranging):**
نظام إلكتروني يستخدم لكشف الأجسام المتحركة والثابتة (كالطائرات والسفن والسحب) وتحديد بعدها واتجاهها وسرعتها باستخدام الموجات الكهرومغناطيسية.

## 2. مبدأ العمل الفيزيائي:
1. يرسل هوائي الرادار نبضات قصيرة جداً من الموجات اللاسلكية الدقيقة (الميكروويف) في اتجاه معين بسرعة الضوء ($c = 3 \times 10^8$ م/ث).
2. تصطدم الموجات بالهدف المعدني وتنعكس عائدة إلى هوائي الاستقبال.
3. يقيس جهاز الرادار الزمن المستغرق ($\Delta t$) بين إرسال النبضة واستقبال صداها المنعكس.

## 3. قانون حساب مسافة الهدف ($d$):
$$d = \frac{c \cdot \Delta t}{2}$$
(قسمنا على 2 لأن الموجة تقطع المسافة مرتين: ذهاباً وإياباً).', 4, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'قانون مسافة الرادار', 'المسافة = (سرعة الضوء × زمن الرحلة الكلي) ÷ 2.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب بعد طائرة بالرادار', 'أرسل رادار نبضة لاسلكية نحو طائرة واستقبل صداها المنعكس بعد مرور 0.0002 ثانية (200 ميكروثانية). احسب بعد الطائرة.', 'd = (c × Δt) / 2 = (3 × 10⁸ × 2 × 10⁻⁴) / 2 = (60000) / 2 = 30000 متر = 30 كم.', 'تطبيق قانون صدى الرادار.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'نوع الموجات الكهرومغناطيسية المستخدمة في أجهزة الرادار هو:', '["الموجات الدقيقة (الميكروويف والراديو)", "الأشعة السينية", "أشعة جاما", "الموجات الصوتية المسموعة"]'::jsonb, '"الموجات الدقيقة (الميكروويف والراديو)"'::jsonb, 'تستخدم موجات الميكروويف لقصر طولها الموجي وقدرتها على الانعكاس عن الأجسام وسرعتها الفائقة.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# نظام الرادار (RADAR)

## 1. مفهوم الرادار (Radio Detection And Ranging):**
نظام إلكتروني يستخدم لكشف الأجسام المتحركة والثابتة (كالطائرات والسفن والسحب) وتحديد بعدها واتجاهها وسرعتها باستخدام الموجات الكهرومغناطيسية.

## 2. مبدأ العمل الفيزيائي:
1. يرسل هوائي الرادار نبضات قصيرة جداً من الموجات اللاسلكية الدقيقة (الميكروويف) في اتجاه معين بسرعة الضوء ($c = 3 \times 10^8$ م/ث).
2. تصطدم الموجات بالهدف المعدني وتنعكس عائدة إلى هوائي الاستقبال.
3. يقيس جهاز الرادار الزمن المستغرق ($\Delta t$) بين إرسال النبضة واستقبال صداها المنعكس.

## 3. قانون حساب مسافة الهدف ($d$):
$$d = \frac{c \cdot \Delta t}{2}$$
(قسمنا على 2 لأن الموجة تقطع المسافة مرتين: ذهاباً وإياباً).', 'الرادار, الموجات الدقيقة, سرعة الضوء, صدى الموجات, تحديد بعد الهدف', 1);

    -- Lesson 5: إرسال واستقبال الموجات اللاسلكية (الإرسال والاستقبال الإذاعي)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'إرسال واستقبال الموجات اللاسلكية (الإرسال والاستقبال الإذاعي)', 'أن يشرح الطالب عملية التضمين (تعديل السعة AM وتعديل التردد FM) ومكونات دائرة الإرسال والاستقبال الإذاعي (الهوائي، دائرة الرنين، المكشاف).', '# الإرسال والاستقبال الإذاعي

## 1. الحاجة إلى التضمين (Modulation):**
الإشارات الصوتية منخفضة التردد (20 هرتز - 20 كيلوهرتز) ولا يمكن إرسالها لمسافات بعيدة لأن طاقتها تتلاشى بسرعة وتتطلب هوائيات عملاقة بطول عشرات الكيلومترات.
- **الحل:** تحميل الإشارة الصوتية (المعدِّلة) على موجة كهرومغناطيسية عالية التردد تسمى **الموجة الحاملة**.

## 2. أنواع التعديل والتضمين:
- **تعديل السعة (AM - Amplitude Modulation):** يتغير اتساع الموجة الحاملة تبعاً للإشارة الصوتية مع ثبات ترددها (يستخدم في محطات الموجة المتوسطة والقصيرة).
- **تعديل التردد (FM - Frequency Modulation):** يتغير تردد الموجة الحاملة تبعاً للإشارة الصوتية مع ثبات سعتها (يتميز بنقاء صوت فائق ومقاومة التشويش).

## 3. مراحل جهاز الاستقبال الإذاعي (الراديو):**
1. **الهوائي:** يلتقط الموجات الكهرومغناطيسية ويحولها لتيارات تأثيرية ضعيفة.
2. **دائرة الرنين (الموالف):** تختار المحطة المراد سماعها بضبط تردد الدائرة ليتساوى مع تردد المحطة.
3. **المكشاف (دائرة التقويم):** يفصل الإشارة الصوتية عن الموجة الحاملة بواسطة دايود ومكثف.
4. **المكبر والسماعة:** تكبير الإشارة الصوتية وتحويلها إلى موجات صوتية مسموعة.', 5, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'application', 'مقارنة AM و FM', 'FM أكثر نقاءً لأن الضوضاء الكهربائية تغير سعة الموجة ولا تؤثر على ترددها.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'طول هوائي الإرسال', 'ما العلاقة المثالية بين طول هوائي الإرسال والطول الموجي للموجة المرسلة؟', 'الطول المثالي للهوائي يساوي نصف الطول الموجي أو ربعه: L = λ / 4 أو λ / 2.', 'شرط تحقيق الرنين الإشعاعي مع الموجة الكهرومغناطيسية.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'العملية التي يتم فيها تحميل الإشارات الصوتية منخفضة التردد على موجات كهرومغناطيسية عالية التردد تسمى:', '["التضمين (التعديل)", "التقويم", "الرنين", "الانعكاس"]'::jsonb, '"التضمين (التعديل)"'::jsonb, 'التضمين هو الوسيلة التقنية لنقل الصوت والصورة عبر الفضاء لمسافات شاسعة.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# الإرسال والاستقبال الإذاعي

## 1. الحاجة إلى التضمين (Modulation):**
الإشارات الصوتية منخفضة التردد (20 هرتز - 20 كيلوهرتز) ولا يمكن إرسالها لمسافات بعيدة لأن طاقتها تتلاشى بسرعة وتتطلب هوائيات عملاقة بطول عشرات الكيلومترات.
- **الحل:** تحميل الإشارة الصوتية (المعدِّلة) على موجة كهرومغناطيسية عالية التردد تسمى **الموجة الحاملة**.

## 2. أنواع التعديل والتضمين:
- **تعديل السعة (AM - Amplitude Modulation):** يتغير اتساع الموجة الحاملة تبعاً للإشارة الصوتية مع ثبات ترددها (يستخدم في محطات الموجة المتوسطة والقصيرة).
- **تعديل التردد (FM - Frequency Modulation):** يتغير تردد الموجة الحاملة تبعاً للإشارة الصوتية مع ثبات سعتها (يتميز بنقاء صوت فائق ومقاومة التشويش).

## 3. مراحل جهاز الاستقبال الإذاعي (الراديو):**
1. **الهوائي:** يلتقط الموجات الكهرومغناطيسية ويحولها لتيارات تأثيرية ضعيفة.
2. **دائرة الرنين (الموالف):** تختار المحطة المراد سماعها بضبط تردد الدائرة ليتساوى مع تردد المحطة.
3. **المكشاف (دائرة التقويم):** يفصل الإشارة الصوتية عن الموجة الحاملة بواسطة دايود ومكثف.
4. **المكبر والسماعة:** تكبير الإشارة الصوتية وتحويلها إلى موجات صوتية مسموعة.', 'الإرسال الإذاعي, التضمين, الموجة الحاملة, تعديل السعة AM, تعديل التردد FM, جهاز الاستقبال', 1);

    -- Lesson 6: التلفاز وإرسال واستقبال الصور تلفازياً
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'التلفاز وإرسال واستقبال الصور تلفازياً', 'أن يشرح الطالب عملية التصوير والمسح التلفزيوني للصور (كاميرا التلفاز)، وإرسال إشارات الصوت والصورة معاً، وتكوين الصورة في شاشة التلفاز الملون.', '# التلفاز وإرسال الصور تلفازياً

## 1. فكرة التصوير والمسح التلفزيوني:
لا يمكن إرسال الصورة ككتلة واحدة في نفس اللحظة، بل تُجزأ إلى مئات الآلاف من النقاط الضوئية الصغيرة (بكسل):
1. في كاميرا التلفاز: يسقط الضوء على لوح حساس كهروضوئياً، ويقوم شعاع إلكتروني بمسح اللوح نقطة نقطة وخطاً خطاً من اليسار إلى اليمين ومن الأعلى للأسفل.
2. تتحول شدة الإضاءة لكل نقطة إلى نبضات كهربائية متتالية متناسبة مع درجة سطوع النقطة.
3. يتم مسح 25 إلى 30 إطاراً في الثانية الواحدة، فتظهر الحركة مستمرة وسلسة بسبب ظاهرة **ثبات الرؤية في شبكية عين الإنسان**.

## 2. التلفاز الملون:
تعتمد الصورة الملونة على خلط الألوان الضوئية الأساسية الثلاثة: **الأحمر والأخضر والأزرق (RGB)**.
- تشتمل الشاشة على مجموعات ثلاثية من النقاط الفوسفورية وتضاء بواسطة ثلاثة مدافع إلكترونية لإعادة إنتاج ملايين الألوان الطبيعية.', 6, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'concept', 'ثبات الرؤية في العين', 'تحتفظ شبكية العين بالصورة لمدة جزء من ستة عشر من الثانية مما يوهم العقل باستمرار الحركة عند تتابع الإطارات.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'الألوان الضوئية الأولية', 'ما هي الألوان الضوئية الأساسية الثلاثة المستخدمة في شاشات التلفاز الملون؟', 'الأحمر (Red)، الأخضر (Green)، والأزرق (Blue)، ويعرف بنظام RGB.', 'خلط هذه الألوان بنسب متفاوتة ينتج كافة الألوان المرئية.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'تعتمد الرؤية المستمرة لحركة المشاهد في شاشات التلفاز والسينما على ظاهرة بصرية في عين الإنسان تسمى:', '["ثبات الرؤية (بقاء أثر الصورة)", "انكسار الضوء", "تشتت الضوء", "عمى الألوان"]'::jsonb, '"ثبات الرؤية (بقاء أثر الصورة)"'::jsonb, 'بقاء أثر الصورة في العين لـ 1/16 ثانية يسمح باندماج الصور المتتابعة كحركة متصلة.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# التلفاز وإرسال الصور تلفازياً

## 1. فكرة التصوير والمسح التلفزيوني:
لا يمكن إرسال الصورة ككتلة واحدة في نفس اللحظة، بل تُجزأ إلى مئات الآلاف من النقاط الضوئية الصغيرة (بكسل):
1. في كاميرا التلفاز: يسقط الضوء على لوح حساس كهروضوئياً، ويقوم شعاع إلكتروني بمسح اللوح نقطة نقطة وخطاً خطاً من اليسار إلى اليمين ومن الأعلى للأسفل.
2. تتحول شدة الإضاءة لكل نقطة إلى نبضات كهربائية متتالية متناسبة مع درجة سطوع النقطة.
3. يتم مسح 25 إلى 30 إطاراً في الثانية الواحدة، فتظهر الحركة مستمرة وسلسة بسبب ظاهرة **ثبات الرؤية في شبكية عين الإنسان**.

## 2. التلفاز الملون:
تعتمد الصورة الملونة على خلط الألوان الضوئية الأساسية الثلاثة: **الأحمر والأخضر والأزرق (RGB)**.
- تشتمل الشاشة على مجموعات ثلاثية من النقاط الفوسفورية وتضاء بواسطة ثلاثة مدافع إلكترونية لإعادة إنتاج ملايين الألوان الطبيعية.', 'التلفاز, المسح التلفزيوني, كاميرا التلفاز, الألوان الأساسية RGB, ثبات الرؤية', 1);

    -- 4. Insert Part 2: الفيزياء الذرية، الإشعاع والمادة، الفيزياء النووية، الطاقة الشمسية، والفيزياء الكونية
    INSERT INTO parts (grade_subject_id, part_number, title)
    VALUES (v_gs_id, 2, 'الجزء الثاني: الفيزياء الذرية، الإشعاع والمادة، الفيزياء النووية، الطاقة الشمسية، والفيزياء الكونية')
    RETURNING id INTO v_part2_id;

    -- Register document for Part 2
    SELECT id INTO v_doc2_id FROM curriculum_documents WHERE file_url = 'كتب_الصف_الثالث_الثانوي/physics_12.pdf' AND part_id = v_part2_id;
    IF v_doc2_id IS NULL THEN
        INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
        VALUES (v_grade_id, v_subj_id, v_part2_id, 'كتاب الفيزياء - الجزء الثاني (الذرية والنووية والطاقة الشمسية والكونية)', 'كتب_الصف_الثالث_الثانوي/physics_12.pdf', true)
        RETURNING id INTO v_doc2_id;
    END IF;

    -- Unit 5: الوحدة الخامسة: الفيزياء الذرية
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part2_id, 'الوحدة الخامسة: الفيزياء الذرية', 'تطور النماذج الذرية (دالتون، تومسون، رذرفورد، بوهر)، إثارة الذرات، أطياف الانبعاث والامتصاص، متسلسلات طيف الهيدروجين، وإشعاع الجسم الأسود وفرضية بلانك.', 5, true)
    RETURNING id INTO v_unit_id;

    -- Lesson 1: نظرية دالتون ونموذج تومسون للذرة
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'نظرية دالتون ونموذج تومسون للذرة', 'أن يتعرف الطالب على المراحل الأولى للنموذج الذري، وتجربة تومسون للتفريغ الكهربائي واكتشاف الإلكترون وحساب نسبة الشحنة إلى الكتلة.', '# نظرية دالتون ونموذج تومسون للذرة

## 1. نموذج دالتون الذري (1803م):
افترض دالتون أن:
- المادة تتكون من دقائق صغيرة جداً غير قابلة للتجزئة أو الفناء تسمى **الذرات**.
- ذرات العنصر الواحد متماثلة تماماً في الكتلة والخواص الكيميائية والفيزيائية.
- تتحد ذرات العناصر المختلفة بنسب عددية بسيطة لتكوين المركبات.

## 2. تجارب التفريغ الكهربائي في الغازات:
- في الظروف العادية، تكون الغازات عازلة للكهرباء.
- عند خفض ضغط الغاز داخل أنبوبة مفرغة إلى ما دون $10^{-2}$ ملم زئبق وتطبيق فرق جهد كهربائي عالٍ (آلاف الفولتات)، يصبح الغاز موصلاً وتنبعث أشعة من المهبط (الكاثود) تسمى **أشعة المهبط**.

## 3. اكتشاف الإلكترون ونموذج تومسون (1897م):
- أثبت العالم جوزيف جون تومسون أن أشعة المهبط تتكون من جسيمات مادية دقيقة سالبة الشحنة أُطلق عليها اسم **الإلكترونات**.
- قام تومسون بتعيين النسبة بين شحنة الإلكترون وكتلته ($e/m$) بتعريض حزمة الإلكترونات لمجالين متعامدين (كهربائي ومغناطيسي):
$$rac{e}{m} = 1.76 	imes 10^{11} 	ext{ C/kg}$$
- **نموذج تومسون (نموذج البطيخة أو فطيرة الخوخ):**
  الذرة عبارة عن كرة مصمتة متجانسة من الشحنات الكهربائية الموجبة، تنغرس بداخلها إلكترونات سالبة الشحنة بحيث تكون الذرة متعادلة كهربائياً.', 1, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'definition', 'نموذج تومسون الذري', 'كرة مصمتة متجانسة مشحونة بشحنة موجبة تتوزع داخلها إلكترونات سالبة تجعل الذرة متعادلة كهربائياً.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'law', 'نسبة شحنة الإلكترون إلى كتلته', 'e/m = 1.76 × 10^11 كولوم/كجم، وهي نسبة ثابتة لجميع المواد تدل على أن الإلكترون مكون أساسي للمادة.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب كتلة الإلكترون', 'إذا كانت النسبة بين شحنة الإلكترون وكتلته تساوي 1.76 × 10^11 كولوم/كجم، وشحنة الإلكترون e = 1.6 × 10^-19 كولوم، فاحسب كتلة الإلكترون.', 'm = e / (e/m) = (1.6 × 10^-19) / (1.76 × 10^11) = 9.1 × 10^-31 كجم.', 'تطبيق العلاقة المباشرة بين شحنة الإلكترون ونسبة e/m المقاسة بواسطة تومسون.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'وفقاً لنموذج تومسون للذرة، كيف تتوزع الشحنات الموجبة والسالبة؟', '["كرة مصمتة موجبة تنغرس بداخلها إلكترونات سالبة", "نواة مركزية موجبة تدور حولها الإلكترونات", "إلكترونات وبروتونات متمركزة في مركز الذرة فقط", "فراغ تام تتخلله جسيمات موجبة وسالبة"]'::jsonb, '"كرة مصمتة موجبة تنغرس بداخلها إلكترونات سالبة"'::jsonb, 'اقترح تومسون أن الذرة كرة موجبة مصمتة متجانسة مطمور بداخلها إلكترونات سالبة.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# نظرية دالتون ونموذج تومسون للذرة

## 1. نموذج دالتون الذري (1803م):
افترض دالتون أن:
- المادة تتكون من دقائق صغيرة جداً غير قابلة للتجزئة أو الفناء تسمى **الذرات**.
- ذرات العنصر الواحد متماثلة تماماً في الكتلة والخواص الكيميائية والفيزيائية.
- تتحد ذرات العناصر المختلفة بنسب عددية بسيطة لتكوين المركبات.

## 2. تجارب التفريغ الكهربائي في الغازات:
- في الظروف العادية، تكون الغازات عازلة للكهرباء.
- عند خفض ضغط الغاز داخل أنبوبة مفرغة إلى ما دون $10^{-2}$ ملم زئبق وتطبيق فرق جهد كهربائي عالٍ (آلاف الفولتات)، يصبح الغاز موصلاً وتنبعث أشعة من المهبط (الكاثود) تسمى **أشعة المهبط**.

## 3. اكتشاف الإلكترون ونموذج تومسون (1897م):
- أثبت العالم جوزيف جون تومسون أن أشعة المهبط تتكون من جسيمات مادية دقيقة سالبة الشحنة أُطلق عليها اسم **الإلكترونات**.
- قام تومسون بتعيين النسبة بين شحنة الإلكترون وكتلته ($e/m$) بتعريض حزمة الإلكترونات لمجالين متعامدين (كهربائي ومغناطيسي):
$$rac{e}{m} = 1.76 	imes 10^{11} 	ext{ C/kg}$$
- **نموذج تومسون (نموذج البطيخة أو فطيرة الخوخ):**
  الذرة عبارة عن كرة مصمتة متجانسة من الشحنات الكهربائية الموجبة، تنغرس بداخلها إلكترونات سالبة الشحنة بحيث تكون الذرة متعادلة كهربائياً.', 'الفيزياء الذرية, دالتون, تومسون, أشعة المهبط, نسبة الشحنة إلى الكتلة, الإلكترون', 1);

    -- Lesson 2: إثارة العناصر وطيف المصادر الضوئية
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'إثارة العناصر وطيف المصادر الضوئية', 'أن يشرح الطالب كيفية إثارة ذرات العناصر، والتمييز بين الطيف المستمر والطيف الخطي، وأطياف الانبعاث والامتصاص وخطوط فرانهوفر.', '# إثارة العناصر وطيف المصادر الضوئية

## 1. إثارة الذرات (Excitation):
- الذرة في حالتها المستقرة تكون إلكتروناتها في أدنى مستويات الطاقة المتاحة.
- عند إعطاء الذرة طاقة (بالتسخين الحراري، التفريغ الكهربائي، أو امتصاص فوتون)، ينتقل إلكترون من مستوى طاقة منخفض إلى مستوى طاقة أعلى، وتصبح الذرة في **حالة إثارة**.
- لا تلبث الذرة المثارة إلا زمناً يسيراً جداً (حوالي $10^{-8}$ ثانية) ثم يعود الإلكترون لمستواه المستقر مشعاً فوتوناً يحمل فرق الطاقة:
$$E = E_2 - E_1 = h 
u$$

## 2. أنواع الأطياف الضوئية:
1. **الطيف المستمر (Continuous Spectrum):**
   - يحتوي على جميع الأطوال الموجية والألوان دون فواصل (من البنفسجي إلى الأحمر).
   - ينبعث من الأجسام الصلبة والسائلة المتوهجة والغازات المضغوطة جداً (مثل فتيل المصباح المتوهج).

2. **طيف الانبعاث الخطي (Line Emission Spectrum):**
   - خطوط ضوئية ملونة منفصلة ومحددة على خلفية مظلمة.
   - ينبعث من الغازات والأبخرة في حالة ضغط منخفض عند إثارتها.
   - يعتبر **بصمة مميزة للعنصر**، إذ لا يوجد عنصران يمتلكان نفس الطيف الخطي.

3. **طيف الامتصاص الخطي (Line Absorption Spectrum):**
   - خطوط معتمة سوداء تظهر على خلفية طيف مستمر عند مرور الضوء الأبيض عبر غاز بارد.
   - الغاز يمتص من الضوء الأبيض نفس الأطوال الموجية التي يبعثها إذا كان متوهجاً.

## 3. خطوط فرانهوفر (Fraunhofer Lines):
- خطوط امتصاص سوداء تظهر في طيف ضوء الشمس المستمر.
- سببها: مرور إشعاع الشمس عبر الغازات الباردة نسبياً في جو الشمس الخارجي (الكروموسفير)، فتمتص غازات مثل الهيدروجين والهيليوم أطيافها الخاصة، وبذلك أمكن معرفة مكونات الغلاف الجوي للشمس.', 2, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'definition', 'طيف الانبعاث الخطي', 'طيف يتكون من خطوط ملونة مميزة ومتباعدة تظهر على خلفية مظلمة ناتج عن إثارة الغازات والأبخرة عند ضغط منخفض.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'concept', 'خطوط فرانهوفر', 'خطوط امتصاص خطية مظلمة في طيف الشمس تثبت وجود عنصري الهيدروجين والهيليوم وغازات أخرى في الغلاف الغازي الشمسي.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'طاقة الفوتون المنبعث عند عودة الإلكترون', 'انتقل إلكترون بين مستويين في ذرة وكان فرق الطاقة بينهما 3.0 eV. احسب تردد الفوتون المنبعث إذا كان h = 6.626 × 10^-34 جول·ث، و 1 eV = 1.6 × 10^-19 جول.', 'E = 3.0 × 1.6 × 10^-19 = 4.8 × 10^-19 J.
E = h ν => ν = E / h = (4.8 × 10^-19) / (6.626 × 10^-34) = 7.24 × 10^14 هرتز.', 'تحويل الطاقة من إلكترون فولت إلى جول ثم قسمتها على ثابت بلانك لإيجاد التردد.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما السبب الفيزيائي لظهور خطوط فرانهوفر في طيف الشمس؟', '["امتصاص غازات الغلاف الشمسي لبعض الأطوال الموجية من طيف الشمس المستمر", "انعكاس ضوء الشمس على القمر", "تشتت رايلي في الغلاف الجوي للأرض", "إشعاع الغازات الحارة المنبعثة من باطن الشمس فقط"]'::jsonb, '"امتصاص غازات الغلاف الشمسي لبعض الأطوال الموجية من طيف الشمس المستمر"'::jsonb, 'يمر الطيف المستمر للشمس عبر الغازات الأقل حرارة في غلافها فتحدث ظاهرة طيف الامتصاص الخطي.', 'medium', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# إثارة العناصر وطيف المصادر الضوئية

## 1. إثارة الذرات (Excitation):
- الذرة في حالتها المستقرة تكون إلكتروناتها في أدنى مستويات الطاقة المتاحة.
- عند إعطاء الذرة طاقة (بالتسخين الحراري، التفريغ الكهربائي، أو امتصاص فوتون)، ينتقل إلكترون من مستوى طاقة منخفض إلى مستوى طاقة أعلى، وتصبح الذرة في **حالة إثارة**.
- لا تلبث الذرة المثارة إلا زمناً يسيراً جداً (حوالي $10^{-8}$ ثانية) ثم يعود الإلكترون لمستواه المستقر مشعاً فوتوناً يحمل فرق الطاقة:
$$E = E_2 - E_1 = h 
u$$

## 2. أنواع الأطياف الضوئية:
1. **الطيف المستمر (Continuous Spectrum):**
   - يحتوي على جميع الأطوال الموجية والألوان دون فواصل (من البنفسجي إلى الأحمر).
   - ينبعث من الأجسام الصلبة والسائلة المتوهجة والغازات المضغوطة جداً (مثل فتيل المصباح المتوهج).

2. **طيف الانبعاث الخطي (Line Emission Spectrum):**
   - خطوط ضوئية ملونة منفصلة ومحددة على خلفية مظلمة.
   - ينبعث من الغازات والأبخرة في حالة ضغط منخفض عند إثارتها.
   - يعتبر **بصمة مميزة للعنصر**، إذ لا يوجد عنصران يمتلكان نفس الطيف الخطي.

3. **طيف الامتصاص الخطي (Line Absorption Spectrum):**
   - خطوط معتمة سوداء تظهر على خلفية طيف مستمر عند مرور الضوء الأبيض عبر غاز بارد.
   - الغاز يمتص من الضوء الأبيض نفس الأطوال الموجية التي يبعثها إذا كان متوهجاً.

## 3. خطوط فرانهوفر (Fraunhofer Lines):
- خطوط امتصاص سوداء تظهر في طيف ضوء الشمس المستمر.
- سببها: مرور إشعاع الشمس عبر الغازات الباردة نسبياً في جو الشمس الخارجي (الكروموسفير)، فتمتص غازات مثل الهيدروجين والهيليوم أطيافها الخاصة، وبذلك أمكن معرفة مكونات الغلاف الجوي للشمس.', 'طيف الانبعاث, طيف الامتصاص, إثارة الذرة, خطوط فرانهوفر, الطيف المستمر, بصمة العنصر', 1);

    -- Lesson 3: طيف ذرة الهيدروجين ونموذج رذرفورد
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'طيف ذرة الهيدروجين ونموذج رذرفورد', 'أن يوضح الطالب تجربة رذرفورد لتشتت جسيمات ألفا، والنموذج الكوكبي للذرة، وقصور النموذج الكلاسيكي، وسلاسل طيف الهيدروجين.', '# طيف ذرة الهيدروجين ونموذج رذرفورد

## 1. تجربة رذرفورد (1911م):
- قام العالمان جايجر ومارزدن بتوجيه حزمة ضيقة من جسيمات ألفا ($lpha$) نحو صفيحة رقيقة جداً من الذهب ورصد الجسيمات على شاشة من كبريتيد الخارصين ($ZnS$).
- **الملاحظات والنتائج:**
  1. معظم جسيمات ألفا نفذت دون انحراف: يدل على أن **معظم حجم الذرة فراغ**، مما فند نموذج تومسون المصمت.
  2. نسبة ضئيلة جداً انحرفت بزوايا مختلفة: يدل على وجود جسم مشحون بشحنة موجبة مساوية لشحنة الجسيمات.
  3. ارتداد عدد نادر جداً من الجسيمات إلى الخلف: يدل على أن كتلة الذرة والشحنة الموجبة مركزة في حيز صغير جداً يسمى **النواة**.

## 2. نموذج رذرفورد (النموذج الكوكبي):
- تتكون الذرة من نواة موجبة وصغيرة جداً تتركز فيها كتلة الذرة.
- تدور الإلكترونات السالبة حول النواة في مدارات واسعة، تشبه دوران الكواكب حول الشمس.
- الذرة متعادلة كهربائياً (عدد الشحنات الموجبة في النواة = عدد الإلكترونات).

## 3. أوجه قصور نموذج رذرفورد:
وفق النظرية الكهرومغناطيسية الكلاسيكية (نظرية ماكسويل):
1. الإلكترون جسيم مشحون يتحرك بحركة دائرية معجلة، فيجب أن يشع طاقة باستمرار ويفقد سرعته ويسقط لولبياً في النواة، مما يؤدي إلى انهيار الذرة في جزء ضئيل من الثانية، وهذا لا يحدث لأن الذرات مستقرة.
2. كان من المتوقع أن يصدر عن الذرة طيف مستمر يشمل جميع الترددات، لكن التجربة أثبتت أن ذرة الهيدروجين تعطي **طيفاً خطياً** محدداً.

## 4. متسلسلات طيف ذرة الهيدروجين:
تنتج عندما يعود الإلكترون من مستويات الطاقة العليا إلى مستوى أدنى:
1. **متسلسلة ليمان (Lyman Series):** العودة إلى المستوى الأول ($n=1$) - تقع في منطقة **الأشعة فوق البنفسجية**.
2. **متسلسلة بالمر (Balmer Series):** العودة إلى المستوى الثاني ($n=2$) - تقع في منطقة **الضوء المرئي**.
3. **متسلسلة باشن (Paschen Series):** العودة إلى المستوى الثالث ($n=3$) - تقع في منطقة **الأشعة تحت الحمراء القريبة**.
4. **متسلسلة براكت (Brackett Series):** العودة إلى المستوى الرابع ($n=4$) - تقع في منطقة **الأشعة تحت الحمراء**.
5. **متسلسلة بفوند (Pfund Series):** العودة إلى المستوى الخامس ($n=5$) - تقع في منطقة **الأشعة تحت الحمراء البعيدة**.', 3, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'experiment', 'تجربة رذرفورد للذهب', 'أثبتت أن معظم حجم الذرة فراغ وأن شحنة الذرة الموجبة وكتلتها تتركز في حيز مركزي دقيق جداً يُدعى النواة.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'classification', 'متسلسلات طيف الهيدروجين', 'ليمان (الأشعة فوق البنفسجية، n=1)، بالمر (الضوء المرئي، n=2)، باشن (تحت الحمراء، n=3)، براكت (n=4)، بفوند (n=5).', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تحديد متسلسلة الطيف', 'انتقل إلكترون في ذرة الهيدروجين من المستوى الرابع (n=4) إلى المستوى الثاني (n=2). ما اسم المتسلسلة التي يتبعها الإشعاع المنبعث وما نوعه؟', 'بما أن الإلكترون عاد إلى المستوى الثاني (n=2)، فالإشعاع ينتمي إلى متسلسلة بالمر (Balmer)، ويقع في نطاق الضوء المرئي.', 'تحدد متسلسلة الطيف دائماً برقم المستوى النهائي الذي يستقر فيه الإلكترون.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'أي من متسلسلات طيف ذرة الهيدروجين التالية تقع خطوطها بالكامل في منطقة الضوء المرئي؟', '["متسلسلة بالمر", "متسلسلة ليمان", "متسلسلة باشن", "متسلسلة براكت"]'::jsonb, '"متسلسلة بالمر"'::jsonb, 'تنتج متسلسلة بالمر عند هبوط الإلكترون إلى المستوى n=2 وتظهر في منطقة الضوء المرئي بأربعة خطوط ملونة رئيسية.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# طيف ذرة الهيدروجين ونموذج رذرفورد

## 1. تجربة رذرفورد (1911م):
- قام العالمان جايجر ومارزدن بتوجيه حزمة ضيقة من جسيمات ألفا ($lpha$) نحو صفيحة رقيقة جداً من الذهب ورصد الجسيمات على شاشة من كبريتيد الخارصين ($ZnS$).
- **الملاحظات والنتائج:**
  1. معظم جسيمات ألفا نفذت دون انحراف: يدل على أن **معظم حجم الذرة فراغ**، مما فند نموذج تومسون المصمت.
  2. نسبة ضئيلة جداً انحرفت بزوايا مختلفة: يدل على وجود جسم مشحون بشحنة موجبة مساوية لشحنة الجسيمات.
  3. ارتداد عدد نادر جداً من الجسيمات إلى الخلف: يدل على أن كتلة الذرة والشحنة الموجبة مركزة في حيز صغير جداً يسمى **النواة**.

## 2. نموذج رذرفورد (النموذج الكوكبي):
- تتكون الذرة من نواة موجبة وصغيرة جداً تتركز فيها كتلة الذرة.
- تدور الإلكترونات السالبة حول النواة في مدارات واسعة، تشبه دوران الكواكب حول الشمس.
- الذرة متعادلة كهربائياً (عدد الشحنات الموجبة في النواة = عدد الإلكترونات).

## 3. أوجه قصور نموذج رذرفورد:
وفق النظرية الكهرومغناطيسية الكلاسيكية (نظرية ماكسويل):
1. الإلكترون جسيم مشحون يتحرك بحركة دائرية معجلة، فيجب أن يشع طاقة باستمرار ويفقد سرعته ويسقط لولبياً في النواة، مما يؤدي إلى انهيار الذرة في جزء ضئيل من الثانية، وهذا لا يحدث لأن الذرات مستقرة.
2. كان من المتوقع أن يصدر عن الذرة طيف مستمر يشمل جميع الترددات، لكن التجربة أثبتت أن ذرة الهيدروجين تعطي **طيفاً خطياً** محدداً.

## 4. متسلسلات طيف ذرة الهيدروجين:
تنتج عندما يعود الإلكترون من مستويات الطاقة العليا إلى مستوى أدنى:
1. **متسلسلة ليمان (Lyman Series):** العودة إلى المستوى الأول ($n=1$) - تقع في منطقة **الأشعة فوق البنفسجية**.
2. **متسلسلة بالمر (Balmer Seri', 'رذرفورد, طيف الهيدروجين, متسلسلة ليمان, متسلسلة بالمر, باشن, النواة, جسيمات ألفا', 1);

    -- Lesson 4: إشعاع الجسم الأسود وفرضية بلانك
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'إشعاع الجسم الأسود وفرضية بلانك', 'أن يشرح الطالب مفهوم الجسم الأسود، ومنحنيات الإشعاع، وفشل الفيزياء الكلاسيكية (كارثة الأشعة فوق البنفسجية)، وفرضية بلانك لتكميم الطاقة.', '# إشعاع الجسم الأسود وفرضية بلانك

## 1. مفهوم الجسم الأسود (Blackbody):
- الجسم الأسود هو ممتص مثالي وباعث مثالي لجميع الإشعاعات الكهرومغناطيسية الساقطة عليه عند درجات الحرارة المختلفة.
- نموذج عملي للجسم الأسود: تجويف مغلق ذو فتحة صغيرة جداً، فالإشعاع الذي يدخل الفتحة يعاني انعكاسات متعددة ويمتص بنسبة تقارب 100%.

## 2. منحنيات إشعاع الجسم الأسود:
- بتسخين الجسم الأسود، تزداد الطاقة الإشعاعية الكلية مع زيادة درجة الحرارة.
- يتغير الطول الموجي المقابل لأقصى شدة إشعاع ($\lambda_{	ext{max}}$) إلى أطوال موجية أقصر كلما ارتفعت درجة الحرارة (قانون فين للإزاحة):
$$\lambda_{	ext{max}} \cdot T = 	ext{ثابت} = 2.898 	imes 10^{-3} 	ext{ m}\cdot	ext{K}$$

## 3. فشل الفيزياء الكلاسيكية (كارثة الأشعة فوق البنفسجية):
- اعتبرت الفيزياء الكلاسيكية أن الإشعاع عبارة عن موجات كهرومغناطيسية مستمرة ومتصلة تنبعث بمعدل يتناسب طردياً مع مربع التردد (قانون رايلي - جينز).
- بناءً على ذلك، توقعت الكلاسيكية أن شدة الإشعاع تؤول إلى ما لا نهاية في الترددات العالية جداً (الأشعة فوق البنفسجية)، وهو ما خالف التجربة تماماً التي بينت أن شدة الإشعاع تقترب من الصفر عند الأطوال الموجية القصيرة جداً، وعُرفت هذه المشكلة بـ **كارثة الأشعة فوق البنفسجية (Ultraviolet Catastrophe)**.

## 4. فرضية ماكس بلانك (1900م):
قدم بلانك فكرة ثورية كانت أساساً لميلاد فيزياء الكم:
1. الطاقة الإشعاعية تنبعث أو تُمتص على شكل كمات (كميات) صغيرة محددة ومنفصلة غير متصلة تسمى **الكوانتم** أو **الفوتونات**.
2. طاقة الكوانتم الواحد ($E$) تتناسب طردياً مع تردده ($
u$):
$$E = h \cdot 
u = rac{h \cdot c}{\lambda}$$
حيث:
- $h$: ثابت بلانك ويساوي $6.626 	imes 10^{-34} 	ext{ J}\cdot	ext{s}$.
- $c$: سرعة الضوء في الفراغ ($3 	imes 10^8 	ext{ m/s}$).
- $\lambda$: الطول الموجي للإشعاع.', 4, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'law', 'معادلة بلانك لتكميم الطاقة', 'E = h ν = (h c) / λ، حيث الطاقة تنبعث وتمتص بكمات منفصلة ومحددة تعتمد على تردد الإشعاع.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'definition', 'الجسم الأسود', 'جسم مثالي يمتص جميع الإشعاعات الكهرومغناطيسية الساقطة عليه ويبعثها بالكامل عند كل درجات الحرارة.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب طاقة فوتون الضوء الأخضر', 'احسب طاقة فوتون ضوء أخضر طوله الموجي 500 نانومتر (500 × 10^-9 م) في الفراغ، بوحدة الجول ووحدة الإلكترون فولت (eV).', 'E = (h c) / λ
E = (6.626 × 10^-34 × 3 × 10^8) / (500 × 10^-9) = 3.975 × 10^-19 جول.
بالإلكترون فولت: E = (3.975 × 10^-19) / (1.6 × 10^-19) = 2.48 eV.', 'استخدام معادلة بلانك لحساب طاقة الفوتون بمعلومية الطول الموجي وسرعة الضوء.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما الفرضية الأساسية التي وضعها بلانك وحلت لغز إشعاع الجسم الأسود؟', '["أن طاقة الإشعاع تنبعث وتمتص على شكل كمات محددة منفصلة", "أن الإشعاع ينتشر كموجات كلاسيكية متصلة ومستمرة", "أن سرعة الضوء تزداد بزيادة تردد الإشعاع", "أن الذرات تفقد طاقتها فقط عند درجة الصفر المطلق"]'::jsonb, '"أن طاقة الإشعاع تنبعث وتمتص على شكل كمات محددة منفصلة"'::jsonb, 'افترض بلانك تكميم الطاقة E = h ν، مما أنهى افتراض الاتصال الكلاسيكي وحل معضلة إشعاع الجسم الأسود.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# إشعاع الجسم الأسود وفرضية بلانك

## 1. مفهوم الجسم الأسود (Blackbody):
- الجسم الأسود هو ممتص مثالي وباعث مثالي لجميع الإشعاعات الكهرومغناطيسية الساقطة عليه عند درجات الحرارة المختلفة.
- نموذج عملي للجسم الأسود: تجويف مغلق ذو فتحة صغيرة جداً، فالإشعاع الذي يدخل الفتحة يعاني انعكاسات متعددة ويمتص بنسبة تقارب 100%.

## 2. منحنيات إشعاع الجسم الأسود:
- بتسخين الجسم الأسود، تزداد الطاقة الإشعاعية الكلية مع زيادة درجة الحرارة.
- يتغير الطول الموجي المقابل لأقصى شدة إشعاع ($\lambda_{	ext{max}}$) إلى أطوال موجية أقصر كلما ارتفعت درجة الحرارة (قانون فين للإزاحة):
$$\lambda_{	ext{max}} \cdot T = 	ext{ثابت} = 2.898 	imes 10^{-3} 	ext{ m}\cdot	ext{K}$$

## 3. فشل الفيزياء الكلاسيكية (كارثة الأشعة فوق البنفسجية):
- اعتبرت الفيزياء الكلاسيكية أن الإشعاع عبارة عن موجات كهرومغناطيسية مستمرة ومتصلة تنبعث بمعدل يتناسب طردياً مع مربع التردد (قانون رايلي - جينز).
- بناءً على ذلك، توقعت الكلاسيكية أن شدة الإشعاع تؤول إلى ما لا نهاية في الترددات العالية جداً (الأشعة فوق البنفسجية)، وهو ما خالف التجربة تماماً التي بينت أن شدة الإشعاع تقترب من الصفر عند الأطوال الموجية القصيرة جداً، وعُرفت هذه المشكلة بـ **كارثة الأشعة فوق البنفسجية (Ultraviolet Catastrophe)**.

## 4. فرضية ماكس بلانك (1900م):
قدم بلانك فكرة ثورية كانت أساساً لميلاد فيزياء الكم:
1. الطاقة الإشعاعية تنبعث أو تُمتص على شكل كمات (كميات) صغيرة محددة ومنفصلة غير متصلة تسمى **الكوانتم** أو **الفوتونات**.
2. طاقة الكوانتم الواحد ($E$) تتناسب طردياً مع تردده ($
u$):
$$E = h \cdot 
u = rac{h \cdot c}{\lambda}$$
حيث:
- $h$: ثابت بلانك ويس', 'الجسم الأسود, فرضية بلانك, ثابت بلانك, تكميم الطاقة, كارثة الأشعة فوق البنفسجية, الفوتون', 1);

    -- Lesson 5: نظرية بوهر للذرة ومستويات الطاقة
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'نظرية بوهر للذرة ومستويات الطاقة', 'أن يشرح الطالب فروض نظرية بوهر لذرة الهيدروجين، شرط تكميم كمية التحرك الزاوي، وحساب طاقة المستويات ونصف قطر المدار.', '# نظرية بوهر للذرة ومستويات الطاقة

## 1. فروض نيلز بوهر (1913م):
دمج بوهر بين النموذج الكوكبي لرذرفورد ونظرية بلانك في تكميم الطاقة، وافترض:
1. تدور الإلكترونات حول النواة في مدارات دائرية محددة وثابتة دون أن تشع طاقة مادامت في مدارها (حالة الاستقرار).
2. **شرط تكميم كمية التحرك الزاوي (الزخم الزاوي):**
   كمية التحرك الزاوي للإلكترون في المدار المسموح به تساوي مضاعفات صحيحة للمقدار $rac{h}{2\pi}$:
   $$L = m \cdot v \cdot r = n rac{h}{2\pi}$$
   حيث $n = 1, 2, 3, \dots$ يسمى **العدد الكمي الرئيسي**.
3. لا تشع الذرة طاقة ولا تمتصها إلا عندما ينتقل الإلكترون من مدار إلى مدار آخر، ويكون فرق الطاقة مساوياً لطاقة الفوتون المشع أو الممتص:
   $$\Delta E = E_2 - E_1 = h \cdot 
u$$

## 2. نصف قطر مدار بوهر:
نصف قطر المدار رقم $n$ في ذرة الهيدروجين يُعطى بالعلاقة:
$$r_n = n^2 \cdot r_1$$
حيث $r_1$ نصف قطر المدار الأول (نصف قطر بوهر) ويساوي:
$$r_1 = 0.53 	ext{ Å} = 0.53 	imes 10^{-10} 	ext{ m}$$

## 3. طاقة المستويات في ذرة الهيدروجين:
طاقة الإلكترون في المستوى $n$ في ذرة الهيدروجين:
$$E_n = -rac{13.6}{n^2} 	ext{ eV}$$
- المستوى الأول (الحالة المستقرة $n=1$): $E_1 = -13.6 	ext{ eV}$.
- المستوى الثاني ($n=2$): $E_2 = -rac{13.6}{4} = -3.4 	ext{ eV}$.
- المستوى الثالث ($n=3$): $E_3 = -rac{13.6}{9} = -1.51 	ext{ eV}$.
- المستوى اللانهائي ($n=\infty$): $E_\infty = 0 	ext{ eV}$ (طاقة تأين الذرة = $13.6 	ext{ eV}$).
- الإشارة السالبة تعني أن الإلكترون مقيد بقوة جذب النواة، ويلزم تزويده بهذه الطاقة ليتحرر من الذرة تماماً.', 5, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'law', 'طاقة المستوى في ذرة الهيدروجين', 'E_n = -13.6 / n^2 إلكترون فولت (eV)، حيث n هو العدد الكمي الرئيسي للمستوى.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'law', 'تكميم كمية التحرك الزاوي لبوهر', 'm v r = n h / (2π)، الزخم الزاوي للإلكترون مكمم ويأخذ قيماً محددة مضاعفة لـ h/2π.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب طاقة المستوى الرابع', 'احسب طاقة المستوى الرابع (n=4) في ذرة الهيدروجين بوحدة الإلكترون فولت.', 'E_4 = -13.6 / (4^2) = -13.6 / 16 = -0.85 eV.', 'تطبيق قانون بوهر لطاقة المستويات E_n = -13.6 / n^2.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هي طاقة تأين ذرة الهيدروجين عندما يكون الإلكترون في مستوى الاستقرار الأرضي (n=1)؟', '["+13.6 eV", "-13.6 eV", "+3.4 eV", "0 eV"]'::jsonb, '"+13.6 eV"'::jsonb, 'طاقة الإلكترون في n=1 هي -13.6 eV، فتحريره لنقله إلى المالانهاية يتطلب إعطاءه طاقة مساوية بالموجب مقدارها +13.6 eV.', 'medium', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# نظرية بوهر للذرة ومستويات الطاقة

## 1. فروض نيلز بوهر (1913م):
دمج بوهر بين النموذج الكوكبي لرذرفورد ونظرية بلانك في تكميم الطاقة، وافترض:
1. تدور الإلكترونات حول النواة في مدارات دائرية محددة وثابتة دون أن تشع طاقة مادامت في مدارها (حالة الاستقرار).
2. **شرط تكميم كمية التحرك الزاوي (الزخم الزاوي):**
   كمية التحرك الزاوي للإلكترون في المدار المسموح به تساوي مضاعفات صحيحة للمقدار $rac{h}{2\pi}$:
   $$L = m \cdot v \cdot r = n rac{h}{2\pi}$$
   حيث $n = 1, 2, 3, \dots$ يسمى **العدد الكمي الرئيسي**.
3. لا تشع الذرة طاقة ولا تمتصها إلا عندما ينتقل الإلكترون من مدار إلى مدار آخر، ويكون فرق الطاقة مساوياً لطاقة الفوتون المشع أو الممتص:
   $$\Delta E = E_2 - E_1 = h \cdot 
u$$

## 2. نصف قطر مدار بوهر:
نصف قطر المدار رقم $n$ في ذرة الهيدروجين يُعطى بالعلاقة:
$$r_n = n^2 \cdot r_1$$
حيث $r_1$ نصف قطر المدار الأول (نصف قطر بوهر) ويساوي:
$$r_1 = 0.53 	ext{ Å} = 0.53 	imes 10^{-10} 	ext{ m}$$

## 3. طاقة المستويات في ذرة الهيدروجين:
طاقة الإلكترون في المستوى $n$ في ذرة الهيدروجين:
$$E_n = -rac{13.6}{n^2} 	ext{ eV}$$
- المستوى الأول (الحالة المستقرة $n=1$): $E_1 = -13.6 	ext{ eV}$.
- المستوى الثاني ($n=2$): $E_2 = -rac{13.6}{4} = -3.4 	ext{ eV}$.
- المستوى الثالث ($n=3$): $E_3 = -rac{13.6}{9} = -1.51 	ext{ eV}$.
- المستوى اللانهائي ($n=\infty$): $E_\infty = 0 	ext{ eV}$ (طاقة تأين الذرة = $13.6 	ext{ eV}$).
- الإشارة السالبة تعني أن الإلكترون مقيد بقوة جذب النواة، ويلزم تزويده بهذه الطاقة ليتحرر من الذرة تماماً.', 'نظرية بوهر, مستويات الطاقة, تكميم الزخم الزاوي, نصف قطر بوهر, طاقة التأين, العدد الكمي الرئيسي', 1);

    -- Unit 6: الوحدة السادسة: الإشعاع والمادة
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part2_id, 'الوحدة السادسة: الإشعاع والمادة', 'الظاهرة الكهروضوئية وتفسير آينشتاين، تجربة مليكان، تطبيقات الخلايا الكهروضوئية، الأشعة السينية (X-rays) وطيفها، والليزر وخصائصه وجهاز ليزر الياقوت.', 6, true)
    RETURNING id INTO v_unit_id;

    -- Lesson 1: الظاهرة الكهروضوئية ومفاهيمها
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الظاهرة الكهروضوئية ومفاهيمها', 'أن يشرح الطالب الظاهرة الكهروضوئية، وتجربة الخلية الكهروضوئية، وتعريف تردد العتبة ودالة الشغل وجهد الإيقاف.', '# الظاهرة الكهروضوئية ومفاهيمها

## 1. تعريف الظاهرة الكهروضوئية (Photoelectric Effect):
هي ظاهرة انبعاث إلكترونات (تسمى **إلكترونات ضوئية**) من أسطح بعض الفلزات عند سقوط إشعاع كهرومغناطيسي (ضوء) ذي تردد مناسب عليها.

## 2. المفاهيم الأساسية:
1. **تردد العتبة (Threshold Frequency - $
u_0$):**
   أقل تردد للضوء الساقط يكفي لتحرير الإلكترونات من سطح الفلز دون إكسابها طاقة حركة، وهو خاصية مميزة لنوع مادة الفلز.
2. **الطول الموجي للعتبة ($\lambda_0$):**
   أكبر طول موجي للإشعاع الساقط يمكنه تحرير إلكترونات من سطح الفلز:
   $$\lambda_0 = rac{c}{
u_0}$$
3. **دالة الشغل للفلز (Work Function - $W_0$):**
   أقل طاقة تلزم لتحرير الإلكترون الأكثر ارتباطاً بسطح الفلز دون إكسابه طاقة حركة:
   $$W_0 = h \cdot 
u_0 = rac{h \cdot c}{\lambda_0}$$
4. **جهد الإيقاف أو القطع (Stopping Potential - $V_0$):**
   أقل جهد سالب يطبق على المصعد بالنسبة للمهبط يكفي لجعل شدة التيار الكهروضوئي مساوية للصفر (أي يوقف أسرع الإلكترونات):
   $$K_{	ext{max}} = rac{1}{2} m v_{	ext{max}}^2 = e \cdot V_0$$

## 3. المشاهدات التجريبية التي عجزت النظرية الموجية عن تفسيرها:
1. **الانبعاث آني:** تنبعث الإلكترونات لحظياً في زمن أقل من $10^{-9}$ ثانية بمجرد سقوط الضوء، بينما توقعت النظرية الموجية الحاجة لعدة ساعات لامتصاص الطاقة.
2. **اعتماد الانبعاث على التردد:** لا تنبعث الإلكترونات إطلاقاً إذا كان تردد الضوء الساقط $
u < 
u_0$ مهما بلغت شدة الضوء.
3. **طاقة الحركة لا تعتمد على الشدة:** زيادة شدة الضوء تزيد عدد الإلكترونات المنبعثة (شدة التيار الكهروضوئي)، لكنها لا تغير من أقصى طاقة حركة للإلكترونات المنبعثة.', 1, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'definition', 'تردد العتبة ودالة الشغل', 'تردد العتبة ν0 هو أدنى تردد يحرر الإلكترونات، ودالة الشغل W0 = h ν0 هي الحد الأدنى من الطاقة اللازمة لفك ارتباط الإلكترون بسطح الفلز.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'law', 'طاقة الحركة وجهد القطع', 'K_max = e V0 = 1/2 m v_max^2، حيث يرتبط جهد الإيقاف مباشرة بالطاقة الحركية العظمى للإلكترونات الضوئية.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب دالة الشغل لفلز السيزيوم', 'إذا كان تردد العتبة لفلز السيزيوم 5.1 × 10^14 هرتز، احسب دالة الشغل له بوحدة الجول ووحدة الإلكترون فولت (h = 6.626 × 10^-34 جول·ث).', 'W0 = h ν0 = 6.626 × 10^-34 × 5.1 × 10^14 = 3.38 × 10^-19 جول.
بالإلكترون فولت: W0 = (3.38 × 10^-19) / (1.6 × 10^-19) = 2.11 eV.', 'تطبيق قانون دالة الشغل W0 = h ν0.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ماذا يحدث للطاقة الحركية العظمى للإلكترونات الكهروضوئية المنبعثة عند مضاعفة شدة الضوء الساقط مع ثبات تردده؟', '["تبقى ثابتة دون تغيير", "تتضاعف مرتين", "تقل إلى النصف", "تزداد إلى أربعة أضعاف"]'::jsonb, '"تبقى ثابتة دون تغيير"'::jsonb, 'شدة الضوء تزيد من عدد الفوتونات وبالتالي عدد الإلكترونات وتيار الإشباع، لكن طاقة حركة الإلكترون تعتمد فقط على تردد الضوء الساقط.', 'medium', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# الظاهرة الكهروضوئية ومفاهيمها

## 1. تعريف الظاهرة الكهروضوئية (Photoelectric Effect):
هي ظاهرة انبعاث إلكترونات (تسمى **إلكترونات ضوئية**) من أسطح بعض الفلزات عند سقوط إشعاع كهرومغناطيسي (ضوء) ذي تردد مناسب عليها.

## 2. المفاهيم الأساسية:
1. **تردد العتبة (Threshold Frequency - $
u_0$):**
   أقل تردد للضوء الساقط يكفي لتحرير الإلكترونات من سطح الفلز دون إكسابها طاقة حركة، وهو خاصية مميزة لنوع مادة الفلز.
2. **الطول الموجي للعتبة ($\lambda_0$):**
   أكبر طول موجي للإشعاع الساقط يمكنه تحرير إلكترونات من سطح الفلز:
   $$\lambda_0 = rac{c}{
u_0}$$
3. **دالة الشغل للفلز (Work Function - $W_0$):**
   أقل طاقة تلزم لتحرير الإلكترون الأكثر ارتباطاً بسطح الفلز دون إكسابه طاقة حركة:
   $$W_0 = h \cdot 
u_0 = rac{h \cdot c}{\lambda_0}$$
4. **جهد الإيقاف أو القطع (Stopping Potential - $V_0$):**
   أقل جهد سالب يطبق على المصعد بالنسبة للمهبط يكفي لجعل شدة التيار الكهروضوئي مساوية للصفر (أي يوقف أسرع الإلكترونات):
   $$K_{	ext{max}} = rac{1}{2} m v_{	ext{max}}^2 = e \cdot V_0$$

## 3. المشاهدات التجريبية التي عجزت النظرية الموجية عن تفسيرها:
1. **الانبعاث آني:** تنبعث الإلكترونات لحظياً في زمن أقل من $10^{-9}$ ثانية بمجرد سقوط الضوء، بينما توقعت النظرية الموجية الحاجة لعدة ساعات لامتصاص الطاقة.
2. **اعتماد الانبعاث على التردد:** لا تنبعث الإلكترونات إطلاقاً إذا كان تردد الضوء الساقط $
u < 
u_0$ مهما بلغت شدة الضوء.
3. **طاقة الحركة لا تعتمد على الشدة:** زيادة شدة الضوء تزيد عدد الإلكترونات المنبعثة (شدة التيار الكهروضوئي)، لكنها لا تغير من أقصى طاقة حركة للإلكترونات المنبعثة.', 'الظاهرة الكهروضوئية, تردد العتبة, دالة الشغل, جهد الإيقاف, الإلكترونات الضوئية, تيار الإشباع', 1);

    -- Lesson 2: تجربة مليكان وتفسير آينشتاين للظاهرة الكهروضوئية
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'تجربة مليكان وتفسير آينشتاين للظاهرة الكهروضوئية', 'أن يشرح الطالب معادلة آينشتاين الكهروضوئية وتفسيره للظاهرة، وتجربة مليكان لقياس شحنة الإلكترون وثابت بلانك.', '# تجربة مليكان وتفسير آينشتاين للظاهرة الكهروضوئية

## 1. تفسير آينشتاين (1905م - جائزة نوبل):
استند آينشتاين إلى فرضية بلانك لتكميم الضوء على أنه جسيمات ضوئية تدعى **فوتونات**، حيث يتفاعل فوتون واحد مع إلكترون واحد:
- الفوتون الساقط يعطي كامل طاقته ($E = h
u$) إلى إلكترون واحد في سطح الفلز.
- جزء من طاقة الفوتون يستهلك كـ **دالة شغل ($W_0$)** لتحرير الإلكترون، وما تبقى يظهر كطاقة حركة عظمى للإلكترون المتحرر ($K_{	ext{max}}$).

## 2. معادلة آينشتاين الكهروضوئية:
$$E = W_0 + K_{	ext{max}}$$
$$h 
u = h 
u_0 + rac{1}{2} m v_{	ext{max}}^2$$
أو باستخدام جهد الإيقاف ($V_0$):
$$K_{	ext{max}} = h 
u - W_0 = h(
u - 
u_0) = e V_0$$
$$V_0 = rac{h}{e} 
u - rac{W_0}{e}$$

- إذا كان $
u < 
u_0$: لا يحدث انبعاث إلكترونات نهائياً مهما كانت شدة الضوء.
- إذا كان $
u = 
u_0$: يتحرر الإلكترون بطاقة حركة تساوي صفراً ($K_{	ext{max}} = 0$).
- إذا كان $
u > 
u_0$: يتحرر الإلكترون ويكتسب طاقة حركة تتناسب طردياً مع الفرق $(
u - 
u_0)$.

## 3. تجربة مليكان (1916م):
- أجرى روبرت مليكان تجارب دقيقة لدراسة العلاقة بين جهد الإيقاف وتردد الضوء لمختلف الفلزات.
- رسم خطاً بيانياً يمثل العلاقة بين $V_0$ ومحور التردد $
u$:
  - ميل الخط المستقيم يمثل النسبة $rac{h}{e}$ لجميع الفلزات.
  - نقطة تقاطع الخط مع محور التردد تمثل **تردد العتبة ($
u_0$)**.
  - الجزء المقطوع من محور الجهد السالب يمثل $rac{-W_0}{e}$.
- مكنت هذه التجربة من التحقق التجريبي الدقيق من صحة معادلة آينشتاين وتقدير قيمة ثابت بلانك $h$ بدقة بالغة.', 2, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'law', 'معادلة آينشتاين الكهروضوئية', 'h ν = W0 + K_max = h ν0 + e V0، حيث طاقة الفوتون تساوي دالة الشغل مضافاً إليها الطاقة الحركية العظمى للإلكترون.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'concept', 'الرسم البياني لمليكان', 'ميل خط العلاقة بين جهد القطع V0 والتردد ν يساوي دائماً h/e، وهو ثابت فيزيائي عام لجميع الفلزات.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب جهد الإيقاف والطاقة الحركية', 'سقط ضوء طاقة فوتوناته 4.5 eV على سطح فلز دالة شغله 2.0 eV. احسب أقصى طاقة حركة للإلكترونات المنبعثة وجهد الإيقاف اللازم لمنعها.', 'K_max = E - W0 = 4.5 - 2.0 = 2.5 eV.
بما أن K_max = e V0 => V0 = 2.5 فولت.', 'تطبيق مباشر لمعادلة آينشتاين الكهروضوئية K_max = E - W0.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'في الرسم البياني للعلاقة بين جهد الإيقاف V0 وتردد الضوء الساقط ν لتجربة مليكان، ماذا يمثل ميل الخط المستقيم؟', '["h / e", "h · e", "دالة الشغل W0", "تردد العتبة ν0"]'::jsonb, '"h / e"'::jsonb, 'المعادلة V0 = (h/e)ν - (W0/e) تمثل معادلة خط مستقيم ميله الثابت يساوي h/e.', 'medium', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# تجربة مليكان وتفسير آينشتاين للظاهرة الكهروضوئية

## 1. تفسير آينشتاين (1905م - جائزة نوبل):
استند آينشتاين إلى فرضية بلانك لتكميم الضوء على أنه جسيمات ضوئية تدعى **فوتونات**، حيث يتفاعل فوتون واحد مع إلكترون واحد:
- الفوتون الساقط يعطي كامل طاقته ($E = h
u$) إلى إلكترون واحد في سطح الفلز.
- جزء من طاقة الفوتون يستهلك كـ **دالة شغل ($W_0$)** لتحرير الإلكترون، وما تبقى يظهر كطاقة حركة عظمى للإلكترون المتحرر ($K_{	ext{max}}$).

## 2. معادلة آينشتاين الكهروضوئية:
$$E = W_0 + K_{	ext{max}}$$
$$h 
u = h 
u_0 + rac{1}{2} m v_{	ext{max}}^2$$
أو باستخدام جهد الإيقاف ($V_0$):
$$K_{	ext{max}} = h 
u - W_0 = h(
u - 
u_0) = e V_0$$
$$V_0 = rac{h}{e} 
u - rac{W_0}{e}$$

- إذا كان $
u < 
u_0$: لا يحدث انبعاث إلكترونات نهائياً مهما كانت شدة الضوء.
- إذا كان $
u = 
u_0$: يتحرر الإلكترون بطاقة حركة تساوي صفراً ($K_{	ext{max}} = 0$).
- إذا كان $
u > 
u_0$: يتحرر الإلكترون ويكتسب طاقة حركة تتناسب طردياً مع الفرق $(
u - 
u_0)$.

## 3. تجربة مليكان (1916م):
- أجرى روبرت مليكان تجارب دقيقة لدراسة العلاقة بين جهد الإيقاف وتردد الضوء لمختلف الفلزات.
- رسم خطاً بيانياً يمثل العلاقة بين $V_0$ ومحور التردد $
u$:
  - ميل الخط المستقيم يمثل النسبة $rac{h}{e}$ لجميع الفلزات.
  - نقطة تقاطع الخط مع محور التردد تمثل **تردد العتبة ($
u_0$)**.
  - الجزء المقطوع من محور الجهد السالب يمثل $rac{-W_0}{e}$.
- مكنت هذه التجربة من التحقق التجريبي الدقيق من صحة معادلة آينشتاين وتقدير قيمة ثابت بلانك $h$ بدقة بالغة.', 'آينشتاين, معادلة آينشتاين, مليكان, فوتون, جهد الإيقاف, دالة الشغل, ثابت بلانك', 1);

    -- Lesson 3: استخدامات وتطبيقات الخلية الكهروضوئية
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'استخدامات وتطبيقات الخلية الكهروضوئية', 'أن يشرح الطالب تركيب الخلية الكهروضوئية، ومبدأ عملها، وأهم تطبيقاتها في الحياة العملية والصناعية.', '# استخدامات وتطبيقات الخلية الكهروضوئية

## 1. تركيب الخلية الكهروضوئية (Photocell):
تتكون الخلية الكهروضوئية من:
1. **غلاف زجاجي أو كوارتز مفرغ من الهواء:** لمنع أكسدة المهبط وتفادي إعاقة حركة الإلكترونات الضوئية بفعل جزيئات الهواء.
2. **المهبط (الكاثود):** سطح معدني مقعر مطلي بمادة فلزية حساسة للضوء وذات دالة شغل صغيرة (مثل السيزيوم أو البوتاسيوم)، ويكون مقعراً لتجميع الإلكترونات وتركيزها نحو المصعد.
3. **المصعد (الأنود):** سلك رفيع يوضع عند بؤرة المهبط المقعر حتى لا يحجب الضوء الساقط على المهبط.

## 2. مبدأ العمل:
- عند سقوط ضوء ذي تردد أعلى من تردد العتبة لمادة الكاثود، تنبعث إلكترونات كهروضوئية وتنجذب نحو الأنود الموجب، فيمر تيار كهربائي ضوئي في الدائرة الخارجية.
- تتناسب شدة التيار الكهروضوئي طردياً مع شدة الضوء الساقط (عند ثبات فرق الجهد فوق جهد الإشباع).

## 3. أبرز التطبيقات العملية:
1. **التحكم التلقائي في إنارة الشوارع:** تضاء مصابيح الطرق تلقائياً عند حلول الظلام وتطفأ عند شروق الشمس.
2. **أنظمة فتح وإغلاق الأبواب آلياً:** في المجمعات والمطارات عند قطع المشاة لشعاع ضوئي يسقط على الخلية.
3. **أجهزة الإنذار ضد السرقة:** عند اعتراض السارق لشعاع غير مرئي (تحت أحمر) موجه للخلية، ينقطع التيار فيعمل جرس الإنذار.
4. **أجهزة عد وفرز المنتجات:** في خطوط الإنتاج بالمصانع لحساب عدد العبوات المارة بدقة فائقة.
5. **قراءة الصوت المسجل على أشرطة السينما:** تحويل التغيرات الضوئية على حافة شريط الفيلم السينمائي إلى إشارات صوتية كهربائية.', 3, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'application', 'تطبيقات الخلية الكهروضوئية', 'إنارة الشوارع الآلية، أجهزة الإنذار ضد السرقة، قراءة الصوت السينمائي، وأبواب المجمعات ذاتية الفتح.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'component', 'مواصفات مهبط الخلية', 'يطلى بمادة ذات دالة شغل منخفضة كالسيزيوم لضمان انبعاث الإلكترونات عند سقوط أي ضوء مرئي.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'علل: يصنع مصعد الخلية الكهروضوئية من سلك رفيع جداً', 'علل: يصنع أنود الخلية الكهروضوئية على شكل سلك رفيع ولا يصنع كصفيحة عريضة؟', 'لأن السلك الرفيع لا يحجب الضوء الساقط على المهبط المقعر، مما يسمح لأكبر قدر ممكن من الضوء بالوصول وتحرير الإلكترونات.', 'تصميم هندسي لتعظيم كفاءة استلام الضوء.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'لماذا يفضل طلاء مهبط الخلية الكهروضوئية بمادة السيزيوم؟', '["لأن دالة شغله صغيرة وتردد عتبته يقع في نطاق الضوء المرئي", "لأنه أرخص الفلزات وأسهلها تشكيلاً", "لأنه يمنع تسرب الشحنات إلى الفراغ الخارجي", "لأنه يحول التيار المستمر إلى تيار متردد"]'::jsonb, '"لأن دالة شغله صغيرة وتردد عتبته يقع في نطاق الضوء المرئي"'::jsonb, 'يمتلك السيزيوم دالة شغل منخفضة جداً (حوالي 2.14 eV) تجعله يستجيب لمعظم نطاقات الضوء المرئي بكفاءة.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# استخدامات وتطبيقات الخلية الكهروضوئية

## 1. تركيب الخلية الكهروضوئية (Photocell):
تتكون الخلية الكهروضوئية من:
1. **غلاف زجاجي أو كوارتز مفرغ من الهواء:** لمنع أكسدة المهبط وتفادي إعاقة حركة الإلكترونات الضوئية بفعل جزيئات الهواء.
2. **المهبط (الكاثود):** سطح معدني مقعر مطلي بمادة فلزية حساسة للضوء وذات دالة شغل صغيرة (مثل السيزيوم أو البوتاسيوم)، ويكون مقعراً لتجميع الإلكترونات وتركيزها نحو المصعد.
3. **المصعد (الأنود):** سلك رفيع يوضع عند بؤرة المهبط المقعر حتى لا يحجب الضوء الساقط على المهبط.

## 2. مبدأ العمل:
- عند سقوط ضوء ذي تردد أعلى من تردد العتبة لمادة الكاثود، تنبعث إلكترونات كهروضوئية وتنجذب نحو الأنود الموجب، فيمر تيار كهربائي ضوئي في الدائرة الخارجية.
- تتناسب شدة التيار الكهروضوئي طردياً مع شدة الضوء الساقط (عند ثبات فرق الجهد فوق جهد الإشباع).

## 3. أبرز التطبيقات العملية:
1. **التحكم التلقائي في إنارة الشوارع:** تضاء مصابيح الطرق تلقائياً عند حلول الظلام وتطفأ عند شروق الشمس.
2. **أنظمة فتح وإغلاق الأبواب آلياً:** في المجمعات والمطارات عند قطع المشاة لشعاع ضوئي يسقط على الخلية.
3. **أجهزة الإنذار ضد السرقة:** عند اعتراض السارق لشعاع غير مرئي (تحت أحمر) موجه للخلية، ينقطع التيار فيعمل جرس الإنذار.
4. **أجهزة عد وفرز المنتجات:** في خطوط الإنتاج بالمصانع لحساب عدد العبوات المارة بدقة فائقة.
5. **قراءة الصوت المسجل على أشرطة السينما:** تحويل التغيرات الضوئية على حافة شريط الفيلم السينمائي إلى إشارات صوتية كهربائية.', 'الخلية الكهروضوئية, السيزيوم, المهبط المقعر, أجهزة الإنذار, إنارة الشوارع, تطبيقات الخلية', 1);

    -- Lesson 4: الأشعة السينية (الأشعة المجهولة X-rays) وطيفها
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الأشعة السينية (الأشعة المجهولة X-rays) وطيفها', 'أن يشرح الطالب كيفية توليد الأشعة السينية في أنبوبة كولدج، وخصائصها، والطيف المستمر والطيف الخطي المميز وتطبيقاتها.', '# الأشعة السينية (الأشعة المجهولة X-rays) وطيفها

## 1. اكتشاف الأشعة السينية (1895م):
اكتشفها العالم الألماني ويلهلم رونتجن وأطلق عليها الأشعة السينية (أشعة X) لجهله بطبيعتها آنذاك، وهي موجات كهرومغناطيسية غير مرئية ذات أطوال موجية قصيرة جداً (من $0.01$ إلى $10$ نانومتر) وتردد وطاقة عاليين.

## 2. توليد الأشعة السينية (أنبوبة كولدج - Coolidge Tube):
تعتمد عملية توليد الأشعة السينية على **الظاهرة الكهروضوئية العكسية** (تحويل الطاقة الحركية للإلكترونات السريعة إلى فوتونات إشعاعية):
- يتم تسخين فتيل التنجستين لينبعث منه سيل من الإلكترونات بالتأثير الكهروحراري.
- تعجل الإلكترونات تحت فرق جهد كهربائي عالٍ جداً (عشرات الآلاف من الفولتات $10 - 100 	ext{ kV}$) نحو هدف فلزي ثقيل (عادة تنجستين أو موليبدنوم).
- عند اصطدام الإلكترونات ذات الطاقة الحركية العالية بالهدف، تتحول نسبة ضئيلة جداً (أقل من 1%) إلى أشعة سينية، بينما يتحول أكثر من 99% إلى حرارة يلزم تبريدها بالزيت أو زعانف التبريد.

## 3. طيف الأشعة السينية:
يتكون طيف الأشعة السينية من نوعين:
1. **الطيف المستمر (أشعة الكبح أو الفرملة - Bremsstrahlung):**
   - ينشأ عند اقتراب الإلكترونات المعجلة من المجال الكهربائي لأنوية ذرات الهدف، فتبطئ سرعتها وتفقد طاقتها تدريجياً على شكل فوتونات متصلة.
   - يعتمد أقصر طول موجي (أقصى تردد) فقط على فرق الجهد المطبق ($V$) ولا يعتمد على مادة الهدف:
   $$\lambda_{	ext{min}} = rac{h \cdot c}{e \cdot V}$$
2. **الطيف الخطي المميز (Characteristic Spectrum):**
   - ينشأ عندما يصطدم إلكترون معجل بإلكترون في مستوى داخلي قريب من النواة (مثل المستوى K أو L) فينتزعه خارج الذرة.
   - يهبط إلكترون من مستوى خارجي أعلى ليملأ الفراغ، مشعاً فوتوناً يحمل فرق الطاقة بين المستويين ($\Delta E = h
u$).
   - هذا الطيف خاص ومميز لنوع مادة مادة الهدف ويزداد تردده بزيادة العدد الذري لمادة الهدف (قانون موزلي).

## 4. خصائص الأشعة السينية وتطبيقاتها:
- قدرة فائقة على النفاذ واختراق الأجسام المعتمة.
- تؤين الغازات وتؤثر على ألواح التصوير الفوتوغرافي الحساسة وتسبب توهج بعض المواد.
- **التطبيقات:**
  1. الطب: تصوير العظام وتشخيص الكسور والكشف عن الأورام.
  2. الصناعة: فحص لحام المعادن واكتشاف الشروخ والعيوب الداخلية في الأنابيب.
  3. علم البلورات: دراسة التركيب البلوري للمواد من خلال حيود الأشعة السينية.', 4, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'law', 'أقصر طول موجي للأشعة السينية', 'λ_min = (h c) / (e V)، أقصر طول موجي يتناسب عكسياً مع فرق الجهد المعجل للإلكترونات.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'classification', 'أنواع طيف الأشعة السينية', 'طيف مستمر (أشعة الكبح، يعتمد على الجهد)، وطيف خطي مميز (ينشأ من اقتلاع إلكترونات المستويات الداخلية ويعتمد على العدد الذري للهدف).', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب أقصر طول موجي لأشعة سينية', 'احسب أقصر طول موجي لأشعة سينية متولدة في أنبوبة كولدج تعمل بفرق جهد قدره 50 ألف فولت (50 kV).', 'λ_min = (h c) / (e V)
λ_min = (6.626 × 10^-34 × 3 × 10^8) / (1.6 × 10^-19 × 50000)
λ_min = (1.988 × 10^-25) / (8.0 × 10^-15) = 2.48 × 10^-11 م = 0.0248 نانومتر.', 'تطبيق قانون دوين وهنت للعلاقة بين أقصى طاقة إلكترون وأقصر طول موجي للفوتون.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما العامل الوحيد الذي يحدد أقصر طول موجي (λ_min) في الطيف المستمر للأشعة السينية؟', '["فرق الجهد الكهربائي المطبق بين المصعد والمهبط", "نوع مادة الهدف الفلزي وعدده الذري", "درجة حرارة فتيل التسخين", "حجم أنبوبة كولدج الزجاجية"]'::jsonb, '"فرق الجهد الكهربائي المطبق بين المصعد والمهبط"'::jsonb, 'أقصر طول موجي يمثل تحول كامل طاقة حركة الإلكترون المعجل e V إلى فوتون واحد λ_min = hc/eV دون اعتماد على مادة الهدف.', 'medium', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# الأشعة السينية (الأشعة المجهولة X-rays) وطيفها

## 1. اكتشاف الأشعة السينية (1895م):
اكتشفها العالم الألماني ويلهلم رونتجن وأطلق عليها الأشعة السينية (أشعة X) لجهله بطبيعتها آنذاك، وهي موجات كهرومغناطيسية غير مرئية ذات أطوال موجية قصيرة جداً (من $0.01$ إلى $10$ نانومتر) وتردد وطاقة عاليين.

## 2. توليد الأشعة السينية (أنبوبة كولدج - Coolidge Tube):
تعتمد عملية توليد الأشعة السينية على **الظاهرة الكهروضوئية العكسية** (تحويل الطاقة الحركية للإلكترونات السريعة إلى فوتونات إشعاعية):
- يتم تسخين فتيل التنجستين لينبعث منه سيل من الإلكترونات بالتأثير الكهروحراري.
- تعجل الإلكترونات تحت فرق جهد كهربائي عالٍ جداً (عشرات الآلاف من الفولتات $10 - 100 	ext{ kV}$) نحو هدف فلزي ثقيل (عادة تنجستين أو موليبدنوم).
- عند اصطدام الإلكترونات ذات الطاقة الحركية العالية بالهدف، تتحول نسبة ضئيلة جداً (أقل من 1%) إلى أشعة سينية، بينما يتحول أكثر من 99% إلى حرارة يلزم تبريدها بالزيت أو زعانف التبريد.

## 3. طيف الأشعة السينية:
يتكون طيف الأشعة السينية من نوعين:
1. **الطيف المستمر (أشعة الكبح أو الفرملة - Bremsstrahlung):**
   - ينشأ عند اقتراب الإلكترونات المعجلة من المجال الكهربائي لأنوية ذرات الهدف، فتبطئ سرعتها وتفقد طاقتها تدريجياً على شكل فوتونات متصلة.
   - يعتمد أقصر طول موجي (أقصى تردد) فقط على فرق الجهد المطبق ($V$) ولا يعتمد على مادة الهدف:
   $$\lambda_{	ext{min}} = rac{h \cdot c}{e \cdot V}$$
2. **الطيف الخطي المميز (Characteristic Spectrum):**
   - ينشأ عندما يصطدم إلكترون معجل بإلكترون في مستوى داخلي قريب من النواة (مثل المستوى K أو L) فينتزعه خارج الذرة.
   - يهبط إلكترون من مستوى خ', 'الأشعة السينية, رونتجن, أنبوبة كولدج, أشعة الكبح, الطيف المستمر, الطيف الخطي المميز, دراسة البلورات', 1);

    -- Lesson 5: الليزر ومبدأ عمله وجهاز ليزر الياقوت
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الليزر ومبدأ عمله وجهاز ليزر الياقوت', 'أن يشرح الطالب مفهوم الليزر، الفرق بين الانبعاث التلقائي والمستحث، حالة الإسكان المعكوس، ومكونات ليزر الياقوت وخصائص أشعة الليزر.', '# الليزر ومبدأ عمله وجهاز ليزر الياقوت

## 1. مفهوم الليزر (LASER):
كلمة **LASER** اختصار للعبارة الإنجليزية:
*(Light Amplification by Stimulated Emission of Radiation)*
أي: **تضخيم الضوء بواسطة الانبعاث المستحث للإشعاع**.

## 2. الانبعاث التلقائي مقابل الانبعاث المستحث:
1. **الانبعاث التلقائي (Spontaneous Emission):**
   - يهبط الإلكترون المثار من مستوى طاقة أعلى إلى مستوى أدنى تلقائياً بعد انتهاء فترة العمر (حوالي $10^{-8}$ ثانية) دون تأثير خارجي.
   - الفوتونات الناتجة غير مترابطة ولها اتجاهات وطور عشوائي (كالضوء العادي).
2. **الانبعاث المستحث (Stimulated Emission - تنبأ به آينشتاين 1917م):**
   - يسقط فوتون خارجي طاقته مساوية تماماً لفرق الطاقة ($h
u = E_2 - E_1$) على ذرة مثارة قبل انتهاء فترة العمر للمستوى.
   - يستحث الفوتون الإلكترون على الهبوط لمستوى أدنى فيبعث فوتوناً ثانياً متطابقاً تماماً مع الفوتون الساقط في التردد والطور والاتجاه والاستقطاب، فنحصل على **فوتونين مترابطين**.

## 3. الشروط الأساسية لتوليد الليزر:
1. **حالة الإسكان المعكوس (Population Inversion):**
   أن يكون عدد الذرات في مستويات الإثارة شبه المستقرة (التي تتميز بفترة عمر طويلة نسبياً $10^{-3}$ ثانية) أكبر بكثير من عددها في المستوى الأرضي المستقر.
2. **عملية الضخ (Pumping):**
   تزويد الوسط الفعال بالطاقة (ضوئية، كهربائية، أو كيميائية) لإثارة الذرات ونقلها لحالة الإسكان المعكوس.
3. **المرنان الضوئي (Optical Resonator):**
   وعاء يحتوي الوسط الفعال ومحاط بمرآتين متوازيتين؛ إحداهما عاكسة تماماً (100%) والأخرى شبه منفذة (98-99%) لعكس الفوتونات ذهاباً وإياباً وتضخيمها بواسطة الانبعاث المستحث قبل خروج حزمة الليزر.

## 4. جهاز ليزر الياقوت (Ruby Laser):
- أول ليزر تم بناؤه عملياً بواسطة العالم ثيودور ميمان (1960م).
- **الوسط الفعال:** بلورة أسطوانية من الياقوت الصناعي المصمت ($Al_2O_3$ مطعمة بأيونات الكروم $Cr^{+3}$ بنسبة ضئيلة 0.05%).
- **مصدر الضخ:** مصباح حلزوني من الزينون الومضي يحيط بقضيب الياقوت.
- **طول موجة الليزر الناتج:** $694.3$ نانومتر (ضوء أحمر ياقوتي نقي نبضي).

## 5. الخصائص المميزة لحزمة الليزر:
1. **أحادي الطول الموجي (نقاء طيفي فائق):** ضوء بلون واحد وتردد واحد محدد.
2. **التوازي الشديد وعدم الانفراج:** تسير الحزمة لمسافات شاسعة (كالقمر) دون أن تتشتت أو يتسع قطرها.
3. **الترابط الزماني والمكاني:** الفوتونات جميعها تتذبذب بنفس الطور والاتجاه.
4. **الشدة والسطوع العالي:** تتركز الطاقة في بقعة متناهية الصغر.', 5, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'definition', 'الانبعاث المستحث', 'هبوط ذرة مثارة بفعل فوتون ساقط مساوٍ لفرق الطاقة، مطلقة فوتوناً ثانياً متطابقاً تماماً معه في التردد والطور والاتجاه.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'concept', 'الإسكان المعكوس', 'حالة يكون فيها عدد الذرات في مستويات الطاقة العليا شبه المستقرة أكبر من عدد الذرات في المستويات الأدنى.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'علل: تتطابق فوتونات الليزر في الطور والاتجاه', 'علل: تتميز فوتونات شعاع الليزر بكونها مترابطة تماماً زمانياً ومكانياً؟', 'لأنها تنشأ جميعاً عن طريق الانبعاث المستحث من فوتون أصلي يحفز انبعاث فوتونات متماثلة معه في التردد والطور والاتجاه، وتتضخم بالانعكاس في المرنان الضوئي.', 'خاصية الانبعاث المستحث التي تكرر خصائص الفوتون الأصلي بالضبط.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما الحالة الضرورية واللازمة التي يجب أن يصل إليها الوسط الفعال لكي ينبعث شعاع الليزر؟', '["الإسكان المعكوس", "التأين الكلي للغاز", "الوصول لدرجة الصفر المطلق", "التبريد الفائق دون تجمد"]'::jsonb, '"الإسكان المعكوس"'::jsonb, 'يشترط وجود أغلبية الذرات في مستويات شبه مستقرة (الإسكان المعكوس) لضمان تفوق الانبعاث المستحث على الامتصاص وتوليد الليزر.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# الليزر ومبدأ عمله وجهاز ليزر الياقوت

## 1. مفهوم الليزر (LASER):
كلمة **LASER** اختصار للعبارة الإنجليزية:
*(Light Amplification by Stimulated Emission of Radiation)*
أي: **تضخيم الضوء بواسطة الانبعاث المستحث للإشعاع**.

## 2. الانبعاث التلقائي مقابل الانبعاث المستحث:
1. **الانبعاث التلقائي (Spontaneous Emission):**
   - يهبط الإلكترون المثار من مستوى طاقة أعلى إلى مستوى أدنى تلقائياً بعد انتهاء فترة العمر (حوالي $10^{-8}$ ثانية) دون تأثير خارجي.
   - الفوتونات الناتجة غير مترابطة ولها اتجاهات وطور عشوائي (كالضوء العادي).
2. **الانبعاث المستحث (Stimulated Emission - تنبأ به آينشتاين 1917م):**
   - يسقط فوتون خارجي طاقته مساوية تماماً لفرق الطاقة ($h
u = E_2 - E_1$) على ذرة مثارة قبل انتهاء فترة العمر للمستوى.
   - يستحث الفوتون الإلكترون على الهبوط لمستوى أدنى فيبعث فوتوناً ثانياً متطابقاً تماماً مع الفوتون الساقط في التردد والطور والاتجاه والاستقطاب، فنحصل على **فوتونين مترابطين**.

## 3. الشروط الأساسية لتوليد الليزر:
1. **حالة الإسكان المعكوس (Population Inversion):**
   أن يكون عدد الذرات في مستويات الإثارة شبه المستقرة (التي تتميز بفترة عمر طويلة نسبياً $10^{-3}$ ثانية) أكبر بكثير من عددها في المستوى الأرضي المستقر.
2. **عملية الضخ (Pumping):**
   تزويد الوسط الفعال بالطاقة (ضوئية، كهربائية، أو كيميائية) لإثارة الذرات ونقلها لحالة الإسكان المعكوس.
3. **المرنان الضوئي (Optical Resonator):**
   وعاء يحتوي الوسط الفعال ومحاط بمرآتين متوازيتين؛ إحداهما عاكسة تماماً (100%) والأخرى شبه منفذة (98-99%) لعكس الفوتونات ذهاباً وإياباً وتضخيمها بواسطة الانبعاث المستحث قبل خروج حز', 'الليزر, الانبعاث المستحث, الإسكان المعكوس, ليزر الياقوت, ثيودور ميمان, المرنان الضوئي, الترابط الضوئي', 1);

    -- Unit 7: الوحدة السابعة: الفيزياء النووية
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part2_id, 'الوحدة السابعة: الفيزياء النووية', 'تركيب النواة والقوى النووية، النشاط الإشعاعي الطبيعي وأشعة (ألفا، بيتا، جاما)، قانون التحلل وعمر النصف، طاقة الربط النووي ونقص الكتلة، والانشطار والاندماج النووي والمفاعلات.', 7, true)
    RETURNING id INTO v_unit_id;

    -- Lesson 1: تركيب النواة وخصائصها والقوى النووية
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'تركيب النواة وخصائصها والقوى النووية', 'أن يوضح الطالب مكونات النواة، والعدد الذري والكتلي، والنظائر، والقوى النووية القوية وكثافة المادة النووية.', '# تركيب النواة وخصائصها والقوى النووية

## 1. مكونات النواة:
تتكون النواة من نوعين من الجسيمات تسمى مجتمعة **النوكليونات (Nucleons)**:
1. **البروتونات ($p$):** جسيمات موجبة الشحنة ($q = +e = 1.6 	imes 10^{-19} 	ext{ C}$)، كتلتها $m_p = 1.007276 	ext{ u}$.
2. **النيوترونات ($n$):** جسيمات متعادلة كهربائياً اكتشفها تشادويك (1932م)، كتلتها تفوق كتلة البروتون بقليل $m_n = 1.008665 	ext{ u}$.

## 2. أعداد تمييز النواة:
لأي عنصر كيميائي نرمز للنواة بالرمز $_Z^A X$:
- **العدد الذري ($Z$):** عدد البروتونات الموجبة داخل النواة، ويحدد هوية العنصر وموقعه في الجدول الدوري.
- **عدد النيوترونات ($N$):** $N = A - Z$.
- **العدد الكتلي ($A$):** مجموع عدد البروتونات والنيوترونات داخل النواة ($A = Z + N$).
- **النظائر (Isotopes):** ذرات لنفس العنصر تتفق في العدد الذري ($Z$) وتختلف في العدد الكتلي ($A$) لاختلاف عدد النيوترونات داخل أنويتها (مثل نظائر الهيدروجين: البروتيوم $_1^1 H$، الديتريوم $_1^2 H$، والتريتيوم $_1^3 H$).

## 3. أبعاد النواة وكثافتها:
- تُقاس أبعاد النواة بوحدة الفيرمي (الفمتومتر: $1 	ext{ fm} = 10^{-15} 	ext{ m}$).
- نصف قطر النواة الكروية التقريبي:
$$R = R_0 \cdot A^{1/3}$$
حيث $R_0 pprox 1.2 	imes 10^{-15} 	ext{ m} = 1.2 	ext{ fm}$.
- كثافة المادة النووية هائلة جداً وتعتبر ثابتة لجميع الأنوية وتساوي تقريباً $2 	imes 10^{17} 	ext{ kg/m}^3$ (الملعقة الواحدة من مادة النواة تزن مليارات الأطنان).

## 4. القوى النووية القوية (Nuclear Forces):
هي القوى المسؤولة عن ربط وتماسك مكونات النواة والتغلب على قوى التنافر الكولومية الكهربائية الهائلة بين البروتونات الموجبة.
**خصائص القوى النووية:**
1. أقوى قوى معروفة في الطبيعة داخل مداها.
2. قوى ذات **مدى قصير جداً** لا يتجاوز أبعاد النواة (حوالي $10^{-15}$ م).
3. **لا تعتمد على الشحنة الكهربائية:** فالقوة النووية بين ($p-p$) تساوي القوة بين ($p-n$) وتساوي القوة بين ($n-n$).
4. قوى تشبع: كل نوكليون يتجاذب فقط مع عدد محدود من النوكليونات المجاورة له مباشرة.', 1, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'definition', 'القوة النووية القوية', 'قوة تجاذب هائلة ذات مدى قصير جداً تربط النوكليونات ببعضها داخل النواة وتتغلب على التنافر الكهروستاتيكي دون اعتماد على الشحنة.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'law', 'نصف قطر النواة', 'R = R0 · A^(1/3)، حيث R0 ≈ 1.2 فيرمي و A هو العدد الكتلي للنواة.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب عدد النيوترونات لنواة اليورانيوم', 'كم عدد البروتونات والنيوترونات في نواة اليورانيوم 238 (U-238) علماً بأن عددها الذري Z = 92؟', 'عدد البروتونات Z = 92.
عدد النيوترونات N = A - Z = 238 - 92 = 146 نيوتروناً.', 'تطبيق العلاقة الأساسية N = A - Z.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هي الميزة الأساسية للقوى النووية القوية التي تحافظ على استقرار النواة؟', '["قوى تجاذب هائلة المدى وقصيرة المدى لا تعتمد على الشحنة الكهربائية", "قوى تنافر كهرومغناطيسية تتناسب طردياً مع مربع المسافة", "قوى جذب تثاقلية تنشأ فقط بين الجسيمات المشحونة", "قوى تعتمد اعتماداً كلياً على شحنة البروتونات فقط"]'::jsonb, '"قوى تجاذب هائلة المدى وقصيرة المدى لا تعتمد على الشحنة الكهربائية"'::jsonb, 'القوة النووية قوية جداً وقصيرة المدى وتؤثر بالتساوي بين البروتونات والنيوترونات بغض النظر عن الشحنة.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# تركيب النواة وخصائصها والقوى النووية

## 1. مكونات النواة:
تتكون النواة من نوعين من الجسيمات تسمى مجتمعة **النوكليونات (Nucleons)**:
1. **البروتونات ($p$):** جسيمات موجبة الشحنة ($q = +e = 1.6 	imes 10^{-19} 	ext{ C}$)، كتلتها $m_p = 1.007276 	ext{ u}$.
2. **النيوترونات ($n$):** جسيمات متعادلة كهربائياً اكتشفها تشادويك (1932م)، كتلتها تفوق كتلة البروتون بقليل $m_n = 1.008665 	ext{ u}$.

## 2. أعداد تمييز النواة:
لأي عنصر كيميائي نرمز للنواة بالرمز $_Z^A X$:
- **العدد الذري ($Z$):** عدد البروتونات الموجبة داخل النواة، ويحدد هوية العنصر وموقعه في الجدول الدوري.
- **عدد النيوترونات ($N$):** $N = A - Z$.
- **العدد الكتلي ($A$):** مجموع عدد البروتونات والنيوترونات داخل النواة ($A = Z + N$).
- **النظائر (Isotopes):** ذرات لنفس العنصر تتفق في العدد الذري ($Z$) وتختلف في العدد الكتلي ($A$) لاختلاف عدد النيوترونات داخل أنويتها (مثل نظائر الهيدروجين: البروتيوم $_1^1 H$، الديتريوم $_1^2 H$، والتريتيوم $_1^3 H$).

## 3. أبعاد النواة وكثافتها:
- تُقاس أبعاد النواة بوحدة الفيرمي (الفمتومتر: $1 	ext{ fm} = 10^{-15} 	ext{ m}$).
- نصف قطر النواة الكروية التقريبي:
$$R = R_0 \cdot A^{1/3}$$
حيث $R_0 pprox 1.2 	imes 10^{-15} 	ext{ m} = 1.2 	ext{ fm}$.
- كثافة المادة النووية هائلة جداً وتعتبر ثابتة لجميع الأنوية وتساوي تقريباً $2 	imes 10^{17} 	ext{ kg/m}^3$ (الملعقة الواحدة من مادة النواة تزن مليارات الأطنان).

## 4. القوى النووية القوية (Nuclear Forces):
هي القوى المسؤولة عن ربط وتماسك مكونات النواة والتغلب على قوى التنافر الكولومية الكهربائية الهائلة بين البروتونات الموجبة.
**خصائص القوى ال', 'الفيزياء النووية, النواة, البروتون, النيوترون, النظائر, القوى النووية القوية, كثافة النواة', 1);

    -- Lesson 2: النشاط الإشعاعي الطبيعي وأشعة (ألفا، بيتا، جاما)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'النشاط الإشعاعي الطبيعي وأشعة (ألفا، بيتا، جاما)', 'أن يقارن الطالب بين أشعة ألفا وبيتا وجاما من حيث الطبيعة والشحنة وقدرة التأين والنفاذ وتأثيرها بالمجالين الكهربائي والمغناطيسي.', '# النشاط الإشعاعي الطبيعي وأشعة (ألفا، بيتا، جاما)

## 1. ظاهرة النشاط الإشعاعي الطبيعي:
- اكتشفها العالم هنري بيكريل (1896م) صدفة عند تأثر ألواح التصوير بأملاح اليورانيوم، ثم طورها بيير وماري كوري باكتشاف الراديوم والبولونيوم.
- **التعريف:** تفكك تلقائي لبعض الأنوية غير المستقرة (ذات العدد الذري $Z > 82$) للوصول إلى حالة الاستقرار، مصحوباً بانبعاث إشعاعات نووية تلقائية.

## 2. مقارنة شاملة بين الإشعاعات النووية الثلاثة:

| وجه المقارنة | جسيمات ألفا ($lpha$) | جسيمات بيتا ($eta^-$) | أشعة جاما ($\gamma$) |
| :--- | :--- | :--- | :--- |
| **الطبيعة** | أنوية ذرات الهيليوم ($_{2}^{4}	ext{He}$) | إلكترونات نووية سريعة ($_{-1}^{0}e$) | موجات كهرومغناطيسية فوتونية |
| **الشحنة** | موجبة ($+2e$) | سالبة ($-1e$) | متعادلة (شحنتها صفر) |
| **الكتلة** | كبيرة ($4 	ext{ u}$) | صغيرة جداً ($1/1840 	ext{ u}$) | ليس لها كتلة سكونية |
| **السرعة** | بطيئة نسبياً ($0.05 - 0.1 \ c$) | عالية جداً (تصل إلى $0.99 \ c$) | تسير بسرعة الضوء ($c = 3 	imes 10^8 	ext{ m/s}$) |
| **القدرة على التأين** | **عالية جداً** لكبر كتلتها وشحنتها | متوسطة | **ضعيفة جداً** |
| **القدرة على النفاذ** | **ضعيفة جداً** (توقفها ورقة كراسة) | متوسطة (تخترق الورق وتوقفها صفيحة ألومنيوم بضعة ملم) | **فائقة النفاذ** (تحتاج لكتل سميكة من الرصاص أو الخرسانة) |
| **الانحراف بالمجالات** | تنحرف نحو القطب السالب انحرافاً طفيفاً | تنحرف نحو القطب الموجب انحرافاً كبيراً لخفة كتلتها | **لا تنحرف مطلقاً** لعدم حملها شحنة كهربائية |

## 3. معادلات الانحلال الإشعاعي:
1. **انحلال ألفا:** يقل العدد الذري بمقدار 2 والكتلي بمقدار 4:
   $$_{Z}^{A} X \longrightarrow _{Z-2}^{A-4} Y + _{2}^{4}	ext{He}$$
2. **انحلال بيتا السالبة:** ينشأ من تحلل نيوترون داخل النواة إلى بروتون وإلكترون ونقيض النيوترينو، فيزيد العدد الذري بمقدار 1 ويبقى العدد الكتلي ثابتاً:
   $$_{Z}^{A} X \longrightarrow _{Z+1}^{A} Y + _{-1}^{0}e + ar{
u}$$
3. **انبعاث جاما:** تتخلص النواة المثارة من طاقتها الزائدة دون أي تغيير في $Z$ أو $A$:
   $$_{Z}^{A} X^* \longrightarrow _{Z}^{A} X + \gamma$$', 2, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'comparison', 'مقارنة ألفا وبيتا وجاما', 'ألفا (تأين عالي، نفاذية ضعيفة، موجبة)، بيتا (تأين متوسط، نفاذية متوسطة، سالبة)، جاما (تأين ضعيف، نفاذية هائلة، متعادلة).', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'law', 'قواعد حفظ الانحلال النووي', 'في كل تحلل نووي، يظل مجموع الأعداد الذرية ومجموع الأعداد الكتلية محفوظاً تماماً قبل وبعد التحلل.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تحديد النواة الناتجة عن انحلال ألفا', 'انحلت نواة اليورانيوم 238 (U-238 ذري 92) بانبعاث جسيم ألفا. ما هو العدد الذري والكتلي للنواة الوليدة (الثوريوم Th)؟', 'Z_الناتج = 92 - 2 = 90.
A_الناتج = 238 - 4 = 234.
إذن النواة الناتجة هي الثوريوم 234 (Th-234).', 'تطبيق قاعدة انحلال ألفا بانقاص 2 من Z و 4 من A.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'عند انبعاث جسيم بيتا السالب من نواة مشعة، ماذا يحدث للعدد الكتلي والعدد الذري للنواة؟', '["يزداد العدد الذري بمقدار 1 ويبقى العدد الكتلي ثابتاً", "يقل العدد الذري بمقدار 1 ويقل العدد الكتلي بمقدار 1", "يقل العدد الذري بمقدار 2 ويقل العدد الكتلي بمقدار 4", "يبقى كلاهما ثابتاً دون أي تغير"]'::jsonb, '"يزداد العدد الذري بمقدار 1 ويبقى العدد الكتلي ثابتاً"'::jsonb, 'انحلال بيتا السالب يحول نيوتروناً إلى بروتون في النواة فيزداد Z بواحد ويبقى مجموع النوكليونات A دون تغيير.', 'medium', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# النشاط الإشعاعي الطبيعي وأشعة (ألفا، بيتا، جاما)

## 1. ظاهرة النشاط الإشعاعي الطبيعي:
- اكتشفها العالم هنري بيكريل (1896م) صدفة عند تأثر ألواح التصوير بأملاح اليورانيوم، ثم طورها بيير وماري كوري باكتشاف الراديوم والبولونيوم.
- **التعريف:** تفكك تلقائي لبعض الأنوية غير المستقرة (ذات العدد الذري $Z > 82$) للوصول إلى حالة الاستقرار، مصحوباً بانبعاث إشعاعات نووية تلقائية.

## 2. مقارنة شاملة بين الإشعاعات النووية الثلاثة:

| وجه المقارنة | جسيمات ألفا ($lpha$) | جسيمات بيتا ($eta^-$) | أشعة جاما ($\gamma$) |
| :--- | :--- | :--- | :--- |
| **الطبيعة** | أنوية ذرات الهيليوم ($_{2}^{4}	ext{He}$) | إلكترونات نووية سريعة ($_{-1}^{0}e$) | موجات كهرومغناطيسية فوتونية |
| **الشحنة** | موجبة ($+2e$) | سالبة ($-1e$) | متعادلة (شحنتها صفر) |
| **الكتلة** | كبيرة ($4 	ext{ u}$) | صغيرة جداً ($1/1840 	ext{ u}$) | ليس لها كتلة سكونية |
| **السرعة** | بطيئة نسبياً ($0.05 - 0.1 \ c$) | عالية جداً (تصل إلى $0.99 \ c$) | تسير بسرعة الضوء ($c = 3 	imes 10^8 	ext{ m/s}$) |
| **القدرة على التأين** | **عالية جداً** لكبر كتلتها وشحنتها | متوسطة | **ضعيفة جداً** |
| **القدرة على النفاذ** | **ضعيفة جداً** (توقفها ورقة كراسة) | متوسطة (تخترق الورق وتوقفها صفيحة ألومنيوم بضعة ملم) | **فائقة النفاذ** (تحتاج لكتل سميكة من الرصاص أو الخرسانة) |
| **الانحراف بالمجالات** | تنحرف نحو القطب السالب انحرافاً طفيفاً | تنحرف نحو القطب الموجب انحرافاً كبيراً لخفة كتلتها | **لا تنحرف مطلقاً** لعدم حملها شحنة كهربائية |

## 3. معادلات الانحلال الإشعاعي:
1. **انحلال ألفا:** يقل العدد الذري بمقدار 2 والكتلي بمقدار 4', 'النشاط الإشعاعي, أشعة ألفا, جسيمات بيتا, أشعة جاما, بيكريل, التأين, النفاذية, انحلال النواة', 1);

    -- Lesson 3: قانون التحلل الإشعاعي وعمر النصف
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'قانون التحلل الإشعاعي وعمر النصف', 'أن يستنتج الطالب قانون التحلل الإشعاعي الأسي، وثابت التحلل، ومفهوم فترة عمر النصف وتطبيقاتها في التاريخ بالكربون المشع.', '# قانون التحلل الإشعاعي وعمر النصف

## 1. معدل التحلل الإشعاعي وقانون التحلل:
- التحلل الإشعاعي عملية عشوائية إحصائية بحتة لا تتأثر بالظروف الفيزيائية كالحرارة والضغط.
- يتناسب معدل تحلل الأنوية المشعة ($-rac{\Delta N}{\Delta t}$) طردياً مع عدد الأنوية المشعة المتبقية ($N$) في اللحظة الزمنية:
$$rac{\Delta N}{\Delta t} = -\lambda \cdot N$$
حيث $\lambda$ هو **ثابت التحلل الإشعاعي** (يقاس بوحدة $	ext{s}^{-1}$)، ويمثل النسبة من الأنوية التي تتحلل في وحدة الزمن.

- **الصيغة الأسية لقانون التحلل:**
$$N(t) = N_0 \cdot e^{-\lambda \cdot t}$$
حيث:
- $N_0$: عدد الأنوية المشعة الأصلية عند الزمن $t = 0$.
- $N(t)$: عدد الأنوية المشعة غير المتحللة (المتبقية) بعد زمن $t$.

## 2. فترة عمر النصف ($T_{1/2}$ - Half-life):
- **التعريف:** الزمن اللازم لتحلل نصف عدد الأنوية المشعة الموجودة في العينة في بداية الفترة.
- بتعويض $N = rac{N_0}{2}$ في قانون التحلل:
$$rac{N_0}{2} = N_0 \cdot e^{-\lambda \cdot T_{1/2}} \implies e^{\lambda \cdot T_{1/2}} = 2$$
$$T_{1/2} = rac{\ln 2}{\lambda} pprox rac{0.693}{\lambda}$$
- الكتلة أو الأنوية المتبقية بعد مرور عدد $n$ من فترات عمر النصف:
$$N = N_0 \left(rac{1}{2}ight)^n$$
حيث $n = rac{t}{T_{1/2}}$ (عدد فترات عمر النصف المنقضية).

## 3. التطبيقات الهامة لعمر النصف:
- **التأريخ بالكربون المشع (Carbon-14 Dating):** عمر نصف كربون-14 هو $5730$ سنة، ويستخدم لتقدير أعمار الحفريات والآثار العضوية القديمة.
- **الطب النووي:** اختيار نظائر مشعة ذات عمر نصف قصير (ساعات أو أيام) مثل التكنيشيوم-99 للتشخيص حتى لا تبقى الإشعاعات في جسم المريض طويلاً.', 3, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'law', 'علاقة عمر النصف بثابت التحلل', 'T_1/2 = 0.693 / λ، فترة عمر النصف تتناسب عكسياً مع ثابت التحلل ولا تعتمد على الكمية الأولية للمادة المشعة.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'law', 'حساب الكمية المتبقية بعد عمر النصف', 'N = N0 (1/2)^n، حيث n = t / T_1/2 يمثل عدد فترات عمر النصف المنقضية.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب الكتلة المتبقية بعد فترات عمر نصف', 'عينة مشعة كتلتها الابتدائية 80 جراماً وفترة عمر النصف لها 5 أيام. كم يتبقى من العينة غير متحلل بعد مرور 15 يوماً؟', 'عدد فترات عمر النصف n = t / T_1/2 = 15 / 5 = 3 فترات.
الكتلة المتبقية m = m0 × (1/2)^3 = 80 × (1/8) = 10 جرامات.', 'كل فترة عمر نصف تقسم الكمية المتبقية على 2 (80 -> 40 -> 20 -> 10).', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'إذا كان ثابت التحلل الإشعاعي لعنصر ما يساوي 0.0693 يوم^-1، فما هي فترة عمر النصف لهذا العنصر بالأيام؟', '["10 أيام", "5 أيام", "100 يوم", "0.1 يوم"]'::jsonb, '"10 أيام"'::jsonb, 'T_1/2 = 0.693 / λ = 0.693 / 0.0693 = 10 أيام.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# قانون التحلل الإشعاعي وعمر النصف

## 1. معدل التحلل الإشعاعي وقانون التحلل:
- التحلل الإشعاعي عملية عشوائية إحصائية بحتة لا تتأثر بالظروف الفيزيائية كالحرارة والضغط.
- يتناسب معدل تحلل الأنوية المشعة ($-rac{\Delta N}{\Delta t}$) طردياً مع عدد الأنوية المشعة المتبقية ($N$) في اللحظة الزمنية:
$$rac{\Delta N}{\Delta t} = -\lambda \cdot N$$
حيث $\lambda$ هو **ثابت التحلل الإشعاعي** (يقاس بوحدة $	ext{s}^{-1}$)، ويمثل النسبة من الأنوية التي تتحلل في وحدة الزمن.

- **الصيغة الأسية لقانون التحلل:**
$$N(t) = N_0 \cdot e^{-\lambda \cdot t}$$
حيث:
- $N_0$: عدد الأنوية المشعة الأصلية عند الزمن $t = 0$.
- $N(t)$: عدد الأنوية المشعة غير المتحللة (المتبقية) بعد زمن $t$.

## 2. فترة عمر النصف ($T_{1/2}$ - Half-life):
- **التعريف:** الزمن اللازم لتحلل نصف عدد الأنوية المشعة الموجودة في العينة في بداية الفترة.
- بتعويض $N = rac{N_0}{2}$ في قانون التحلل:
$$rac{N_0}{2} = N_0 \cdot e^{-\lambda \cdot T_{1/2}} \implies e^{\lambda \cdot T_{1/2}} = 2$$
$$T_{1/2} = rac{\ln 2}{\lambda} pprox rac{0.693}{\lambda}$$
- الكتلة أو الأنوية المتبقية بعد مرور عدد $n$ من فترات عمر النصف:
$$N = N_0 \left(rac{1}{2}ight)^n$$
حيث $n = rac{t}{T_{1/2}}$ (عدد فترات عمر النصف المنقضية).

## 3. التطبيقات الهامة لعمر النصف:
- **التأريخ بالكربون المشع (Carbon-14 Dating):** عمر نصف كربون-14 هو $5730$ سنة، ويستخدم لتقدير أعمار الحفريات والآثار العضوية القديمة.
- **الطب النووي:** اختيار نظائر مشعة ذات عمر نصف قصير (ساعات أو أيام) مثل التكنيشيوم-99 للتشخيص حتى لا تبقى الإشعاعات في جسم المريض طويلاً.', 'قانون التحلل, عمر النصف, ثابت التحلل, النشاطية الإشعاعية, الكربون-14, التاريخ الإشعاعي', 1);

    -- Lesson 4: طاقة الربط النووي ونقص الكتلة
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'طاقة الربط النووي ونقص الكتلة', 'أن يحسب الطالب نقص الكتلة في النواة، وطاقة الربط النووي الكلية، وطاقة الربط لكل نوكليون وعلاقتها باستقرار النواة.', '# طاقة الربط النووي ونقص الكتلة

## 1. معادلة آينشتاين لتكافؤ الكتلة والطاقة (1905م):
أثبت ألبرت آينشتاين أن الكتلة شكل مكثف من أشكال الطاقة، وتتحول الكتلة إلى طاقة وفق المعادلة الشهيرة:
$$E = m \cdot c^2$$
- عند قياس الكتلة بوحدة الكتل الذرية ($1 	ext{ u} = 1.6605 	imes 10^{-27} 	ext{ kg}$):
  فإن الطاقة المكافئة لوحدة كتل ذرية واحدة ($1 	ext{ u}$) في الفيزياء النووية تساوي:
  $$E = 931.5 	ext{ MeV}$$
  (حيث $1 	ext{ MeV} = 1.6 	imes 10^{-13} 	ext{ J}$).

## 2. نقص الكتلة (Mass Defect - $\Delta m$):
- أثبتت القياسات الدقيقة أن **كتلة النواة المترابطة الفعلية ($M_{	ext{nucleus}}$) دائماً أقل من مجموع كتل مكوناتها وهي منفردة حرة**.
- يُعرف هذا الفرق بنقص الكتلة ($\Delta m$):
$$\Delta m = \left[ Z \cdot m_p + (A - Z) \cdot m_n ight] - M_{	ext{nucleus}}$$

## 3. طاقة الربط النووي (Nuclear Binding Energy - $E_b$):
- هي الطاقة المتحررة عند تجميع مكونات النواة (بروتونات ونيوترونات) من اللانهاية لتكوين النواة، أو هي الطاقة اللازمة لتفكيك النواة تماماً إلى مكوناتها الحرة:
$$E_b = \Delta m \cdot c^2 = \Delta m (	ext{u}) 	imes 931.5 	ext{ MeV}$$

## 4. طاقة الربط النووي لكل نوكليون واستقرار الأنوية:
- **معيار استقرار النواة:** هو متوسط طاقة الربط لكل نوكليون:
$$	ext{طاقة الربط لكل نوكليون} = rac{E_b}{A}$$
- الأنوية الأكثر استقراراً في الطبيعة هي الأنوية المتوسطة (التي يتراوح عددها الكتلي $A$ بين $50$ و $80$)، وتصل أقصى قيمة استقرار عند نواة الحديد-56 ($_{26}^{56}	ext{Fe}$) بقيمة حوالي $8.8 	ext{ MeV/nucleon}$.
- الأنوية الخفيفة جداً تسعى للاندماج (Fusion) لتكوين أنوية أثقل أكثر استقراراً.
- الأنوية الثقيلة جداً (مثل اليورانيوم) طاقة ربطها لكل نوكليون أقل (حوالي $7.6 	ext{ MeV}$)، وتسعى للانشطار (Fission) لتكوين أنوية متوسطة أكثر استقراراً.', 4, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'law', 'طاقة الربط النووي', 'Eb = Δm × 931.5 MeV، حيث نقص الكتلة Δm يمثل الفرق بين كتلة مكونات النواة حرة وكتلة النواة الفعلية.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'concept', 'مقياس استقرار النواة', 'طاقة الربط النووي لكل نوكليون (Eb/A) هي المقياس الحقيقي لمدى استقرار النواة وتماسكها، وتبلغ ذروتها في الحديد-56.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب طاقة الربط النووي لنواة الديتريوم', 'إذا كان نقص الكتلة لنواة الديتريوم (H-2) هو 0.002388 u، فاحسب طاقة الربط النووي لها بوحدة MeV وطاقة الربط لكل نوكليون.', 'Eb = Δm × 931.5 = 0.002388 × 931.5 = 2.224 MeV.
طاقة الربط لكل نوكليون = Eb / A = 2.224 / 2 = 1.112 MeV/نوكليون.', 'ضرب نقص الكتلة في 931.5 لحساب الطاقة الإجمالية، ثم القسمة على A=2.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما النواة التي تمتلك أعلى طاقة ربط نووي لكل نوكليون وتعتبر الأكثر استقراراً في الطبيعة؟', '["الحديد-56 (Fe-56)", "اليورانيوم-235 (U-235)", "الهيليوم-4 (He-4)", "الرصاص-208 (Pb-208)"]'::jsonb, '"الحديد-56 (Fe-56)"'::jsonb, 'تمتلك نواة الحديد-56 أعلى قيمة لطاقة الربط لكل نوكليون (حوالي 8.8 MeV)، مما يجعلها أشد الأنوية استقراراً.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# طاقة الربط النووي ونقص الكتلة

## 1. معادلة آينشتاين لتكافؤ الكتلة والطاقة (1905م):
أثبت ألبرت آينشتاين أن الكتلة شكل مكثف من أشكال الطاقة، وتتحول الكتلة إلى طاقة وفق المعادلة الشهيرة:
$$E = m \cdot c^2$$
- عند قياس الكتلة بوحدة الكتل الذرية ($1 	ext{ u} = 1.6605 	imes 10^{-27} 	ext{ kg}$):
  فإن الطاقة المكافئة لوحدة كتل ذرية واحدة ($1 	ext{ u}$) في الفيزياء النووية تساوي:
  $$E = 931.5 	ext{ MeV}$$
  (حيث $1 	ext{ MeV} = 1.6 	imes 10^{-13} 	ext{ J}$).

## 2. نقص الكتلة (Mass Defect - $\Delta m$):
- أثبتت القياسات الدقيقة أن **كتلة النواة المترابطة الفعلية ($M_{	ext{nucleus}}$) دائماً أقل من مجموع كتل مكوناتها وهي منفردة حرة**.
- يُعرف هذا الفرق بنقص الكتلة ($\Delta m$):
$$\Delta m = \left[ Z \cdot m_p + (A - Z) \cdot m_n ight] - M_{	ext{nucleus}}$$

## 3. طاقة الربط النووي (Nuclear Binding Energy - $E_b$):
- هي الطاقة المتحررة عند تجميع مكونات النواة (بروتونات ونيوترونات) من اللانهاية لتكوين النواة، أو هي الطاقة اللازمة لتفكيك النواة تماماً إلى مكوناتها الحرة:
$$E_b = \Delta m \cdot c^2 = \Delta m (	ext{u}) 	imes 931.5 	ext{ MeV}$$

## 4. طاقة الربط النووي لكل نوكليون واستقرار الأنوية:
- **معيار استقرار النواة:** هو متوسط طاقة الربط لكل نوكليون:
$$	ext{طاقة الربط لكل نوكليون} = rac{E_b}{A}$$
- الأنوية الأكثر استقراراً في الطبيعة هي الأنوية المتوسطة (التي يتراوح عددها الكتلي $A$ بين $50$ و $80$)، وتصل أقصى قيمة استقرار عند نواة الحديد-56 ($_{26}^{56}	ext{Fe}$) بقيمة حوالي $8.8 	ext{ MeV/nucleon}$.
- الأنوية الخفيفة جداً تسعى للاندماج (Fusion) لتكوين أنوية أثقل أكثر استقر', 'طاقة الربط النووي, نقص الكتلة, تكافؤ الكتلة والطاقة, آينشتاين, الحديد-56, استقرار النواة', 1);

    -- Lesson 5: التفاعلات النووية: الانشطار النووي والتفاعل المتسلسل
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'التفاعلات النووية: الانشطار النووي والتفاعل المتسلسل', 'أن يشرح الطالب التفاعل النووي الصناعي، وقوانين حفظ التفاعل، والانشطار النووي لليورانيوم، والتفاعل المتسلسل والكتلة الحرجة.', '# التفاعلات النووية: الانشطار النووي والتفاعل المتسلسل

## 1. التفاعل النووي وقوانين الحفظ:
التفاعل النووي هو تغير في تركيب النواة نتيجة قذفها بجسيم نووي ذي طاقة مناسبة (بروتون، نيوترون، جسيم ألفا، أو أشعة جاما):
$$a + X \longrightarrow Y + b + Q$$
**قوانين الحفظ المطبقة في كل تفاعل نووي:**
1. حفظ العدد الذري (الشحنة الكهربائية): $\sum Z_{	ext{متفاعلات}} = \sum Z_{	ext{نواتج}}$.
2. حفظ العدد الكتلي (عدد النوكليونات): $\sum A_{	ext{متفاعلات}} = \sum A_{	ext{نواتج}}$.
3. حفظ كمية التحرك الخطي والزاوي.
4. حفظ الكتلة والطاقة الكلية ($Q = [\sum m_{	ext{متفاعلات}} - \sum m_{	ext{نواتج}}] 	imes 931.5 	ext{ MeV}$).

## 2. الانشطار النووي (Nuclear Fission):
- اكتشفه هان وشتر اسمان (1939م).
- **التعريف:** انقسام نواة ثقيلة غير مستقرة (مثل اليورانيوم-235 أو البلوتونيوم-239) عند قذفها بنيوترون بطيء (حراري) إلى نواتين متوسطتي الكتلة، مع انبعاث نيوترونات سريعة وطاقة هائلة.
- **مثال لمعادلة انشطار اليورانيوم-235:**
$$_{0}^{1}n + _{92}^{235}U \longrightarrow [_{92}^{236}U^*] \longrightarrow _{56}^{141}Ba + _{36}^{92}Kr + 3 _{0}^{1}n + 200 	ext{ MeV}$$
- الطاقة المنبعثة من انشطار نواة واحدة حوالي $200 	ext{ MeV}$ (تتحرر من تحول نقص الكتلة بين المتفاعلات والنواتج إلى طاقة).

## 3. التفاعل المتسلسل (Chain Reaction):
- النيوترونات الناتجة عن انشطار النواة الأولى تصطدم بأنوية يورانيوم-235 أخرى فتحدث انشطارات جديدة تؤدي بدورها إلى إنتاج نيوترونات إضافية وهكذا، مما يؤدي إلى تضاعف الانشطارات في زمن بالغ القصر.
- **الكتلة الحرجة (Critical Mass):**
  أقل كتلة من المادة الانشطارية (اليورانيوم-235 أو البلوتونيوم) تكفي لضمان استمرار التفاعل المتسلسل بمعدل ثابت دون أن تتسرب النيوترونات إلى الخارج دون إحداث انشطارات.
- إذا كانت الكتلة أقل من الكتلة الحرجة تتسرب معظم النيوترونات ويتوقف التفاعل.
- إذا تجاوزت الكتلة الحرجة بشكل غير محكوم يحدث انفجار هائل (مبدأ القنبلة الذرية)، أما إذا تم التحكم به فيستخدم لإنتاج الطاقة السلمية في المفاعلات.', 5, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'definition', 'الانشطار النووي', 'انقسام نواة ثقيلة عند اصطدامها بنيوترون بطيء إلى نواتين متوسطتي الكتلة مع تحرر نيوترونات وطاقة تعادل 200 MeV لكل نواة.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'concept', 'الكتلة الحرجة', 'الحد الأدنى من المادة الانشطارية اللازم للحفاظ على استمرار التفاعل النووي المتسلسل دون تسرب النيوترونات خارج المادة.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'موازنة معادلة انشطار نووي', 'أكمل معادلة الانشطار النووي التالية بإيجاد العدد الذري والكتلي لنواة الكريبتون (Kr):
1 n 0 + 235 U 92 -> 141 Ba 56 + A Kr Z + 3 (1 n 0)', 'مجموع الأعداد الذرية: 0 + 92 = 56 + Z + 0 => Z = 92 - 56 = 36.
مجموع الأعداد الكتلية: 1 + 235 = 141 + A + 3(1) => 236 = 144 + A => A = 236 - 144 = 92.
إذن النواة هي 92 Kr 36.', 'تطبيق قانوني حفظ الشحنة الكهربائية وحفظ العدد الكتلي.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما المقذوف المثالي المستخدم لإحداث انشطار نووي فعال في أنوية اليورانيوم-235؟', '["نيوترون بطيء (حراري)", "بروتون فائق السرعة", "جسيم ألفا عالي الطاقة", "إلكترون منبعث من المهبط"]'::jsonb, '"نيوترون بطيء (حراري)"'::jsonb, 'النيوترون البطيء متعادل كهربائياً فلا يتنافر مع شحنة النواة وسرعته البطيئة تسمح للنواة باقتناصه بسهولة لإحداث الانشطار.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# التفاعلات النووية: الانشطار النووي والتفاعل المتسلسل

## 1. التفاعل النووي وقوانين الحفظ:
التفاعل النووي هو تغير في تركيب النواة نتيجة قذفها بجسيم نووي ذي طاقة مناسبة (بروتون، نيوترون، جسيم ألفا، أو أشعة جاما):
$$a + X \longrightarrow Y + b + Q$$
**قوانين الحفظ المطبقة في كل تفاعل نووي:**
1. حفظ العدد الذري (الشحنة الكهربائية): $\sum Z_{	ext{متفاعلات}} = \sum Z_{	ext{نواتج}}$.
2. حفظ العدد الكتلي (عدد النوكليونات): $\sum A_{	ext{متفاعلات}} = \sum A_{	ext{نواتج}}$.
3. حفظ كمية التحرك الخطي والزاوي.
4. حفظ الكتلة والطاقة الكلية ($Q = [\sum m_{	ext{متفاعلات}} - \sum m_{	ext{نواتج}}] 	imes 931.5 	ext{ MeV}$).

## 2. الانشطار النووي (Nuclear Fission):
- اكتشفه هان وشتر اسمان (1939م).
- **التعريف:** انقسام نواة ثقيلة غير مستقرة (مثل اليورانيوم-235 أو البلوتونيوم-239) عند قذفها بنيوترون بطيء (حراري) إلى نواتين متوسطتي الكتلة، مع انبعاث نيوترونات سريعة وطاقة هائلة.
- **مثال لمعادلة انشطار اليورانيوم-235:**
$$_{0}^{1}n + _{92}^{235}U \longrightarrow [_{92}^{236}U^*] \longrightarrow _{56}^{141}Ba + _{36}^{92}Kr + 3 _{0}^{1}n + 200 	ext{ MeV}$$
- الطاقة المنبعثة من انشطار نواة واحدة حوالي $200 	ext{ MeV}$ (تتحرر من تحول نقص الكتلة بين المتفاعلات والنواتج إلى طاقة).

## 3. التفاعل المتسلسل (Chain Reaction):
- النيوترونات الناتجة عن انشطار النواة الأولى تصطدم بأنوية يورانيوم-235 أخرى فتحدث انشطارات جديدة تؤدي بدورها إلى إنتاج نيوترونات إضافية وهكذا، مما يؤدي إلى تضاعف الانشطارات في زمن بالغ القصر.
- **الكتلة الحرجة (Critical Mass):**
  أقل كتلة من المادة الانشطارية (اليورانيوم-235 أو ال', 'الانشطار النووي, التفاعل المتسلسل, اليورانيوم-235, النيوترون الحراري, الكتلة الحرجة, الباريوم, الكريبتون', 1);

    -- Lesson 6: الاندماج النووي والمفاعلات النووية
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الاندماج النووي والمفاعلات النووية', 'أن يشرح الطالب تفاعل الاندماج النووي، شروط حدوثه، مصدر طاقة النجوم، ومكونات المفاعل النووي الانشطاري وإجراءات الأمان.', '# الاندماج النووي والمفاعلات النووية

## 1. الاندماج النووي (Nuclear Fusion):
- **التعريف:** تفاعل نووي تندمج فيه نواتان خفيفتان (مثل نظائر الهيدروجين) لتكوين نواة أثقل (مثل الهيليوم) مع تحرر طاقة هائلة تفوق الطاقة الناتجة عن الانشطار النووي لوحدة الكتل.
- **مثال لتفاعل اندماج الديتريوم والتريتيوم:**
$$_{1}^{2}H + _{1}^{3}H \longrightarrow _{2}^{4}He + _{0}^{1}n + 17.6 	ext{ MeV}$$

## 2. شروط حدوث الاندماج النووي:
يحتاج الاندماج النووي إلى التغلب على قوى التنافر الكهربائية الهائلة (تنافر كولوم) بين الأنوية الموجبة عندما تقترب جداً من بعضها:
1. **درجات حرارة هائلة:** تصل إلى عشرات الملايين من الدرجات المئوية ($10^7 - 10^8 	ext{ K}$) حتى تكتسب الأنوية طاقة حركة كافية لتجاوز حاجز التنافر (لذلك يسمى التفاعل النووي الحراري).
2. **ضغط فائق:** لزيادة كثافة الأنوية ومعدل تصادمها.
- **مصدر طاقة الشمس والنجوم:** تندمج أنوية الهيدروجين في باطن الشمس تحت الحرارة والضغط الكونيين لتكوين الهيليوم عبر دورة بروتون - بروتون، مطلقة الطاقة التي تضيء الكون.

## 3. المفاعلات النووية الإنشطارية (Nuclear Reactors):
منظومة مصممة للتحكم في التفاعل المتسلسل لإنتاج طاقة حرارية تستغل في توليد الكهرباء أو إنتاج النظائر المشعة.
**المكونات الأساسية للمفاعل:**
1. **الوقود النووي (Nuclear Fuel):** يورانيوم مخصب (بنسبة 3-5% من اليورانيوم-235) في صورة قضبان داخل قلب المفاعل.
2. **المهدئ (Moderator):** مادة تبطئ سرعة النيوترونات السريعة لتصبح نيوترونات حرارية بطيئة قادرة على شطر اليورانيوم (مثل الماء الخفيف، الماء الثقيل $D_2O$، أو الجرافيت النقي).
3. **قضبان التحكم (Control Rods):** مصنوعة من مواد تمتص النيوترونات بشراهة (مثل الكادميوم أو البورون)؛ تُخفض داخل القلب لإبطاء التفاعل أو إيقافه، وتُرفع لزيادة معدل الانشطار.
4. **سائل التبريد (Coolant):** ماء أو صوديوم سائل يمتص الحرارة الهائلة المتولدة في قلب المفاعل وينقلها إلى مبادل حراري لغلي الماء وتوليد بخار يدير التوربينات.
5. **الدرع الواقي (Shielding):** جدران سميكة من الرصاص والخرسانة المسلحة لحماية البيئة والعاملين من الإشعاعات النووية الخطيرة.', 6, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'comparison', 'الانشطار مقابل الاندماج', 'الانشطار يشطر نواة ثقيلة لنواتين متوسطتين، بينما الاندماج يدمج نواتين خفيفتين لإنتاج نواة أثقل وطاقة أكبر بكثير دون نفايات مشعة طويلة الأجل.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'component', 'قضبان التحكم في المفاعل', 'تصنع من الكادميوم أو البورون لامتصاص النيوترونات الزائدة والتحكم بدقة في معدل التفاعل المتسلسل للمفاعل.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'علل: تصنع قضبان التحكم في المفاعل النووي من الكادميوم أو البورون', 'علل: تستخدم قضبان الكادميوم أو البورون كقضبان تحكم في قلب المفاعل النووي؟', 'لأن مادة الكادميوم والبورون تتمتع بقدرة استثنائية عالية على امتصاص النيوترونات دون أن تنشطر، فيمكن بإدخالها أو إخراجها التحكم بمعدل التفاعل المتسلسل وإيقافه في الطوارئ.', 'وظيفة قضبان التحكم تعتمد كلياً على امتصاص النيوترونات.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما وظيفة المهدئ (مثل الماء الثقيل أو الجرافيت) في قلب المفاعل النووي الانشطاري؟', '["إبطاء سرعة النيوترونات لتصبح قادرة على إحداث انشطارات جديدة", "امتصاص النيوترونات بالكامل لإيقاف التفاعل المتسلسل", "تبريد جدران المفاعل الخارجية ومنع تسرب الإشعاع", "تخصيب خام اليورانيوم الطبيعي وتحويله إلى بلوتونيوم"]'::jsonb, '"إبطاء سرعة النيوترونات لتصبح قادرة على إحداث انشطارات جديدة"'::jsonb, 'النيوترونات تنبعث من الانشطار بسرعة هائلة فلا تستطيع شطر أنوية أخرى بكفاءة، فتقوم ذرات المهدئ بالتصادم معها وتهدئتها إلى نيوترونات بطيئة.', 'medium', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# الاندماج النووي والمفاعلات النووية

## 1. الاندماج النووي (Nuclear Fusion):
- **التعريف:** تفاعل نووي تندمج فيه نواتان خفيفتان (مثل نظائر الهيدروجين) لتكوين نواة أثقل (مثل الهيليوم) مع تحرر طاقة هائلة تفوق الطاقة الناتجة عن الانشطار النووي لوحدة الكتل.
- **مثال لتفاعل اندماج الديتريوم والتريتيوم:**
$$_{1}^{2}H + _{1}^{3}H \longrightarrow _{2}^{4}He + _{0}^{1}n + 17.6 	ext{ MeV}$$

## 2. شروط حدوث الاندماج النووي:
يحتاج الاندماج النووي إلى التغلب على قوى التنافر الكهربائية الهائلة (تنافر كولوم) بين الأنوية الموجبة عندما تقترب جداً من بعضها:
1. **درجات حرارة هائلة:** تصل إلى عشرات الملايين من الدرجات المئوية ($10^7 - 10^8 	ext{ K}$) حتى تكتسب الأنوية طاقة حركة كافية لتجاوز حاجز التنافر (لذلك يسمى التفاعل النووي الحراري).
2. **ضغط فائق:** لزيادة كثافة الأنوية ومعدل تصادمها.
- **مصدر طاقة الشمس والنجوم:** تندمج أنوية الهيدروجين في باطن الشمس تحت الحرارة والضغط الكونيين لتكوين الهيليوم عبر دورة بروتون - بروتون، مطلقة الطاقة التي تضيء الكون.

## 3. المفاعلات النووية الإنشطارية (Nuclear Reactors):
منظومة مصممة للتحكم في التفاعل المتسلسل لإنتاج طاقة حرارية تستغل في توليد الكهرباء أو إنتاج النظائر المشعة.
**المكونات الأساسية للمفاعل:**
1. **الوقود النووي (Nuclear Fuel):** يورانيوم مخصب (بنسبة 3-5% من اليورانيوم-235) في صورة قضبان داخل قلب المفاعل.
2. **المهدئ (Moderator):** مادة تبطئ سرعة النيوترونات السريعة لتصبح نيوترونات حرارية بطيئة قادرة على شطر اليورانيوم (مثل الماء الخفيف، الماء الثقيل $D_2O$، أو الجرافيت النقي).
3. **قضبان التحكم (Control Rods):** مصنوعة من مواد تمتص النيوتر', 'الاندماج النووي, المفاعل النووي, المهدئ, قضبان التحكم, الكادميوم, طاقة الشمس, البلازما', 1);

    -- Unit 8: الوحدة الثامنة: الطاقة الشمسية
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part2_id, 'الوحدة الثامنة: الطاقة الشمسية', 'مفهوم الطاقة الشمسية وأهميتها في اليمن، أنواع الإشعاع والثابت الشمسي، التطبيقات الحرارية (المجمعات والسخانات)، والتحويل الكهروضوئي والخلايا الشمسية والمنظومات المستقلة.', 8, true)
    RETURNING id INTO v_unit_id;

    -- Lesson 1: مفهوم الطاقة الشمسية وأهميتها ومصادرها
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'مفهوم الطاقة الشمسية وأهميتها ومصادرها', 'أن يشرح الطالب مفهوم الطاقة الشمسية، مميزاتها الاقتصادية والبيئية، وموقع اليمن في الحزام الشمسي العالمي.', '# مفهوم الطاقة الشمسية وأهميتها ومصادرها

## 1. مفهوم الطاقة الشمسية (Solar Energy):
- الطاقة الشمسية هي الطاقة المنبعثة من الشمس على شكل إشعاع كهرومغناطيسي، ناتج عن تفاعلات الاندماج النووي الحراري في باطن الشمس.
- تعتبر الشمس **المصدر الأولي الرئيسي لكافة الطاقات على كوكب الأرض** (الوقود الأحفوري أصله نباتات وحيوانات خزنت طاقة الشمس، وطاقة الرياح تنشأ عن فروق تسخين الغلاف الجوي بالشمس، والدورة الهيدرولوجية للأمطار تعتمد على تبخر المياه بحرارة الشمس).

## 2. مميزات الطاقة الشمسية:
1. **طاقة متجددة ودائمة:** لا تنضب وتتجدد يومياً مادامت الشمس تشرق.
2. **طاقة نظيفة وصديقة للبيئة:** لا ينتج عن استغلالها انبعاثات غازية سامة كأكاسيد الكربون أو الكبريت، وتحد من ظاهرة الاحتباس الحراري.
3. **متوفرة ومجانية:** لا تخضع لاحتكار وتصل إلى كافة المناطق والمنازل النائية.
4. **قلة تكاليف الصيانة التشغيلية:** منظومات الطاقة الشمسية خالية من الأجزاء الميكانيكية المتحركة المعقدة.

## 3. الأهمية الاستراتيجية للطاقة الشمسية في الجمهورية اليمنية:
- يقع اليمن جغرافياً في قلب **الحزام الشمسي العالمي** بين خطي عرض $12$ و $19$ درجة شمالاً.
- يتميز اليمن بمعدل سطوع شمسي استثنائي يتراوح بين $8$ إلى $10$ ساعات يومياً في معظم المحافظات على مدار العام.
- يصل معدل الإشعاع الشمسي اليومي الساقط في اليمن إلى ما بين $5.5$ و $6.5$ كيلوواط ساعة لكل متر مربع يومياً ($5.5 - 6.5 	ext{ kWh/m}^2/	ext{day}$)، وهي من أعلى المعدلات العالمية.
- أثبتت المنظومات الشمسية في اليمن قدرتها على حل أزمة الكهرباء في الأرياف والمدن، وتشغيل آبار الري الزراعي وتوفير الطاقة النظيفة للمستشفيات والمدارس.', 1, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'concept', 'مميزات الطاقة الشمسية', 'طاقة متجددة نظيفة لا تنفد وصديقة للبيئة تقلل انبعاثات الكربون وخالية من تكاليف الوقود.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'fact', 'الحزام الشمسي واليمن', 'يمتلك اليمن موقعاً متميزاً في الحزام الشمسي بمعدل سطوع 8-10 ساعات يومياً وإشعاع يصل إلى 6.5 كيلوواط ساعة/م^2/يوم.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب الطاقة الشمسية الساقطة على سطح في اليمن', 'سقط إشعاع شمسي بمعدل 6 كيلوواط ساعة/م^2/يوم على مجمع شمسي مساحته 20 متراً مربعاً في مدينة صنعاء. احسب كمية الطاقة الإجمالية الساقطة يومياً.', 'الطاقة الإجمالية = الإشعاع × المساحة = 6 kWh/m^2 × 20 m^2 = 120 كيلوواط ساعة يومياً.', 'ضرب معدل الإشعاع اليومي للمتر المربع في إجمالي المساحة المعرضة للشمس.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما السبب الجغرافي الذي يجعل اليمن من أفضل مناطق العالم لاستغلال الطاقة الشمسية؟', '["وقوعه ضمن الحزام الشمسي العالمي وارتفاع عدد ساعات السطوع الشمسي يومياً", "قربه الشديد من القطب الجنوبي", "كثرة الغيوم والأمطار الرعدية على مدار العام", "وجوده تحت مستوى سطح البحر"]'::jsonb, '"وقوعه ضمن الحزام الشمسي العالمي وارتفاع عدد ساعات السطوع الشمسي يومياً"'::jsonb, 'يقع اليمن في نطاق الحزام الشمسي الاستوائي ويحظى بساعات سطوع تصل إلى 10 ساعات يومياً ومعدل إشعاع عالٍ جداً.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# مفهوم الطاقة الشمسية وأهميتها ومصادرها

## 1. مفهوم الطاقة الشمسية (Solar Energy):
- الطاقة الشمسية هي الطاقة المنبعثة من الشمس على شكل إشعاع كهرومغناطيسي، ناتج عن تفاعلات الاندماج النووي الحراري في باطن الشمس.
- تعتبر الشمس **المصدر الأولي الرئيسي لكافة الطاقات على كوكب الأرض** (الوقود الأحفوري أصله نباتات وحيوانات خزنت طاقة الشمس، وطاقة الرياح تنشأ عن فروق تسخين الغلاف الجوي بالشمس، والدورة الهيدرولوجية للأمطار تعتمد على تبخر المياه بحرارة الشمس).

## 2. مميزات الطاقة الشمسية:
1. **طاقة متجددة ودائمة:** لا تنضب وتتجدد يومياً مادامت الشمس تشرق.
2. **طاقة نظيفة وصديقة للبيئة:** لا ينتج عن استغلالها انبعاثات غازية سامة كأكاسيد الكربون أو الكبريت، وتحد من ظاهرة الاحتباس الحراري.
3. **متوفرة ومجانية:** لا تخضع لاحتكار وتصل إلى كافة المناطق والمنازل النائية.
4. **قلة تكاليف الصيانة التشغيلية:** منظومات الطاقة الشمسية خالية من الأجزاء الميكانيكية المتحركة المعقدة.

## 3. الأهمية الاستراتيجية للطاقة الشمسية في الجمهورية اليمنية:
- يقع اليمن جغرافياً في قلب **الحزام الشمسي العالمي** بين خطي عرض $12$ و $19$ درجة شمالاً.
- يتميز اليمن بمعدل سطوع شمسي استثنائي يتراوح بين $8$ إلى $10$ ساعات يومياً في معظم المحافظات على مدار العام.
- يصل معدل الإشعاع الشمسي اليومي الساقط في اليمن إلى ما بين $5.5$ و $6.5$ كيلوواط ساعة لكل متر مربع يومياً ($5.5 - 6.5 	ext{ kWh/m}^2/	ext{day}$)، وهي من أعلى المعدلات العالمية.
- أثبتت المنظومات الشمسية في اليمن قدرتها على حل أزمة الكهرباء في الأرياف والمدن، وتشغيل آبار الري الزراعي وتوفير الطاقة النظيفة للمستشفيات والمدارس.', 'الطاقة الشمسية, الحزام الشمسي, اليمن, السطوع الشمسي, الطاقة المتجددة, الإشعاع الشمسي', 1);

    -- Lesson 2: أنواع الإشعاع الشمسي والثابت الشمسي
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'أنواع الإشعاع الشمسي والثابت الشمسي', 'أن يفرق الطالب بين الإشعاع المباشر والمشتت والكلي، وأن يعرف الثابت الشمسي وقيمته وعوامل الغلاف الجوي.', '# أنواع الإشعاع الشمسي والثابت الشمسي

## 1. الثابت الشمسي (Solar Constant - $I_{	ext{sc}}$):
- **التعريف:** كمية الطاقة الإشعاعية الشمسية الساقطة عمودياً على وحدة المساحة ($1 	ext{ m}^2$) خارج الغلاف الجوي للأرض عند متوسط المسافة بين الأرض والشمس في الثانية الواحدة:
$$I_{	ext{sc}} pprox 1367 	ext{ W/m}^2 \quad (	ext{أو } 1.367 	ext{ kW/m}^2)$$
- هذه القيمة هي الطاقة قبل أن يتأثر الإشعاع بالامتصاص والتشتت في طبقات الغلاف الجوي للأرض.

## 2. تأثير الغلاف الجوي على الإشعاع الشمسي:
عند دخول الإشعاع الشمسي الغلاف الجوي للأرض، يفقد جزءاً معتبراً من طاقته بفعل:
1. **الامتصاص:** تمتص طبقة الأوزون ($O_3$) الأشعة فوق البنفسجية الخطيرة، ويمتص بخار الماء وثاني أكسيد الكربون جزءاً من الأشعة تحت الحمراء.
2. **التشتت والانعكاس:** تشتت جزيئات الهواء ودقائق الغبار الإشعاع (تشتت رايلي المسؤول عن زرقة السماء)، وتعكس السحب جزءاً كبيراً من الإشعاع نحو الفضاء الخارجي.

## 3. مكونات الإشعاع الشمسي على سطح الأرض:
يصل الإشعاع الشمسي إلى سطح الأرض عبر ثلاثة أشكال رئيسية:
1. **الإشعاع الشمسي المباشر (Direct / Beam Radiation - $I_b$):**
   الإشعاع القادم مباشرة من قرص الشمس على خط مستقيم دون أن يعاني أي تشتت أو انعكاس، ويكون ظلالاً واضحة للأجسام، وتعتمد عليه المجمعات الشمسية المركزة.
2. **الإشعاع الشمسي المشتت (Diffuse Radiation - $I_d$):**
   الإشعاع الذي يصل إلى الأرض من كافة اتجاهات السماء بعد تعرضه للانعكاس والتشتت بواسطة جزيئات الهواء وبخار الماء والغيوم والغبار.
3. **الإشعاع الشمسي المنعكس (Albedo):**
   الإشعاع المنعكس من سطح الأرض والمباني المحيطة نحو السطح الماص.
4. **الإشعاع الكلي (Global Radiation - $I_g$):**
   مجموع الإشعاع الشمسي المباشر والمشتت والمنعكس الساقط على السطح:
   $$I_g = I_b \cos	heta + I_d + I_r$$
   (حيث $	heta$ زاوية سقوط الأشعة مع العمودي على السطح).', 2, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'definition', 'الثابت الشمسي', 'كمية الطاقة الشمسية الساقطة عمودياً على وحدة المساحة خارج الغلاف الجوي عند متوسط مسافة الأرض للشمس، وتساوي 1367 واط/م^2.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'classification', 'أنواع الإشعاع الشمسي', 'إشعاع مباشر (في خط مستقيم من الشمس)، مشتت (منكسر عبر جزيئات الجو)، وإجمالي كلي (مجموع المباشر والمشتت).', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب القدرة الساقطة خارج الغلاف الجوي', 'احسب القدرة الشمسية الساقطة عمودياً على لوح شمسي مساحته 3 م^2 موضوع على قمر صناعي خارج الغلاف الجوي للأرض.', 'القدرة P = الثابت الشمسي × المساحة = 1367 W/m^2 × 3 m^2 = 4101 واط = 4.101 كيلوواط.', 'تطبيق قانون القدرة P = I_sc × A باستخدام قيمة الثابت الشمسي.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هي القيمة التقريبية للثابت الشمسي خارج الغلاف الجوي للأرض؟', '["1367 واط / م^2", "500 واط / م^2", "2500 واط / م^2", "100 واط / م^2"]'::jsonb, '"1367 واط / م^2"'::jsonb, 'الثابت الشمسي يقاس خارج الغلاف الجوي ويبلغ متوسط قيمته 1367 واط لكل متر مربع.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# أنواع الإشعاع الشمسي والثابت الشمسي

## 1. الثابت الشمسي (Solar Constant - $I_{	ext{sc}}$):
- **التعريف:** كمية الطاقة الإشعاعية الشمسية الساقطة عمودياً على وحدة المساحة ($1 	ext{ m}^2$) خارج الغلاف الجوي للأرض عند متوسط المسافة بين الأرض والشمس في الثانية الواحدة:
$$I_{	ext{sc}} pprox 1367 	ext{ W/m}^2 \quad (	ext{أو } 1.367 	ext{ kW/m}^2)$$
- هذه القيمة هي الطاقة قبل أن يتأثر الإشعاع بالامتصاص والتشتت في طبقات الغلاف الجوي للأرض.

## 2. تأثير الغلاف الجوي على الإشعاع الشمسي:
عند دخول الإشعاع الشمسي الغلاف الجوي للأرض، يفقد جزءاً معتبراً من طاقته بفعل:
1. **الامتصاص:** تمتص طبقة الأوزون ($O_3$) الأشعة فوق البنفسجية الخطيرة، ويمتص بخار الماء وثاني أكسيد الكربون جزءاً من الأشعة تحت الحمراء.
2. **التشتت والانعكاس:** تشتت جزيئات الهواء ودقائق الغبار الإشعاع (تشتت رايلي المسؤول عن زرقة السماء)، وتعكس السحب جزءاً كبيراً من الإشعاع نحو الفضاء الخارجي.

## 3. مكونات الإشعاع الشمسي على سطح الأرض:
يصل الإشعاع الشمسي إلى سطح الأرض عبر ثلاثة أشكال رئيسية:
1. **الإشعاع الشمسي المباشر (Direct / Beam Radiation - $I_b$):**
   الإشعاع القادم مباشرة من قرص الشمس على خط مستقيم دون أن يعاني أي تشتت أو انعكاس، ويكون ظلالاً واضحة للأجسام، وتعتمد عليه المجمعات الشمسية المركزة.
2. **الإشعاع الشمسي المشتت (Diffuse Radiation - $I_d$):**
   الإشعاع الذي يصل إلى الأرض من كافة اتجاهات السماء بعد تعرضه للانعكاس والتشتت بواسطة جزيئات الهواء وبخار الماء والغيوم والغبار.
3. **الإشعاع الشمسي المنعكس (Albedo):**
   الإشعاع المنعكس من سطح الأرض والمباني المحيطة نحو السطح الماص.
4. **الإشعاع الكلي (Global Ra', 'الثابت الشمسي, الإشعاع المباشر, الإشعاع المشتت, الغلاف الجوي, تشتت رايلي, الإشعاع الكلي', 1);

    -- Lesson 3: استغلال الطاقة الشمسية حرارياً (المجمعات والسخانات)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'استغلال الطاقة الشمسية حرارياً (المجمعات والسخانات)', 'أن يشرح الطالب مبدأ التحويل الحراري الشمسي، وتركيب السخان الشمسي المسطح، وظاهرة البيت الزجاجي وتطبيقات التقطير والطهي.', '# استغلال الطاقة الشمسية حرارياً (المجمعات والسخانات)

## 1. مبدأ التحويل الحراري للطاقة الشمسية:
يقوم على تحويل الإشعاع الشمسي الساقط إلى طاقة حرارية تمتصها مادة وسيطة (ماء، هواء، أو زيت حراري) لرفع درجة حرارتها واستغلالها في التدفئة، تسخين المياه، أو توليد البخار.

## 2. المجمعات الشمسية المسطحة (Flat Plate Collectors):
أكثر الأنظمة استخداماً لتسخين المياه للأغراض المنزلية وتتكون من:
1. **الغطاء الزجاجي الشفاف:**
   - ينفذ الإشعاع الشمسي ذي الموجات القصيرة بسهولة.
   - يمنع خروج الإشعاع الحراري المنبعث من اللوح الماص ذي الموجات الطويلة (تحت الحمراء)، حابساً الحرارة بالداخل فيما يعرف بـ **ظاهرة البيت الزجاجي (Greenhouse Effect)**، ويقلل فقد الحرارة بالحمل.
2. **اللوح الماص (Absorber Plate):**
   صفيحة معدنية جيدة التوصيل (نحاس أو ألومنيوم) مطلية بطلاء أسود انتقائي يمتص أكثر من 95% من الإشعاع الساقط ولا يشعه.
3. **أنابيب سريان المائع:**
   أنابيب ملتحمة باللوح الماص يمر بداخلها الماء فيكتسب الحرارة بالتوصيل.
4. **المادة العازلة حرارياً:**
   طبقة من الصوف الصخري أو البولي يوريثان في قاع وجوانب الصندوق لمنع تسرب الحرارة للخارج.
5. **الصندوق الحاوي الخارجي:**
   هيكل يحمي المكونات ويثبتها بزاوية ميل مناسبة لمواجهة الشمس.

## 3. السخان الشمسي بنظام السيفون الحراري (Thermosiphon):
- يعتمد على ظاهرة الحمل الطبيعي للسائل: يسخن الماء في المجمع الشمسي فتقل كثافته ويصعد تلقائياً إلى أعلى الخزان المعزول، ويهبط الماء البارد الأكثر كثافة من قاع الخزان ليحل محله دون الحاجة لمضخة كهربائية.

## 4. المجمعات الشمسية المركزة (Concentrating Collectors):
- تستخدم مرايا مقعرة أو قطع مكافئ لتركيز أشعة الشمس المباشرة على خط أو نقطة بؤرية لإنتاج درجات حرارة عالية جداً ($300 - 1000^\circ 	ext{C}$) تستخدم لتشغيل توربينات بخارية وتوليد الكهرباء في المحطات الشمسية الحرارية (CSP).

## 5. تطبيقات حرارية أخرى:
- **التقطير الشمسي وتحلية المياه:** تبخير المياه المالحة بحرارة الشمس وتكثيفها للحصول على مياه عذبة نقية.
- **التجفيف الشمسي:** تجفيف المحاصيل الزراعية كالقهوة والفواكه في بيئة نظيفة ومتحكم بها.
- **الأفران والطهي الشمسي:** باستخدام العواكس المقعرة لطهي الطعام.', 3, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'component', 'مكونات المجمع الشمسي المسطح', 'غطاء زجاجي، لوح ماص أسود، أنابيب سريان السائل، عازل حراري، وصندوق حاوٍ خارجي معزول.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'principle', 'ظاهرة البيت الزجاجي', 'نفاذ الإشعاع الشمسي قصير الموجة عبر الزجاج ومنع الإشعاع الحراري طويل الموجة من الخروج، حابساً الحرارة داخل المجمع.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'علل: يطلى اللوح الماص في السخانات الشمسية باللون الأسود', 'علل: يطلى السطح الماص في المجمعات الشمسية بطلاء أسود غير لامع؟', 'لأن اللون الأسود يعتبر من أفضل الأجسام امتصاصاً للإشعاع الشمسي وأقلها انعكاساً للضوء، مما يرفع كفاءة تجميع الحرارة إلى أقصى حد.', 'اللون الأسود يقترب من خصائص الجسم الأسود المثالي في الامتصاص.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما المبدأ الفيزيائي الذي يفسر صعود الماء الساخن وتدويره تلقائياً في السخان الشمسي ذي السيفون الحراري؟', '["انخفاض كثافة الماء عند التسخين مما يجعله يصعد لأعلى بفعل قوى الحمل", "ارتفاع ضغط الهواء داخل الزجاج الشفاف", "تنافر الشحنات الكهربائية بين الماء والسطح الأسود", "وجود مضخة شفط ميكانيكية قوية في قاع الخزان"]'::jsonb, '"انخفاض كثافة الماء عند التسخين مما يجعله يصعد لأعلى بفعل قوى الحمل"'::jsonb, 'تسخين الماء يقلل من كثافته فيطفو ويصعد للأعلى طبيعياً عبر السيفون الحراري دون مضخة.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# استغلال الطاقة الشمسية حرارياً (المجمعات والسخانات)

## 1. مبدأ التحويل الحراري للطاقة الشمسية:
يقوم على تحويل الإشعاع الشمسي الساقط إلى طاقة حرارية تمتصها مادة وسيطة (ماء، هواء، أو زيت حراري) لرفع درجة حرارتها واستغلالها في التدفئة، تسخين المياه، أو توليد البخار.

## 2. المجمعات الشمسية المسطحة (Flat Plate Collectors):
أكثر الأنظمة استخداماً لتسخين المياه للأغراض المنزلية وتتكون من:
1. **الغطاء الزجاجي الشفاف:**
   - ينفذ الإشعاع الشمسي ذي الموجات القصيرة بسهولة.
   - يمنع خروج الإشعاع الحراري المنبعث من اللوح الماص ذي الموجات الطويلة (تحت الحمراء)، حابساً الحرارة بالداخل فيما يعرف بـ **ظاهرة البيت الزجاجي (Greenhouse Effect)**، ويقلل فقد الحرارة بالحمل.
2. **اللوح الماص (Absorber Plate):**
   صفيحة معدنية جيدة التوصيل (نحاس أو ألومنيوم) مطلية بطلاء أسود انتقائي يمتص أكثر من 95% من الإشعاع الساقط ولا يشعه.
3. **أنابيب سريان المائع:**
   أنابيب ملتحمة باللوح الماص يمر بداخلها الماء فيكتسب الحرارة بالتوصيل.
4. **المادة العازلة حرارياً:**
   طبقة من الصوف الصخري أو البولي يوريثان في قاع وجوانب الصندوق لمنع تسرب الحرارة للخارج.
5. **الصندوق الحاوي الخارجي:**
   هيكل يحمي المكونات ويثبتها بزاوية ميل مناسبة لمواجهة الشمس.

## 3. السخان الشمسي بنظام السيفون الحراري (Thermosiphon):
- يعتمد على ظاهرة الحمل الطبيعي للسائل: يسخن الماء في المجمع الشمسي فتقل كثافته ويصعد تلقائياً إلى أعلى الخزان المعزول، ويهبط الماء البارد الأكثر كثافة من قاع الخزان ليحل محله دون الحاجة لمضخة كهربائية.

## 4. المجمعات الشمسية المركزة (Concentrating Collectors):
- تستخدم مرايا مقعرة أو قطع مكافئ لتركيز ', 'السخان الشمسي, المجمع المسطح, البيت الزجاجي, السيفون الحراري, التقطير الشمسي, اللوح الماص', 1);

    -- Lesson 4: التحويل الكهروضوئي والخلايا الشمسية الفوتوفولطية
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'التحويل الكهروضوئي والخلايا الشمسية الفوتوفولطية', 'أن يشرح الطالب التأثير الفوتوفولطي، تركيب الخلية الشمسية المصنوعة من السيليكون، ومكونات المنظومة الشمسية المستقلة (الألواح، منظم الشحن، البطارية، الإنفرتر).', '# التحويل الكهروضوئي والخلايا الشمسية الفوتوفولطية

## 1. ظاهرة التأثير الفوتوفولطي (Photovoltaic Effect):
- هي عملية التحويل المباشر للطاقة الضوئية للشمس إلى طاقة كهربائية مستمرة (DC) عند سقوط فوتونات الضوء على وصلة شبه موصلة ($p-n$).
- اكتشفها العالم الفرنسي إدموند بيكريل (1839م).

## 2. تركيب الخلية الشمسية السيليكونية (Solar Cell):
تتكون الخلية الشمسية في الأساس من بلورة ثنائية من السيليكون ($p-n$):
1. **الطبقة العلوية الرقيقة ($n$-type):** شبه موصل سالب غني بالإلكترونات الحرة مطعم بالفوسفور، تصنع رقيقة جداً لتسمح بنفاذ الضوء إلى منطقة الالتحام.
2. **الطبقة السفلية الأكثر سمكاً ($p$-type):** شبه موصل موجب غني بالفجوات مطعم بالبورون.
3. **منطقة النضوب (الالتحام - Depletion Region):** ينشأ فيها مجال كهربائي داخلي ذاتي متجه من $n$ إلى $p$.
4. **الشبكة المعدنية الأمامية:** خطوط فضية رفيعة لتجميع الإلكترونات دون حجب مساحة كبيرة من الضوء.
5. **الطبقة المضادة للانعكاس (Anti-reflective Coating):** لتقليل انعكاس الضوء وزيادة امتصاصه.
6. **الصفيحة المعدنية الخلفية:** قطب موصل للتيار.

## 3. آلية توليد التيار:
- عندما تسقط فوتونات طاقتها أكبر من فجوة الطاقة للسيليكون ($E_{	ext{ph}} > 1.12 	ext{ eV}$)، تمتص وتنتج **أزواجاً من (إلكترون - فجوة)** في منطقة الالتحام.
- يقوم المجال الكهربائي الداخلي بفصل الشحنات فوراً؛ فيدفع الإلكترونات نحو طبقة $n$ والفجوات نحو طبقة $p$.
- ينشأ فرق جهد كهربائي بين طرفي الخلية الواحدة يبلغ حوالي $0.5 - 0.6$ فولت.
- عند توصيل حمل خارجي، تتدفق الإلكترونات عبر الدائرة الخارجية مسببة تياراً كهربائياً مستمراً.

## 4. مكونات المنظومة الشمسية الكهروضوئية المستقلة (Off-Grid System):
تتكون المنظومة المتكاملة الشائعة في اليمن من:
1. **الألواح الشمسية (PV Modules):** توصيل مجموعة خلايا على التوالي والتوازي للحصول على الجهد والتيار المطلوبين (مونوكريستالين أو بولي كريستالين).
2. **منظم الشحن الشمسي (Solar Charge Controller):**
   - حماية البطاريات من الشحن الزائد (Overcharge) والتفريغ العميق (Deep Discharge).
   - أفضل أنواعه: منظم التتبع لأعلى نقطة قدرة (**MPPT**)، والنوع الآخر (**PWM**).
3. **بنك البطاريات (Battery Bank):** تخزين الطاقة الكهربائية لاستخدامها في الليل أو في الأيام الغائمة (بطاريات الجل أو الليثيوم LiFePO4).
4. **العاكس (الإنفرتر - Inverter):** تحويل التيار المستمر ($12/24/48 	ext{ V DC}$) القادم من الألواح والبطاريات إلى تيار متردد ($220 	ext{ V AC}$) لتشغيل الأجهزة المنزلية والمضخات.', 4, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'principle', 'التأثير الفوتوفولطي', 'تحويل الضوء إلى كهرباء عبر امتصاص الفوتونات في وصلة p-n وتوليد أزواج إلكترون-فجوة يفصلها المجال الكهربائي الداخلي.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'component', 'مكونات المنظومة الشمسية المستقلة', 'الألواح الشمسية (توليد DC)، منظم الشحن MPPT (حماية البطاريات)، بنك البطاريات (التخزين)، والإنفرتر (تحويل DC إلى AC 220V).', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب عدد الألواح المطلوبة لمنظومة', 'منزل يستهلك طاقة كهربائية قدرها 2400 واط ساعة يومياً. إذا كان معدل السطوع الفعلي 5 ساعات يومياً، فما القدرة الإجمالية للألواح الشمسية المطلوبة (بإهمال المفاقيد)؟', 'القدرة المطلوبة = إجمالي الطاقة اليومية / عدد ساعات السطوع = 2400 Wh / 5 h = 480 واط.
يمكن استخدام لوحين قدرة كل منهما 250 واط أو لوح واحد قدرة 500 واط.', 'قسمة الطاقة الكلية على ساعات ذروة الشمس الساعية للحصول على واط الذروة (Wp).', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما الوظيفة الأساسية لجهاز العاكس (الإنفرتر - Inverter) في منظومة الطاقة الشمسية المنزلية؟', '["تحويل التيار المستمر (DC) من الألواح والبطاريات إلى تيار متردد (AC 220V)", "تخزين الطاقة الفائضة في فترات المساء", "تنظيم فولتية الشحن لمنع تلف البطارية", "تجميع الإشعاع الشمسي وتركيزه على الخلايا"]'::jsonb, '"تحويل التيار المستمر (DC) من الألواح والبطاريات إلى تيار متردد (AC 220V)"'::jsonb, 'الإنفرتر وظيفته الأساسية تحويل التيار المستمر DC إلى تيار متردد AC بتوافق مع الأجهزة المنزلية.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# التحويل الكهروضوئي والخلايا الشمسية الفوتوفولطية

## 1. ظاهرة التأثير الفوتوفولطي (Photovoltaic Effect):
- هي عملية التحويل المباشر للطاقة الضوئية للشمس إلى طاقة كهربائية مستمرة (DC) عند سقوط فوتونات الضوء على وصلة شبه موصلة ($p-n$).
- اكتشفها العالم الفرنسي إدموند بيكريل (1839م).

## 2. تركيب الخلية الشمسية السيليكونية (Solar Cell):
تتكون الخلية الشمسية في الأساس من بلورة ثنائية من السيليكون ($p-n$):
1. **الطبقة العلوية الرقيقة ($n$-type):** شبه موصل سالب غني بالإلكترونات الحرة مطعم بالفوسفور، تصنع رقيقة جداً لتسمح بنفاذ الضوء إلى منطقة الالتحام.
2. **الطبقة السفلية الأكثر سمكاً ($p$-type):** شبه موصل موجب غني بالفجوات مطعم بالبورون.
3. **منطقة النضوب (الالتحام - Depletion Region):** ينشأ فيها مجال كهربائي داخلي ذاتي متجه من $n$ إلى $p$.
4. **الشبكة المعدنية الأمامية:** خطوط فضية رفيعة لتجميع الإلكترونات دون حجب مساحة كبيرة من الضوء.
5. **الطبقة المضادة للانعكاس (Anti-reflective Coating):** لتقليل انعكاس الضوء وزيادة امتصاصه.
6. **الصفيحة المعدنية الخلفية:** قطب موصل للتيار.

## 3. آلية توليد التيار:
- عندما تسقط فوتونات طاقتها أكبر من فجوة الطاقة للسيليكون ($E_{	ext{ph}} > 1.12 	ext{ eV}$)، تمتص وتنتج **أزواجاً من (إلكترون - فجوة)** في منطقة الالتحام.
- يقوم المجال الكهربائي الداخلي بفصل الشحنات فوراً؛ فيدفع الإلكترونات نحو طبقة $n$ والفجوات نحو طبقة $p$.
- ينشأ فرق جهد كهربائي بين طرفي الخلية الواحدة يبلغ حوالي $0.5 - 0.6$ فولت.
- عند توصيل حمل خارجي، تتدفق الإلكترونات عبر الدائرة الخارجية مسببة تياراً كهربائياً مستمراً.

## 4. مكونات المنظومة الشمسية الكهروضوئية المستقل', 'الخلايا الشمسية, التأثير الفوتوفولطي, وصلة p-n, منظم الشحن, MPPT, الإنفرتر, بطاريات الطاقة الشمسية', 1);

    -- Unit 9: الوحدة التاسعة: الفيزياء الكونية
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part2_id, 'الوحدة التاسعة: الفيزياء الكونية', 'الكون الممتد ونظرية الانفجار العظيم وقانون هابل، المجرات ومجرة درب التبانة، ودورة حياة النجوم والمسافات الفلكية.', 9, true)
    RETURNING id INTO v_unit_id;

    -- Lesson 1: الكون الممتد ونظرية الانفجار العظيم
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الكون الممتد ونظرية الانفجار العظيم', 'أن يشرح الطالب تمدد الكون، قانون هابل والانزياح نحو الأحمر، ونظرية الانفجار العظيم وأدلتها الرصدية.', '# الكون الممتد ونظرية الانفجار العظيم

## 1. تمدد الكون واكتشاف هابل (1929م):
- لاحظ الفلكي إدوين هابل أن أطياف المجرات البعيدة تعاني انزياحاً نحو الأطوال الموجية الأطول (انزياح نحو الأحمر - Redshift).
- وفق **ظاهرة دوبلر (Doppler Effect)**، فإن هذا الانزياح يثبت أن المجرات تتباعد عنا وعن بعضها البعض بسرعات هائلة، مما يعني أن **الكون في حالة تمدد واتساع مستمر**.

## 2. قانون هابل (Hubble''s Law):
سرعة تراجع (تباعد) المجرة ($v$) تتناسب طردياً مع بعدها عن مجرتنا ($d$):
$$v = H_0 \cdot d$$
حيث:
- $v$: سرعة تباعد المجرة (بوحدة $	ext{km/s}$).
- $d$: بُعد المجرة عنا (بوحدة الفرسخ الفلكي أو مليون سنة ضوئية).
- $H_0$: **ثابت هابل**، وقيمته الحالية المقدرة حوالي $70 	ext{ (km/s)/Mpc}$ (كيلومتر في الثانية لكل مليون فرسخ فلكي).
- مقلوب ثابت هابل ($1 / H_0$) يعطي تقديراً لعمر الكون.

## 3. نظرية الانفجار العظيم (The Big Bang Theory):
- اقترحها العالم جورج لوميتر (1927م) وطورها جورج جاموف.
- تنص على أن الكون كان متجمعاً في نقطة متناهية الصغر بالغة الكثافة والحرارة والطاقة تسمى **الذرة البدائية (Singularity)**.
- منذ حوالي **13.8 مليار سنة**، انفجرت هذه النقطة وبدأ الفضاء بالتمدد والبرود، وتشكلت الجسيمات الأولية (الكواركات ثم البروتونات والنيوترونات والإلكترونات)، ثم تكونت ذرات الهيدروجين والهيليوم، ومنها نشأت النجوم والمجرات.

## 4. الأدلة الرصدية المؤيدة لنظرية الانفجار العظيم:
1. **تمدد الكون وانزياح أطياف المجرات نحو الأحمر.**
2. **إشعاع الخلفية الكونية الميكروي (CMBR):**
   اكتشفه بنزياس وويلسون (1965م صدفة)، وهو إشعاع حراري خافت متبقٍ من حرارة الانفجار العظيم يملأ الفضاء الكوني بانتظام عند درجة حرارة حوالي $2.73 	ext{ Kelvin}$.
3. **وفرة عنصري الهيدروجين والهيليوم في الكون:**
   نسبة الهيدروجين في الكون حوالي 74% والهيليوم 24%، وهي نفس النسبة التي تنبأت بها الحسابات النظرية للانفجار العظيم بدقة مذهلة.', 1, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'law', 'قانون هابل لتمدد الكون', 'v = H0 · d، سرعة تباعد المجرات تتناسب طردياً مع بعدها عنا، مما يثبت أن الفضاء الكوني يتوسع باستمرار.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'evidence', 'أدلة الانفجار العظيم', 'انزياح أطياف المجرات نحو الأحمر، إشعاع الخلفية الميكروي (2.73 كلفن)، ووفرة الهيدروجين والهيليوم.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب سرعة تباعد مجرة باستخدام قانون هابل', 'مجرة تبعد عن الأرض مسافة 100 مليون فرسخ فلكي (100 Mpc). احسب سرعة تباعدها عنا إذا كان ثابت هابل H0 = 70 كم/ث/Mpc.', 'v = H0 · d = 70 × 100 = 7000 كم/ث.', 'تطبيق مباشر لقانون هابل v = H0 d.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هو الدليل الكوني الحاسم الذي اكتشفه بنزياس وويلسون وأكد صحة نظرية الانفجار العظيم؟', '["إشعاع الخلفية الكونية الميكروي (CMBR) عند 2.73 كلفن", "انفجار المستعرات العظمى في مجرة أندروميدا", "توقف دوران الأرض حول محورها", "تلاشي الجاذبية بين النجوم البعيدة"]'::jsonb, '"إشعاع الخلفية الكونية الميكروي (CMBR) عند 2.73 كلفن"'::jsonb, 'إشعاع الخلفية الكونية الميكروي هو صدى الانفجار العظيم الأحفوري المتبقي ويملأ كل زوايا الكون.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# الكون الممتد ونظرية الانفجار العظيم

## 1. تمدد الكون واكتشاف هابل (1929م):
- لاحظ الفلكي إدوين هابل أن أطياف المجرات البعيدة تعاني انزياحاً نحو الأطوال الموجية الأطول (انزياح نحو الأحمر - Redshift).
- وفق **ظاهرة دوبلر (Doppler Effect)**، فإن هذا الانزياح يثبت أن المجرات تتباعد عنا وعن بعضها البعض بسرعات هائلة، مما يعني أن **الكون في حالة تمدد واتساع مستمر**.

## 2. قانون هابل (Hubble''s Law):
سرعة تراجع (تباعد) المجرة ($v$) تتناسب طردياً مع بعدها عن مجرتنا ($d$):
$$v = H_0 \cdot d$$
حيث:
- $v$: سرعة تباعد المجرة (بوحدة $	ext{km/s}$).
- $d$: بُعد المجرة عنا (بوحدة الفرسخ الفلكي أو مليون سنة ضوئية).
- $H_0$: **ثابت هابل**، وقيمته الحالية المقدرة حوالي $70 	ext{ (km/s)/Mpc}$ (كيلومتر في الثانية لكل مليون فرسخ فلكي).
- مقلوب ثابت هابل ($1 / H_0$) يعطي تقديراً لعمر الكون.

## 3. نظرية الانفجار العظيم (The Big Bang Theory):
- اقترحها العالم جورج لوميتر (1927م) وطورها جورج جاموف.
- تنص على أن الكون كان متجمعاً في نقطة متناهية الصغر بالغة الكثافة والحرارة والطاقة تسمى **الذرة البدائية (Singularity)**.
- منذ حوالي **13.8 مليار سنة**، انفجرت هذه النقطة وبدأ الفضاء بالتمدد والبرود، وتشكلت الجسيمات الأولية (الكواركات ثم البروتونات والنيوترونات والإلكترونات)، ثم تكونت ذرات الهيدروجين والهيليوم، ومنها نشأت النجوم والمجرات.

## 4. الأدلة الرصدية المؤيدة لنظرية الانفجار العظيم:
1. **تمدد الكون وانزياح أطياف المجرات نحو الأحمر.**
2. **إشعاع الخلفية الكونية الميكروي (CMBR):**
   اكتشفه بنزياس وويلسون (1965م صدفة)، وهو إشعاع حراري خافت متبقٍ من حرارة الانفجار العظيم يملأ الفضاء الكوني بانتظا', 'الكون الممتد, الانفجار العظيم, قانون هابل, إشعاع الخلفية الميكروي, الانزياح نحو الأحمر, إدوين هابل', 1);

    -- Lesson 2: المجرات ومجرة درب التبانة والمجموعات النجمية
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'المجرات ومجرة درب التبانة والمجموعات النجمية', 'أن يصنف الطالب أنواع المجرات، ويوضح بنية مجرة درب التبانة وموقع مجموعتنا الشمسية فيها، ومفهوم العناقيد المجرية.', '# المجرات ومجرة درب التبانة والمجموعات النجمية

## 1. المجرات (Galaxies):
- المجرة هي تجمع هائل من مليارات النجوم والأنظمة النجمية والغازات والغبار الكوني والمادة المظلمة، ترتبط معاً بفعل الجاذبية المتبادلة.
- يقدر عدد المجرات في الكون المنظور بمئات المليارات.

## 2. تصنيف هابل للمجرات (Hubble Classification):
صنف إدوين هابل المجرات حسب شكلها الظاهري إلى:
1. **المجرات الحلزونية أو اللولبية (Spiral Galaxies - S):**
   - تمتلك قرصاً مسطحاً دواراً وأذرعاً حلزونية تلتف حول نواة أو انتفاخ مركزي لامع.
   - غنية بالغاز والغبار وتولد فيها نجوم جديدة باستمرار.
   - تنقسم إلى حلزونية عادية وحلزونية ضلعية (Barred Spiral).
2. **المجرات الإهليلجية أو البيضاوية (Elliptical Galaxies - E):**
   - تتراوح من الكروية التامة (E0) إلى البيضاوية المستطيلة (E7).
   - تتكون في الغالب من نجوم قديمة هرمة وفقيرة بالغاز والغبار، وندر تشكل نجوم جديدة بداخلها.
3. **المجرات غير المنتظمة (Irregular Galaxies - Irr):**
   - ليس لها شكل هندسي منتظم أو نواة واضحة (مثل سحابتي ماجلان الكبرى والصغرى).

## 3. مجرة درب التبانة (The Milky Way):
- هي المجرة التي تنتمي إليها شمسنا وكوكب الأرض.
- **نوعها:** مجرة حلزونية ضلعية (Barred Spiral Galaxy).
- **أبعادها:** يبلغ قطر قرصها حوالي $100,000$ سنة ضوئية، وتحتوي على ما بين $200$ إلى $400$ مليار نجم.
- **المركز:** يحتوي على ثقب أسود فائق الكتلة يسمى (الرامي أ* - Sagittarius A*).
- **موقع المجموعة الشمسية:** تقع شمسنا في أحد الأذرع الحلزونية الثانوية يسمى **ذراع الجبار (Orion Arm)**، على بُعد حوالي $26,000$ إلى $28,000$ سنة ضوئية من مركز المجرة، وتستغرق الشمس حوالي $225 - 250$ مليون سنة لتكمل دورة واحدة حول مركز المجرة (تسمى السنة المجرية).

## 4. العناقيد المجرية (Galaxy Clusters):
- المجرات لا توجد منعزلة في الكون، بل تتجمع في عناقيد مجرية.
- تنتمي مجرة درب التبانة إلى مجموعة تسمى **المجموعة المحلية (Local Group)** تضم حوالي 54 مجرة، أبرزها مجرة المرأة المسلسلة (أندروميدا) ومجرة المثلث.', 2, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'classification', 'أصناف المجرات', 'حلزونية (كـ درب التبانة، غنية بالغاز)، إهليلجية (بيضاوية بنجوم قديمة)، وغير منتظمة (دون شكل محدد كسحابتي ماجلان).', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'fact', 'موقع شمسنا في درب التبانة', 'تقع مجموعتنا الشمسية في ذراع الجبار على مسافة حوالي 26 ألف سنة ضوئية من مركز المجرة المزدحم بالنجوم وثقب أسود هائل.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب محيط مدار الشمس حول مركز المجرة', 'إذا كان نصف قطر مدار الشمس حول مركز درب التبانة يساوي 26,000 سنة ضوئية، فاحسب المسافة التقريبية التي تقطعها الشمس في دورة مجرية واحدة (باعتبار المدار دائرياً).', 'المسافة (المحيط) = 2 π r = 2 × 3.14 × 26,000 ≈ 163,280 سنة ضوئية.', 'تطبيق قانون محيط الدائرة لحساب طول المدار السنوي المجري للشمس.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هو التصنيف الفلكي الصحيح لمجرة درب التبانة التي تنتمي إليها كرتنا الأرضية؟', '["مجرة حلزونية ضلعية", "مجرة إهليلجية عملاقة", "مجرة غير منتظمة قزمة", "مجرة حلقية انفجارية"]'::jsonb, '"مجرة حلزونية ضلعية"'::jsonb, 'تعد درب التبانة مجرة حلزونية ضلعية بقرص يحتوي على عدة أذرع حلزونية وقضيب مركزي كثيف.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# المجرات ومجرة درب التبانة والمجموعات النجمية

## 1. المجرات (Galaxies):
- المجرة هي تجمع هائل من مليارات النجوم والأنظمة النجمية والغازات والغبار الكوني والمادة المظلمة، ترتبط معاً بفعل الجاذبية المتبادلة.
- يقدر عدد المجرات في الكون المنظور بمئات المليارات.

## 2. تصنيف هابل للمجرات (Hubble Classification):
صنف إدوين هابل المجرات حسب شكلها الظاهري إلى:
1. **المجرات الحلزونية أو اللولبية (Spiral Galaxies - S):**
   - تمتلك قرصاً مسطحاً دواراً وأذرعاً حلزونية تلتف حول نواة أو انتفاخ مركزي لامع.
   - غنية بالغاز والغبار وتولد فيها نجوم جديدة باستمرار.
   - تنقسم إلى حلزونية عادية وحلزونية ضلعية (Barred Spiral).
2. **المجرات الإهليلجية أو البيضاوية (Elliptical Galaxies - E):**
   - تتراوح من الكروية التامة (E0) إلى البيضاوية المستطيلة (E7).
   - تتكون في الغالب من نجوم قديمة هرمة وفقيرة بالغاز والغبار، وندر تشكل نجوم جديدة بداخلها.
3. **المجرات غير المنتظمة (Irregular Galaxies - Irr):**
   - ليس لها شكل هندسي منتظم أو نواة واضحة (مثل سحابتي ماجلان الكبرى والصغرى).

## 3. مجرة درب التبانة (The Milky Way):
- هي المجرة التي تنتمي إليها شمسنا وكوكب الأرض.
- **نوعها:** مجرة حلزونية ضلعية (Barred Spiral Galaxy).
- **أبعادها:** يبلغ قطر قرصها حوالي $100,000$ سنة ضوئية، وتحتوي على ما بين $200$ إلى $400$ مليار نجم.
- **المركز:** يحتوي على ثقب أسود فائق الكتلة يسمى (الرامي أ* - Sagittarius A*).
- **موقع المجموعة الشمسية:** تقع شمسنا في أحد الأذرع الحلزونية الثانوية يسمى **ذراع الجبار (Orion Arm)**، على بُعد حوالي $26,000$ إلى $28,000$ سنة ضوئية من مركز المجرة، وتستغرق الشمس حوالي $225 -', 'درب التبانة, المجرات, المجرة الحلزونية, المجرة الإهليلجية, ذراع الجبار, المجموعة المحلية, أندروميدا', 1);

    -- Lesson 3: النجوم ونشوءها وتطورها والمسافات الفلكية
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'النجوم ونشوءها وتطورها والمسافات الفلكية', 'أن يشرح الطالب دورة حياة النجم، التوازن الهيدروستاتيكي، المراحل النهائية للنجوم (قزم أبيض، نجم نيوتروني، ثقب أسود)، ووحدات المسافات الفلكية.', '# النجوم ونشوءها وتطورها والمسافات الفلكية

## 1. نشوء النجوم ودورة حياتها (Stellar Evolution):
1. **السديم الكوني (Nebula):**
   تبدأ ولادة النجوم داخل سحب شاسعة وكثيفة من الغاز (الهيدروجين أساساً) والغبار تسمى السدم.
2. **الانكماش الجاذبي والنجم الأولي (Protostar):**
   بفعل الجاذبية، تنكمش مادة السديم نحو المركز وترتفع درجة حرارته وضغطه تدريجياً.
3. **بدء الاندماج النووي (نجم التتابع الرئيسي):**
   عندما تصل درجة حرارة القلب إلى حوالي $10 - 15$ مليون درجة مئوية، يبدأ اندماج الهيدروجين إلى هيليوم، فيولد النجم إشعاعاً هائلاً ويصل إلى حالة **التوازن الهيدروستاتيكي** (توازن بين قوى الجاذبية التي تسعى لضغط النجم نحو الداخل، وضغط الإشعاع النووي الذي يدفعه نحو الخارج).
   - تعيش شمسنا في مرحلة التتابع الرئيسي منذ 4.6 مليار سنة، وستبقى فيها لنحو 5 مليارات سنة أخرى.

## 2. المصير النهائي للنجوم (حسب الكتلة):
عندما ينفد وقود الهيدروجين من قلب النجم، يتوقف التوازن ويبدأ النجم مرحلة الاحتضار وفقاً لكتلته:
1. **النجوم متوسطة الكتلة (مثل الشمس - حتى 8 كتل شمسية):**
   - يتمدد الغلاف الخارجي ليصبح **عملاقاً أحمر (Red Giant)**.
   - يقذف غلافه الخارجي مكوناً سديماً كوكبياً، بينما ينكمش قلبه المتبقي مشكلاً **قزماً أبيض (White Dwarf)** فائق الكثافة مدعوماً بضغط انفطار الإلكترونات (حد تشاندراسيخار $1.4 M_\odot$).
2. **النجوم الضخمة والعملاقة (أكبر من 8 كتل شمسية):**
   - تتحول إلى **عملاق أحمر فائق (Red Supergiant)** ويدمج عناصر أثقل حتى يصل للحديد.
   - ينهار القلب فجأة في انفجار كارثي مروع يسمى **المستعر الأعظم (السوبرنوفا - Supernova)** يضيء أكثر من مجرة بأكملها.
   - بقايا القلب تنهار إلى:
     - إما **نجم نيوتروني (Neutron Star)** كثيف جداً (إذا كانت كتلة القلب بين $1.4$ و $3$ كتل شمسية).
     - أو تنهار الجاذبية بلا حدود لتشكل **ثقباً أسود (Black Hole)** ذي جاذبية لا يستطيع حتى الضوء الهروب منها (إذا زادت كتلة القلب عن 3 كتل شمسية).

## 3. وحدات قياس المسافات الفلكية:
نظراً للمسافات الشاسعة جداً بين الأجرام، لا يصلح الكيلومتر ويستخدم الفلكيون:
1. **الوحدة الفلكية (Astronomical Unit - AU):**
   متوسط المسافة بين الأرض والشمس:
   $$1 	ext{ AU} pprox 1.496 	imes 10^8 	ext{ km} pprox 150 	ext{ مليون كم}$$
   (تستخدم لقياس المسافات داخل النظام الشمسي).
2. **السنة الضوئية (Light-Year - ly):**
   المسافة التي يقطعها الضوء في الفراغ خلال سنة شمسية كاملة (365.25 يوماً):
   $$	ext{السنة الضوئية} = c \cdot t = (3 	imes 10^5 	ext{ km/s}) 	imes (365.25 	imes 24 	imes 3600 	ext{ s}) pprox 9.46 	imes 10^{12} 	ext{ km}$$
3. **الفرسخ الفلكي (Parsec - pc):**
   المسافة التي يصنع عندها نصف قطر مدار الأرض زاوية اختلاف منظر قدرها ثانية قوسية واحدة ($1''''$):
   $$1 	ext{ pc} pprox 3.26 	ext{ light-years} pprox 3.086 	imes 10^{13} 	ext{ km}$$', 3, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'lifecycle', 'مراحل حياة النجوم', 'سديم -> نجم أولي -> تتابع رئيسي (اندماج الهيدروجين) -> عملاق أحمر -> قزم أبيض (للنجوم الصغيرة) أو سوبرنوفا ونجم نيوتروني/ثقب أسود (للنجوم العملاقة).', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'units', 'وحدات المسافات الفلكية', 'الوحدة الفلكية (150 مليون كم للنظام الشمسي)، السنة الضوئية (9.46 تريليون كم)، والفرسخ الفلكي (3.26 سنة ضوئية).', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب المسافة بوحدة السنة الضوئية', 'نجم فلكي يبعد عن الأرض مسافة قدرها 10 فراسخ فلكية (10 pc). كم تبلغ هذه المسافة بوحدة السنوات الضوئية؟', 'المسافة بالسنين الضوئية = المسافة بالفراسخ × 3.26 = 10 × 3.26 = 32.6 سنة ضوئية.', 'كل فرسخ فلكي واحد يعادل 3.26 سنة ضوئية تقريباً.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما المرحلة النهائية التي ستؤول إليها شمسنا بعد انتهاء وقود الهيدروجين في قلبها؟', '["قزم أبيض", "ثقب أسود عملاق", "نجم نيوتروني نابض", "مستعر أعظم ينفجر كلياً"]'::jsonb, '"قزم أبيض"'::jsonb, 'الشمس نجم متوسط الكتلة يتحول في نهاية حياته إلى عملاق أحمر ثم ينكمش قلبه المتبقي إلى قزم أبيض مدعوم بضغط الإلكترونات.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# النجوم ونشوءها وتطورها والمسافات الفلكية

## 1. نشوء النجوم ودورة حياتها (Stellar Evolution):
1. **السديم الكوني (Nebula):**
   تبدأ ولادة النجوم داخل سحب شاسعة وكثيفة من الغاز (الهيدروجين أساساً) والغبار تسمى السدم.
2. **الانكماش الجاذبي والنجم الأولي (Protostar):**
   بفعل الجاذبية، تنكمش مادة السديم نحو المركز وترتفع درجة حرارته وضغطه تدريجياً.
3. **بدء الاندماج النووي (نجم التتابع الرئيسي):**
   عندما تصل درجة حرارة القلب إلى حوالي $10 - 15$ مليون درجة مئوية، يبدأ اندماج الهيدروجين إلى هيليوم، فيولد النجم إشعاعاً هائلاً ويصل إلى حالة **التوازن الهيدروستاتيكي** (توازن بين قوى الجاذبية التي تسعى لضغط النجم نحو الداخل، وضغط الإشعاع النووي الذي يدفعه نحو الخارج).
   - تعيش شمسنا في مرحلة التتابع الرئيسي منذ 4.6 مليار سنة، وستبقى فيها لنحو 5 مليارات سنة أخرى.

## 2. المصير النهائي للنجوم (حسب الكتلة):
عندما ينفد وقود الهيدروجين من قلب النجم، يتوقف التوازن ويبدأ النجم مرحلة الاحتضار وفقاً لكتلته:
1. **النجوم متوسطة الكتلة (مثل الشمس - حتى 8 كتل شمسية):**
   - يتمدد الغلاف الخارجي ليصبح **عملاقاً أحمر (Red Giant)**.
   - يقذف غلافه الخارجي مكوناً سديماً كوكبياً، بينما ينكمش قلبه المتبقي مشكلاً **قزماً أبيض (White Dwarf)** فائق الكثافة مدعوماً بضغط انفطار الإلكترونات (حد تشاندراسيخار $1.4 M_\odot$).
2. **النجوم الضخمة والعملاقة (أكبر من 8 كتل شمسية):**
   - تتحول إلى **عملاق أحمر فائق (Red Supergiant)** ويدمج عناصر أثقل حتى يصل للحديد.
   - ينهار القلب فجأة في انفجار كارثي مروع يسمى **المستعر الأعظم (السوبرنوفا - Supernova)** يضيء أكثر من مجرة بأكملها.
   - بقايا القلب تنهار إل', 'نشوء النجوم, السديم, التتابع الرئيسي, العملاق الأحمر, القزم الأبيض, السوبرنوفا, الثقب الأسود, السنة الضوئية', 1);

    RAISE NOTICE 'Complete Grade 12 Physics ingestion (51 lessons across 9 units) finished successfully!';
END $PHYSICS12_SEED$;