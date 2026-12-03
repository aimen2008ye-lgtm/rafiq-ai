-- Complete Grade 9 Science Curriculum Seed for Rafiq AI
BEGIN;

-- 1. Insert 'العلوم' in subjects if not exists

DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM subjects WHERE code = 'science') THEN
        INSERT INTO subjects (id, name, code, sort_order)
        VALUES (5, 'العلوم', 'science', 5);
    END IF;
END $$;

-- 2. Link Science to Grade 9 in grade_subjects

DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM grade_subjects WHERE grade_id = 9 AND subject_id = 5) THEN
        INSERT INTO grade_subjects (id, grade_id, subject_id)
        VALUES (9, 9, 5);
    END IF;
END $$;

-- 3. Insert Parts 1 & 2 for Science in parts

DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM parts WHERE grade_subject_id = 9 AND part_number = 1) THEN
        INSERT INTO parts (id, grade_subject_id, part_number, title)
        VALUES (17, 9, 1, 'الجزء الأول');
    END IF;
    IF NOT EXISTS (SELECT 1 FROM parts WHERE grade_subject_id = 9 AND part_number = 2) THEN
        INSERT INTO parts (id, grade_subject_id, part_number, title)
        VALUES (18, 9, 2, 'الجزء الثاني');
    END IF;
END $$;

-- Unit: المحاليل وطرق تحضيرها (الجزء الأول - العلوم)

INSERT INTO units (id, part_id, title, sort_order, is_published)
VALUES (20, 17, 'المحاليل وطرق تحضيرها', 1, true)
ON CONFLICT (part_id, sort_order) DO UPDATE
SET title = EXCLUDED.title, is_published = true;

-- Lesson: المحلول ومكوناته

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (40, 20, 'المحلول ومكوناته', 'أن يتعرف الطالب على مفهوم المحلول، والفرق بين المذيب والمذاب، وكيفية تكوين المحاليل المتجانسة.', '# المحلول ومكوناته

## 1. ما هو المحلول؟
المحلول هو مخلوط متجانس من مادتين أو أكثر لا يمكن التمييز بين مكوناته بالعين المجردة.

## 2. مكونات المحلول:
- **المذيب (Solvent):** المادة التي توجد بنسبة أكبر في المحلول وتعمل على إذابة المذاب، مثل الماء (ويعتبر الماء مذيباً عاماً).
- **المذاب (Solute):** المادة التي توجد بنسبة أقل وتتفكك وتنتشر دقائقها بين جزيئات المذيب، مثل ملح الطعام أو السكر.

## 3. تكوّن المحلول:
عند وضع كمية من الملح في الماء، تتخلل دقائق الملح المسافات البينية لجزيئات الماء وتنتشر بانتظام، فيتكون محلول مائي متجانس.', 1, true)
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (100, 40, 'concept', 'مفهوم المحلول', 'المحلول خليط متجانس التركيب والخواص في جميع أجزائه، بحيث تبدو المكونات كمادة واحدة متجانسة.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (101, 40, 'components', 'المذيب والمذاب', 'المذيب هو الوسط المشتت ذو الكمية الأكبر، بينما المذاب هو المادة المنتشرة ذات الكمية الأقل.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (102, 40, 'application', 'الماء كمذيب قطبي', 'يمتلك الماء قدرة فائقة على إذابة العديد من المركبات الأيونية والقطبية بسبب قطبيته العالية ورابطته الهيدروجينية.', 3, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (100, 40, 'تحديد مكونات المحلول المائي السكري', 'عند إذابة 10 جرامات من السكر في 100 جرام من الماء النقي، حدد كلاً من المذيب والمذاب مع التعليل.', 'المذيب هو الماء لأنه يوجد بالنسبة الأكبر (100 جرام)، والمذاب هو السكر لأنه يوجد بالنسبة الأقل (10 جرامات).', 'المادة الأكثر وفرة في المحلول تمثل المذيب، بينما المادة الأقل تمثل المذاب.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (100, 40, 'multiple_choice', 'ما هو المكون الذي يتواجد بنسبة أكبر في المحلول ويعمل على تفكيك جزيئات المادة الأخرى؟', '[{"id": "أ", "text": "المذيب"}, {"id": "ب", "text": "المذاب"}, {"id": "ج", "text": "الراسب"}, {"id": "د", "text": "المعلق"}]'::jsonb, '"أ"'::jsonb, 'المذيب هو المادة الموجودة بالنسبة الأكبر في المحلول وتقوم بإذابة المذاب مثل الماء في المحاليل المائية.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (100, 40, 1, 'المحلول مخلوط متجانس من مادتين أو أكثر يتكون من مذيب ومذاب. المذيب يوجد بنسبة أكبر والمذاب بنسبة أقل. الماء مذيب عام قطبي.', 'المحلول ومكوناته')
ON CONFLICT (id) DO NOTHING;

-- Lesson: أهم أنواع المحاليل وطرق تحضيرها

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (41, 20, 'أهم أنواع المحاليل وطرق تحضيرها', 'أن يصنف الطالب المحاليل حسب حالة المادة (صلب، سائل، غاز) وحسب درجة التشبع (مشبع، غير مشبع، فوق مشبع).', '# أنواع المحاليل وطرق تحضيرها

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
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (103, 41, 'classification', 'تصنيف المحاليل حسب التشبع', 'المحلول المشبع يحتوي على أقصى كمية من المذاب، وغير المشبع يقبل المزيد، وفوق المشبع غير مستقر.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (104, 41, 'preparation', 'طرق التحضير', 'تحضير المحاليل القياسية يتطلب وزناً دقيقاً للمذاب وإذابته في حجم محدد من المذيب باستخدام دورق عياري.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (101, 41, 'التمييز بين المحلول المشبع وغير المشبع', 'أضيفت بلورة صغيرة من السكر إلى كأس به محلول سكري، فلوحظ أنها ذابت واختفت تماماً. ما نوع المحلول الأصلي؟', 'المحلول الأصلي غير مشبع، لأنه كان قادراً على إذابة كمية إضافية من المذاب عند نفس درجة الحرارة.', 'المحلول غير المشبع يستوعب المزيد من المذاب، بينما المشبع لا يذيب البلورة وتبقى كما هي.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (101, 41, 'multiple_choice', 'يُعد الهواء الجوي مثالاً على محلول من نوع:', '[{"id": "أ", "text": "غاز في غاز"}, {"id": "ب", "text": "غاز في سائل"}, {"id": "ج", "text": "سائل في غاز"}, {"id": "د", "text": "صلب في غاز"}]'::jsonb, '"أ"'::jsonb, 'الهواء الجوي خليط متجانس من غازات متعددة (نيتروجين، أكسجين وغيرها) فيعتبر محلولاً من نوع غاز في غاز.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (101, 41, 1, 'أنواع المحاليل: مشبعة، غير مشبعة، وفوق مشبعة. وحسب الحالة الفيزيائية: صلب في سائل، سائل في سائل، غاز في سائل، غاز في غاز.', 'أهم أنواع المحاليل وطرق تحضيرها')
ON CONFLICT (id) DO NOTHING;

-- Unit: الحموض والقواعد (الجزء الأول - العلوم)

INSERT INTO units (id, part_id, title, sort_order, is_published)
VALUES (21, 17, 'الحموض والقواعد', 2, true)
ON CONFLICT (part_id, sort_order) DO UPDATE
SET title = EXCLUDED.title, is_published = true;

-- Lesson: أهمية وصفات الحموض والقواعد

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (42, 21, 'أهمية وصفات الحموض والقواعد', 'أن يتعرف الطالب على خواص الحموض والقواعد، واستخدام الأدلة والكواشف للتمييز بينهما.', '# الحموض والقواعد في حياتنا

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
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (105, 42, 'properties_acids', 'خواص الحموض', 'الحموض تحتوي على الهيدروجين وتحمر ورقة تباع الشمس وتتفاعل مع الفلزات كالمغنيسيوم والخارصين.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (106, 42, 'properties_bases', 'خواص القواعد', 'القواعد تزرق ورقة تباع الشمس ولها ملمس زلق وصابوني وتتفاعل مع الحموض لتكوين أملاح.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (102, 42, 'التمييز بين الحمض والقاعدة بورقة تباع الشمس', 'لديك سائلان شفافان (أ) و (ب)، غُمرت ورقة تباع شمس زرقاء في (أ) فتحولت إلى اللون الأحمر، وغُمرت ورقة حمراء في (ب) فتحولت إلى الأزرق. ما طبيعة السائلين؟', 'السائل (أ) حمضي لأنه أحمر ورقة تباع الشمس الزرقاء، والسائل (ب) قاعدي لأنه أزرق ورقة تباع الشمس الحمراء.', 'الأدلة مثل تباع الشمس تكشف عن أيونات الهيدروجين (حمض) أو أيونات الهيدروكسيد (قاعدة).', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (102, 42, 'multiple_choice', 'عند غمس ورقة تباع الشمس الحمراء في محلول هيدروكسيد الصوديوم، فإن لونها يتحول إلى:', '[{"id": "أ", "text": "الأزرق"}, {"id": "ب", "text": "الأصفر"}, {"id": "ج", "text": "الأخضر"}, {"id": "د", "text": "يبقى أحمر دون تغيير"}]'::jsonb, '"أ"'::jsonb, 'هيدروكسيد الصوديوم مادة قاعدية، والقواعد تحول ورقة تباع الشمس الحمراء إلى اللون الأزرق.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (102, 42, 1, 'الحموض ذات طعم حامض وتحمر تباع الشمس وتنتج أيون الهيدروجين. القواعد ذات طعم مر وملمس صابوني وتزرق تباع الشمس وتنتج أيون الهيدروكسيد.', 'أهمية وصفات الحموض والقواعد')
ON CONFLICT (id) DO NOTHING;

-- Lesson: تدرج الحموض والقواعد في قوتها

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (43, 21, 'تدرج الحموض والقواعد في قوتها', 'أن يفهم الطالب مفهوم الرقم الهيدروجيني (pH) ومقياس الحموضة وتدرج القوة بين الأحماض والقواعد.', '# الرقم الهيدروجيني وقوة الحموض والقواعد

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
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (107, 43, 'ph_scale', 'مقياس الرقم الهيدروجيني', 'مقياس الـ pH من 0 إلى 14، 7 متعادل، أقل من 7 حمضي، وأكثر من 7 قاعدي.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (108, 43, 'ionization', 'التأين وقوة المحلول', 'الحمض القوي يتفكك كلياً لأيونات هيدروجين بينما الحمض الضعيف يتفكك جزئياً.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (103, 43, 'مقارنة قوة محاليل مختلفة بـ pH', 'محلولان: المحلول (س) قيمة pH له تساوي 2، والمحلول (ص) قيمة pH له تساوي 5. أي المحلولين أكثر حموضة؟', 'المحلول (س) أكثر حموضة من المحلول (ص)، لأن تركيز أيونات الهيدروجين يزداد كلما انخفضت قيمة الرقم الهيدروجيني دون 7.', 'في مقياس الـ pH، القيمة الأقل تدل على حمضية أعلى.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (103, 43, 'multiple_choice', 'إذا كانت قيمة الرقم الهيدروجيني (pH) لمحلول ما تساوي 12، فإن هذا المحلول يعتبر:', '[{"id": "أ", "text": "قاعدياً قوياً"}, {"id": "ب", "text": "حمضياً قوياً"}, {"id": "ج", "text": "متعادلاً"}, {"id": "د", "text": "حمضياً ضعيفاً"}]'::jsonb, '"أ"'::jsonb, 'القيم الأكبر من 7 تشير لمحاليل قاعدية، والقيم القريبة من 14 مثل 12 تدل على قاعدة قوية.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (103, 43, 1, 'مقياس pH من 0 إلى 14: 7 متعادل، أقل من 7 حمضي، أكبر من 7 قاعدي. الأحماض القوية تتأين كلياً مثل HCl والقواعد القوية مثل NaOH.', 'تدرج الحموض والقواعد في قوتها')
ON CONFLICT (id) DO NOTHING;

-- Unit: دور التفاعلات الكيميائية للحموض والقواعد في حياتنا (الجزء الأول - العلوم)

INSERT INTO units (id, part_id, title, sort_order, is_published)
VALUES (22, 17, 'دور التفاعلات الكيميائية للحموض والقواعد في حياتنا', 3, true)
ON CONFLICT (part_id, sort_order) DO UPDATE
SET title = EXCLUDED.title, is_published = true;

-- Lesson: تفاعل الحموض والقواعد

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (44, 22, 'تفاعل الحموض والقواعد', 'أن يتعرف الطالب على تفاعل التعادل بين الحمض والقاعدة وإنتاج الملح والماء.', '# تفاعل التعادل (Neutralization)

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
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (109, 44, 'neutralization', 'معادلة التعادل', 'تفاعل التعادل: أيون H+ من الحمض يتحد مع أيون OH- من القاعدة لإنتاج جزيء الماء H2O بالإضافة للأيونات المكونة للملح.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (110, 44, 'applications', 'تطبيقات التعادل في الطب والزراعة', 'مضادات الحموضة تعادل زيادة إفراز حمض الهيدروكلوريك في المعدة وتخفف الحرقة.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (104, 44, 'كتابة معادلة التعادل', 'اكتب معادلة التفاعل بين حمض النيتريك (HNO3) وهيدروكسيد البوتاسيوم (KOH).', 'HNO3 + KOH → KNO3 + H2O
ينتج نترات البوتاسيوم (ملح) والماء.', 'تفاعل حمض مع هيدروكسيد فلز يعطي دائماً ملحاً وماء.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (104, 44, 'multiple_choice', 'الناتج المشترك لجميع تفاعلات التعادل بين الحموض والقواعد هو:', '[{"id": "أ", "text": "الماء والملح"}, {"id": "ب", "text": "غاز الهيدروجين والماء"}, {"id": "ج", "text": "غاز الأكسجين والملح"}, {"id": "د", "text": "حمض جديد وقاعدة جديدة"}]'::jsonb, '"أ"'::jsonb, 'تفاعل التعادل بين أي حمض وقاعدة ينتج دائماً ملحاً وماء: حمض + قاعدة ← ملح + ماء.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (104, 44, 1, 'تفاعل التعادل هو اتحاد الحمض مع القاعدة لإنتاج ملح وماء: HCl + NaOH -> NaCl + H2O. يستخدم في علاج حموضة المعدة ومعالجة التربة.', 'تفاعل الحموض والقواعد')
ON CONFLICT (id) DO NOTHING;

-- Lesson: أثر الحموض في أملاح الفلزات

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (45, 22, 'أثر الحموض في أملاح الفلزات', 'أن يدرس الطالب تفاعل الحموض مع كربونات الفلزات وتصاعد غاز ثاني أكسيد الكربون.', '# تفاعل الحموض مع أملاح الفلزات

## 1. تفاعل الحموض مع كربونات وبيكربونات الفلزات:
عند إضافة حمض مخفف إلى ملح كربونات فلز (مثل كربونات الكالسيوم أو الحجر الجيري)، يحدث فوران شديد ويتصاعد غاز ثاني أكسيد الكربون:
كربونات الكالسيوم + حمض الهيدروكلوريك ← كلوريد الكالسيوم + ماء + ثاني أكسيد الكربون
CaCO3 + 2HCl → CaCl2 + H2O + CO2↑

## 2. الكشف عن غاز ثاني أكسيد الكربون:
يعكر غاز ثاني أكسيد الكربون ماء الجير الرائق [محلول هيدروكسيد الكالسيوم Ca(OH)2] بسبب تكون راسب أبيض غير ذائب من كربونات الكالسيوم.', 2, true)
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (111, 45, 'reaction_carbonates', 'التفاعل مع الكربونات', 'الحموض تحلل أملاح الكربونات محررة غاز ثاني أكسيد الكربون مع تشكل فقاعات فوران.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (112, 45, 'limewater_test', 'الكشف بماء الجير', 'ماء الجير الرائق يتعكر عند إمرار غاز CO2 فيه لتشكل كربونات الكالسيوم الشحيحة الذوبان.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (105, 45, 'أثر الخل على قشرة البيض', 'ماذا يحدث عند وضع بيضة في كأس يحتوي على الخل المنزلي لعدة ساعات؟ فسر علمياً.', 'تتآكل قشرة البيضة الصلبة ويحدث فوران وتصاعد فقاعات غازية، لأن قشرة البيض تتكون من كربونات الكالسيوم التي تتفاعل مع حمض الخليك متحرراً غاز CO2.', 'تتفاعل الحموض مع كربونات الفلزات وتذيبها محررة غاز ثاني أكسيد الكربون.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (105, 45, 'multiple_choice', 'الغاز المتصاعد عند تفاعل حمض الهيدروكلوريك مع كربونات الصوديوم هو:', '[{"id": "أ", "text": "ثاني أكسيد الكربون"}, {"id": "ب", "text": "الهيدروجين"}, {"id": "ج", "text": "الأكسجين"}, {"id": "د", "text": "النيتروجين"}]'::jsonb, '"أ"'::jsonb, 'تفاعل الأحماض مع أملاح الكربونات والبيكربونات يؤدي دائماً إلى تصاعد غاز ثاني أكسيد الكربون (CO2).', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (105, 45, 1, 'تتفاعل الحموض مع كربونات الفلزات محررة غاز ثاني أكسيد الكربون والماء والملح. يعكر غاز CO2 ماء الجير الرائق.', 'أثر الحموض في أملاح الفلزات')
ON CONFLICT (id) DO NOTHING;

-- Lesson: المطر الحمضي

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (46, 22, 'المطر الحمضي', 'أن يتعرف الطالب على ظاهرة المطر الحمضي، أسباب تكونه، وآثاره البيئية على المباني والتربة والغابات.', '# المطر الحمضي وآثاره البيئية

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
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (113, 46, 'acid_rain_cause', 'أسباب تشكل المطر الحمضي', 'الانبعاثات الصناعية المحتوية على SO2 و NO2 تذوب في بخار ماء السحب مكونة أحماضاً قوية.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (114, 46, 'environmental_impact', 'الأثر البيئي وطرق الحد منه', 'يؤدي المطر الحمضي لموت الغابات وتآكل الآثار. للحد منه تستخدم الفلاتر والمرشحات في المصانع.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (106, 46, 'تفسير تآكل تماثيل الرخام بالمدن الصناعية', 'علل: تتآكل التماثيل والمباني الأثرية الرخامية في المناطق القريبة من المصانع بسرعة تفوق مثيلاتها في المناطق الريفية.', 'بسبب سقوط الأمطار الحمضية الناتجة عن انبعاثات المصانع، حيث يتفاعل حمض الكبريتيك والنيتريك في المطر مع كربونات الكالسيوم المكونة للرخام والحجر الجيري ويؤدي لذوبانها وتفتتها.', 'المطر الحمضي يتفاعل مع الصخور الجيرية والرخام ويتلفها.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (106, 46, 'multiple_choice', 'ينتج المطر الحمضي بشكل رئيسي عن ذوبان غازين في مياه الأمطار هما:', '[{"id": "أ", "text": "أكاسيد الكبريت وأكاسيد النيتروجين"}, {"id": "ب", "text": "الأكسجين والنيتروجين"}, {"id": "ج", "text": "الميثان والهيليوم"}, {"id": "د", "text": "الهيدروجين وبخار الماء"}]'::jsonb, '"أ"'::jsonb, 'أكاسيد الكبريت وأكاسيد النيتروجين تنبعث من الوقود الأحفوري وتذوب في المطر مكونة أحماضاً تسقط كمطر حمضي.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (106, 46, 1, 'المطر الحمضي ذو pH أقل من 5.6، ينتج عن أكاسيد الكبريت والنيتروجين. يسبب تآكل المباني الحجرية وموت الكائنات المائية وتلف الغابات.', 'المطر الحمضي')
ON CONFLICT (id) DO NOTHING;

-- Unit: الإنسان والفضاء الكوني (الجزء الأول - العلوم)

INSERT INTO units (id, part_id, title, sort_order, is_published)
VALUES (23, 17, 'الإنسان والفضاء الكوني', 4, true)
ON CONFLICT (part_id, sort_order) DO UPDATE
SET title = EXCLUDED.title, is_published = true;

-- Lesson: الكون

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (47, 23, 'الكون', 'أن يتعرف الطالب على مكونات الكون من مجرات ونجوم وكواكب وسدم، وموقع المجموعة الشمسية في مجرة درب التبانة.', '# الكون الفسيح ومكوناته

## 1. تعريف الكون:
هو الفضاء الشاسع غير المحدود الممتد الذي يحتوي على بلايين المجرات والنجوم والكواكب والأجرام السماوية والمادة والطاقة.

## 2. المكونات الأساسية للكون:
- **المجرات (Galaxies):** تجمعات هائلة تضم مليارات النجوم والغازات والغبار الكوني. مجرتنا هي «مجرة درب التبانة» (أو درب اللبانة) وهي مجرة لولبية حلزونية.
- **النجوم (Stars):** أجرام سماوية غازية مضيئة وملتهبة وساخنة بذاتها، تولد طاقتها بالاندماج النووي، وأقربها إلينا هو الشمس.
- **الكواكب (Planets):** أجرام سماوية معتمة تدور حول النجوم وتعكس ضوءها، وتضم مجموعتنا الشمسية 8 كواكب رئيسية.
- **السدم (Nebulae):** سحب كونية ضخمة من الغازات والغبار تمثل مهد ولادة النجوم.', 1, true)
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (115, 47, 'universe_structure', 'بنية الكون والمجرات', 'الكون يضم مليارات المجرات، ومجرتنا درب التبانة حلزونية الشكل تقع شمسنا في أحد أذرعها.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (116, 47, 'stars_planets', 'الفرق بين النجوم والكواكب', 'النجوم أجسام مضيئة بذاتها ومصدر للطاقة، بينما الكواكب معتمة تستمد ضوءها من نجمها الأم.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (107, 47, 'قياس المسافات الكونية بالسنة الضوئية', 'لماذا لا يستخدم العلماء وحدة الكيلومتر لقياس المسافات بين النجوم والمجرات، وما الوحدة المستخدمة بديلاً عنها؟', 'لأن المسافات بين النجوم شاسعة جداً ويصعب التعبير عنها بالكيلومترات، وتستخدم وحدة «السنة الضوئية» (المسافة التي يقطعها الضوء في سنة كاملة وتساوي حوالي 9.46 تريليون كم).', 'سرعة الضوء 300 ألف كم/ثانية، فالسنة الضوئية مقياس مسافة فلكية للأجرام البعيدة.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (107, 47, 'multiple_choice', 'تنتمي مجموعتنا الشمسية إلى مجرة لولبية حلزونية تُعرف باسم:', '[{"id": "أ", "text": "درب التبانة"}, {"id": "ب", "text": "المرأة المسلسلة (أندروميدا)"}, {"id": "ج", "text": "سحابة ماجلان"}, {"id": "د", "text": "قنطورس"}]'::jsonb, '"أ"'::jsonb, 'مجموعتنا الشمسية تقع في أحد أذرع مجرة درب التبانة الحلزونية.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (107, 47, 1, 'الكون فضاء غير محدود يحتوي على المجرات والنجوم والكواكب. مجرتنا هي درب التبانة. تقاس المسافات الفلكية بالسنة الضوئية.', 'الكون')
ON CONFLICT (id) DO NOTHING;

-- Lesson: إرتياد الفضاء

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (48, 23, 'إرتياد الفضاء', 'أن يتعرف الطالب على وسائل استكشاف الفضاء من تلسكوبات وأقمار صناعية ومركبات فضائية ورواد فضاء.', '# إرتياد واستكشاف الفضاء

## 1. وسائل استكشاف الفضاء:
- **المراصد والتلسكوبات الفلكية:** الأرضية والفضائية (مثل تلسكوب هابل وجيمس ويب) لرصد الأشعة الكونية والضوء المنبعث من النجوم.
- **الأقمار الصناعية:** تدور حول الأرض في مدارات محددة وتستخدم للاتصالات، البث التلفزيوني، الأرصاد الجوية، والاستشعار عن بعد.
- **المسابير الفضائية:** مركبات غير مأهولة تُرسل في رحلات بعيدة لاستكشاف كواكب ومذنبات المجموعة الشمسية.
- **محطات الفضاء الدولية (ISS):** مختبرات علمية عملاقة تدور حول الأرض مجهزة لإقامة رواد الفضاء لفترات طويلة وإجراء التجارب في بيئة انعدام الجاذبية.

## 2. صعوبات إرتياد الفضاء:
- انعدام الجاذبية وتأثيره على ضمور العضلات وهشاشة العظام.
- غياب الأكسجين والضغط الجوي والحاجة لبدلات فضائية خاصة.
- الإشعاعات الكونية الضارة ودرجات الحرارة الشديدة التباين.', 2, true)
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (117, 48, 'space_tools', 'أدوات ريادة الفضاء', 'التلسكوبات، الصواريخ الفضائية، الأقمار الصناعية، والمحطات المأهولة تمثل منظومة غزو الفضاء.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (118, 48, 'astronaut_challenges', 'تحديات بيئة الفضاء', 'انعدام الجاذبية، الإشعاع الكوني، ونقص الأكسجين تتطلب تقنيات دعم حياة فائقة التطور.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (108, 48, 'أهمية بدلة رائد الفضاء', 'لماذا لا يمكن لرائد الفضاء الخروج إلى الفضاء الخارجي بدون ارتداء البدلة الفضائية المخصصة؟', 'لأن الفضاء الخارجي فراغ يخلو من الأكسجين والضغط الجوي، وبه إشعاعات كونية خطيرة وتباين حراري حاد؛ فتوفر البدلة الأكسجين والضغط المناسب والعزل الحراري والحماية من الإشعاع.', 'بدلة الفضاء تعد بمثابة سفينة فضائية مصغرة تحافظ على استقرار وظائف الجسم الحيوية.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (108, 48, 'multiple_choice', 'أجهزة تدور حول الأرض وتُستخدم في البث التلفزيوني ونقل الاتصالات ومراقبة الطقس تسمى:', '[{"id": "أ", "text": "الأقمار الصناعية"}, {"id": "ب", "text": "المذنبات"}, {"id": "ج", "text": "النيازك"}, {"id": "د", "text": "السدم"}]'::jsonb, '"أ"'::jsonb, 'الأقمار الصناعية أجهزة صناعية تُطلق في مدارات حول الأرض لخدمة الاتصالات والطقس والاستكشاف العلمي.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (108, 48, 1, 'استكشاف الفضاء يتم عبر التلسكوبات، الأقمار الصناعية، المحطات الفضائية والمسابير. يواجه رواد الفضاء انعدام الجاذبية والإشعاع الفضائي.', 'إرتياد الفضاء')
ON CONFLICT (id) DO NOTHING;

-- Unit: المغناطيسية والحث الكهرومغناطيسي (الجزء الأول - العلوم)

INSERT INTO units (id, part_id, title, sort_order, is_published)
VALUES (24, 17, 'المغناطيسية والحث الكهرومغناطيسي', 5, true)
ON CONFLICT (part_id, sort_order) DO UPDATE
SET title = EXCLUDED.title, is_published = true;

-- Lesson: المغناطيس وطرق التمغنط

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (49, 24, 'المغناطيس وطرق التمغنط', 'أن يتعرف الطالب على خواص المغناطيس، أقطابه، وطرق التمغنط (بالدلك، باللمس، بالتيار الكهربائي).', '# المغناطيس وطرائق التمغنط

## 1. خواص المغناطيس:
- يجذب المواد المغناطيسية مثل الحديد والصلب والنيكل والكوبالت.
- له قطبان: قطب شمالي (ش / N) وقطب جنوبي (ج / S).
- الأقطاب المغناطيسية المتشابهة تتنافر، والمختلفة تتجاذب.
- تتركز قوة المغناطيس عند قطبيه وتنعدم في منتصفه.

## 2. طرائق التمغنط:
1. **التمغنط بالدلك:** دلك مسمار حديدي بقطب مغناطيسي في اتجاه واحد عدة مرات.
2. **التمغنط بالتأثير (اللمس أو الحث):** تقريب مادة مغناطيسية من مغناطيس قوي.
3. **التمغنط بالكهرباء:** لف سلك معزول حول قضيب حديدي وتمرير تيار كهربائي مستمر فيه.', 1, true)
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (119, 49, 'magnetic_poles', 'أقطاب المغناطيس والمجال', 'لكل مغناطيس قطبان شمالي وجنوبي، وتخرج خطوط المجال من القطب الشمالي نحو الجنوبي.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (120, 49, 'magnetization_methods', 'طرق التمغنط', 'الدلك، التأثير، والكهرباء هي الطرق الأساسية لتحويل الحديد العادي إلى مغناطيس.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (109, 49, 'قاعدة الأقطاب المتجاذبة والمتنافرة', 'عُلق مغناطيس تعليقاً حراً وقُرب قطب شمالي لمغناطيس آخر من قطبه الشمالي، فماذا يحدث؟ ولماذا؟', 'يتنافران ويبتعد المغناطيس المعلق، لأن الأقطاب المغناطيسية المتشابهة تتنافر.', 'الأقطاب المتشابهة تتنافر دائماً (شمالي مع شمالي، أو جنوبي مع جنوبي).', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (109, 49, 'multiple_choice', 'تتركز قوة الجذب في المغناطيس عند:', '[{"id": "أ", "text": "القطبين"}, {"id": "ب", "text": "المنتصف"}, {"id": "ج", "text": "الحواف الجانبية"}, {"id": "د", "text": "تتوزع بالتساوي تماماً"}]'::jsonb, '"أ"'::jsonb, 'قوة المغناطيس تتركز عند القطبين (الشمالي والجنوبي) وتنعدم في منطقة الوسط.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (109, 49, 1, 'المغناطيس له قطبان: شمالي وجنوبي، الأقطاب المتشابهة تتنافر والمختلفة تتجاذب. طرق التمغنط: بالدلك، بالتأثير، وبالتيار الكهربائي.', 'المغناطيس وطرق التمغنط')
ON CONFLICT (id) DO NOTHING;

-- Lesson: أهمية المغناطيس الكهربائي في حياتنا

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (50, 24, 'أهمية المغناطيس الكهربائي في حياتنا', 'أن يشرح الطالب تركيب المغناطيس الكهربائي وكيفية زيادة شدته وتطبيقاته اليومية والصناعية.', '# المغناطيس الكهربائي وتطبيقاته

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
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (121, 50, 'electromagnet_design', 'تركيب المغناطيس الكهربائي', 'المغناطيس الكهربائي مؤقت، يعمل فقط عند مرور التيار ويفقد مغنطته عند قطعه.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (122, 50, 'practical_uses', 'تطبيقات صناعية وطبية', 'الجرس الكهربائي، المحركات، وروافع الخردة وأجهزة الرنين المغناطيسي تعتمد عليه.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (110, 50, 'زيادة قوة المغناطيس الكهربائي', 'اقترح طريقتين لمضاعفة قوة المغناطيس الكهربائي المستخدم في تجربة مدرسية.', '1) زيادة عدد لفات السلك النحاسي حول ساق الحديد. 2) زيادة شدة التيار الكهربائي بإضافة بطارية إضافية على التوالي.', 'شدة المجال المغناطيسي تتناسب طردياً مع عدد اللفات وشدة التيار الكهربائي.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (110, 50, 'multiple_choice', 'يفقد المغناطيس الكهربائي خاصية الجذب المغناطيسي تماماً عندما:', '[{"id": "أ", "text": "ينقطع التيار الكهربائي عنه"}, {"id": "ب", "text": "يزداد عدد لفات الملف"}, {"id": "ج", "text": "يوضع بداخله حديد مطاوع"}, {"id": "د", "text": "تنخفض درجة حرارة السلك"}]'::jsonb, '"أ"'::jsonb, 'المغناطيس الكهربائي مغناطيس مؤقت، تنشأ مغنطته بتدفق التيار وتزول فور انقطاعه.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (110, 50, 1, 'المغناطيس الكهربائي يتكون من ملف يمر به تيار حول حديد مطاوع. تزداد قوته بزيادة عدد اللفات والتيار. يدخل في الجرس الكهربائي والروافع.', 'أهمية المغناطيس الكهربائي في حياتنا')
ON CONFLICT (id) DO NOTHING;

-- Lesson: الحث الكهرومغناطيسي وتطبيقاته في الحياة

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (51, 24, 'الحث الكهرومغناطيسي وتطبيقاته في الحياة', 'أن يتعرف الطالب على ظاهرة الحث الكهرومغناطيسي واكتشاف فاراداي ومبدأ عمل المولد الكهربائي (الدينامو).', '# الحث الكهرومغناطيسي والمولدات

## 1. ظاهرة الحث الكهرومغناطيسي:
هي ظاهرة توليد تيار كهربائي (يسمى تياراً تأثيرياً أو حثياً) وقوة دافعة كهربائية في موصل نتيجة تغير خطوط المجال المغناطيسي التي تقطع هذا الموصل. اكتشف هذه الظاهرة العالم الإنجليزي مايكل فاراداي.

## 2. المولد الكهربائي (الدينامو):
جهاز يحول الطاقة الميكانيكية (الحركية) إلى طاقة كهربائية بالحث الكهرومغناطيسي.
- **تركيبه:** ملف قابل للدوران بين قطبي مغناطيس قوي، حلقتان معدنيتان، وفرشاتان من الكربون.
- **عمله:** عند دوران الملف داخل المجال المغناطيسي يقطع خطوط الفيض فيتولد فيه تيار كهربائي متردد.

## 3. المحول الكهربائي (Transformer):
جهاز يستخدم لرفع أو خفض الجهد الكهربائي المتردد (محول رافع أو خافض) لنقل الطاقة الكهربائية بكفاءة عبر المسافات الطويلة.', 3, true)
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (123, 51, 'faraday_law', 'تجربة فاراداي', 'تحريك المغناطيس داخل ملف حلزوني يولد تياراً كهربائياً لحظياً يسجله الجلفانومتر.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (124, 51, 'generator_transformer', 'الدينامو والمحول', 'الدينامو يحول الحركة لكهرباء، والمحول يرفع أو يخفض الجهد لنقل الطاقة بفاقد قليل.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (111, 51, 'مبدأ عمل دينامو الدراجة الهوائية', 'كيف يضيء مصباح الدراجة الهوائية عند دوران عجلاتها دون وجود بطارية كيميائية؟', 'تدور أسطوانة الدينامو المتصلة بإطار العجلة فيدور مغناطيس داخل ملف ثابت، مما يولد تياراً كهربائياً حثياً يغذي المصباح ويضيئه.', 'تحول الطاقة الحركية لعجلة الدراجة إلى طاقة كهربائية عبر الحث الكهرومغناطيسي.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (111, 51, 'multiple_choice', 'الجهاز الذي يقوم بتحويل الطاقة الحركية (الميكانيكية) إلى طاقة كهربائية يُسمى:', '[{"id": "أ", "text": "المولد الكهربائي (الدينامو)"}, {"id": "ب", "text": "المحرك الكهربائي"}, {"id": "ج", "text": "المكثف الكهربائي"}, {"id": "د", "text": "الأميتر"}]'::jsonb, '"أ"'::jsonb, 'المولد الكهربائي (الدينامو) يحول الطاقة الميكانيكية إلى طاقة كهربائية بناءً على الحث الكهرومغناطيسي.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (111, 51, 1, 'الحث الكهرومغناطيسي هو توليد تيار بتغير المجال المغناطيسي (فاراداي). الدينامو يحول الطاقة الحركية لكهربائية والمحول يعدل الجهد.', 'الحث الكهرومغناطيسي وتطبيقاته في الحياة')
ON CONFLICT (id) DO NOTHING;

-- Lesson: الموجات الكهرومغناطيسية

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (52, 24, 'الموجات الكهرومغناطيسية', 'أن يتعرف الطالب على طبيعة الموجات الكهرومغناطيسية وسرعتها وأقسام الطيف الكهرومغناطيسي واستخداماته.', '# الموجات الكهرومغناطيسية والطيف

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
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (125, 52, 'em_nature', 'طبيعة الموجة الكهرومغناطيسية', 'موجة مستعرضة لا تحتاج لوسط مادي وتنتقل في الفراغ بسرعة 300,000 كم/ث.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (126, 52, 'spectrum_types', 'أقسام الطيف وتطبيقاتها', 'يشمل الطيف موجات الراديو، الضوء المرئي، الأشعة السينية، وأشعة جاما عالية الطاقة.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (112, 52, 'استخدام الأشعة السينية في الطب', 'لماذا تظهر العظام واضحة باللون الأبيض في صورة الأشعة السينية (X-ray) بينما تظهر الأنسجة الرخوة داكنة؟', 'لأن العظام تحتوي على الكالسيوم ذي الكثافة العالية الذي يمتص الأشعة السينية ويمنع نفاذها إلى فيلم الكشف، بينما تخترق الأشعة الأنسجة الرخوة والجلد بسهولة.', 'امتصاص الأشعة يعتمد على كثافة وتركيب النسيج البيولوجي.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (112, 52, 'multiple_choice', 'أعلى موجات الطيف الكهرومغناطيسي من حيث التردد والطاقة هي:', '[{"id": "أ", "text": "أشعة جاما"}, {"id": "ب", "text": "موجات الراديو"}, {"id": "ج", "text": "الأشعة تحت الحمراء"}, {"id": "د", "text": "الضوء المرئي"}]'::jsonb, '"أ"'::jsonb, 'أشعة جاما تمتلك أقصر طول موجي وأعلى تردد وطاقة في الطيف الكهرومغناطيسي.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (112, 52, 1, 'الموجات الكهرومغناطيسية مستعرضة تنتشر بالفراغ بسرعة الضوء. تشمل الراديو، الضوء المرئي، الأشعة السينية، وأشعة جاما الأكثر طاقة.', 'الموجات الكهرومغناطيسية')
ON CONFLICT (id) DO NOTHING;

-- Unit: الإخراج في الكائنات الحية (الجزء الأول - العلوم)

INSERT INTO units (id, part_id, title, sort_order, is_published)
VALUES (25, 17, 'الإخراج في الكائنات الحية', 6, true)
ON CONFLICT (part_id, sort_order) DO UPDATE
SET title = EXCLUDED.title, is_published = true;

-- Lesson: الإخراج في الطلائعيات (الأميبا)

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (53, 25, 'الإخراج في الطلائعيات (الأميبا)', 'أن يتعرف الطالب على مفهوم الإخراج وكيف تتخلص الكائنات وحيدة الخلية كالأميبا من الفضلات والماء الزائد بواسطة الفجوة المنقبضة.', '# الإخراج في الكائنات الدقيقة وحيدة الخلية

## 1. مفهوم الإخراج الحيوي:
هو تخلص الكائن الحي من الفضلات والمواد السامة الناتجة عن عمليات الأيض (التمثيل الغذائي) مثل اليوريا وثاني أكسيد الكربون والماء الزائد والأملاح.

## 2. الإخراج في الأميبا والبراميسيوم:
- **الفجوة المنقبضة (Contractile Vacuole):** هي العضية المتخصصة في تجميع الماء الزائد والأملاح الذائبة وطردها خارج الخلية للحفاظ على الضغط الأسموزي الداخلي.
- **الانتشار البسيط (Simple Diffusion):** يتم التخلص من الفضلات النيتروجينية وغاز ثاني أكسيد الكربون بالانتشار المباشر عبر الغشاء البلازمي الرقيق إلى الوسط المائي المحيط.', 1, true)
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (127, 53, 'excretion_definition', 'تعريف الإخراج الحيوي', 'التخلص من نواتج الهدم والتمثيل الغذائي الضارة للحفاظ على ثبات البيئة الداخلية للكائن.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (128, 53, 'contractile_vacuole', 'الفجوة المنقبضة', 'تجمع الفجوة المنقبضة الماء الزائد وتفرغه خارج غشاء الأميبا بانتظام لتمنع انفجار الخلية.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (113, 53, 'وظيفة الفجوة المنقبضة في مياه البرك', 'ماذا تتوقع أن يحدث لأميبا تعيش في بركة ماء عذب إذا تم تثبيط عمل الفجوة المنقبضة؟', 'سيتراكم الماء الداخلي داخل الخلية بالخاصية الأسموزية حتى تنتفخ وتنفجر الخلية وتموت الأميبا.', 'الفجوة المنقبضة تعمل كمضخة لطرد الماء الزائد وضبط التوازن المائي للخلية.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (113, 53, 'multiple_choice', 'العضية المسؤولة عن التخلص من الماء الزائد في الأميبا تسمى:', '[{"id": "أ", "text": "الفجوة المنقبضة"}, {"id": "ب", "text": "الفجوة الغذائية"}, {"id": "ج", "text": "الميتوكوندريا"}, {"id": "د", "text": "الريبوسوم"}]'::jsonb, '"أ"'::jsonb, 'الفجوة المنقبضة هي المسؤولة عن طرد الماء الزائد والحفاظ على التوازن الأسموزي في الأميبا والبراميسيوم.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (113, 53, 1, 'الإخراج هو التخلص من فضلات الأيض. في الأميبا يتم إخراج الفضلات بالانتشار عبر الغشاء والماء الزائد بواسطة الفجوة المنقبضة.', 'الإخراج في الطلائعيات (الأميبا)')
ON CONFLICT (id) DO NOTHING;

-- Lesson: الإخراج في النبات

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (54, 25, 'الإخراج في النبات', 'أن يشرح الطالب طرق الإخراج في النبات عبر الثغور (النتح) والعديسات والإدماع وتخزين الفضلات.', '# الإخراج عند النباتات

## 1. خصائص الإخراج في النبات:
النباتات لا تمتلك جهاز إخراج متخصص كالحيوانات، لأن معدل أيضها أبطأ، وفضلاتها أقل سمية ويمكن إعادة استخدامها (مثل استخدام CO2 الناتج من التنفس في البناء الضوئي).

## 2. طرق الإخراج في النبات:
- **النتح (Transpiration):** خروج الماء الزائد على هيئة بخار ماء عبر الثغور المنتشرة في الأوراق بنسبة 90%.
- **الإدماع (Guttation):** خروج قطرات مائية سائلة عبر فتحات خاصة على حواف الأوراق تسمى «الثغور المائية» في الصباح الباكر عند ارتفاع الرطوبة.
- **العديسات وقلف الأشجار:** التخلص من بعض الغازات والماء عبر شقوق السيقان الخشبية.
- **تساقط الأوراق:** تخزين بعض الأملاح والفضلات غير القابلة للذوبان (مثل بلورات أوكسالات الكالسيوم) في خلايا الأوراق وتسقط معها في الخريف.', 2, true)
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (129, 54, 'plant_excretion_nature', 'طبيعة إخراج النبات', 'معدل فضلات النبات قليل ويمكن تدويرها؛ فالأكسجين فضل بناء ضوئي يُستخدم في التنفس.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (130, 54, 'transpiration_guttation', 'النتح والإدماع', 'النتح خروج بخار ماء عبر الثغور، والإدماع خروج قطرات سائلة من الثغور المائية.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (114, 54, 'أهمية عملية النتح لرفع العصارة', 'كيف تساعد عملية النتح في صعود الماء والأملاح المعدنية من الجذور إلى قمم الأشجار الشاهقة؟', 'يولد تبخر الماء من خلايا الورقة قوة سحب أسموزية وتوتراً في أوعية الخشب تسحب عمود الماء إلى أعلى (قوة الشد النتحي).', 'النتح يولد قوة شد تسحب الماء لأعلى ويساهم في تبريد النبات في الأيام الحارة.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (114, 54, 'multiple_choice', 'العملية التي يفقد بها النبات الماء الزائد على هيئة بخار عبر الثغور تسمى:', '[{"id": "أ", "text": "النتح"}, {"id": "ب", "text": "الإدماع"}, {"id": "ج", "text": "البناء الضوئي"}, {"id": "د", "text": "التنفس"}]'::jsonb, '"أ"'::jsonb, 'النتح هو فقد الماء على شكل بخار ماء من خلال الثغور الموجودة في الأوراق وسيقان النباتات الخضراء.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (114, 54, 1, 'النبات يخرج الماء بالنتح (بخار عبر الثغور) والإدماع (قطرات عبر الثغور المائية). تتخلص النباتات من بعض الفضلات بتساقط الأوراق.', 'الإخراج في النبات')
ON CONFLICT (id) DO NOTHING;

-- Lesson: الإخراج في الإنسان

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (55, 25, 'الإخراج في الإنسان', 'أن يتعرف الطالب على تركيب الجهاز البولي في الإنسان (الكليتان، الحالبان، المثانة، ومجرى البول) ودور النفرون في تنقية الدم.', '# الجهاز البولي وتنقية الدم في الإنسان

## 1. أعضاء الجهاز البولي:
- **الكليتان:** عضوان على شكل حبتي فاصوليا يقعان في التجويف البطني خلف الغشاء البريتوني، وظيفتها تنقية الدم من الفضلات النيتروجينية (البولينا واليوريك أسيد) وتنظيم الأملاح وحجم الدم.
- **الحالبان:** أنبوبان عضليان ينقلان البول قطرة بقطرة من حوض الكلية إلى المثانة.
- **المثانة البولية:** كيس عضلي مرن يجمع البول مؤقتاً لحين تفريغه.
- **الإحليل (مجرى البول):** قناة يمر عبرها البول إلى خارج الجسم.

## 2. النفرون (وحدة الكلية الوظيفية):
تحتوي كل كلية على حوالي مليون وحدة أنبوبية كلوية (نفرون). يمر الدم فيها بعمليتين:
1. **الترشيح (Filtration):** في محفظة بومان حيث تُرشح البلازما والمواد الصغيرة عدا خلايا الدم والبروتينات.
2. **إعادة الامتصاص (Reabsorption):** في الأنابيب الكلوية حيث يُعاد امتصاص 99% من الماء والجلوكوز والأملاح النافعة إلى الدم.', 3, true)
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (131, 55, 'urinary_anatomy', 'تشريح الجهاز البولي', 'يتكون من الكليتين والحالبين والمثانة والإحليل، وتعمل الكليتان على تصفية 180 لتراً من الدم يومياً.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (132, 55, 'nephron_physiology', 'وظيفة النفرون', 'الترشيح في كبيبة بومان يتبعه إعادة امتصاص لمعظم الماء والجلوكوز ليخرج البول المركز باليوريا.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (115, 55, 'تفسير غياب السكر في بول الشخص السليم', 'لماذا لا يظهر سكر الجلوكوز في بول الشخص السليم رغم أنه يُرشح في محفظة بومان؟', 'لأن الأنابيب الكلوية تقوم بإعادة امتصاص الجلوكوز بالكامل (100%) بالنقل النشط إلى الشعيرات الدموية المحيطة.', 'الكلية تحافظ على المواد الغذائية النافعة وتطرح فقط الفضلات النيتروجينية الزائدة.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (115, 55, 'multiple_choice', 'الوحدة الوظيفية الأساسية المسؤولة عن ترشيح وتنقية الدم داخل الكلية هي:', '[{"id": "أ", "text": "النفرون (الوحدة الأنبوبية الكلوية)"}, {"id": "ب", "text": "الحويصلة الهوائية"}, {"id": "ج", "text": "الخلية الكبدية"}, {"id": "د", "text": "العقدة اللمفاوية"}]'::jsonb, '"أ"'::jsonb, 'النفرون هو الوحدة المجهرية التركيبية والوظيفية في الكلية التي ترشح الدم وتكون البول.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (115, 55, 1, 'الجهاز البولي يتكون من الكليتين والحالبين والمثانة ومجرى البول. النفرون هو وحدة التنقية التي تقوم بالترشيح وإعادة الامتصاص.', 'الإخراج في الإنسان')
ON CONFLICT (id) DO NOTHING;

-- Lesson: الإخراج عن طريق الجلد

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (56, 25, 'الإخراج عن طريق الجلد', 'أن يشرح الطالب تركيب الجلد (البشرة والأدمة) ودور الغدد العرقية في تنظيم حرارة الجسم وإخراج العرق.', '# الجلد ووظيفة الإخراج وتنظيم الحرارة

## 1. طبقات الجلد الأساسية:
- **البشرة (Epidermis):** الطبقة السطحية الخارجية، تتكون من خلايا ميتة تحتوي على مادة الكيراتين القرنية وخلايا صبغية تفرز صبغة الميلانين.
- **الأدمة (Dermis):** الطبقة السميكة الداخلية وتحتوي على الأوعية الدموية، النهايات العصبية الحسية، بصيلات الشعر، الغدد الدهنية، والغدد العرقية.

## 2. الغدد العرقية ووظيفة العرق:
- **الغدة العرقية:** أنبوبة ملتفة في الأدمة تمتص الماء والأملاح ونسبة ضئيلة من اليوريا من الدم وتفرزها كعرق عبر مسام الجلد.
- **الوظيفة الحيوية للعرق:** تبريد الجسم وخفض درجة حرارته عند تبخر العرق، والتخلص من الفضلات والأملاح الزائدة.', 4, true)
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (133, 56, 'skin_structure', 'تركيب طبقات الجلد', 'البشرة توفر الحماية الميكانيكية والكيميائية، والأدمة تحتوي على الأعصاب والغدد العرقية والأوعية.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (134, 56, 'sweat_thermoregulation', 'العرق وتنظيم الحرارة', 'تبخر قطرات العرق يمتص حرارة الجسم الزائدة ويحافظ على درجة حرارة ثابتة (37 درجة مئوية).', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (116, 56, 'تفسير زيادة التعرق صيفاً وقلة التبول', 'علل: يزداد إفراز العرق صيفاً ويقل حجم البول، بينما يحدث العكس في فصل الشتاء.', 'صيفاً تتسع الأوعية الدموية بالجلد وتنشط الغدد العرقية لتبريد الجسم فيخرج معظم الماء كعرق ويقل ما يخرج كبول؛ وشتاءً تضيق الأوعية فيقل العرق ويتجه الماء للكليتين.', 'الجسم يحافظ على توازنه المائي والحراري عبر الموازنة بين العرق والبول.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (116, 56, 'multiple_choice', 'العضو الذي يقوم بتنظيم درجة حرارة الجسم وإخراج الماء والأملاح عبر الغدد العرقية هو:', '[{"id": "أ", "text": "الجلد"}, {"id": "ب", "text": "الكبد"}, {"id": "ج", "text": "الرئة"}, {"id": "د", "text": "البنكرياس"}]'::jsonb, '"أ"'::jsonb, 'الجلد يفرز العرق بواسطة الغدد العرقية لخفض حرارة الجسم عند التبخر وطرح الأملاح والماء.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (116, 56, 1, 'الجلد يتكون من البشرة والأدمة. الغدد العرقية تفرز العرق المحتوي على ماء وأملاح وقليل من اليوريا لتنظيم درجة حرارة الجسم.', 'الإخراج عن طريق الجلد')
ON CONFLICT (id) DO NOTHING;

-- Unit: التكاثر في الكائنات الحية (الجزء الأول - العلوم)

INSERT INTO units (id, part_id, title, sort_order, is_published)
VALUES (26, 17, 'التكاثر في الكائنات الحية', 7, true)
ON CONFLICT (part_id, sort_order) DO UPDATE
SET title = EXCLUDED.title, is_published = true;

-- Lesson: التكاثر في النباتات الزهرية

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (57, 26, 'التكاثر في النباتات الزهرية', 'أن يتعرف الطالب على تركيب الزهرة، والتلقيح الذاتي والخلطي، والإخصاب وتكوين الثمار والبذور.', '# التكاثر الجنسي في النباتات الزهرية

## 1. أجزاء الزهرة النموذجية:
- **الكأس:** وريقات خضراء تسمى السبلات لحماية البرعم الزهري.
- **التويج:** وريقات ملونة ذات رائحة تسمى البتلات لجذب الحشرات.
- **الطلع (عضو التذكير):** يتكون من أسدية، وكل سداة تتكون من خيط ومتك ينتج حبوب اللقاح.
- **المتاع (عضو التأنيث):** يتكون من كربلة أو أكثر تضم مبيضاً (به البويضات) وقلماً وميسماً.

## 2. التلقيح والإخصاب:
- **التلقيح (Pollination):** انتقال حبوب اللقاح من المتك إلى الميسم (تلقيح ذاتي في نفس الزهرة، أو خلطي بين زهرتين).
- **الإخصاب (Fertilization):** اندماج النواة الذكرية لحبة اللقاح مع نواة البويضة داخل المبيض لتكوين الزيجوت (اللاقحة) التي تنمو إلى جنين البذرة، ويتحول المبيض إلى ثمرة.', 1, true)
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (135, 57, 'flower_parts', 'أجزاء الزهرة', 'الطلع هو عضو التذكير وينتج حبوب اللقاح، والمتاع عضو التأنيث ويحتوي على المبيض والبويضات.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (136, 57, 'pollination_fertilization', 'التلقيح والإخصاب', 'التلقيح انتقال حبوب اللقاح، والإخصاب اندماج النوى لتكوين البذور والثمار.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (117, 57, 'الفرق بين التلقيح الذاتي والخلطي', 'قارن بين التلقيح الذاتي والتلقيح الخلطي من حيث انتقال حبوب اللقاح.', 'التلقيح الذاتي: تنتقل حبوب اللقاح من متك الزهرة إلى ميسم نفس الزهرة أو زهرة أخرى على نفس النبات. التلقيح الخلطي: تنتقل حبوب اللقاح إلى ميسم زهرة على نبات آخر من نفس النوع بواسطة الرياح أو الحشرات.', 'التلقيح الخلطي يزيد من التنوع الوراثي للنباتات وقوتها.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (117, 57, 'multiple_choice', 'عضو التذكير في الزهرة الذي ينتج حبوب اللقاح يسمى:', '[{"id": "أ", "text": "الطلع (الأسدية)"}, {"id": "ب", "text": "المتاع (الكربلة)"}, {"id": "ج", "text": "التويج (البتلات)"}, {"id": "د", "text": "الكأس (السبلات)"}]'::jsonb, '"أ"'::jsonb, 'الطلع هو عضو التذكير في الزهرة ويتكون من أسدية تحمل المتوك التي تنتج حبوب اللقاح.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (117, 57, 1, 'الزهرة عضو التكاثر في النبات. الطلع ينتج حبوب اللقاح والمتاع يحتوي البويضات. التلقيح يتبعه إخصاب لتكوين البذرة والمبيض يصبح ثمرة.', 'التكاثر في النباتات الزهرية')
ON CONFLICT (id) DO NOTHING;

-- Lesson: التكاثر في الحيوان والإنسان

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (58, 26, 'التكاثر في الحيوان والإنسان', 'أن يشرح الطالب التكاثر الجنسي، وتكوين الأمشاج (الحيوان المنوي والبويضة)، والإخصاب والحمل والولادة.', '# التكاثر الجنسي في الإنسان والحيوان

## 1. الأمشاج المذكرة والمؤنثة:
- **الحيوان المنوي:** مشيج مذكر مجهري متحرك ذو ذيل، يُنتج في الخصيتين بأعداد هائلة.
- **البويضة:** مشيج مؤنث كبير وساكن وغني بالغذاء، يُنتج في المبيضين بمعدل بويضة واحدة شهرياً بالتبادل.

## 2. الإخصاب وتكوين الجنين:
- يحدث الإخصاب في الثلث الأول من قناة فالوب (قناة البيض) باندماج نواة الحيوان المنوي (23 كروموسوم) مع نواة البويضة (23 كروموسوم) لتكوين الزيجوت (46 كروموسوم).
- تنقسم اللاقحة انقسامات ميتوزية متتالية وتنغرس في بطانة الرحم لتنمو مكونة الجنين وتتغذى عبر المشيمة والحبل السري لمدة 9 أشهر حتى الولادة.', 2, true)
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (137, 58, 'gametes', 'الأمشاج المذكرة والمؤنثة', 'الحيوان المنوي متحرك ويحمل 23 كروموسوماً، والبويضة ساكنة وتحمل 23 كروموسوماً.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (138, 58, 'fertilization_development', 'الإخصاب ونمو الجنين', 'يحدث الإخصاب في قناة فالوب وينغرس الجنين في الرحم حيث يكتمل نموه خلال فترة الحمل.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (118, 58, 'حساب عدد الكروموسومات في الزيجوت', 'كم عدد الكروموسومات في الخلية الناتجة عن إخصاب بويضة بشرية بحيوان منوي؟ وما دلالة ذلك؟', '46 كروموسوماً (23 زوجاً)، حيث يساهم الحيوان المنوي بـ 23 كروموسوماً والبويضة بـ 23، ليعود العدد الثنائي الكامل المميز للنوع البشري.', 'اندماج الأمشاج الأحادية يعيد العدد الكروموسومي الكامل (2n).', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (118, 58, 'multiple_choice', 'المكان الطبيعي الذي يحدث فيه إخصاب البويضة بالحيوان المنوي في الجهاز التناسلي للأنثى هو:', '[{"id": "أ", "text": "قناة فالوب (قناة المبيض)"}, {"id": "ب", "text": "الرحم"}, {"id": "ج", "text": "المبيض"}, {"id": "د", "text": "المهبل"}]'::jsonb, '"أ"'::jsonb, 'يحدث الإخصاب الطبيعي في الثلث الأول من قناة فالوب قبل انتقال البويضة المخصبة للاستقرار في جدار الرحم.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (118, 58, 1, 'التكاثر الجنسي يقوم على اندماج الحيوان المنوي مع البويضة في قناة فالوب لتكوين الزيجوت (46 كروموسوم) الذي ينمو في الرحم إلى جنين.', 'التكاثر في الحيوان والإنسان')
ON CONFLICT (id) DO NOTHING;

-- Unit: أمراض الجهازين البولي والتناسلي (الجزء الأول - العلوم)

INSERT INTO units (id, part_id, title, sort_order, is_published)
VALUES (27, 17, 'أمراض الجهازين البولي والتناسلي', 8, true)
ON CONFLICT (part_id, sort_order) DO UPDATE
SET title = EXCLUDED.title, is_published = true;

-- Lesson: أمراض تصيب الجهاز البولي

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (59, 27, 'أمراض تصيب الجهاز البولي', 'أن يتعرف الطالب على أمراض الجهاز البولي كالفشل الكلوي، حصى الكلى، والتهابات المسالك، وأسبابها وطرق الوقاية.', '# أمراض الكلى والمسالك البولية

## 1. الفشل الكلوي (Kidney Failure):
- **المفهوم:** توقف إحدى الكليتين أو كلتيهما عن أداء وظائف ترشيح وتنقية الدم، مما يؤدي لتراكم السموم واليوريا في الدم (تسمم بولي).
- **الأسباب:** مضاعفات ارتفاع ضغط الدم والسكري، الإفراط في المسكنات، التهابات الكلى المزمنة، وقلة شرب الماء.
- **العلاج:** الغسيل الكلوي (الديلزة الدموية) ثلاث مرات أسبوعياً، أو زراعة كلية من متبرع متطابق.

## 2. حصوات الكلى والمسالك:
- ترسبات صلبة من أملاح الكالسيوم أو اليورات أو الأوكسالات تتكون في حوض الكلية أو الحالب مسببة مغصاً كلوياً حاداً وصعوبة وتبولاً مدمماً.', 1, true)
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (139, 59, 'renal_failure', 'الفشل الكلوي والغسيل', 'الفشل الكلوي يؤدي لتسمم بولي، ويستخدم جهاز الكلية الصناعية لترشيح الدم عبر غشاء شبه منفذ.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (140, 59, 'kidney_stones', 'حصى الكلى والوقاية', 'قلة شرب الماء وزيادة الأملاح تؤدي لتكون الحصوات. الوقاية بشرب الماء النقي والتقليل من الأملاح.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (119, 59, 'طريقة عمل الكلية الصناعية', 'كيف يقوم جهاز الغسيل الكلوي بتنقية دم المريض المصاب بالفشل الكلوي؟', 'يمر دم المريض عبر أنابيب محاطة بسائل غسيل خاص مفصول بغشاء شبه منفذ، فتنتقل اليوريا والسموم من الدم إلى السائل بالانتشار بينما تظل خلايا الدم والبروتينات.', 'الكلية الصناعية تعتمد على مبدأ الانتشار الغشائي لإزالة الفضلات.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (119, 59, 'multiple_choice', 'أهم إجراء وقائي يومي للحماية من تكون حصوات الكلى وترسب الأملاح هو:', '[{"id": "أ", "text": "شرب كميات كافية من الماء النقي يومياً"}, {"id": "ب", "text": "الإفراط في تناول اللحوم والبروتينات"}, {"id": "ج", "text": "حبس البول لفترات طويلة"}, {"id": "د", "text": "تناول المسكنات عند أي ألم خفيف"}]'::jsonb, '"أ"'::jsonb, 'شرب من 2 إلى 3 لترات من الماء يومياً يخفف تركيز الأملاح في البول ويمنع تبلورها وترسبها كحصوات.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (119, 59, 1, 'الفشل الكلوي هو عجز الكلى عن تصفية الدم من اليوريا والسموم، يعالج بالغسيل الكلوي. تتكون الحصى من ترسب الأملاح بقلة شرب الماء.', 'أمراض تصيب الجهاز البولي')
ON CONFLICT (id) DO NOTHING;

-- Lesson: أمراض تصيب الجهاز التناسلي

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (60, 27, 'أمراض تصيب الجهاز التناسلي', 'أن يتعرف الطالب على الأمراض المعدية المنقولة جنسياً (كالزهري، السيلان، والإيدز) ومسبباتها وأعراضها وطرق الحماية.', '# الأمراض المنقولة جنسياً (STDs)

## 1. مرض السيلان (Gonorrhea):
- تسببه بكتيريا مكورة، يؤدي لالتهابات حادة في مجرى البول وإفرازات صديدية وألم حارق عند التبول، وقد يسبب العقم إذا أهمل علاجه بالمضادات الحيوية.

## 2. مرض الزهري (Syphilis):
- تسببه بكتيريا لولبية حلزونية (اللولبية الشاحبة)، يظهر بقرحة صلبة غير مؤلمة ثم طفح جلدي، ويؤدي في مراحله المتأخرة لتلف الجهاز العصبي والقلب.

## 3. مرض نقص المناعة المكتسب (الإيدز - AIDS):
- يسببه فيروس HIV، يهاجم خلايا الدم البيضاء اللمفاوية (T4) ويدمر الجهاز المناعي مما يجعل الجسم عرضة للعدوى الانتهازية والأورام.
- طرق انتقاله: العلاقات المحرمة، نقل الدم الملوث، الأدوات الحادة الملوثة، ومن الأم المصابة لجنينها.', 2, true)
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (141, 60, 'bacterial_stds', 'الأمراض البكتيرية (السيلان والزهري)', 'تسببها بكتيريا معدية وتعالج بالمضادات الحيوية مبكراً لتفادي العقم وتلف الأعضاء.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (142, 60, 'hiv_aids', 'فيروس الإيدز وخطورته', 'فيروس نقص المناعة يهاجم الخلايا التائية ويدمر مناعة الجسم، والوقاية بالالتزام بالأخلاق وتجنب نقل الدم غير المفحوص.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (120, 60, 'خطورة فيروس HIV على الجهاز المناعي', 'لماذا يعجز مريض الإيدز عن مقاومة نزلات البرد العادية أو الميكروبات البسيطة؟', 'لأن فيروس HIV يدمر الخلايا اللمفاوية التائية المساعدة المسؤولة عن تنسيق عمل جهاز المناعة، فيفقد الجسم خطوط دفاعه الرئيسية وتفتك به العدوى الانتهازية.', 'الإيدز يدمر جهاز المناعة كلياً تاركاً الجسم بلا حماية.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (120, 60, 'multiple_choice', 'المرض الفيروسي الخطير الذي يهاجم خلايا الدم اللمفاوية ويدمر الجهاز المناعي للإنسان هو:', '[{"id": "أ", "text": "الإيدز (نقص المناعة المكتسب)"}, {"id": "ب", "text": "السيلان"}, {"id": "ج", "text": "الملاريا"}, {"id": "د", "text": "الكوليرا"}]'::jsonb, '"أ"'::jsonb, 'الإيدز يسببه فيروس HIV الذي يهاجم الجهاز المناعي ويدمر الخلايا اللمفاوية التائية.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (120, 60, 1, 'الأمراض التناسلية تشمل السيلان والزهري (بكتيرية) والإيدز (فيروسي يدمر خلايا المناعة T4). الوقاية بالالتزام الأخلاقي وفحص الدم.', 'أمراض تصيب الجهاز التناسلي')
ON CONFLICT (id) DO NOTHING;

-- Lesson: صحة وسلامة الجهازين البولي والتناسلي

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (61, 27, 'صحة وسلامة الجهازين البولي والتناسلي', 'أن يكتسب الطالب عادات صحية وسلوكية سليمة للحفاظ على سلامة الجهازين البولي والتناسلي.', '# الإرشادات الصحية للوقاية والنظافة الشخصية

## 1. قواعد الحفاظ على صحة الجهاز البولي:
- شرب كميات وافرة من الماء النقي (لا تقل عن 2-3 لتر يومياً).
- عدم حبس البول عند الشعور بالحاجة للتبول تجنباً لارتجاعه والتهاب المثانة والكليتين.
- التقليل من تناول الأطعمة شديدة الملوحة والتوابل والمشروبات الغازية.
- علاج التهابات الحلق واللوزتين بالمضادات الحيوية لتجنب التهاب كبيبات الكلى المناعي.

## 2. قواعد الحفاظ على صحة الجهاز التناسلي:
- العناية التامة بالنظافة الشخصية والاستحمام بانتظام.
- التمسك بالقيم الأخلاقية والدينية التي تحرم العلاقات غير الشرعية.
- استشارة الطبيب فوراً عند ظهور أي إفرازات أو آلام غير طبيعية.', 3, true)
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (143, 61, 'urinary_hygiene', 'إرشادات صحة الكلى', 'شرب الماء، عدم حبس البول، تقليل الملح، وممارسة الرياضة تحمي الكلى والمسالك.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (144, 61, 'reproductive_health', 'النظافة والصحة الوقائية', 'النظافة الشخصية المستمرة والوعي الصحي يقيان من العدوى البكتيرية والفطرية.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (121, 61, 'أضرار حبس البول المتكرر', 'ما هي الأضرار الصحية المترتبة على حبس البول لفترات طويلة باستمرار؟', 'يؤدي لضعف عضلات المثانة وتمددها، وركود البول الذي يوفر بيئة خصبة لتكاثر البكتيريا وحدوث التهابات المسالك وصعود العدوى إلى الكليتين.', 'التفريغ المنتظم للمثانة يطهر المسالك ويمنع نمو الميكروبات.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (121, 61, 'multiple_choice', 'أحد السلوكيات الخاطئة التي تؤدي إلى ضعف عضلات المثانة والتهاب المسالك البولية هو:', '[{"id": "أ", "text": "حبس البول لفترات طويلة"}, {"id": "ب", "text": "شرب الماء النقي بكثرة"}, {"id": "ج", "text": "ممارسة الرياضة بانتظام"}, {"id": "د", "text": "التقليل من تناول الأملاح"}]'::jsonb, '"أ"'::jsonb, 'حبس البول يضغط على المثانة ويزيد من احتمالية الإصابة بالتهابات بكتيرية وصعودها للكلى.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (121, 61, 1, 'سلامة الجهازين البولي والتناسلي تتطلب شرب الماء بوفرة، عدم حبس البول، النظافة الشخصية اليومية، وتجنب الإفراط في المسكنات والأملاح.', 'صحة وسلامة الجهازين البولي والتناسلي')
ON CONFLICT (id) DO NOTHING;

-- Unit: تفاعلات العناصر والمركبات (الجزء الثاني - العلوم)

INSERT INTO units (id, part_id, title, sort_order, is_published)
VALUES (28, 18, 'تفاعلات العناصر والمركبات', 1, true)
ON CONFLICT (part_id, sort_order) DO UPDATE
SET title = EXCLUDED.title, is_published = true;

-- Lesson: أكاسيد العناصر

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (62, 28, 'أكاسيد العناصر', 'أن يميز الطالب بين الأكاسيد الفلزية (القاعدية) والأكاسيد اللافلزية (الحمضية) وتفاعلاتها مع الماء.', '# أكاسيد العناصر الكيميائية

## 1. ما هي الأكاسيد؟
هي مركبات كيميائية تنتج عن اتحاد عنصر ما مع غاز الأكسجين.

## 2. أقسام الأكاسيد:
- **الأكاسيد القاعدية (أكاسيد الفلزات):** تتكون من اتحاد الفلز مع الأكسجين (مثل أكسيد المغنيسيوم MgO، وأكسيد الكالسيوم CaO). وعندما تذوب في الماء تكون محاليل قلوية (قواعد) تزرق تباع الشمس:
MgO + H2O → Mg(OH)2
- **الأكاسيد الحمضية (أكاسيد اللافلزات):** تتكون من اتحاد لافلز مع الأكسجين (مثل ثاني أكسيد الكربون CO2، وثاني أكسيد الكبريت SO2). وتذوب في الماء مكونة أحماضاً تحمر تباع الشمس:
CO2 + H2O → H2CO3 (حمض الكربونيك)', 1, true)
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (145, 62, 'basic_oxides', 'الأكاسيد القاعدية', 'أكاسيد الفلزات تذوب بالماء لتعطي قلويات كهيدروكسيد الصوديوم وهيدروكسيد المغنيسيوم.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (146, 62, 'acidic_oxides', 'الأكاسيد الحمضية', 'أكاسيد اللافلزات تذوب لتعطي أحماضاً كحمض الكربونيك وحمض الكبريتوز.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (122, 62, 'تفاعل حرق شريط المغنيسيوم', 'عند إحراق شريط مغنيسيوم في الهواء ينتج مسحوق أبيض يذوب في الماء. ما اسم المسحوق وما أثر المحلول على تباع الشمس؟', 'المسحوق الأبيض هو أكسيد المغنيسيوم (MgO). ومحلوله المائي هيدروكسيد المغنيسيوم، وهو قلوي يزرق ورقة تباع الشمس الحمراء.', 'المغنيسيوم فلز يعطي أكسيداً قاعدياً قلوي التأثير.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (122, 62, 'multiple_choice', 'أكسيد الكبريت (SO2) يعتبر من الأكاسيد الحمضية لأنه عند ذوبانه في الماء يُكوّن:', '[{"id": "أ", "text": "حمضاً يحمر ورقة تباع الشمس"}, {"id": "ب", "text": "قاعدة تزرق ورقة تباع الشمس"}, {"id": "ج", "text": "محلولاً ملحياً متعادلاً"}, {"id": "د", "text": "غاز الهيدروجين"}]'::jsonb, '"أ"'::jsonb, 'أكاسيد اللافلزات مثل SO2 تذوب في الماء مكونة أحماضاً تحول ورقة تباع الشمس إلى اللون الأحمر.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (122, 62, 1, 'الأكاسيد مركبات الأكسجين. أكاسيد الفلزات قاعدية تذوب لتعطي قلويات، وأكاسيد اللافلزات حمضية تذوب لتعطي أحماضاً.', 'أكاسيد العناصر')
ON CONFLICT (id) DO NOTHING;

-- Lesson: آثار ضارة للأكسدة

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (63, 28, 'آثار ضارة للأكسدة', 'أن يتعرف الطالب على ظاهرة صدأ الحديد، وشروطه، وكيفية حماية المعادن من التآكل والصدأ.', '# صدأ الحديد ومقاومة التآكل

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
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (147, 63, 'rust_chemistry', 'كيمياء الصدأ', 'يتأكسد الحديد بفعل الأكسجين والماء مكوناً أكسيد الحديد المائي الهش الذي يتفتت ويكشف طبقات جديدة.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (148, 63, 'protection_methods', 'طرق حماية المعادن', 'الجلفنة بالزنك والدهان وسبائك الستانلس ستيل تعزل المعدن وتمنع تآكله.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (123, 63, 'مقارنة الصدأ في بيئات مختلفة', 'لماذا تصدأ هياكل السيارات في مدينة عدن أو الحديدة الساحلية أسرع بكثير من مدينة صنعاء؟', 'بسبب ارتفاع نسبة الرطوبة الجوية ووجود رذاذ الأملاح في هواء المدن الساحلية، حيث تعمل الأملاح على تسريع التفاعل الكهروكيميائي للصدأ.', 'الملوحة والرطوبة العالية تسرعان من أكسدة الحديد وتآكله.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (123, 63, 'multiple_choice', 'العملية التي يتم فيها تغطية الحديد بطبقة من الخارصين (الزنك) لحمايته من الصدأ تسمى:', '[{"id": "أ", "text": "الجلفنة"}, {"id": "ب", "text": "الأكسدة"}, {"id": "ج", "text": "الاختزال"}, {"id": "د", "text": "التقطير"}]'::jsonb, '"أ"'::jsonb, 'الجلفنة هي غمس الحديد في مصهور الزنك ليكون طبقة عازلة تحميه من الرطوبة والأكسجين.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (123, 63, 1, 'صدأ الحديد يتطلب الماء والأكسجين وهو أكسيد حديد مائي. يحمى الحديد بالدهان، الجلفنة بالزنك، أو صناعة السبائك المقاومة.', 'آثار ضارة للأكسدة')
ON CONFLICT (id) DO NOTHING;

-- Lesson: الكربون

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (64, 28, 'الكربون', 'أن يتعرف الطالب على عنصر الكربون، تأصله (الجرافيت والماس)، واستخداماته الصناعية.', '# عنصر الكربون وظاهرة التآصل

## 1. عنصر الكربون (C):
عنصر لافوازي يقع في المجموعة الرابعة، رباعي التكافؤ، وهو حجر الأساس في جميع المركبات العضوية الحية.

## 2. ظاهرة التآصل (Allotropy) في الكربون:
وجود العنصر في عدة صور تختلف في الخواص الفيزيائية وتتفق في الخواص الكيميائية:
- **الماس (Diamond):** أصلب مادة طبيعية على وجه الأرض، شفاف ولامع، لا يوصل الكهرباء، يستخدم في المجوهرات وقص المعادن وحفر الصخور.
- **الجرافيت (Graphite):** مادة سوداء رمادية لينة، لها ملمس دهني، موصلة جيدة للتيار الكهربائي، تستخدم في أقلام الرصاص وأقطاب البطاريات الجافة وكمشحم جاف.', 3, true)
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (149, 64, 'allotropy', 'ظاهرة التآصل', 'اختلاف الترتيب البلوري لذرات الكربون يمنح الماس صلابة فائقة ويمنح الجرافيت ليونة وتوصيلاً كهربائياً.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (150, 64, 'carbon_uses', 'استخدامات الماس والجرافيت', 'الماس في الحلي والقص، والجرافيت في أقلام الرصاص وبطاريات السيارات والأقطاب.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (124, 64, 'توصيل الجرافيت للكهرباء مقابل الماس', 'علل: يوصل الجرافيت التيار الكهربائي بينما يعتبر الماس عازلاً للكهرباء رغم أن كلاهما كربون نقي.', 'في الجرافيت ترتبط كل ذرة كربون بثلاث ذرات فقط في طبقات تاركة إلكتروناً حراً موصلاً، بينما في الماس ترتبط كل ذرة بأربع ذرات في شبكة ثلاثية الأبعاد محكمة بلا إلكترونات حرة.', 'وجود الإلكترونات الحرة في الجرافيت يجعله موصلاً جيداً.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (124, 64, 'multiple_choice', 'الصورة التآصلية للكربون التي تتميز بأنها لينة وتوصل التيار الكهربائي هي:', '[{"id": "أ", "text": "الجرافيت"}, {"id": "ب", "text": "الماس"}, {"id": "ج", "text": "الفحم الحجري"}, {"id": "د", "text": "السناج"}]'::jsonb, '"أ"'::jsonb, 'الجرافيت موصل جيد للكهرباء ولين الملمس ويدخل في صناعة أقطاب البطاريات وأقلام الرصاص.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (124, 64, 1, 'الكربون عنصر لافوازي رباعي التكافؤ. يظهر فيه التآصل: الماس صلب عازل للكهرباء، والجرافيت لين موصل للكهرباء.', 'الكربون')
ON CONFLICT (id) DO NOTHING;

-- Lesson: غاز ثاني أكسيد الكربون CO2

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (65, 28, 'غاز ثاني أكسيد الكربون CO2', 'أن يشرح الطالب تحضير غاز ثاني أكسيد الكربون، خواصه الفيزيائية والكيميائية، واستخداماته.', '# غاز ثاني أكسيد الكربون CO2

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
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (151, 65, 'co2_prep', 'التحضير المخبري', 'يحضر بتفاعل حمض HCl مع الحجر الجيري ويجمع بإزاحة الهواء لأعلى لكثافته العالية.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (152, 65, 'fire_extinguishing', 'إطفاء الحرائق والثلج الجاف', 'لأنه لا يشتعل وأثقل من الهواء يخنق اللهب، ويستخدم كثلج جاف بالتبريد بالضغط.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (125, 65, 'استخدام CO2 في إطفاء الحرائق', 'علل: يُستخدم غاز ثاني أكسيد الكربون بفعالية في طفايات الحريق.', 'لأنه غاز لا يشتعل ولا يساعد على الاشتعال، وهو أثقل من الهواء فيعزل اللهب عن أكسجين الهواء الجوي ويخمد الحريق.', 'كثافة CO2 العالية تجعله يغطي الوقود ويحجب الأكسجين.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (125, 65, 'multiple_choice', 'يُجمع غاز ثاني أكسيد الكربون في المختبر بإزاحة الهواء إلى أعلى لأن الغاز:', '[{"id": "أ", "text": "أثقل (أكثف) من الهواء"}, {"id": "ب", "text": "أخف من الهواء"}, {"id": "ج", "text": "سريع الاشتعال"}, {"id": "د", "text": "لا يذوب في الماء"}]'::jsonb, '"أ"'::jsonb, 'ثاني أكسيد الكربون غاز كثافته أكبر من كثافة الهواء، فيهبط للأسفل ويزيح الهواء لأعلى.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (125, 65, 1, 'غاز CO2 عديم اللون والرائحة، أثقل من الهواء، يطفئ النار ويعكر ماء الجير. يستخدم في طفايات الحريق وصناعة المشروبات والثلج الجاف.', 'غاز ثاني أكسيد الكربون CO2')
ON CONFLICT (id) DO NOTHING;

-- Lesson: النفط

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (66, 28, 'النفط', 'أن يتعرف الطالب على أصل النفط، ومراحل تكوينه، والتكرير بالتقطير التجزيئي للمشتقات النفطية.', '# النفط الخام وتكريره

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
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (153, 66, 'petroleum_origin', 'نشأة النفط', 'هيدروكربونات ناتجة عن تحلل العوالق البحرية المدفونة تحت طبقات القشرة الأرضية لملايين السنين.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (154, 66, 'fractional_distillation', 'برج التقطير التجزيئي', 'فصل المكونات حسب درجات الغليان: المشتقات الخفيفة تتصاعد للأعلى والثقيلة تبقى بالأسفل.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (126, 66, 'ترتيب مشتقات النفط في برج التجزئة', 'أيهما يُجمع من أعلى برج التقطير: غاز البترول أم زيت الديزل؟ ولماذا؟', 'غاز البترول يجمع من قمة البرج لأنه يمتلك وزناً جزيئياً أقل ودرجة غليان منخفضة جداً تجعله يتبخر أولاً ويصعد لأعلى البرج.', 'كلما قل الطول السلسلي الهيدروكربوني انخفضت درجة الغليان وتصاعد المشتق لأعلى.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (126, 66, 'multiple_choice', 'طريقة فصل مكونات النفط الخام إلى مشتقات نافعة تعتمد على اختلاف درجات غليانها تسمى:', '[{"id": "أ", "text": "التقطير التجزيئي"}, {"id": "ب", "text": "الترشيح"}, {"id": "ج", "text": "التبلور"}, {"id": "د", "text": "الترسيب"}]'::jsonb, '"أ"'::jsonb, 'التقطير التجزيئي هو العملية الصناعية المعتمدة لفصل النفط في أبراج التجزئة اعتماداً على تباين درجات غليان المكونات.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (126, 66, 1, 'النفط سائل هيدروكربوني تكون من أحافير بحرية قديمة. يفصل بالتقطير التجزيئي إلى بنزين، كيروسين، ديزل، وزيوت وأسفلت.', 'النفط')
ON CONFLICT (id) DO NOTHING;

-- Lesson: التلوث الناتج عن الصناعات الكيميائية

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (67, 28, 'التلوث الناتج عن الصناعات الكيميائية', 'أن يحدد الطالب ملوثات الصناعات الكيميائية وأثرها على الهواء والماء والتربة وكيفية معالجتها.', '# التلوث الكيميائي الصناعي وطرق الحد منه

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
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (155, 67, 'chemical_pollutants', 'أنواع الملوثات الكيميائية', 'الغازات السامة، المعادن الثقيلة كالزئبق، والمخلفات البلاستيكية غير القابلة للتحلل.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (156, 67, 'green_solutions', 'الحلول ومعالجة النفايات', 'معالجة المخلفات السائلة، استخدام الفلاتر، وتدوير النفايات البلاستيكية لحماية البيئة.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (127, 67, 'أثر الزئبق الصناعي في السلسلة الغذائية', 'كيف يؤدي إلقاء مخلفات المصانع المحتوية على الزئبق في مياه البحر إلى تسمم الإنسان؟', 'تمتص العوالق النباتية الزئبق، فتأكلها الأسماك الصغيرة وتتراكم فيها، ثم تأكلها الأسماك الكبيرة، وعندما يتغذى الإنسان عليها يصاب بالتسمم العصبي وتلف الدماغ (ظاهرة التضخم الحيوي).', 'المعادن الثقيلة لا تتحلل حيوياً وتتراكم عبر المستويات الغذائية.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (127, 67, 'multiple_choice', 'أحد الحلول الفعالة للحد من تلوث الهواء الناجم عن مداخن مصانع الإسمنت والكيماويات هو:', '[{"id": "أ", "text": "تركيب مرشحات وفلاتر تنقية خاصة"}, {"id": "ب", "text": "زيادة حرق الفحم الحجري"}, {"id": "ج", "text": "تصريف الغازات ليلاً"}, {"id": "د", "text": "خفض مداخن المصانع"}]'::jsonb, '"أ"'::jsonb, 'فلاتر ومرشحات المداخن تحجز الغازات الضارة والغبار الكيميائي وتمنع انطلاقه في الغلاف الجوي.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (127, 67, 1, 'التلوث الكيميائي ينتج عن مخلفات المصانع والغازات السامة والمعادن الثقيلة. يعالج بالفلاتر وإعادة التدوير ومحطات تنقية المياه.', 'التلوث الناتج عن الصناعات الكيميائية')
ON CONFLICT (id) DO NOTHING;

-- Unit: الهالوجينات (الجزء الثاني - العلوم)

INSERT INTO units (id, part_id, title, sort_order, is_published)
VALUES (29, 18, 'الهالوجينات', 2, true)
ON CONFLICT (part_id, sort_order) DO UPDATE
SET title = EXCLUDED.title, is_published = true;

-- Lesson: خصائص الهالوجينات

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (68, 29, 'خصائص الهالوجينات', 'أن يتعرف الطالب على عناصر المجموعة السابعة (الهالوجينات: فلور، كلور، بروم، يود)، وخواصها وتدرج حالتها الفيزيائية.', '# عائلة الهالوجينات (المجموعة VII A)

## 1. عناصر الهالوجينات:
- الفلور (F): غاز أصفر باهت، أنشط اللافلزات على الإطلاق.
- الكلور (Cl): غاز أصفر مخضر خانق وسام.
- البروم (Br): سائل أحمر بني متطاير وذو أبخرة خانقة (اللافلز السائل الوحيد).
- اليود (I): مادة صلبة رمادية داكنة تتسامى لأبخرة بنفسجية.

## 2. الخواص العامة للهالوجينات:
- عناصر لافلزية أحادية التكافؤ، جزيئاتها ثنائية الذرة (F2, Cl2, Br2, I2).
- شديدة النشاط الكيميائي ولا توجد منفردة في الطبيعة بل متحدة على هيئة أملاح هاليدات (وهذا سبب تسميتها بـ «مكونات الأملاح»).
- يقل النشاط الكيميائي بالنزول إلى أسفل المجموعة (الفلور أنشطها واليود أقلها).', 1, true)
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (157, 68, 'halogen_elements', 'عناصر عائلة الهالوجينات', 'الفلور والكلور غازات، البروم سائل، واليود صلب. جزيئاتها ثنائية الذرات.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (158, 68, 'halogen_reactivity', 'نشاط وتدرج الهالوجينات', 'الهالوجين الأسبق يحل محل الهالوجين الذي يليه في محاليل أملاحه، فالفلور والكلور يطردان البروم واليود.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (128, 68, 'تفاعل إحلال الكلور محل البروم', 'ماذا يحدث عند إمرار غاز الكلور في محلول بروميد البوتاسيوم (KBr)؟', 'يتحول المحلول إلى اللون البني المحمر دلالة على تحرر البروم، لأن الكلور أكثر نشاطاً من البروم ويحل محله:
Cl2 + 2KBr → 2KCl + Br2', 'الهالوجين الأقوى يطرد الهالوجين الأضعف من مركباته.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (128, 68, 'multiple_choice', 'عنصر الهالوجينات الوحيد الذي يتواجد في الحالة السائلة عند درجة حرارة الغرفة هو:', '[{"id": "أ", "text": "البروم"}, {"id": "ب", "text": "الكلور"}, {"id": "ج", "text": "اليود"}, {"id": "د", "text": "الفلور"}]'::jsonb, '"أ"'::jsonb, 'البروم هو اللافلز السائل الوحيد في الجدول الدوري ويتميز بلونه الأحمر البني وأبخرته الخانقة.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (128, 68, 1, 'الهالوجينات (فلور، كلور، بروم، يود) لافلزات نشطة أحادية التكافؤ جزيئاتها ثنائية. البروم سائل واليود صلب ويتدرج نشاطها من الفلور لليود.', 'خصائص الهالوجينات')
ON CONFLICT (id) DO NOTHING;

-- Lesson: الهالوجينات في حياتنا

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (69, 29, 'الهالوجينات في حياتنا', 'أن يعدد الطالب استخدامات الهالوجينات ومركباتها في الطب والتعقيم والصناعة وتأثير نقص اليود.', '# استخدامات الهالوجينات الحياتية والطبية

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
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (159, 69, 'fluorine_chlorine_uses', 'استخدامات الفلور والكلور', 'الفلورايد يحمي الأسنان من التسوس، والكلور يعقم مياه الشرب ويدخل في المنظفات.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (160, 69, 'iodine_thyroid', 'اليود والغدة الدرقية', 'اليود مطهر للجروح وعنصر رئيسي لتصنيع هرمون الثيروكسين ومنع تضخم الغدة الدرقية.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (129, 69, 'أهمية يودنة ملح الطعام', 'علل: تحرص وزارة الصحة والمصانع على إضافة مركبات اليود إلى ملح الطعام.', 'لحماية أفراد المجتمع من أمراض نقص اليود وخاصة تضخم الغدة الدرقية (الجويتر) والبلادة العقلية عند الأطفال، فالغدة تحتاجه لصنع هرمون الثيروكسين.', 'اليود عنصر تتبع غذائي حيوي لصحة الغدد الصماء.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (129, 69, 'multiple_choice', 'يؤدي نقص عنصر اليود في غذاء الإنسان ومياه شربه إلى الإصابة بمرض:', '[{"id": "أ", "text": "تضخم الغدة الدرقية (الجويتر)"}, {"id": "ب", "text": "هشاشة العظام"}, {"id": "ج", "text": "فقر الدم (الأنيميا)"}, {"id": "د", "text": "مرض السكري"}]'::jsonb, '"أ"'::jsonb, 'نقص اليود يعطل إنتاج هرمون الثيروكسين فيؤدي لتضخم الغدة الدرقية في قاعدة العنق.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (129, 69, 1, 'الهالوجينات في حياتنا: الفلورايد لحماية الأسنان، الكلور لتعقيم المياه والملح، واليود لتطهير الجروح ولصحة الغدة الدرقية.', 'الهالوجينات في حياتنا')
ON CONFLICT (id) DO NOTHING;

-- Lesson: الكلور

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (70, 29, 'الكلور', 'أن يشرح الطالب تحضير غاز الكلور في المختبر، خواصه، وقدرته على القصر اللوني وإزالة الأصباغ.', '# تحضير غاز الكلور وخواصه

## 1. التحضير المخبري لغاز الكلور:
يحضر بأكسدة حمض الهيدروكلوريك المركز المركز بواسطة عامل مؤكسد قوي مثل ثاني أكسيد المنجنيز (MnO2) مع التسخين:
MnO2 + 4HCl → MnCl2 + 2H2O + Cl2↑
يُجمع الغاز بإزاحة الهواء لأعلى لأنه أثقل من الهواء بمقدار مرتين ونصف، ويمرر في الماء ثم حمض الكبريتيك لتنقيته وتجفيفه.

## 2. خواص الكلور:
- غاز أصفر مخضر سام ذو رائحة خانقة تسبب السعال وتلف الجهاز التنفسي.
- شحيح الذوبان في الماء ويكون ماء الكلور.
- عامل مؤكسد وقاصر قوي للألوان: يقصر ويزيل ألوان الأقمشة والزهور الرطبة بسبب تكون حمض الهيبوكلوروز (HClO) الذي ينحل طارداً أكسجيناً ذرياً فعالاً يزيل الصبغة.', 3, true)
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (161, 70, 'chlorine_prep', 'التحضير المخبري', 'يحضر بتفاعل حمض HCl مع MnO2 ويجمع بإزاحة الهواء لأعلى لكثافته وسميته.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (162, 70, 'bleaching_action', 'خاصية القصر اللوني (التبييض)', 'الكلور الرطب يزيل الألوان بفعل حمض الهيبوكلوروز والأكسجين الوليد الفعال.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (130, 70, 'شرط القصر اللوني لغاز الكلور', 'إذا وُضعت قطعة قماش زرقاء جافة تماماً في مخبار به غاز كلور جاف، هل يزول لونها؟ فسر إجابتك.', 'لا يزول لونها، لأن الكلور الجاف لا يقصر الألوان بذاته، بل يحتاج إلى وجود الماء ليتفاعل معه مكوناً حمض الهيبوكلوروز الذي يحرر الأكسجين الفعال لإزالة اللون.', 'الرطوبة شرط أساسي لعملية التبييض بواسطة الكلور.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (130, 70, 'multiple_choice', 'الخاصية التي يتميز بها غاز الكلور الرطب وتجعله يستخدم في تبييض المنسوجات وصناعة الورق هي:', '[{"id": "أ", "text": "القصر اللوني (إزالة الألوان)"}, {"id": "ب", "text": "الاشتعال بلهب أزرق"}, {"id": "ج", "text": "توصيل التيار الكهربائي"}, {"id": "د", "text": "الخمول الكيميائي"}]'::jsonb, '"أ"'::jsonb, 'الكلور الرطب يمتلك قوة قصر وتبييض تزيل الصبغات والألوان من الأقمشة وعجائن الورق.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (130, 70, 1, 'يحضر الكلور بتفاعل HCl مع MnO2. غاز أصفر مخضر سام، أثقل من الهواء. يزيل ألوان الأقمشة الرطبة (قاصر للألوان) ويعقم المياه.', 'الكلور')
ON CONFLICT (id) DO NOTHING;

-- Unit: خواص الأجسام (الجزء الثاني - العلوم)

INSERT INTO units (id, part_id, title, sort_order, is_published)
VALUES (30, 18, 'خواص الأجسام', 3, true)
ON CONFLICT (part_id, sort_order) DO UPDATE
SET title = EXCLUDED.title, is_published = true;

-- Lesson: بعض خواص الأجسام الصلبة

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (71, 30, 'بعض خواص الأجسام الصلبة', 'أن يتعرف الطالب على خواص المادة الصلبة: المرونة، الصلادة، الهشاشة، الليونة، وقانون هوك للمرونة.', '# خواص الأجسام الصلبة والمرونة

## 1. الخواص الميكانيكية للمواد الصلبة:
- **المرونة (Elasticity):** قدرة الجسم على استعادة شكله وحجمه الأصلي بعد زوال القوة المؤثرة عليه (مثل النوابض والمطاط).
- **حد المرونة:** أقصى قوة يتحملها الجسم ويعود بعدها لشكله الأصلي، وإذا تجاوزها يحدث له تشوه دائم.
- **الصلادة (Hardness):** مقاومة المادة للخدش أو الاختراق (والماس أصلد المواد).
- **الهشاشة (Brittleness):** تكسر المادة وتفتتها بسهولة عند تعرضها للصدمات دون حدوث تشوه مرن ملحوظ (مثل الزجاج والطباشير).
- **الليونة والمطيلية:** قابلية المادة للسحب إلى أسلاك والطرق إلى صفائح (مثل الذهب والنحاس والألومنيوم).

## 2. قانون هوك (Hooke''s Law):
الاستطالة الحادثة في نابض تتناسب طردياً مع القوة المسببة لها ما دمنا داخل حدود المرونة:
ق = جـ × س  (حيث ق: القوة، جـ: ثابت النابض، س: مقدار الاستطالة).', 1, true)
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (163, 71, 'solid_properties', 'الخواص الميكانيكية', 'المرونة، الصلادة، الهشاشة، وقابلية الطرق والسحب تميز سلوك المواد الصلبة تحت تأثير القوى.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (164, 71, 'hooke_law', 'قانون هوك', 'القوة تتناسب طردياً مع مقدار الاستطالة: F = k * x ما لم نتجاوز حد المرونة.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (131, 71, 'حساب استطالة نابض بقانون هوك', 'نابض مرن ثابته (جـ = 50 نيوتن/متر)، عُلق فيه ثقل بقوة 10 نيوتن داخل حد المرونة، احسب مقدار الاستطالة في النابض.', 'من قانون هوك: ق = جـ × س  ←  س = ق ÷ جـ
س = 10 ÷ 50 = 0.2 متر = 20 سم.', 'الاستطالة تحسب بقسمة قوة الشد على ثابت مرونة النابض.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (131, 71, 'multiple_choice', 'ينص قانون هوك على أن الاستطالة في سلك مرن تتناسب طردياً مع قوة الشد المؤثرة بشرط:', '[{"id": "أ", "text": "عدم تجاوز حد المرونة"}, {"id": "ب", "text": "تجاوز حد المرونة"}, {"id": "ج", "text": "ارتفاع درجة الحرارة لأعلى حد"}, {"id": "د", "text": "أن يكون السلك مصنوعاً من الزجاج"}]'::jsonb, '"أ"'::jsonb, 'قانون هوك ينطبق فقط داخل حدود المرونة، فإذا تجاوزها السلك يحدث تشوه دائم وينكسر.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (131, 71, 1, 'خواص المواد الصلبة: المرونة، الصلادة، الهشاشة، والليونة. قانون هوك: الاستطالة تتناسب طردياً مع القوة المؤثرة ضمن حدود المرونة.', 'بعض خواص الأجسام الصلبة')
ON CONFLICT (id) DO NOTHING;

-- Lesson: الغشاء المشدود لسطوح السوائل

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (72, 30, 'الغشاء المشدود لسطوح السوائل', 'أن يشرح الطالب ظاهرة التوتر السطحي للسوائل وتفسيرها الجزيئي وتطبيقاتها وسلوك قطرات المطر.', '# التوتر السطحي (Surface Tension)

## 1. ظاهرة التوتر السطحي:
ميل سطح السائل الحر لأن يشغل أقل مساحة ممكنة ويتصرف وكأنه غشاء مرن مشدود في حالة توتر دائم.

## 2. التفسير الجزيئي للتوتر السطحي:
- الجزيء في عمق السائل يتأثر بقوى تجاذب متساوية في جميع الاتجاهات من الجزيئات المحيطة، فتكون محصلة القوى صفراً.
- بينما الجزيء على سطح السائل يتأثر بقوى جذب نحو الداخل والأسفل فقط لعدم وجود جزيئات سائلة فوقه، فتنشأ محصلة قوى تجذب جزيئات السطح نحو الداخل مما يجعله مشدوداً كالغشاء.

## 3. مشاهدات وتطبيقات:
- طفو إبرة معدنية أو شفرة حلاقة برفق على سطح الماء رغم كثافتها العالية.
- وقوف ومشية حشرة بق الماء أو الناموس على سطح ماء البرك دون أن تغرق.
- اتخاذ قطرات المطر شكلاً كروياً (لأن الكرة أقل الأشكال الهندسية مساحة لنفس الحجم).', 2, true)
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (165, 72, 'surface_tension_concept', 'مفهوم التوتر السطحي', 'تصرف سطح السائل كغشاء مطاطي مشدود نتيجة محصلة قوى الشد الجزيئية نحو الداخل.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (166, 72, 'practical_phenomena', 'مشاهدات التوتر السطحي', 'طفو الإبرة وسير الحشرات على الماء وكروية قطرات الندى ترجع جميعها للتوتر السطحي.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (132, 72, 'تفسير كروية قطرات المطر', 'علل: تتخذ قطرات المطر وقطرات الزئبق شكلاً كروياً شبه تام أثناء سقوطها في الهواء.', 'بفعل ظاهرة التوتر السطحي، حيث تعمل قوى التجاذب الداخلية على جعل مساحة سطح القطرة أقل ما يمكن، والشكل الهندسي ذو أصغر مساحة لنفس الحجم هو الكرة.', 'التوتر السطحي يقلص المساحة الخارجية إلى الحد الأدنى مشكلاً كرة.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (132, 72, 'multiple_choice', 'الظاهرة الفيزيائية المسؤولة عن قدرة حشرة بق الماء على السير فوق سطح البركة دون أن تغرق هي:', '[{"id": "أ", "text": "التوتر السطحي"}, {"id": "ب", "text": "اللزوجة"}, {"id": "ج", "text": "الانتشار"}, {"id": "د", "text": "الطفو بأرشميدس"}]'::jsonb, '"أ"'::jsonb, 'التوتر السطحي يجعل سطح الماء بمثابة غشاء مرن مشدود يدعم وزن الحشرة الخفيف.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (132, 72, 1, 'التوتر السطحي يجعل سطح السائل كغشاء مشدود بسبب قوى الجذب للداخل. يسبب طفو الإبرة وسير الحشرات وشكل قطرات المطر الكروي.', 'الغشاء المشدود لسطوح السوائل')
ON CONFLICT (id) DO NOTHING;

-- Lesson: قوى التماسك والتلاصق بين جزيئات السائل

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (73, 30, 'قوى التماسك والتلاصق بين جزيئات السائل', 'أن يقارن الطالب بين قوى التماسك وقوى التلاصق ويفسر بلل السوائل للأجسام وشكل السطح الهلالي.', '# قوى التماسك والتلاصق في السوائل

## 1. قوى التماسك (Cohesion):
قوى تجاذب كهرومغناطيسية متبادلة بين جزيئات المادة نفسها (من نفس النوع)، مثل قوى التجاذب بين جزيئات الماء وبعضها، أو بين جزيئات الزئبق.

## 2. قوى التلاصق (Adhesion):
قوى تجاذب متبادلة بين جزيئات مادتين مختلفتين، مثل قوى التجاذب بين جزيئات الماء وجزيئات الزجاج.

## 3. مقارنة بين الماء والزئبق في الأنابيب الزجاجية:
- **الماء مع الزجاج:** قوى التلاصق (بين الماء والزجاج) أكبر من قوى التماسك (بين جزيئات الماء)، لذلك يبلل الماء الزجاج ويكون سطحه مقعراً.
- **الزئبق مع الزجاج:** قوى التماسك (بين جزيئات الزئبق) أكبر بكثير من قوى التلاصق (بين الزئبق والزجاج)، لذلك لا يبلل الزئبق الزجاج ويكون سطحه محدباً.', 3, true)
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (167, 73, 'cohesion_adhesion', 'الفرق بين التماسك والتلاصق', 'التماسك بين جزيئات نفس المادة، والتلاصق بين جزيئات مادتين مختلفتين كالسائل والوعاء.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (168, 73, 'meniscus_wetting', 'سطح السائل والتبليل', 'الماء يبلل الزجاج وسطحه مقعر لتفوق التلاصق، والزئبق لا يبلله وسطحه محدب لتفوق التماسك.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (133, 73, 'شكل سطح الماء مقارنة بالزئبق في المخبار', 'لماذا يكون سطح الماء في الأنبوب مقعراً، بينما سطح الزئبق محدباً؟', 'في الماء: قوى التلاصق بين الماء والزجاج أكبر من تماسك الماء فيرتفع السائل عند الجدران ويكون مقعراً. في الزئبق: قوى التماسك بين جزيئاته أكبر من تلاصقه بالزجاج فينحني للأسفل مكوناً سطحاً محدباً.', 'شكل السطح الهلالي يتحدد بالتوازن بين قوتي التلاصق والتماسك.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (133, 73, 'multiple_choice', 'يكون سطح الزئبق داخل أنبوبة زجاجية محدباً والزئبق لا يبلل الزجاج لأن:', '[{"id": "أ", "text": "قوى التماسك بين جزيئات الزئبق أكبر من قوى التلاصق بالزجاج"}, {"id": "ب", "text": "قوى التلاصق بالزجاج أكبر من قوى التماسك"}, {"id": "ج", "text": "الزئبق سائل عديم الكثافة"}, {"id": "د", "text": "قوى التوتر السطحي معدومة في الزئبق"}]'::jsonb, '"أ"'::jsonb, 'كبر قوى التماسك بين جزيئات الزئبق مقارنة بالتلاصق بالزجاج يجعله يتجمع على نفسه محدباً ولا يبلل الجدار.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (133, 73, 1, 'قوى التماسك بين جزيئات نفس المادة، والتلاصق بين مواد مختلفة. إذا كان التلاصق أكبر (كالماء) يبلل ويكون مقعراً، والعكس للزئبق.', 'قوى التماسك والتلاصق بين جزيئات السائل')
ON CONFLICT (id) DO NOTHING;

-- Lesson: ارتفاع الماء في الأنابيب الضيقة

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (74, 30, 'ارتفاع الماء في الأنابيب الضيقة', 'أن يشرح الطالب الخاصية الشعرية وتطبيقاتها في صعود الماء بالنبات والتربة وتجفيف المناديل.', '# الخاصية الشعرية (Capillarity)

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
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (169, 74, 'capillarity_concept', 'الخاصية الشعرية', 'ارتفاع السائل المبلل وانخفاض غير المبلل في الأنابيب دقيقة القطر تحت تأثير التوتر السطحي والتلاصق.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (170, 74, 'capillarity_applications', 'تطبيقات حيوية وزراعية', 'صعود العصارة في أوعية الخشب بالنبات، صعود الزيت في الفتائل، وامتصاص ورق النشاف.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (134, 74, 'صعود الزيت في فتيلة المصباح', 'كيف يرتفع الزيت أو الكيروسين إلى قمة فتيلة المصباح المشتعلة رغم اتجاه الجاذبية الأرضية للأسفل؟', 'بفعل الخاصية الشعرية، حيث تحتوي الفتيلة القطنية على فراغات ومسامات دقيقة جداً تعمل كأنابيب شعرية يرتفع عبرها الزيت لأعلى باستمرار ليغذي اللهب.', 'المسامات الضيقة في الألياف تسحب السوائل لأعلى بالخاصية الشعرية.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (134, 74, 'multiple_choice', 'الخاصية المسؤولة عن صعود الماء من التربة عبر جذور النبات إلى أوعية الساق هي:', '[{"id": "أ", "text": "الخاصية الشعرية"}, {"id": "ب", "text": "اللزوجة العالية"}, {"id": "ج", "text": "الضغط الجوي المنخفض"}, {"id": "د", "text": "التصعيد"}]'::jsonb, '"أ"'::jsonb, 'الخاصية الشعرية تمكن السوائل من الارتفاع داخل الأنابيب النباتية الضيقة (أوعية الخشب).', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (134, 74, 1, 'الخاصية الشعرية هي ارتفاع السوائل بالأنابيب الضيقة. كلما ضاق القطر زاد الارتفاع. مسؤولة عن صعود الماء بالنبات وتشرب المناديل.', 'ارتفاع الماء في الأنابيب الضيقة')
ON CONFLICT (id) DO NOTHING;

-- Lesson: الجريان الانسيابي المنتظم للسوائل خلال الأنابيب

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (75, 30, 'الجريان الانسيابي المنتظم للسوائل خلال الأنابيب', 'أن يتعرف الطالب على شروط السريان الهادئ (الانسيابي) ومعادلة الاستمرارية وتدفق الموائع.', '# السريان الانسيابي للسوائل

## 1. أنواع سريان الموائع:
- **السريان الانسيابي (الهادئ):** سريان منتظم لطبقات السائل بانزلاق هادئ دون دوامات، وتكون سرعة كل نقطة في مسار معين ثابتة بمرور الزمن.
- **السريان المضطرب (الدوامي):** سريان غير منتظم تتداخل فيه الطبقات وتتشكل دوامات عند زيادة السرعة عن حد حرج.

## 2. خطوط الانسياب (Streamlines):
خطوط وهمية تدل على مسار جزيئات السائل أثناء حركتها، ولا تتقاطع أبداً، وتدل كثافة الخطوط على سرعة تدفق السائل.

## 3. معادلة الاستمرارية (Continuity Equation):
كمية السائل الداخلة في وحدة الزمن تساوي كمية السائل الخارجة في أنبوب مغلق غير قابل للتسرب:
المساحة (أ1) × السرعة (ع1) = المساحة (أ2) × السرعة (ع2)
**النتيجة:** تزداد سرعة السائل كلما ضاقت مساحة مقطع الأنبوب، وتقل سرعته كلما اتسعت المساحة.', 5, true)
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (171, 75, 'laminar_flow', 'السريان الهادئ وخطوط الانسياب', 'خطوط الانسياب مسارات جزيئات السائل لا تتقاطع وكثافتها مقياس لسرعة التدفق.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (172, 75, 'continuity_equation', 'معادلة الاستمرارية', 'مساحة المقطع تتناسب عكسياً مع سرعة التدفق: A1 * V1 = A2 * V2.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (135, 75, 'تضييق فوهة خرطوم المياه', 'لماذا نضغط بأصابعنا على فوهة خرطوم ري الحديقة لزيادة اندفاع الماء لمسافات أبعد؟', 'بناءً على معادلة الاستمرارية؛ عند تقليل مساحة مقطع الفوهة بالضغط تزداد سرعة تدفق السائل تلقائياً ليندفع بقوة وسرعة أكبر.', 'تقليل المساحة يزيد من سرعة الجريان لنفس معدل التدفق.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (135, 75, 'multiple_choice', 'وفقاً لمعادلة الاستمرارية، عندما تضيق مساحة مقطع الأنبوب الذي يتدفق خلاله سائل بسريان هادئ فإن سرعة السائل:', '[{"id": "أ", "text": "تزداد"}, {"id": "ب", "text": "تقل"}, {"id": "ج", "text": "تصبح صفراً"}, {"id": "د", "text": "تبقى ثابتة دون تغيير"}]'::jsonb, '"أ"'::jsonb, 'العلاقة عكسية بين مساحة مقطع الأنبوب وسرعة السائل؛ فتضييق المقطع يؤدي إلى زيادة سرعة الاندفاع.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (135, 75, 1, 'السريان الانسيابي هو انزلاق منتظم لطبقات السائل. معادلة الاستمرارية: A1 * V1 = A2 * V2. تزداد سرعة السائل كلما ضاقت مساحة الأنبوب.', 'الجريان الانسيابي المنتظم للسوائل خلال الأنابيب')
ON CONFLICT (id) DO NOTHING;

-- Lesson: للسائل خاصية لزوجة

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (76, 30, 'للسائل خاصية لزوجة', 'أن يشرح الطالب مفهوم اللزوجة وقوى الاحتكاك الداخلي وأثر درجة الحرارة على لزوجة السوائل والغازات.', '# خاصية اللزوجة في الموائع (Viscosity)

## 1. مفهوم اللزوجة:
مقاومة السائل للسريان أو الحركة نتيجة قوى الاحتكاك الداخلي بين طبقاته أثناء انزلاقها فوق بعضها البعض.
- سائل عالي اللزوجة: مثل العسل، الجلسرين، وزيوت السيارات (ينسكب ببطء ويقاوم الحركة).
- سائل منخفض اللزوجة: مثل الماء، البنزين، والكحول (ينسكب بسهولة وسرعة).

## 2. أثر درجة الحرارة على اللزوجة:
- **في السوائل:** تقل اللزوجة بارتفاع درجة الحرارة (لأن التسخين يباعد بين الجزيئات ويضعف قوى التجاذب بينها، فيصبح العسل دافئاً أقل لزوجة وأسرع انسكاباً).
- **في الغازات:** تزداد اللزوجة بارتفاع درجة الحرارة نتيجة زيادة تصادمات الجزيئات.

## 3. أهمية اللزوجة في التزييت والتشحيم:
تستخدم الزيوت عالية اللزوجة لتزييت محركات السيارات والآلات لتقليل الاحتكاك بين الأجزاء المعدنية وحمايتها من التآكل وتبريدها.', 6, true)
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (173, 76, 'viscosity_concept', 'مفهوم اللزوجة والاحتكاك الداخلي', 'اللزوجة تعبر عن قوى الإعاقة بين طبقات السائل؛ العسل عالي اللزوجة والماء منخفض اللزوجة.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (174, 76, 'temperature_lubrication', 'أثر الحرارة وزيوت المحركات', 'الحرارة تقلل لزوجة السوائل. تصنع زيوت السيارات بلزوجة مدروسة لتتحمل حرارة المحرك.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (136, 76, 'سقوط كرة في مخبارين بهما ماء وعسل', 'أُسقطت كرتان معدنيتان متماثلتان في نفس اللحظة: الأولى في مخبار به ماء، والثانية في مخبار به عسل. أيهما تصل إلى القاع أولاً؟ ولماذا؟', 'الكرة في مخبار الماء تصل للقاع أولاً، لأن لزوجة الماء منخفضة فتكون قوى الإعاقة والاحتكاك أقل بكثير من لزوجة العسل العالية التي تقاوم حركة الكرة بشدة.', 'اللزوجة تزيد من قوى مقاومة الحركة داخل المائع.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (136, 76, 'multiple_choice', 'عند تسخين سائل مثل العسل أو زيت الطهي فإن لزوجته:', '[{"id": "أ", "text": "تقل ويصبح أكثر سيولة"}, {"id": "ب", "text": "تزداد ويصبح أكثر كثافة"}, {"id": "ج", "text": "تبقى ثابتة لا تتأثر بالحرارة"}, {"id": "د", "text": "تنعدم ويتحول لمادة صلبة"}]'::jsonb, '"أ"'::jsonb, 'ارتفاع درجة الحرارة يضعف قوى التجاذب بين جزيئات السائل فتقل لزوجته وينسكب بسهولة أكبر.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (136, 76, 1, 'اللزوجة هي مقاومة السائل للحركة والانسكاب بفعل الاحتكاك الداخلي. تقل لزوجة السوائل بالتسخين. تستخدم الزيوت اللزجة في تشحيم المحركات.', 'للسائل خاصية لزوجة')
ON CONFLICT (id) DO NOTHING;

-- Lesson: الانتشار في السوائل

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (77, 30, 'الانتشار في السوائل', 'أن يتعرف الطالب على ظاهرة الانتشار والحركة البراونية العشوائية لجزيئات المادة وعلاقتها بالحرارة.', '# ظاهرة الانتشار والحركة الجزيئية

## 1. مفهوم الانتشار (Diffusion):
حركة وانتقال دقائق المادة من منطقة ذات تركيز عالٍ إلى منطقة ذات تركيز منخفض بفعل حركتها الذاتية العشوائية حتى يتساوى التركيز في جميع أجزاء الحيز.

## 2. الحركة البراونية (Brownian Motion):
الحركة العشوائية المتعرجة والمستمرة في جميع الاتجاهات لدقائق المادة العالقة في مائع نتيجة تصادم جزيئات المائع بها باستمرار (اكتشفها العالم روبرت براون).

## 3. العوامل المؤثرة في سرعة الانتشار:
- **درجة الحرارة:** تزداد سرعة الانتشار بزيادة درجة الحرارة (لأن الحرارة تزيد من الطاقة الحركية للجزيئات وسرعة تصادماتها).
- **الكتلة الجزيئية:** الجزيئات الأخف وزناً تنتشر أسرع من الجزيئات الأثقل.
- **حالة المادة:** الانتشار في الغازات أسرع من السوائل، وفي السوائل أسرع من المواد الصلبة.', 7, true)
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (175, 77, 'diffusion_concept', 'مفهوم الانتشار', 'انتقال الجزيئات من التركيز المرتفع إلى المنخفض تلقائياً بفعل طاقتها الحركية المستمرة.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (176, 77, 'brownian_motion', 'الحركة البراونية وأثر الحرارة', 'حركة عشوائية متعرجة تسرعها الحرارة لزيادة تصادم جزيئات السائل بالمادة المذابة.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (137, 77, 'انتشار قطرة حبر في ماء ساخن وماء بارد', 'وضعت قطرة حبر في كأس به ماء بارد، وقطرة مماثلة في كأس به ماء ساخن، أين يتلون الماء بالكامل أسرع؟ ولماذا؟', 'في كأس الماء الساخن، لأن ارتفاع درجة الحرارة يزيد من الطاقة الحركية لجزيئات الماء والحبر فتتحرك وتتصادم وتنتشر بسرعة أكبر بكثير.', 'سرعة الانتشار تتناسب طردياً مع درجة الحرارة.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (137, 77, 'multiple_choice', 'الظاهرة المسؤولة عن تلون الماء بالكامل عند وضع كيس شاي أو قطرة حبر فيه دون تحريك تسمى:', '[{"id": "أ", "text": "الانتشار"}, {"id": "ب", "text": "الخاصية الشعرية"}, {"id": "ج", "text": "التوتر السطحي"}, {"id": "د", "text": "التبلور"}]'::jsonb, '"أ"'::jsonb, 'الانتشار هو انتقال جزيئات المادة تلقائياً من مكان التركيز المرتفع نحو التركيز المنخفض حتى يعم التجانس.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (137, 77, 1, 'الانتشار هو حركة الجزيئات من التركيز العالي إلى المنخفض. الحركة البراونية عشوائية ومستمرة، وتزداد سرعة الانتشار بارتفاع درجة الحرارة.', 'الانتشار في السوائل')
ON CONFLICT (id) DO NOTHING;

-- Unit: الضغط في المواد الصلبة والموائع (الجزء الثاني - العلوم)

INSERT INTO units (id, part_id, title, sort_order, is_published)
VALUES (31, 18, 'الضغط في المواد الصلبة والموائع', 4, true)
ON CONFLICT (part_id, sort_order) DO UPDATE
SET title = EXCLUDED.title, is_published = true;

-- Lesson: الضغط في الأجسام الصلبة

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (78, 31, 'الضغط في الأجسام الصلبة', 'أن يعرف الطالب مفهوم الضغط الميكانيكي، وحدته (الباسكال)، والعلاقة بين القوة والمساحة.', '# الضغط في الأجسام الصلبة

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
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (177, 78, 'pressure_formula', 'قانون الضغط', 'الضغط = القوة / المساحة (P = F / A). يقاس بالباسكال (نيوتن/م2).', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (178, 78, 'solid_pressure_apps', 'تطبيقات القوة والمساحة', 'الإبر والسكاكين حادة لزيادة الضغط، وعجلات الشاحنات عريضة لتوزيع الوزن وتقليل الضغط.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (138, 78, 'حساب ضغط قالب طوب على الأرض', 'قالب بناء وزنه 60 نيوتن، وُضع على الأرض بحيث كانت مساحة قاعدته الملامسة للأرض 0.03 م²، احسب الضغط الناشئ عنه.', 'الضغط = القوة ÷ المساحة = 60 ÷ 0.03 = 2000 باسكال (2000 N/m²).', 'نقسم القوة المؤثرة عمودياً (الوزن) على المساحة السطحية.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (138, 78, 'multiple_choice', 'تصنع المسامير والإبر بأطراف مدببة دقيقة المساحة بهدف:', '[{"id": "أ", "text": "زيادة الضغط وسهولة الاختراق"}, {"id": "ب", "text": "تقليل الضغط لتفادي الكسر"}, {"id": "ج", "text": "تقليل قوة الاحتكاك فقط"}, {"id": "د", "text": "زيادة وزن المسمار"}]'::jsonb, '"أ"'::jsonb, 'تقليل مساحة الرأس يؤدي إلى مضاعفة الضغط عند التأثير بنفس القوة، مما يسهل اختراق الأجسام.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (138, 78, 1, 'الضغط = القوة العمودية / المساحة، يقاس بالباسكال. يزداد الضغط بزيادة القوة وبنقصان المساحة كالإبر والسكاكين الحادة.', 'الضغط في الأجسام الصلبة')
ON CONFLICT (id) DO NOTHING;

-- Lesson: للسوائل ضغط

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (79, 31, 'للسوائل ضغط', 'أن يستنتج الطالب قانون ضغط السوائل (ض = ث × جـ × ف) وقاعدة باسكال وتطبيقات المكبس الهيدروليكي.', '# ضغط السوائل وقاعدة باسكال

## 1. ضغط السائل عند نقطة في باطنه:
ينشأ ضغط السائل عن وزن عمود السائل المؤثر عمودياً على وحدة المساحات:
الضغط (ض) = كثافة السائل (ث) × تسارع الجاذبية (جـ) × العمق (ف)

## 2. خصائص ضغط السائل:
- يزداد ضغط السائل طردياً كلما زاد العمق (لذا تُبنى السدود أكثر سمكاً في الأسفل).
- الضغط متساوٍ في جميع الاتجاهات عند جميع النقاط الواقعة في مستوى أفقي واحد داخل نفس السائل الساكن.

## 3. قاعدة باسكال (Pascal''s Principle):
إذا خضع سائل محصور لضغط خارجي، فإن هذا الضغط ينتقل بتمامه إلى جميع أجزاء السائل وجدران الإناء الحاوي له.
- **تطبيقاتها:** المكبس الهيدروليكي، روافع السيارات الهيدروليكية، فرامل السيارات، وكرسي طبيب الأسنان.', 2, true)
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (179, 79, 'liquid_depth_pressure', 'ضغط السائل والعمق', 'ضغط السائل = الكثافة * الجاذبية * العمق (P = ρ * g * h). يزداد بازدياد العمق.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (180, 79, 'pascal_principle', 'قاعدة باسكال والمكبس', 'السوائل غير قابلة للانضغاط، لذا ينقل المكبس الضغط لمضاعفة القوة ورفع الأثقال.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (139, 79, 'سبب زيادة سمك قواعد السدود', 'علل: تُبنى قواعد السدود المائية في قيعان الأودية بسمك أكبر بكثير من أعلاها.', 'لأن ضغط الماء يزداد بالعمق (ض = ث جـ ف)، فيكون الضغط عند قاعدة السد في أقصى قيمة له ويتطلب جداراً خرسانياً عريضاً لتحمل هذا الضغط الهائل ومنع انهيار السد.', 'تدرج ضغط السائل يفرض زيادة سمك القاعدة المائية.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (139, 79, 'multiple_choice', 'تعتمد الفرامل وروافع السيارات الهيدروليكية في عملها على مبدأ فيزيائي يُعرف باسم:', '[{"id": "أ", "text": "قاعدة باسكال"}, {"id": "ب", "text": "قاعدة أرشميدس"}, {"id": "ج", "text": "قانون هوك"}, {"id": "د", "text": "قانون فاراداي"}]'::jsonb, '"أ"'::jsonb, 'قاعدة باسكال تنص على انتقال الضغط المؤثر على سائل محصور إلى جميع أجزائه بالتساوي لتوليد قوى رفع كبيرة.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (139, 79, 1, 'ضغط السائل يعتمد على العمق والكثافة (ض = ث جـ ف). قاعدة باسكال: الضغط ينتقل في السائل المحصور بتمامه (المكبس والفرامل).', 'للسوائل ضغط')
ON CONFLICT (id) DO NOTHING;

-- Lesson: الضغط الجوي

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (80, 31, 'الضغط الجوي', 'أن يتعرف الطالب على الضغط الجوي، تجربـة تورشيللي، البارومتر، وتغير الضغط مع الارتفاع.', '# الضغط الجوي وقياسه (Atmospheric Pressure)

## 1. ما هو الضغط الجوي؟
هو وزن عمود الهواء المؤثر عمودياً على وحدة المساحات ويمتد من مستوى سطح البحر وحتى نهاية الغلاف الجوي.

## 2. تجربة تورشيللي وقياس الضغط الجوي:
- استخدم العالم الإيطالي إيفانجليستا تورشيللي أنبوبة زئبقية طولها متر ونكسها في حوض به زئبق.
- وجد أن ارتفاع عمود الزئبق يستقر عند **76 سم زئبق (760 ملم زئبق)** عند مستوى سطح البحر ودرجة حرارة الصفر المئوي، ويسمى الضغط الجوي المعتاد ويعادل **1.013 × 10^5 باسكال (1 ضغط جوي)**.

## 3. العوامل المؤثرة:
- **الارتفاع عن سطح البحر:** يقل الضغط الجوي كلما ارتفعنا لأعلى (مثل قمم الجبال في اليمن كجبل النبي شعيب) لنقصان طول عمود الهواء وكثافته.
- **درجة الحرارة والرطوبة.**
- **أجهزة القياس:** البارومتر الزئبقي، البارومتر المعدني (الأنيرويد)، ومقياس الارتفاع (الألتيميتر) في الطائرات.', 3, true)
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (181, 80, 'torricelli_experiment', 'تجربة تورشيللي', 'عمود الزئبق البالغ 76 سم يوازن وزن الغلاف الجوي، والفراغ فوقه يسمى فراغ تورشيللي.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (182, 80, 'atmospheric_altitude', 'تغير الضغط مع الارتفاع', 'يقل الضغط الجوي بالارتفاع لأعلى الجبال، ولهذا تستخدم قدور الضغط لإنضاج الطعام في المرتفعات.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (140, 80, 'استخدام قدر الضغط في المرتفعات الجبلية', 'علل: يستغرق نضج الطعام وقتاً أطول على قمم الجبال العالية في الأواني المفتوحة، ويفضل استخدام قدر الضغط.', 'لأن الضغط الجوي يقل بالارتفاع فتنخفض درجة غليان الماء دون 100 مئوية ولا ينضج الطعام سريعاً، بينما يحبس قدر الضغط البخار ويرفع الضغط فتصل حرارة الغليان لـ 120 مئوية فينضج بسرعة.', 'درجة غليان السوائل تتبع الضغط الجوي المحيط طردياً.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (140, 80, 'multiple_choice', 'قيمة الضغط الجوي المعتاد عند مستوى سطح البحر تعادل ارتفاع عمود من الزئبق مقداره:', '[{"id": "أ", "text": "76 سم زئبق"}, {"id": "ب", "text": "100 سم زئبق"}, {"id": "ج", "text": "50 سم زئبق"}, {"id": "د", "text": "10 سم زئبق"}]'::jsonb, '"أ"'::jsonb, 'أثبت تورشيللي أن الضغط الجوي عند مستوى سطح البحر يعادل تماماً ضغط عمود زئبق ارتفاعه 76 سم.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (140, 80, 1, 'الضغط الجوي هو وزن عمود الهواء، يقاس بالبارومتر ويعادل 76 سم زئبق عند سطح البحر. يقل الضغط بالارتفاع عن سطح الأرض.', 'الضغط الجوي')
ON CONFLICT (id) DO NOTHING;

-- Unit: الطاقة الشمسية واستغلالها (الجزء الثاني - العلوم)

INSERT INTO units (id, part_id, title, sort_order, is_published)
VALUES (32, 18, 'الطاقة الشمسية واستغلالها', 5, true)
ON CONFLICT (part_id, sort_order) DO UPDATE
SET title = EXCLUDED.title, is_published = true;

-- Lesson: الطاقة الشمسية (الإشعاع الشمسي)

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (81, 32, 'الطاقة الشمسية (الإشعاع الشمسي)', 'أن يتعرف الطالب على طبيعة الطاقة الشمسية ومميزاتها كطاقة متجددة ونظيفة وكثافة الإشعاع في اليمن.', '# الطاقة الشمسية والإشعاع الشمسي

## 1. مفهوم الطاقة الشمسية:
هي الطاقة الإشعاعية المنبعثة من باطن الشمس نتيجة تفاعلات الاندماج النووي لذرات الهيدروجين وتحولها إلى هيليوم، وتصل إلى الأرض عبر الفضاء على هيئة موجات كهرومغناطيسية (ضوء وحرارة).

## 2. مميزات الطاقة الشمسية:
- طاقة متجددة ودائمة لا تنضب.
- طاقة نظيفة بيئياً لا تسبب انبعاث غازات الدفيئة أو التلوث.
- مجانية ومتاحة في معظم بقاع الأرض وخاصة في اليمن.

## 3. حزام الإشعاع الشمسي واليمن:
تقع الجمهورية اليمنية ضمن الحزام الشمسي العالمي وتتمتع بأعلى معدلات سطوع شمسي في العالم (أكثر من 3000 ساعة سطوع سنوياً بمعدل 5 - 7 كيلوواط ساعة / م² يومياً)، مما يجعلها بيئة مثالية لإنتاج الطاقة المستدامة.', 1, true)
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (183, 81, 'solar_nature', 'طبيعة الإشعاع الشمسي', 'ينشأ من الاندماج النووي في الشمس ويصل كضوء وحرارة ويغذي كافة دورات الحياة على الأرض.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (184, 81, 'yemen_solar_potential', 'إمكانات الطاقة الشمسية في اليمن', 'اليمن يمتلك وفرة شمسية استثنائية تؤهله للاكتفاء الذاتي والتنمية الريفية النظيفة.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (141, 81, 'أهمية الطاقة الشمسية في الريف اليمني', 'لماذا تمثل منظومات الطاقة الشمسية خياراً استراتيجياً مثالياً للمناطق والقرى الريفية في اليمن؟', 'بسبب وعورة التضاريس وصعوبة تمديد شبكات الكهرباء المركزية، ووفرة الإشعاع الشمسي طوال العام، مما يوفر طاقة مستدامة ورخيصة لضخ مياه الآبار وإنارة المنازل.', 'الطاقة الشمسية اللامركزية تتفوق في المناطق الجغرافية الوعرة.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (141, 81, 'multiple_choice', 'تعتبر الطاقة الشمسية من أهم مصادر الطاقة في العصر الحالي لأنها:', '[{"id": "أ", "text": "طاقة متجددة ونظيفة لا تلوث البيئة"}, {"id": "ب", "text": "طاقة غير متجددة ومعرضة للنفاد"}, {"id": "ج", "text": "تسبب انبعاث كميات كبيرة من الكربون"}, {"id": "د", "text": "تنعدم تماماً في البلدان الاستوائية"}]'::jsonb, '"أ"'::jsonb, 'الطاقة الشمسية مصدر مستدام ونظيف لا ينتج عنه أي انبعاثات ضارة للمناخ.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (141, 81, 1, 'الطاقة الشمسية تنتج عن اندماج نووي في الشمس، طاقة متجددة ونظيفة. تتميز اليمن بموقعها في الحزام الشمسي مع سطوع استثنائي.', 'الطاقة الشمسية (الإشعاع الشمسي)')
ON CONFLICT (id) DO NOTHING;

-- Lesson: التحويل الحراري للطاقة الشمسية

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (82, 32, 'التحويل الحراري للطاقة الشمسية', 'أن يشرح الطالب كيفية تحويل ضوء الشمس لحرارة، السخانات الشمسية، والمجمعات الشمسية والمقطرات.', '# تطبيقات التحويل الحراري للطاقة الشمسية

## 1. مبدأ التحويل الحراري:
امتصاص الأجسام الداكنة والسوداء للأشعة الشمسية وتحويل طاقتها الضوئية إلى طاقة حرارية تستخدم لرفع درجة حرارة الماء أو الهواء.

## 2. السخانات الشمسية (Solar Water Heaters):
- تتكون من مجمعات شمسية ذات أنابيب مدهونة بلون أسود معتم معزولة حرارياً ومغطاة بالزجاج للاستفادة من ظاهرة البيت الزجاجي (الاحتباس الحراري).
- تستخدم لتسخين المياه للمنازل والمستشفيات والفنادق بديلاً عن السخانات الكهربائية والغازية.

## 3. المقطرات الشمسية (Solar Stills):
- أجهزة تستخدم حرارة الشمس لتبخير المياه المالحة أو الملوثة، ثم تكثيف البخار على أسطح مائلة لإنتاج مياه صالحة للشرب والزراعة في المناطق الساحلية والجافة.', 2, true)
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (185, 82, 'thermal_conversion', 'مبدأ السخانات الشمسية', 'تعتمد على طلاء الأسطح بالأسود لامتصاص الحرارة وحبسها بغطاء زجاجي لتسخين المياه.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (186, 82, 'solar_distillation', 'تحلية المياه بالطاقة الشمسية', 'تبخير المياه المالحة بحرارة الشمس وتكثيفها يفصل الشوائب والأملاح ويوفر مياه الشرب.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (142, 82, 'أهمية طلاء المجمعات الشمسية باللون الأسود', 'علل: تُدهن أنابيب وألواح السخانات الشمسية باللون الأسود المائل للاعتام.', 'لأن اللون الأسود الداكن يمتص معظم الإشعاعات الضوئية والحرارية الساقطة عليه ولا يعكسها، مما يرفع كفاءة تسخين المياه إلى أقصى حد.', 'الأجسام الداكنة أفضل امتصاصاً للإشعاع الحراري من الأجسام اللامعة.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (142, 82, 'multiple_choice', 'الجهاز الذي يستخدم أشعة الشمس لتسخين المياه المنزلية يسمى:', '[{"id": "أ", "text": "السخان الشمسي"}, {"id": "ب", "text": "الخلية الكهروضوئية"}, {"id": "ج", "text": "الدينامو الحراري"}, {"id": "د", "text": "المحول الكهربائي"}]'::jsonb, '"أ"'::jsonb, 'السخان الشمسي يحول الطاقة الشمسية إلى طاقة حرارية لتسخين المياه.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (142, 82, 1, 'التحويل الحراري يعتمد على امتصاص الحرارة بالأسطح الداكنة. السخانات الشمسية تسخن المياه والمقطرات تحلي مياه الشرب.', 'التحويل الحراري للطاقة الشمسية')
ON CONFLICT (id) DO NOTHING;

-- Lesson: تحويل الطاقة الشمسية إلى طاقة كهربائية

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (83, 32, 'تحويل الطاقة الشمسية إلى طاقة كهربائية', 'أن يشرح الطالب مبدأ عمل الخلايا الكهروضوئية (السليكونية)، ومنظومات الطاقة الشمسية المنزلية والزراعية.', '# الخلايا الكهروضوئية (Photovoltaic Cells)

## 1. التأثير الكهروضوئي (Photovoltaic Effect):
ظاهرة تحويل ضوء الشمس مباشرة إلى تيار كهربائي عند سقوطه على مواد شبه موصلة (أشهرها عنصر السليكون المعالج بشوائب الفوسفور والبورون).

## 2. مكونات المنظومة الشمسية المتكاملة:
1. **الألواح الشمسية (Solar Panels):** مجموعة خلايا متصلة تجمع الضوء وتولد تياراً كهربائياً مستمراً (DC).
2. **منظم الشحن (Charge Controller):** ينظم الجهد والتيار الداخل للبطاريات ويحميها من الشحن الزائد والتفريغ العميق.
3. **البطاريات (Batteries):** تخزن الطاقة الكهربائية لاستخدامها ليلاً أو أثناء الغيوم.
4. **العاكس (الإنفرتر - Inverter):** يحول التيار المستمر (DC) إلى تيار متردد (AC) بجهد 220 فولت لتشغيل الأجهزة المنزلية ومضخات الآبار.', 3, true)
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (187, 83, 'pv_cells', 'الخلية الكهروضوئية والسليكون', 'السليكون شبه موصل يحرر إلكترونات عند امتصاص فوتونات الضوء مولداً تياراً كهربائياً.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (188, 83, 'solar_system_components', 'مكونات المنظومة الشمسية', 'اللوح يولد، المنظم يحمي، البطارية تخزن، والإنفرتر يحول الجهد لتشغيل الأجهزة.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (143, 83, 'وظيفة جهاز الإنفرتر في المنظومة', 'لماذا لا يمكن تشغيل ثلاجة أو تلفاز منزلي يعمل بجهد 220 فولت مباشرة من اللوح الشمسي؟ وما الحل؟', 'لأن الألواح والبطاريات تنتج تياراً مستمراً (DC) بجهد منخفض (12 أو 24 فولت)، بينما تتطلب الأجهزة المنزلية تياراً متردداً (AC) بجهد 220 فولت، لذا يستخدم جهاز العاكس (الإنفرتر) للتحويل والرفع.', 'الإنفرتر يحول التيار المستمر DC إلى تيار متردد AC.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (143, 83, 'multiple_choice', 'العنصر الكيميائي شبه الموصل الذي يصنع منه الجزء الأساسي من الخلايا الكهروضوئية هو:', '[{"id": "أ", "text": "السليكون"}, {"id": "ب", "text": "النحاس"}, {"id": "ج", "text": "الحديد"}, {"id": "د", "text": "الكبريت"}]'::jsonb, '"أ"'::jsonb, 'السليكون عالي النقاوة هو المادة شبه الموصلة الرئيسية المستخدمة في تصنيع الخلايا الشمسية الكهروضوئية.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (143, 83, 1, 'الخلايا الكهروضوئية تحول الضوء مباشرة لكهرباء (تأثير كهروضوئي) بواسطة السليكون. تضم المنظومة الألواح والمنظم والبطاريات والإنفرتر.', 'تحويل الطاقة الشمسية إلى طاقة كهربائية')
ON CONFLICT (id) DO NOTHING;

-- Unit: الإنسان يستثمر موارد البيئة الحية (الجزء الثاني - العلوم)

INSERT INTO units (id, part_id, title, sort_order, is_published)
VALUES (33, 18, 'الإنسان يستثمر موارد البيئة الحية', 6, true)
ON CONFLICT (part_id, sort_order) DO UPDATE
SET title = EXCLUDED.title, is_published = true;

-- Lesson: وسائل تنمية الثروة النباتية والحيوانية

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (84, 33, 'وسائل تنمية الثروة النباتية والحيوانية', 'أن يتعرف الطالب على طرق استثمار وتنمية الموارد الزراعية والحيوانية في اليمن كالري الحديث والتهجين والتحصين.', '# تنمية الموارد الزراعية والحيوانية في اليمن

## 1. تنمية الثروة النباتية والزراعية:
- اتباع أساليب الري الحديثة (الري بالتنقيط والرش) لتوفير المياه الجوفية ومنع إهدارها.
- استخدام البذور المحسنة عالية الإنتاجية ومقاومة الجفاف والآفات.
- بناء السدود والحواجز المائية لحصاد مياه الأمطار وتغذية المياه الجوفية والمدرجات الزراعية الجبلية.
- مكافحة التصحر والزحف الرملي والاعتماد على المكافحة الحيوية للآفات.

## 2. تنمية الثروة الحيوانية:
- تحسين السلالات المحلية للأبقار والأغنام والماعز عبر الانتخاب والتهجين.
- توفير الرعاية البيطرية والتحصينات الدورية ضد الأوبئة والأمراض الحيوانية.
- تنظيم الرعي وتجنب الرعي الجائر لحماية المراعي الطبيعية.', 1, true)
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (189, 84, 'plant_resource_dev', 'تنمية الثروة النباتية والري الحديث', 'الري بالتنقيط وبناء الحواجز المائية يضمنان استدامة الزراعة اليمنية ومكافحة التصحر.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (190, 84, 'animal_resource_dev', 'تنمية الثروة الحيوانية والبيطرة', 'الرعاية البيطرية والتحسين الوراثي للأعلاف والسلالات يرفعان إنتاجية اللحوم والألبان.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (144, 84, 'أهمية الري بالتنقيط في اليمن', 'علل: تشجع الدولة المزارعين في اليمن على استبدال طريقة الري بالغمر بطريقة الري بالتنقيط.', 'لأن الري بالتنقيط يقلل من هدر المياه بنسبة تصل إلى 60%، ويوصل الماء مباشرة لجذور النبات، ويمنع تملح التربة، مما يحافظ على المخزون المائي الجوفي الشحيح.', 'الري بالتنقيط يوفر المياه ويزيد من جودة الإنتاج الزراعي.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (144, 84, 'multiple_choice', 'أحد أكثر أساليب الري كفاءة في توفير المياه والحد من استنزاف المياه الجوفية هو:', '[{"id": "أ", "text": "الري بالتنقيط"}, {"id": "ب", "text": "الري بالغمر المفتوح"}, {"id": "ج", "text": "الري بالسواقي الترابية الواسعة"}, {"id": "د", "text": "التصريف السطحي المستمر"}]'::jsonb, '"أ"'::jsonb, 'الري بالتنقيط يوفر كميات المياه المستهلكة ويوجه الرطوبة بدقة إلى منطقة الجذور.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (144, 84, 1, 'تنمية الثروة النباتية والحيوانية تتطلب الري بالتنقيط، حصاد مياه الأمطار بالسدود، البذور المحسنة، والرعاية البيطرية ومنع الرعي الجائر.', 'وسائل تنمية الثروة النباتية والحيوانية')
ON CONFLICT (id) DO NOTHING;

-- Lesson: صناعات تعتمد على الثروة النباتية والحيوانية

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (85, 33, 'صناعات تعتمد على الثروة النباتية والحيوانية', 'أن يعدد الطالب الصناعات الغذائية والتحويلية كصناعة النسيج والجلود والزيوت والسكر وحفظ الأغذية.', '# الصناعات القائمة على الموارد الحيوية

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
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (191, 85, 'plant_industries', 'الصناعات النباتية', 'صناعة الغزل والنسيج القطني، عصر الزيوت، صناعة السكر، وتعليب المواد الغذائية.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (192, 85, 'animal_industries', 'الصناعات الحيوانية والجلدية', 'صناعات الألبان، دباغة الجلود وصناعة الأحذية، وغزل الصوف للسجاد والملابس.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (145, 85, 'أهمية صناعة دباغة الجلود', 'ما الغرض من عملية دباغة جلود الحيوانات قبل تصنيعها؟', 'الدباغة تعالج الجلود الخام بمواد كيميائية ونباتية تمنع تعفنها وتآكلها وتمنحها المتانة والمرونة لتصبح صالحة لصناعة الأحذية والحقائب والأحزمة.', 'الدباغة توقف التحلل البكتيري وتثبت بروتينات الجلد.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (145, 85, 'multiple_choice', 'الصناعة التي يتم فيها معالجة جلود الحيوانات لحمايتها من التعفن وإكسابها المرونة والمتانة تسمى:', '[{"id": "أ", "text": "دباغة الجلود"}, {"id": "ب", "text": "البسترة"}, {"id": "ج", "text": "التقطير"}, {"id": "د", "text": "الجلفنة"}]'::jsonb, '"أ"'::jsonb, 'دباغة الجلود هي العملية التحويلية الأساسية لتجهيز جلود الماشية وتصنيع المنتجات الجلدية.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (145, 85, 1, 'الصناعات التحويلية: نباتية (غزل القطن، الزيوت، السكر والتعليب) وحيوانية (مشتقات الألبان، دباغة الجلود، وصناعة الصوف والسجاد).', 'صناعات تعتمد على الثروة النباتية والحيوانية')
ON CONFLICT (id) DO NOTHING;

-- Unit: رعاية الأمومة والطفولة (الجزء الثاني - العلوم)

INSERT INTO units (id, part_id, title, sort_order, is_published)
VALUES (34, 18, 'رعاية الأمومة والطفولة', 7, true)
ON CONFLICT (part_id, sort_order) DO UPDATE
SET title = EXCLUDED.title, is_published = true;

-- Lesson: العناية بالأم الحامل والجنين

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (86, 34, 'العناية بالأم الحامل والجنين', 'أن يتعرف الطالب على الاحتياجات الغذائية للحامل، الفحوصات الدورية، وتجنب الأدوية والتدخين لحماية الجنين.', '# رعاية صحة الحامل ونمو الجنين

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
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (193, 86, 'pregnancy_nutrition', 'تغذية الحامل والمكملات', 'حمض الفوليك، الحديد، والكالسيوم والبروتينات عناصر أساسية لمنع التشوهات وبناء الجنين.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (194, 86, 'prenatal_precautions', 'محاذير الحمل والأدوية', 'تجنب الأدوية العشوائية والأشعة السينية والتدخين لحماية الجنين من التشوهات والإجهاض.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (146, 86, 'أهمية حمض الفوليك في بداية الحمل', 'لماذا يوصي الأطباء بتناول حمض الفوليك للأم قبل الحمل وخلال الأشهر الثلاثة الأولى منه؟', 'لأن حمض الفوليك يقي الجنين من التشوهات الخلقية الخطيرة في الجهاز العصبي المركزي والعمود الفقري (مثل الشق الشوكي).', 'حمض الفوليك ضروري للانقسام الخلوي وإغلاق الأنبوب العصبي للجنين.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (146, 86, 'multiple_choice', 'العنصر الغذائي الضروري للأم الحامل لبناء الهيموجلوبين والوقاية من فقر الدم هو:', '[{"id": "أ", "text": "الحديد"}, {"id": "ب", "text": "الصوديوم"}, {"id": "ج", "text": "الكبريت"}, {"id": "د", "text": "الفلور"}]'::jsonb, '"أ"'::jsonb, 'الحديد عنصر أساسي لتكوين خلايا الدم الحمراء ونقل الأكسجين للأم والجنين ومنع الأنيميا.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (146, 86, 1, 'رعاية الحامل تتطلب تغذية متوازنة بالحديد وحمض الفوليك والكالسيوم، المتابعة الطبية، وتجنب الأدوية العشوائية والأشعة لحماية الجنين.', 'العناية بالأم الحامل والجنين')
ON CONFLICT (id) DO NOTHING;

-- Lesson: الرضاعة الطبيعية

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (87, 34, 'الرضاعة الطبيعية', 'أن يشرح الطالب فوائد الرضاعة الطبيعية ولبن السرسوب وأهميتها للمناعة والنمو النفسي والجسدي للطفل.', '# فوائد الرضاعة الطبيعية وخصائصها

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
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (195, 87, 'colostrum_immunity', 'لبن السرسوب والمناعة', 'السائل الأصفر الأول غني بالأجسام المضادة ويمثل درعاً مناعياً أولياً للجهاز الهضمي للرضيع.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (196, 87, 'breastfeeding_benefits', 'فوائد الرضاعة للطفل والأم', 'غذاء معقم متكامل ينمي ذكاء الطفل ويحمي الأم من الأورام ويساعد في تعافي الرحم.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (147, 87, 'مقارنة حليب الأم بالحليب الصناعي', 'لماذا يعتبر حليب الأم أفضل بكثير من الحليب الصناعي المجفف للأطفال الرضع؟', 'لأن حليب الأم يحتوي على أجسام مضادة حية وخلايا مناعية لا يمكن تصنيعها في الحليب المجفف، فضلاً عن كونه معقماً ومناسب الهضم وبدرجة حرارة مثالية دائماً.', 'المناعة الطبيعية والتوافق الهضمي يجعلان حليب الأم الخيار الأفضل بلا منازع.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (147, 87, 'multiple_choice', 'السائل الغذائي الأصفر الذي يفرزه الثدي في الأيام الأولى بعد الولادة ويحتوي على أجسام مضادة مناعية يسمى:', '[{"id": "أ", "text": "لبن السرسوب"}, {"id": "ب", "text": "اللعاب الأولي"}, {"id": "ج", "text": "البلازما النقية"}, {"id": "د", "text": "الحليب الجاف"}]'::jsonb, '"أ"'::jsonb, 'لبن السرسوب هو الحليب الأول الغني بالأجسام المناعية والبروتينات لحماية المواليد الجدد.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (147, 87, 1, 'الرضاعة الطبيعية غذاء معقم متكامل. لبن السرسوب غني بالأجسام المضادة ويحمي الطفل من الأمراض، ويقي الأم من سرطان الثدي.', 'الرضاعة الطبيعية')
ON CONFLICT (id) DO NOTHING;

-- Lesson: تنظيم الأسرة

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (88, 34, 'تنظيم الأسرة', 'أن يوضح الطالب مفهوم تنظيم الأسرة، والمباعدة بين الولادات، وأثرها الإيجابي على صحة الأم والطفل والمجتمع.', '# تنظيم الأسرة والمباعدة بين الولادات

## 1. مفهوم تنظيم الأسرة:
هو التخطيط الواعي والمدروس لتحديد الفترات الزمنية المناسبة بين الحمل والآخر (المباعدة لسنتين أو ثلاث على الأقل) باستخدام وسائل صحية آمنة بإشراف طبي.

## 2. فوائد المباعدة بين الولادات:
- **لصحة الأم:** إعطاء فرصة لجسم الأم لاستعادة صحته ومخزونه من الكالسيوم والحديد والمغذيات، وتقليل مخاطر الوفيات والولادة المبكرة والإجهاض.
- **لصحة الطفل:** حصول الرضيع على حقه الكامل في الرضاعة الطبيعية والرعاية النفسية والصحية والتغذوية والتعليمية.
- **للأسرة والمجتمع:** تحسين المستوى المعيشي والاقتصادي للأسرة والحد من أعباء الفقر وتوفير تعليم وصحة أفضل للأبناء.

## 3. وسائل تنظيم الأسرة الحديثة:
- الحبوب المانعة للحمل، اللولب الرحمي، الحقن، والوسائل الموضعية، وتؤخذ جميعها باستشارة الطبيب المختص.', 3, true)
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (197, 88, 'family_planning_concept', 'مفهوم المباعدة', 'المباعدة بين الولادات تمنح الأم وقتاً للتعافي البيولوجي وتمنح الطفل حقه الكامل في الرعاية.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (198, 88, 'socio_health_impact', 'الآثار الصحية والاجتماعية', 'تنظيم الأسرة يخفض وفيات الأمهات والأطفال ويحسن المستوى الاقتصادي والتربوي للأسرة.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (148, 88, 'أثر الحمل المتتابع على صحة الأم', 'ما هي المخاطر الصحية التي تتعرض لها الأم في حال حدوث ولادات متقاربة دون مباعدة؟', 'تتعرض الأم لفقر دم حاد (أنيميا)، هشاشة العظام نتيجة استنزاف الكالسيوم، تدلي وهبوط الرحم، والإرهاق الجسدي والنفسي المزمن.', 'المباعدة لمدة 3 سنوات تتيح تعويض النقص الغذائي والهرموني للأم.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (148, 88, 'multiple_choice', 'أهم فائدة صحية مباشرة للمباعدة بين فترات الحمل بالنسبة للأم هي:', '[{"id": "أ", "text": "استعادة صحتها وتعويض مخزون جسمها من المغذيات"}, {"id": "ب", "text": "زيادة وزنها بشكل دائم"}, {"id": "ج", "text": "منع الرضاعة الطبيعية"}, {"id": "د", "text": "التوقف عن ممارسة الرياضة"}]'::jsonb, '"أ"'::jsonb, 'المباعدة تمنح الأم وقتاً كافياً لتعويض ما فقده جسمها من دم ومعادن كالكالسيوم والحديد.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (148, 88, 1, 'تنظيم الأسرة والمباعدة بين الولادات يحمي صحة الأم من استنزاف المعادن وفقر الدم، ويمنح الطفل رعاية ورضاعة كاملة ويحسن وضع الأسرة.', 'تنظيم الأسرة')
ON CONFLICT (id) DO NOTHING;

-- Unit: الوراثة في الكائنات الحية (الجزء الثاني - العلوم)

INSERT INTO units (id, part_id, title, sort_order, is_published)
VALUES (35, 18, 'الوراثة في الكائنات الحية', 8, true)
ON CONFLICT (part_id, sort_order) DO UPDATE
SET title = EXCLUDED.title, is_published = true;

-- Lesson: ما الوراثة؟

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (89, 35, 'ما الوراثة؟', 'أن يتعرف الطالب على علم الوراثة، تجارب مندل، والفرق بين الصفات السائدة والصفات المتنحية والجينات والكروموسومات.', '# علم الوراثة وقوانين مندل

## 1. علم الوراثة (Genetics):
هو العلم الذي يدرس كيفية انتقال الصفات الوراثية من الآباء إلى الأبناء وتفسير أوجه التشابه والاختلاف بين أفراد النوع الواحد.

## 2. غريغور مندل (مؤسس علم الوراثة):
أجرى تجاربه الشهيرة على نبات البازلاء لسهولة زراعته وقصر دورة حياته ووضوح صفاته المتضادة.

## 3. المفاهيم الأساسية:
- **الصفة السائدة (Dominant Trait):** الصفة التي تظهر وتغلب في الجيل الأول بنسبة 100% وتحجب الصفة المقابلة (مثل اللون البنفسجي لأزهار البازلاء وطول الساق).
- **الصفة المتنحية (Recessive Trait):** الصفة التي تختفي في الجيل الأول وتعاود الظهور في الجيل الثاني بنسبة 25% (مثل الأزهار البيضاء وقصر الساق).
- **الجين (Gene):** جزء من الحمض النووي (DNA) محمول على الكروموسوم داخل النواة ومسؤول عن إظهار صفة وراثية معينة.', 1, true)
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (199, 89, 'genetics_intro', 'مفهوم الوراثة وتجارب مندل', 'علم الوراثة يدرس انتقال الصفات. اختار مندل البازلاء لسرعة نموها وصفاتها المتضادة.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (200, 89, 'genes_traits', 'الصفات السائدة والمتنحية والجينات', 'الصفة السائدة تظهر دائماً والمتنحية تختفي بوجود السائدة. الجينات محمولة على الكروموسومات في DNA.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (149, 89, 'تطبيق على الصفة السائدة والمتنحية', 'عند تزاوج نبات بازلاء طويل الساق نقي (TT) مع نبات قصير الساق (tt)، ما صفة نباتات الجيل الأول؟', 'جميع نباتات الجيل الأول (100%) تكون طويلة الساق هجينة (Tt)، لأن صفة طول الساق سائدة تماماً على صفة قصر الساق.', 'الجين السائد يلغي ويعطل تعبير الجين المتنحي في الجيل الأول.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (149, 89, 'multiple_choice', 'الصفة الوراثية التي تظهر في جميع أفراد الجيل الأول وتحجب الصفة المقابلة في تجارب مندل تسمى:', '[{"id": "أ", "text": "الصفة السائدة"}, {"id": "ب", "text": "الصفة المتنحية"}, {"id": "ج", "text": "الصفة المكتسبة"}, {"id": "د", "text": "الصفة الطافرة"}]'::jsonb, '"أ"'::jsonb, 'الصفة السائدة هي التي تسود وتظهر عند التقاء أليلها مع أليل الصفة المتنحية.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (149, 89, 1, 'علم الوراثة يدرس انتقال الصفات. مندل مؤسس علم الوراثة درس البازلاء. الصفة السائدة تغلب المتنحية والجينات محمولة على DNA.', 'ما الوراثة؟')
ON CONFLICT (id) DO NOTHING;

-- Lesson: زواج الأقارب وما ينجم عنه

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (90, 35, 'زواج الأقارب وما ينجم عنه', 'أن يوضح الطالب الأخطار الوراثية لزواج الأقارب واحتمالات ظهور الأمراض المتنحية وأهمية الفحص قبل الزواج.', '# الأخطار الوراثية لزواج الأقارب

## 1. ما هو زواج الأقارب؟
هو الزواج بين أشخاص ينحدرون من نفس السلالة أو العائلة (مثل أبناء العمومة وأبناء الخؤولة)، مما يزيد من فرصة اشتراكهم في نفس الجينات المتنحية الحاملة للأمراض.

## 2. المخاطر الوراثية:
- زيادة احتمالية التقاء الجينات المتنحية المعيبة المسببة للأمراض والتشوهات في الأبناء (مثل الثلاسيميا، أنيميا الخلايا المنجلية، الصمم، والتخلف العقلي).
- زيادة نسبة وفيات الأطفال الرضع والإجهاضات المتكررة.
- ضعف المقاومة المناعية لبعض الأمراض البيئية.

## 3. الوقاية والفحص الطبي قبل الزواج:
- إجراء الفحص الطبي الشامل للمقبلين على الزواج للتأكد من خلو الطرفين من حمل جينات أمراض الدم الوراثية.
- تشجيع التزاوج بين الأباعد لتعزيز التنوع الوراثي وقوة النسل.', 2, true)
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (201, 90, 'consanguinity_risks', 'مخاطر زواج الأقارب', 'يزيد من فرصة التقاء الجينات المتنحية الضارة وظهور أمراض الدم الوراثية والتشوهات.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (202, 90, 'premarital_screening', 'الفحص الطبي قبل الزواج', 'الفحص الوراثي قبل الزواج يحدد احتمالات ولادة أطفال مصابين بالثلاسيميا والمنجلية.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (150, 90, 'احتمال ظهور مرض متنحٍ عند الأقارب', 'إذا كان كلا الزوجين الأقارب حاملين لجين مرض الثلاسيميا (صفة متنحية دون ظهور أعراض)، ما احتمال إصابة طفلهما بالمرض؟', 'احتمال إصابة الطفل بالمرض هو 25% (طفل مصاب من كل أربعة أطفال)، و 50% حامل للمرض، و 25% سليم تماماً.', 'التقاء جينين متنحيين من الأبوين الحاملين يظهر المرض كاملاً.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (150, 90, 'multiple_choice', 'أهم إجراء طبي يُنصح به للحد من انتشار الأمراض الوراثية الناتجة عن زواج الأقارب هو:', '[{"id": "أ", "text": "الفحص الطبي الوراثي قبل الزواج"}, {"id": "ب", "text": "تناول المضادات الحيوية بانتظام"}, {"id": "ج", "text": "العلاج بالأشعة السينية"}, {"id": "د", "text": "الامتناع عن التطعيمات"}]'::jsonb, '"أ"'::jsonb, 'الفحص قبل الزواج يكشف إذا كان الخطيبان يحملان نفس الجينات الممرضة لتفادي إنجاب أطفال مصابين.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (150, 90, 1, 'زواج الأقارب يزيد من فرصة التقاء الجينات المتنحية المسببة لأمراض الدم كالثلاسيميا. الوقاية تتم عبر الفحص الطبي قبل الزواج.', 'زواج الأقارب وما ينجم عنه')
ON CONFLICT (id) DO NOTHING;

-- Lesson: الطفرات الوراثية

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (91, 35, 'الطفرات الوراثية', 'أن يتعرف الطالب على مفهوم الطفرة الوراثية، أسبابها (الإشعاع والمواد الكيميائية)، والفرق بين الطفرات النافعة والضارة.', '# الطفرات الوراثية (Genetic Mutations)

## 1. مفهوم الطفرة الوراثية:
تغير فجائي في التركيب الكيميائي للجين (تسلسل القواعد النيتروجينية في DNA) أو في تركيب وعدد الكروموسومات، مما يؤدي إلى تغير الصفة الوراثية الناتجة.

## 2. مسببات الطفرات (Mutagens):
- **عوامل فيزيائية:** التعرض للإشعاعات المؤينة (مثل الأشعة السينية X-ray، أشعة جاما، والأشعة فوق البنفسجية UV).
- **عوامل كيميائية:** استنشاق أو تناول مبيدات حشرية مسرطنة، الغازات السامة، ومواد التبغ والتدخين.

## 3. تصنيف الطفرات:
- **طفرات ضارة:** وهي الغالبية العظمى، تسبب تشوهات خلقية وأمراضاً وراثية وسرطانات وعقماً.
- **طفرات نافعة:** نادرة، تسهم في تطور صفات جديدة تفيد الكائن (مثل مقاومة البكتيريا لظروف قاسية، أو سلالات محاصيل وفيرة الإنتاج ومقاومة للجفاف).', 3, true)
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (203, 91, 'mutation_concept', 'مفهوم الطفرة وأسبابها', 'تغير في ترتيب قواعد DNA بفعل الإشعاعات أو المواد الكيميائية يؤدي لظهور صفات مفاجئة.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (204, 91, 'mutation_types', 'الطفرات النافعة والضارة', 'معظم الطفرات ضارة ومسببة للأمراض والتشوهات، والنافعة منها نادرة تستغل في تهجين النباتات.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (151, 91, 'أثر الإشعاع على خلايا الأجنة', 'لماذا يُحظر تماماً على المرأة الحامل دخول غرف التصوير بالأشعة السينية (X-ray)؟', 'لأن الأشعة السينية تخترق الأنسجة وتسبب طفرات جينية وتلفاً في كروموسومات خلايا الجنين سريعة الانقسام، مما يؤدي لتشوهات خلقية خطيرة.', 'الأشعة السينية عامل مطفر قوي للأنسجة سريعة النمو.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (151, 91, 'multiple_choice', 'التغير الفجائي في تركيب الجينات أو الكروموسومات المؤدي إلى تغيير في الصفات الوراثية يسمى:', '[{"id": "أ", "text": "الطفرة الوراثية"}, {"id": "ب", "text": "الانتشار"}, {"id": "ج", "text": "التأين"}, {"id": "د", "text": "التهجين"}]'::jsonb, '"أ"'::jsonb, 'الطفرة الوراثية هي تعديل دائم في الشفرة الجينية للـ DNA ينتقل إلى الخلايا الناتجة.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (151, 91, 1, 'الطفرة تغير مفاجئ في تركيب الجين أو الكروموسوم. تسببها الإشعاعات والمواد الكيميائية. أغلبها ضار والنافع منها نادر.', 'الطفرات الوراثية')
ON CONFLICT (id) DO NOTHING;

-- Lesson: الأمراض الوراثية

INSERT INTO lessons (id, unit_id, title, learning_objectives, content, sort_order, is_published)
VALUES (92, 35, 'الأمراض الوراثية', 'أن يتعرف الطالب على أشهر الأمراض الوراثية في اليمن (أنيميا الخلايا المنجلية، الثلاسيميا، عمى الألوان، والهيموفيليا) وأعراضها وطرق التعايش.', '# الأمراض الوراثية الشائعة

## 1. أنيميا الخلايا المنجلية (Sickle Cell Anemia):
- خلل وراثي في جين الهيموجلوبين يجعل خلايا الدم الحمراء تفقد شكلها القرصي المرن وتتحول إلى شكل منجلي هلالي هادف عند نقص الأكسجين، فتسد الشعيرات الدموية وتتكسر مسببة نوبات ألم مبرحة وفقر دم وتلفاً في الطحال.

## 2. الثلاسيميا (أنيميا البحر المتوسط):
- عجز الجسم عن إنتاج كمية كافية من الهيموجلوبين الطبيعي، مما يتطلب نقل دم دوري للمريض كل 3-4 أسابيع وأدوية لإزالة الحديد الزائد.

## 3. نزف الدم الوراثي (الهيموفيليا - Hemophilia):
- صفة متنحية مرتبطة بالجنس (محمولة على الكروموسوم X)، تسبب عدم تجلط الدم نتيجة غياب أحد عوامل التجلط مما يهدد بنزيف مميت عند أي جرح.

## 4. عمى الألوان (Color Blindness):
- عدم القدرة على التمييز بين اللونين الأحمر والأخضر، وتسببه جينات متنحية مرتبطة بالكروموسوم الجنسي X وتكثر عند الذكور.', 4, true)
ON CONFLICT (unit_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    learning_objectives = EXCLUDED.learning_objectives,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (205, 92, 'blood_disorders', 'أمراض الدم الوراثية (المنجلية والثلاسيميا)', 'المنجلية تجعل الكريات هلالية وتعيق الدوران الدموي، والثلاسيميا تكسر الدم وتستوجب النقل الدوري.', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_sections (id, lesson_id, section_type, title, content, sort_order, is_published)
VALUES (206, 92, 'sex_linked_disorders', 'الأمراض المرتبطة بالجنس (الهيموفيليا وعمى الألوان)', 'صفات محمولة على الكروموسوم X تظهر بوضوح في الذكور لامتلاكهم كروموسوم X واحداً.', 2, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    content = EXCLUDED.content,
    is_published = true;


INSERT INTO lesson_examples (id, lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
VALUES (152, 92, 'وراثة عمى الألوان بين الذكور والإناث', 'علل: يصاب الذكور بمرض عمى الألوان ونزف الدم (الهيموفيليا) بنسبة تفوق الإناث كثيراً.', 'لأن جينات هذه الأمراض محمولة على الكروموسوم الجنسي (X)، ويكفي جين متنحٍ واحد على كروموسوم X لدى الذكر (XY) لإصابته، بينما تحتاج الأنثى (XX) إلى جينين متنحيين لتصاب بالمرض.', 'الذكور يمتلكون كروموسوم X واحداً يورثونه من الأم فقط.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET title = EXCLUDED.title,
    problem = EXCLUDED.problem,
    solution = EXCLUDED.solution,
    explanation = EXCLUDED.explanation,
    is_published = true;


INSERT INTO lesson_exercises (id, lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
VALUES (152, 92, 'multiple_choice', 'المرض الوراثي الذي تفقد فيه خلايا الدم الحمراء شكلها الطبيعي وتصبح هلالية وتسد الأوعية الدموية هو:', '[{"id": "أ", "text": "أنيميا الخلايا المنجلية"}, {"id": "ب", "text": "الهيموفيليا"}, {"id": "ج", "text": "السكري"}, {"id": "د", "text": "تضخم الغدة الدرقية"}]'::jsonb, '"أ"'::jsonb, 'أنيميا الخلايا المنجلية تؤدي لتشوه كريات الدم الحمراء لشكل منجلي متصلب يسبب فقر دم ونوبات ألم.', 'medium', 1, true)
ON CONFLICT (lesson_id, sort_order) DO UPDATE
SET question = EXCLUDED.question,
    choices = EXCLUDED.choices,
    correct_answer = EXCLUDED.correct_answer,
    explanation = EXCLUDED.explanation,
    is_active = true;


INSERT INTO curriculum_chunks (id, lesson_id, chunk_index, content, keywords)
VALUES (152, 92, 1, 'الأمراض الوراثية: أنيميا الخلايا المنجلية والثلاسيميا (أمراض دم)، الهيموفيليا (نزف الدم)، وعمى الألوان (مرتبط بالكروموسوم X).', 'الأمراض الوراثية')
ON CONFLICT (id) DO NOTHING;


-- Adjust sequences to match max ids
SELECT setval('subjects_id_seq', (SELECT COALESCE(MAX(id), 1) FROM subjects));
SELECT setval('grade_subjects_id_seq', (SELECT COALESCE(MAX(id), 1) FROM grade_subjects));
SELECT setval('parts_id_seq', (SELECT COALESCE(MAX(id), 1) FROM parts));
SELECT setval('units_id_seq', (SELECT COALESCE(MAX(id), 1) FROM units));
SELECT setval('lessons_id_seq', (SELECT COALESCE(MAX(id), 1) FROM lessons));
SELECT setval('lesson_sections_id_seq', (SELECT COALESCE(MAX(id), 1) FROM lesson_sections));
SELECT setval('lesson_examples_id_seq', (SELECT COALESCE(MAX(id), 1) FROM lesson_examples));
SELECT setval('lesson_exercises_id_seq', (SELECT COALESCE(MAX(id), 1) FROM lesson_exercises));
SELECT setval('curriculum_chunks_id_seq', (SELECT COALESCE(MAX(id), 1) FROM curriculum_chunks));

COMMIT;
