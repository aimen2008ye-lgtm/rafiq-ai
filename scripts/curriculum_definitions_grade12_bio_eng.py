# -*- coding: utf-8 -*-
"""
Curriculum definitions for Grade 12:
- Biology (الأحياء - biology_12.pdf)
- English (Crescent 6 - pupils_book_12.pdf & work_book_12.pdf)
"""

# =============================================================================
# 4. BIOLOGY (علم الأحياء)
# =============================================================================
BIOLOGY_12_CURRICULUM = [
    {
        "part_number": 1,
        "part_title": "الجزء الأول: التنظيم العصبي والهرموني والتكاثر في الكائنات الحية",
        "book_file": "biology_12.pdf",
        "doc_title": "كتاب الأحياء - الجزء الأول",
        "units": [
            {
                "unit_order": 1,
                "title": "الوحدة الأولى: التنظيم العصبي وجهاز الغدد الصماء في الإنسان",
                "description": "تركيب الخلية العصبية، جهد الراحة وجهد الفعل وانتقال السيال العصبي، التشابك العصبي، والغدد الصماء وهرموناتها الرئيسية.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "الخلية العصبية وآلية انتقال السيال العصبي",
                        "objectives": "أن يشرح الطالب تركيب الخلية العصبية، ومضخة الصوديوم والبوتاسيوم، ومفهوم زوال الاستقطاب وانتقال جهد الفعل على طول المحور العصبي.",
                        "content": "# التنظيم العصبي وانتقال السيال\n\n## 1. تركيب الخلية العصبية (العصبون):\n- جسم الخلية (يحتوي النواة وحبيبات نسل).\n- الزوائد الشجيرية (تستقبل الإشارات وترسلها نحو جسم الخلية).\n- المحور العصبي (اسطواني طويل مغلف بغمد الميالين الذي تفرزه خلايا شوان ومتقطع عند عقد رانفييه).\n\n## 2. جهد الراحة (-70 مللي فولت):\nينشأ بسبب التوزيع غير المتساوي للأيونات عبر غشاء العصبون بفعل **مضخة الصوديوم - البوتاسيوم** (تضخ 3 Na⁺ للخارج مقابل 2 K⁺ للداخل) وزيادة نفاذية الغشاء لأيونات البوتاسيوم للخارج.\n\n## 3. جهد الفعل وزوال الاستقطاب:\n- عند وصول منبه كافٍ يفوق جهد العتبة (-55 مللي فولت)، تفتح قنوات الصوديوم وتتدفق أيونات Na⁺ للداخل بكثافة مما يزيل الاستقطاب وتصبح الشحنة الداخلية موجبة (+30 مللي فولت).\n- **قانون الكل أو لا شيء:** يستجيب العصبون بأقصى قوة أو لا يستجيب إذا كان المنبه أقل من العتبة.",
                        "sections": [
                            {"type": "concept", "title": "النقل الوثبي السريع", "content": "في الألياف الميالينية يقفز السيال العصبي من عقدة رانفييه لأخرى بسرعة فائقة تصل لـ 120 م/ث.", "order": 1}
                        ],
                        "examples": [
                            {"title": "جهد الراحة", "problem": "ما هي الشحنة الكهربية لغشاء العصبون من الداخل والخارج أثناء فترة الراحة؟ وما قيمته؟", "solution": "يكون الغشاء سالباً من الداخل وموجباً من الخارج، وقيمة جهد الراحة تبلغ حوالي -70 مللي فولت.", "explanation": "توزيع الأيونات بفعل مضخة الصوديوم والبوتاسيوم.", "difficulty": "easy", "order": 1}
                        ],
                        "exercises": [
                            {"type": "multiple_choice", "question": "ما الوظيفة الأساسية لمضخة الصوديوم - البوتاسيوم في غشاء الليفة العصبية؟", "choices": ["الحفاظ على جهد الراحة بضخ 3 صوديوم للخارج مقابل 2 بوتاسيوم للداخل", "إزالة الاستقطاب أثناء التنبيه", "تكوين غمد الميالين", "تدمير النواقل العصبية"], "correct_answer": "الحفاظ على جهد الراحة بضخ 3 صوديوم للخارج مقابل 2 بوتاسيوم للداخل", "explanation": "المضخة تحافظ على الاستقطاب السالب داخل الخلية العصبية باستهلاك طاقة ATP.", "difficulty": "easy", "order": 1}
                        ],
                        "rag_keywords": "الأحياء, الثالث الثانوي, الخلية العصبية, جهد الراحة, جهد الفعل, مضخة الصوديوم والبوتاسيوم"
                    },
                    {
                        "sort_order": 2,
                        "title": "جهاز الغدد الصماء والتحكم الهرموني في وظائف الجسم",
                        "objectives": "أن يحدد الطالب الغدة النخامية (سيدة الغدد)، وهرمونات الغدة الدرقية، والغدة الكظرية والبنكرياس، وآلية التغذية الراجعة السلبية.",
                        "content": "# جهاز الغدد الصماء\n\n## 1. مفهوم الغدة الصماء:\nغدة لا قنوية تفرز هرموناتها الكيميائية مباشرة في مجرى الدم لتصل إلى الأعضاء والأنسجة المستهدفة.\n\n## 2. الغدة النخامية (مايسترو الغدد الصماء):\n- الفص الأمامي: يفرز هرمون النمو (GH)، والهرمونات المنبهة للغدة الدرقية (TSH)، والكظرية (ACTH)، والتناسلية (FSH و LH).\n- الفص الخلفي: يفرز الهرمون المانع لإدرار البول (ADH) والأوكسيتوسين.\n\n## 3. غدة البنكرياس وتنظيم سكر الدم:\n- خلايا بيتا في جزر لانجرهانس تفرز **الإنسولين** (يخفض سكر الجلوكوز بتحويله لجليكوجين في الكبد والعضلات).\n- خلايا ألفا تفرز **الجلوكاجون** (يرفع سكر الدم بتحويل الجليكوجين المخزن إلى جلوكوز حر).",
                        "sections": [
                            {"type": "concept", "title": "التغذية الراجعة السلبية", "content": "آلية حيوية تضمن بقاء تركيز الهرمونات وسكر الدم ضمن المعدل الطبيعي الحرج.", "order": 1}
                        ],
                        "examples": [
                            {"title": "تنظيم سكر الدم", "problem": "ماذا يحدث لمستوى هرمون الإنسولين في دم الإنسان مباشرة بعد تناول وجبة غنية بالسكريات؟", "solution": "يرتفع إفراز هرمون الإنسولين من خلايا بيتا في البنكرياس ليعيد مستوى الجلوكوز إلى المعدل الطبيعي (80-120 مجم/100سم³).", "explanation": "دور الإنسولين في خفض تركيز السكر الزائد.", "difficulty": "easy", "order": 1}
                        ],
                        "exercises": [
                            {"type": "multiple_choice", "question": "الهرمون المسؤول عن خفض مستوى السكر في دم الإنسان هو:", "choices": ["الإنسولين", "الجلوكاجون", "الثيروكسين", "الأدرينالين"], "correct_answer": "الإنسولين", "explanation": "تفرزه خلايا بيتا في جزر لانجرهانس بالبنكرياس عند ارتفاع الجلوكوز في الدم.", "difficulty": "easy", "order": 1}
                        ],
                        "rag_keywords": "الغدد الصماء, الغدة النخامية, الإنسولين, الجلوكاجون, التغذية الراجعة السلبية"
                    }
                ]
            },
            {
                "unit_order": 2,
                "title": "الوحدة الثانية: التكاثر في الكائنات الحية",
                "description": "التكاثر اللاجنسي والجنسي، التكاثر في النباتات الزهرية (التلقيح والإخصاب المزدوج)، والتكاثر في الإنسان ومراحل تكوين الأمشاج.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "التكاثر في النباتات الزهرية والإخصاب المزدوج",
                        "objectives": "أن يشرح الطالب تركيب الزهرة، ومراحل تكوين حبوب اللقاح والبويضات، وحدوث الإخصاب المزدوج وتكوين البذرة والثمرة.",
                        "content": "# التكاثر في النباتات الزهرية\n\n## 1. أعضاء التكاثر في الزهرة:\n- **الطلع (عضو التذكير):** يتكون من الأسدية، وتنتج المتوك حبوب اللقاح أحادية المجموعة الكروموسومية (1n).\n- **المتاع (عضو التأنيث):** يتكون من الكرابل (الميسم، القلم، المبيض)، ويحتوي المبيض على البويضات.\n\n## 2. الإخصاب المزدوج (Double Fertilization):\nظاهرة فريدة في النباتات مغطاة البذور، حيث تطلق أنبوبة اللقاح نواتين ذكريتين:\n1. تندمج النواة الذكرية الأولى (1n) مع نواة البيضة (1n) لتكوين **اللاقحة (الزيجوت 2n)** التي تنمو لتكون الجنين.\n2. تندمج النواة الذكرية الثانية (1n) مع النواتين القطبيتين (2n) لتكوين **نواة الإندوسبيرم (3n)** ثلاثية المجموعة الكروموسومية التي تغذي الجنين.",
                        "sections": [
                            {"type": "concept", "title": "الإندوسبيرم 3n", "content": "نسيج غذائي ثلاثي الكروموسومات يغذي جنين النبات أثناء مراحل نموه داخل البذرة.", "order": 1}
                        ],
                        "examples": [
                            {"title": "المجموعة الكروموسومية للإندوسبيرم", "problem": "كم عدد الكروموسومات في خلية الإندوسبيرم لنبات عدد كروموسومات خلاياه الجسدية 20 كروموسوماً؟", "solution": "الخلايا الجسدية 2n = 20 => n = 10.\nالإندوسبيرم 3n = 3 × 10 = 30 كروموسوماً.", "explanation": "لأنه ناتج من اندماج ثلاث أنوية أحادية المجموعة.", "difficulty": "medium", "order": 1}
                        ],
                        "exercises": [
                            {"type": "multiple_choice", "question": "في النباتات الزهرية، ينتج نسيج الإندوسبيرم المغذي للجنين من اندماج نواة ذكرية (1n) مع:", "choices": ["النواتين القطبيتين في الكيس الجنيني (2n)", "نواة البيضة فقط", "نواة الميسم", "خلية مساعدتين"], "correct_answer": "النواتين القطبيتين في الكيس الجنيني (2n)", "explanation": "ينتج عن هذا الاندماج نسيج الإندوسبيرم ثلاثي المجموعة الكروموسومية 3n.", "difficulty": "easy", "order": 1}
                        ],
                        "rag_keywords": "التكاثر في النبات, الإخصاب المزدوج, الإندوسبيرم, حبوب اللقاح, مبيض الزهرة"
                    }
                ]
            }
        ]
    },
    {
        "part_number": 2,
        "part_title": "الجزء الثاني: علم الوراثة المندلية والجزيئية والهندسة الوراثية",
        "book_file": "biology_12.pdf",
        "doc_title": "كتاب الأحياء - الجزء الثاني",
        "units": [
            {
                "unit_order": 3,
                "title": "الوحدة الثالثة: الوراثة المندلية وتوارث الصفات",
                "description": "قانون مندل الأول (انعزال العوامل)، قانون مندل الثاني (التوزيع الحر)، مربع بانيت، والصفات المرتبطة بالجنس وفصائل الدم.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "قوانين مندل الوراثية والسيادة التامة ومربع بانيت",
                        "objectives": "أن يحل الطالب مسائل وراثية وفق قانون مندل الأول والثاني، ويفسر نسب التوارث المظهري والجيني (3:1 و 9:3:3:1).",
                        "content": "# الوراثة المندلية\n\n## 1. قانون مندل الأول (قانون انعزال العوامل):\nالعوامل الوراثية (الجينات) المحددة للصفة تنعزل عن بعضها عند تكوين الأمشاج أثناء الانقسام المنصف، بحيث يحمل كل مشيج عاملاً وراثياً واحداً فقط.\n- تزاوج فردين نقيين متضادين في صفة ما ينتج في الجيل الأول أفراداً سائدة هجينة 100%، وفي الجيل الثاني نسبة 3 سائد : 1 متنحٍ.\n\n## 2. قانون مندل الثاني (التوزيع الحر):\nإذا اختلف فردان في زوجين أو أكثر من الصفات المتضادة، فإن توارث كل زوج من الجينات يكون مستقلاً تماماً عن توارث الأزواج الأخرى.\n- نسبة الجيل الثاني لتزاوج هجين ثنائي هي: 9 : 3 : 3 : 1.",
                        "sections": [
                            {"type": "rule", "title": "مربع بانيت", "content": "أداة بيانية لحساب الاحتمالات الوراثية وتحديد الطرز الجينية والشكلية للأبناء.", "order": 1}
                        ],
                        "examples": [
                            {"title": "مسألة وراثية مندلية", "problem": "تزاوج نبات بازلاء طويل الساق هجين (Tt) مع نبات قصير الساق (tt). ما نسب الطرز المظهرية للأبناء؟", "solution": "الأمشاج: T و t من الأول، و t فقط من الثاني.\nالأبناء: 50% Tt (طويل الساق هجين) و 50% tt (قصير الساق).\nالنسبة المظهرية: 1 طويل : 1 قصير.", "explanation": "تزاوج اختباري كلاسيكي.", "difficulty": "easy", "order": 1}
                        ],
                        "exercises": [
                            {"type": "multiple_choice", "question": "عند تزاوج فردين كلاهما هجين لصفة وراثية ذات سيادة تامة (Aa × Aa)، تكون النسبة المظهرية للأبناء:", "choices": ["3 سائد : 1 متنحٍ", "1 سائد : 1 متنحٍ", "جميعها سائدة 100%", "9 : 3 : 3 : 1"], "correct_answer": "3 سائد : 1 متنحٍ", "explanation": "قانون مندل الأول: الجيل الثاني لتزاوج هجينين يعطي 3 سائد إلى 1 متنحٍ.", "difficulty": "easy", "order": 1}
                        ],
                        "rag_keywords": "الوراثة المندلية, قانون انعزال العوامل, التوزيع الحر, السيادة التامة, مربع بانيت"
                    }
                ]
            },
            {
                "unit_order": 4,
                "title": "الوحدة الرابعة: الوراثة الجزيئية وحمض DNA وبناء البروتين",
                "description": "تركيب الحمض النووي DNA و RNA، تضاعف DNA شبه المحافظ، الشفرة الوراثية، وعمليتا النسخ والترجمة لبناء البروتين.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "تركيب DNA وتضاعفه وشفرة بناء البروتين",
                        "objectives": "أن يشرح الطالب نموذج واطسون وكريك للولب المزدوج، وقاعدة تكامل القواعد النيتروجينية، وخطوات تخليق البروتين في الريبوسوم.",
                        "content": "# الوراثة الجزيئية وحمض DNA\n\n## 1. نموذج اللولب المزدوج (DNA):\nيتكون حمض الديوكسي ريبونوكليك (DNA) من شريطين متوازيين ومتعاكسي الاتجاه يلتفان لولبياً:\n- هيكل سكر وفوسفات يشكل الحافتين الخارجيتين.\n- القواعد النيتروجينية ترتبط بروابط هيدروجينية في الداخل بتكامل دقيق:\n  - الأدينين (A) يرتبط مع الثايمين (T) برابطتين هيدروجينيتين ($A = T$).\n  - الجوانين (G) يرتبط مع السايتوسين (C) بثلاث روابط هيدروجينية ($G \\equiv C$).\n\n## 2. مراحل بناء البروتين:\n1. **النسخ (Transcription):** نسخ شفرة جين من DNA إلى حمض mRNA داخل النواة بواسطة إنزيم بلمرة RNA (يحل اليوراسيل U محل الثايمين T).\n2. **الترجمة (Translation):** خروج mRNA إلى السيتوبلازم وارتباطه بالريبوسوم، حيث يقرأ الكودونات (ثلاثيات القواعد) ويجلب tRNA الأحماض الأمينية المناسبة لتكوين السلسلة الببتيدية للبروتين.",
                        "sections": [
                            {"type": "concept", "title": "العقيدة المركزية للبيولوجيا الجزيئية", "content": "تدفق المعلومات الوراثية: DNA -> mRNA (نسخ) -> بروتين (ترجمة).", "order": 1}
                        ],
                        "examples": [
                            {"title": "تكامل القواعد النيتروجينية", "problem": "إذا كان تتابع القواعد في شريط DNA هو: 5'-A-T-G-C-3'، فما هو التتابع المكمل له على شريط mRNA المنسوخ؟", "solution": "A يقابله U في RNA، و T يقابله A، و G يقابله C، و C يقابله G.\nالتتابع المنسوخ هو: 3'-U-A-C-G-5'.", "explanation": "اليوراسيل U يحل محل الثايمين T في جزيء RNA.", "difficulty": "medium", "order": 1}
                        ],
                        "exercises": [
                            {"type": "multiple_choice", "question": "ترتبط القاعدة النيتروجينية جوانين (G) مع السايتوسين (C) في جزيء DNA بواسطة:", "choices": ["ثلاث روابط هيدروجينية", "رابطتين هيدروجينيتين", "رابطة تساهمية ببتيدية", "رابطة أيونية"], "correct_answer": "ثلاث روابط هيدروجينية", "explanation": "يرتبط G مع C بثلاث روابط هيدروجينية، بينما يرتبط A مع T برابطتين.", "difficulty": "easy", "order": 1}
                        ],
                        "rag_keywords": "DNA, نموذج واطسون وكريك, القواعد النيتروجينية, النسخ, الترجمة, تخليق البروتين"
                    }
                ]
            }
        ]
    }
]

# =============================================================================
# 5. ENGLISH (اللغة الإنجليزية - Crescent English Course 6)
# =============================================================================
ENGLISH_12_CURRICULUM = [
    {
        "part_number": 1,
        "part_title": "Pupil's Book 12 (كتاب التلميذ - Crescent 6)",
        "book_file": "pupils_book_12.pdf",
        "book_file_wb": "work_book_12.pdf",
        "doc_title": "كتاب حصة إنجليزي - Crescent 6 Pupil's Book",
        "doc_title_wb": "كتاب تمارين إنجليزي - Crescent 6 Workbook",
        "units": [
            {
                "unit_order": 1,
                "title": "Unit 1: Science, Technology & Inventions",
                "description": "Technological advancements, conditional sentences (Type 2 and 3), passive voice in scientific texts, secondary exam vocabulary.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "Conditionals (Type 2 & 3) in Scientific Contexts",
                        "objectives": "To master hypothetical conditionals in present/future (Type 2) and past regrets/counterfactuals (Type 3).",
                        "content": "# Conditionals in Advanced English (Type 2 & Type 3)\n\n## 1. Second Conditional (Hypothetical / Unreal Present):\nUsed to imagine impossible or unlikely situations in the present or future.\n- **Form:** `If + Past Simple, ... would / could / might + Infinitive`\n- *Example:* If scientists **had** enough funding, they **would invent** cleaner energy solutions.\n\n## 2. Third Conditional (Unreal Past / Regrets):\nUsed to speak about things that did NOT happen in the past and their imagined outcomes.\n- **Form:** `If + Past Perfect (had + V3), ... would have + Past Participle (V3)`\n- *Example:* If we **had built** the solar power station last year, we **would have solved** the electricity crisis.",
                        "sections": [
                            {"type": "grammar", "title": "Secondary Certificate Exam Focus", "content": "In exams, look for past time clues (yesterday, last year, ago) to trigger Third Conditional had + V3.", "order": 1}
                        ],
                        "examples": [
                            {"title": "Third Conditional Transformation", "problem": "Complete: If Ahmed (wake up) earlier yesterday, he (not miss) the national flight.", "solution": "If Ahmed **had woken up** earlier yesterday, he **would not have missed** the national flight.", "explanation": "Past time marker 'yesterday' mandates Third Conditional.", "difficulty": "medium", "order": 1}
                        ],
                        "exercises": [
                            {"type": "multiple_choice", "question": "If engineers _______ the irrigation dam properly, it would not have collapsed during the floods.", "choices": ["had reinforced", "reinforced", "reinforce", "would reinforce"], "correct_answer": "had reinforced", "explanation": "Result clause has 'would not have collapsed' (Third Conditional), so if-clause takes past perfect 'had reinforced'.", "difficulty": "easy", "order": 1}
                        ],
                        "rag_keywords": "English 12th, Crescent 6, Third Conditional, Second Conditional, Inventions"
                    },
                    {
                        "sort_order": 2,
                        "title": "Passive Voice in Technical and Scientific Reports",
                        "objectives": "To transform active sentences into passive voice across present, past, and modal structures focusing on scientific processes.",
                        "content": "# Passive Voice in Scientific Writing\n\n## 1. When to use the Passive Voice:\nIn science and technology, the action or the result is far more important than the person doing it.\n- *Active:* Engineers test the satellite components.\n- *Passive:* The satellite components **are tested** by engineers.\n\n## 2. General Rule of Passive Construction:\n$$\\text{Object} + \\text{Verb to be (in original tense)} + \\text{Past Participle (V3)}$$\n\n- **Present Simple:** is / are + V3 (e.g., Oil is refined in Aden).\n- **Past Simple:** was / were + V3 (e.g., The hospital was constructed in 2020).\n- **Present Perfect:** has / have been + V3.\n- **Modals:** modal + be + V3 (e.g., Water must be boiled before drinking).",
                        "sections": [
                            {"type": "grammar", "title": "Modal Passives", "content": "Can be done, must be checked, should be preserved.", "order": 1}
                        ],
                        "examples": [
                            {"title": "Converting to Passive", "problem": "Change to passive: «Technicians will install the solar panels tomorrow.»", "solution": "The solar panels **will be installed** tomorrow.", "explanation": "Future modal 'will' becomes 'will be + V3'.", "difficulty": "easy", "order": 1}
                        ],
                        "exercises": [
                            {"type": "multiple_choice", "question": "Antibiotics _______ to treat bacterial infections worldwide.", "choices": ["are used", "use", "is using", "used"], "correct_answer": "are used", "explanation": "Plural subject 'Antibiotics' in present passive takes 'are' + past participle 'used'.", "difficulty": "easy", "order": 1}
                        ],
                        "rag_keywords": "Passive Voice, Scientific Reports, Crescent 6, Modal Passives"
                    }
                ]
            },
            {
                "unit_order": 2,
                "title": "Unit 2: Health, Medicine & Epidemics",
                "description": "Public health, disease prevention, reported speech (statements and questions), and relative clauses (who, which, whose, where).",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "Reported Speech in Medical Consultations",
                        "objectives": "To report direct statements and wh-/yes-no questions shifting tenses and pronouns back one step into the past.",
                        "content": "# Reported (Indirect) Speech\n\n## 1. Tense Shifts in Reported Speech:\nWhen reporting someone's speech using a past reporting verb (said, told, asked):\n- Present Simple $\\to$ Past Simple (e.g., \"I feel tired\" $\\to$ He said that he felt tired).\n- Present Continuous $\\to$ Past Continuous.\n- Past Simple / Present Perfect $\\to$ Past Perfect (had + V3).\n- will $\\to$ would, can $\\to$ could.\n\n## 2. Reporting Questions:\n- No question mark, subject comes BEFORE verb.\n- **Wh- questions:** He asked where the clinic **was** (NOT where was the clinic).\n- **Yes/No questions:** Use **if** or **whether** (e.g., She asked if I had taken the vaccine).",
                        "sections": [
                            {"type": "grammar", "title": "Word Order in Reported Questions", "content": "Always change question word order back into a normal affirmative statement order.", "order": 1}
                        ],
                        "examples": [
                            {"title": "Reporting a Doctor's Advice", "problem": "Report: The doctor said to Salim, «You must rest for three days.»", "solution": "The doctor told Salim that he had to rest for three days.", "explanation": "'Must' changes to 'had to' in reported speech.", "difficulty": "medium", "order": 1}
                        ],
                        "exercises": [
                            {"type": "multiple_choice", "question": "The nurse asked me _______ I had an allergy to penicillin.", "choices": ["if", "that", "what", "which"], "correct_answer": "if", "explanation": "Yes/No reported question uses 'if' or 'whether'.", "difficulty": "easy", "order": 1}
                        ],
                        "rag_keywords": "Reported Speech, Indirect Questions, Health and Medicine, Crescent 6"
                    }
                ]
            }
        ]
    }
]

print("Biology & English curricula defined.")
