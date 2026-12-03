# -*- coding: utf-8 -*-
"""
Curriculum definition for Grade 9 remaining subjects:
1. Arabic (الجزء الأول والجزء الثاني)
2. English (Pupil's Book & Workbook)
3. Quran (القرآن الكريم وعلومه)
4. Islamic Studies (التربية الإسلامية)
5. History (التاريخ)
6. Geography (الجغرافيا)
7. National Education (التربية الوطنية)
"""

GRADE_9_CURRICULUM = [
    # =========================================================================
    # 1. اللغة العربية - الجزء الأول (arabic_part1_9th.pdf)
    # =========================================================================
    {
        "grade_sort_order": 9,
        "subject_code": "arabic",
        "part_number": 1,
        "part_title": "الجزء الأول",
        "book_file": "arabic_part1_9th.pdf",
        "units": [
            {
                "unit_order": 1,
                "title": "الوحدة الأولى: قضايا وطنية وقومية",
                "description": "نصوص وقراءة في حب الوطن وقواعد النحو والإملاء الأساسية.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "موطني والولاء والانتماء",
                        "objectives": "أن يتعرف الطالب على معاني النص وأفكاره الرئيسة وقيم التضحية من أجل الوطن والاعتزاز بالهوية اليمانية.",
                        "content": "# موطني والولاء والانتماء\n\n## 1. الفكرة العامة للنص:\nالوطن ليس مجرد بقعة جغرافية نعيش عليها، بل هو هوية وتاريخ ومستقبل. حب الوطن من الإيمان، والولاء لليمن أرضاً وشعباً واجب ديني ووطني مقدس.\n\n## 2. معاني المفردات اللغوية:\n- **الموطن:** مسقط الرأس ومستقر الإنسان.\n- **السؤدد:** المجد والشرف والرفعة.\n- **الذّود:** الدفاع والحماية، يقال: ذاد عن وطنه أي دافع عنه ببسالة.\n- **التليد:** القديم الأصيل المتوارث عبر الأجيال.\n\n## 3. الأفكار الرئيسة:\n1. منزلة الوطن في وجدان الإنسان اليمني.\n2. واجب الشباب في بناء الوطن وحمايته من الأخطار.\n3. التمسك بالهوية الإيمانية والحضارية لليمن.",
                        "sections": [
                            {"type": "concept", "title": "مفهوم حب الوطن", "content": "حب الوطن غريزة فطرية تجعل الإنسان مرتبطاً بتراب وطنه، معتزاً بتاريخه وتراثه.", "order": 1},
                            {"type": "analysis", "title": "التحليل الأدبي والجمالي", "content": "استخدم الشاعر تشبيهات بليغة وأساليب نداء وتوكيد تعبر عن عمق العاطفة الصادقة نحو اليمن.", "order": 2}
                        ],
                        "example": {
                            "title": "استخراج الجماليات اللغوية",
                            "problem": "ما الجمال في قول الشاعر: «اليمن مهد الحضارات ونور الهدى»؟",
                            "solution": "شبه اليمن بالمهد الذي ولدت فيه الحضارة، وبالنور الذي يهدي السائرين، وهو تعبير يدل على أصالة التاريخ اليمني ودوره الحضاري.",
                            "explanation": "التشبيه البليغ يعطي المعنى قوة ويوضح الفكرة في صورة محسوسة مؤثرة.",
                            "difficulty": "medium",
                            "order": 1
                        },
                        "exercise": {
                            "type": "multiple_choice",
                            "question": "ما معنى كلمة (الذّود) في سياق: الذود عن حياض الوطن؟",
                            "choices": ["الدفاع والحماية", "السفر والترحال", "البناء والتعمير", "التأمل والتفكير"],
                            "correct_answer": "الدفاع والحماية",
                            "explanation": "الذود في المعاجم العربية يعني الدفاع والحماية ودفع العدوان.",
                            "difficulty": "easy",
                            "order": 1
                        },
                        "rag_keywords": "اللغة العربية, الصف التاسع, قضايا وطنية, موطني, الذود, الهوية اليمانية"
                    },
                    {
                        "sort_order": 2,
                        "title": "قواعد النحو: المعرب والمبني من الأسماء والأفعال",
                        "objectives": "أن يميز الطالب بين الاسم المعرب والمبني، ويتعرف على حالات البناء وعلامات الإعراب الأصلية والفرعية.",
                        "content": "# المعرب والمبني من الأسماء والأفعال\n\n## 1. التعريف:\n- **المعرب:** ما يتغير آخره بتغير موقعه الإعرابي في الجملة (مثل: جاءَ زيدٌ، رأيتُ زيداً، مررتُ بزيدٍ).\n- **المبني:** ما يلزم آخره حالة واحدة مهما تغير موقعه في الجملة (مثل: هؤلاءِ، الذي، حيثُ).\n\n## 2. الأسماء المبنية:\n1. الضمائر كلها (أنا، نحن، أنتَ، هو...).\n2. أسماء الإشارة (هذا، هذه، هؤلاء) ما عدا هذين وهاتين.\n3. الأسماء الموصولة (الذي، التي، الذين) ما عدا اللذين واللتين.\n4. أسماء الاستفهام والشرط وبعض الظروف (حيثُ، الآنَ، أمسِ).\n\n## 3. الأفعال المبنية:\n- الفعل الماضي مبني دائماً.\n- فعل الأمر مبني دائماً.\n- الفعل المضارع يبنى في حالتين: إذا اتصلت به نون النسوة (يبنى على السكون)، أو نون التوكيد المباشرة (يبنى على الفتح).",
                        "sections": [
                            {"type": "rule", "title": "قاعدة الإعراب والبناء", "content": "الأصل في الأسماء الإعراب والبناء فرع، والأصل في الأفعال البناء والإعراب خاص بالمضارع المجرد من النونين.", "order": 1},
                            {"type": "examples_table", "title": "جدول علامات البناء", "content": "الضمير (هو) مبني على الفتح، اسم الإشارة (هؤلاء) مبني على الكسر، اسم الموصول (الذي) مبني على السكون.", "order": 2}
                        ],
                        "example": {
                            "title": "إعراب الاسم المبني",
                            "problem": "أعرب ما تحته خط: «نجح **هؤلاءِ** الطلابُ».",
                            "solution": "هؤلاءِ: اسم إشارة مبني على الكسر في محل رفع فاعل.",
                            "explanation": "الاسم المبني لا تظهر عليه علامات الإعراب الأصلية بل يأخذ محلاً إعرابياً بحسب موقعه.",
                            "difficulty": "medium",
                            "order": 1
                        },
                        "exercise": {
                            "type": "multiple_choice",
                            "question": "أي من الكلمات التالية اسم مبني دائماً؟",
                            "choices": ["هؤلاءِ", "الطالبُ", "المدرسةَ", "المعلمون"],
                            "correct_answer": "هؤلاءِ",
                            "explanation": "هؤلاء اسم إشارة وهو مبني دائماً على الكسر في محل رفع أو نصب أو جر.",
                            "difficulty": "easy",
                            "order": 1
                        },
                        "rag_keywords": "قواعد النحو, المعرب والمبني, الأسماء المبنية, الأفعال المبنية, إعراب هؤلاء"
                    }
                ]
            },
            {
                "unit_order": 2,
                "title": "الوحدة الثانية: قيم ومثل عليا",
                "description": "دراسة القيم الأخلاقية وقواعد المثنى والجموع وملحقاتها.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "من أخلاق الإسلام وقيم التسامح",
                        "objectives": "أن يستوعب الطالب القيم الإنسانية النبيلة كالتسامح والوفاء والصدق وأثرها في تماسك المجتمع.",
                        "content": "# من أخلاق الإسلام وقيم التسامح\n\n## 1. مكانة الأخلاق في الشريعة:\nالأخلاق ركيزة أساسية في الإسلام، قال رسول الله صلى الله عليه وسلم: «إنما بعثت لأتمم مكارم الأخلاق». التسامح والعفو عند المقدرة من شيم الكرام ودلائل قوة الإيمان.\n\n## 2. معاني الكلمات:\n- **المروءة:** كمال الرجولة والحرص على مكارم الأخلاق.\n- **الصفح:** العفو والتجاوز عن الإساءة والخطأ.\n- **الغِل:** الحقد الكامن في الصدر.\n\n## 3. الدروس والعبر المستفادة:\n- سلامة الصدر من الأحقاد مفتاح الطمأنينة النفسية.\n- الوفاء بالعهود يحفظ الثقة بين أفراد المجتمع.",
                        "sections": [
                            {"type": "concept", "title": "التسامح وأثره الاجتماعي", "content": "التسامح ينشر المحبة وينهي الخلافات ويوحد أبناء الشعب الواحد.", "order": 1}
                        ],
                        "example": {
                            "title": "دلالة الألفاظ",
                            "problem": "ما الفرق بين العفو والصفح؟",
                            "solution": "العفو: إسقاط العقوبة عن المخطئ، والصفح: إزالة أثر الإساءة من النفس تماماً وعدم معاتبته، وهو أعلى درجة من العفو.",
                            "explanation": "الصفح الجميل لا عتاب فيه ولا لوم.",
                            "difficulty": "medium",
                            "order": 1
                        },
                        "exercise": {
                            "type": "multiple_choice",
                            "question": "ما المعنى الدقيق لكلمة (الصفح الجميل)؟",
                            "choices": ["العفو دون عتاب أو ضغينة", "المعاقبة بالمثل", "السكوت مع الحقد", "الانتصار للنفس"],
                            "correct_answer": "العفو دون عتاب أو ضغينة",
                            "explanation": "الصفح الجميل هو العفو مع إزالة أي لوم أو ضغينة من القلب.",
                            "difficulty": "easy",
                            "order": 1
                        },
                        "rag_keywords": "اللغة العربية, الصف التاسع, قيم إسلامية, التسامح, الصفح, مكارم الأخلاق"
                    },
                    {
                        "sort_order": 2,
                        "title": "قواعد النحو: المثنى وجمع المذكر السالم وملحقاتهما",
                        "objectives": "أن يتعرف الطالب على صياغة المثنى وجمع المذكر السالم وعلامات إعرابهما الفرعية والملحقات بهما.",
                        "content": "# المثنى وجمع المذكر السالم وملحقاتهما\n\n## 1. المثنى:\n- ما دل على اثنين أو اثنتين بزيادة ألف ونون في حالة الرفع، أو ياء ونون في حالتي النصب والجر.\n- **علامات إعرابه:** يرفع بالألف، وينصب ويجر بالياء.\n- **الملحق بالمثنى:** كلمات تعرب إعراب المثنى ولا مفرد لها من لفظها (اثنان، اثنتان، كِلا وكِلتا مضافتين لضمير).\n\n## 2. جمع المذكر السالم:\n- ما دل على أكثر من اثنين بزيادة واو ونون في حالة الرفع، أو ياء ونون في حالتي النصب والجر.\n- **علامات إعرابه:** يرفع بالواو، وينصب ويجر بالياء.\n- **الملحق بجمع المذكر السالم:** (أولو، بنون، عالمون، أهلون، سنون، ألفاظ العقود من 20 إلى 90).\n\n## 3. تحذير هام:\nتحذف نون المثنى ونون جمع المذكر السالم عند الإضافة (مثل: حضر معلما المدرسةِ، مهندسو المشروعِ).",
                        "sections": [
                            {"type": "rule", "title": "حذف النون عند الإضافة", "content": "تحذف النون وجوباً من المثنى وجمع المذكر السالم إذا جاء بعدهما مضاف إليه.", "order": 1}
                        ],
                        "example": {
                            "title": "إعراب الملحق بجمع المذكر السالم",
                            "problem": "أعرب: «حضر **عشرونَ** طالباً».",
                            "solution": "عشرونَ: فاعل مرفوع وعلامة رفعه الواو لأنه ملحق بجمع المذكر السالم.",
                            "explanation": "ألفاظ العقود تعرب إعراب جمع المذكر السالم بالواو رفعاً وبالياء نصباً وجراً.",
                            "difficulty": "medium",
                            "order": 1
                        },
                        "exercise": {
                            "type": "multiple_choice",
                            "question": "ما علامة نصب جمع المذكر السالم؟",
                            "choices": ["الياء", "الفتحة", "الواو", "الكسرة"],
                            "correct_answer": "الياء",
                            "explanation": "جمع المذكر السالم يرفع بالواو وينصب ويجر بالياء.",
                            "difficulty": "easy",
                            "order": 1
                        },
                        "rag_keywords": "النحو, المثنى, جمع المذكر السالم, ملحقات المثنى, ألفاظ العقود, حذف النون للإضافة"
                    }
                ]
            },
            {
                "unit_order": 3,
                "title": "الوحدة الثالثة: العلم والحضارة",
                "description": "نصوص في طلب العلم وقواعد الأسماء والأفعال الخمسة.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "فضل العلم والعلماء",
                        "objectives": "أن يقدر الطالب مكانة العلماء وأهمية البحث العلمي والتفكير النقدي في نهضة الأمم.",
                        "content": "# فضل العلم والعلماء\n\nالعلم نور يبدد ظلمات الجهل، والعلماء ورثة الأنبياء. لا تبنى حضارة ولا تزدهر أمة إلا بسواعد علمائها ومفكريها ومبدعيها. قال تعالى: ﴿قُلْ هَلْ يَسْتَوِي الَّذِينَ يَعْلَمُونَ وَالَّذِينَ لَا يَعْلَمُونَ﴾.",
                        "sections": [{"type": "concept", "title": "دور العلم في البناء", "content": "الأمم المتقدمة هي التي تستثمر في التعليم والابتكار والمعرفة.", "order": 1}],
                        "example": {"title": "شرح المعنى", "problem": "لماذا شبه العلم بالنور والجهل بالظلام؟", "solution": "لأن العلم يكشف الحقائق ويهدي إلى الصواب كما يضيء النور الدرب.", "explanation": "تشبيه دال على أثر المعرفة في حياة الفرد والمجتمع.", "difficulty": "easy", "order": 1},
                        "exercise": {"type": "multiple_choice", "question": "ما الآية التي تدل على رفعة أهل العلم؟", "choices": ["يرفع الله الذين آمنوا منكم والذين أوتوا العلم درجات", "إن مع العسر يسرا", "والعصر إن الإنسان لفي خسر", "قل هو الله أحد"], "correct_answer": "يرفع الله الذين آمنوا منكم والذين أوتوا العلم درجات", "explanation": "هذه الآية الكريمة تبين علو شأن أهل العلم.", "difficulty": "easy", "order": 1},
                        "rag_keywords": "العلم, فضل العلماء, الحضارة, آيات العلم"
                    },
                    {
                        "sort_order": 2,
                        "title": "قواعد النحو: الأسماء الخمسة والأفعال الخمسة",
                        "objectives": "أن يفرق الطالب بين الأسماء الخمسة والأفعال الخمسة وعلامات إعراب كل منهما.",
                        "content": "# الأسماء الخمسة والأفعال الخمسة\n\n## 1. الأسماء الخمسة:\n- هي: (أب، أخ، حم، فو، ذو بمعنى صاحب).\n- **شروط إعرابها بالحروف:** أن تكون مفردة، مضافة إلى غير ياء المتكلم.\n- **علامات الإعراب:** ترفع بالواو (جاء أبوك)، تنصب بالألف (رأيت أباك)، تجر بالياء (مررت بأبيك).\n\n## 2. الأفعال الخمسة:\n- كل فعل مضارع اتصلت به ألف الاثنين، أو واو الجماعة، أو ياء المخاطبة.\n- **علامات الإعراب:** ترفع بثبوت النون (يعملون)، وتنصب وتجزم بحذف النون (لن يعملوا، لم يعملوا).",
                        "sections": [{"type": "rule", "title": "مقارنة حاسمة", "content": "الأسماء الخمسة أسماء وترفع بالواو وتنصب بالألف وتجر بالياء. الأفعال الخمسة أفعال مضارعة وترفع بثبوت النون وتنصب وتجزم بحذفها.", "order": 1}],
                        "example": {"title": "إعراب الفعل المضارع من الأفعال الخمسة", "problem": "أعرب: «الطلابُ **لم يقصروا** في دراستهم».", "solution": "يقصروا: فعل مضارع مجزوم بلم وعلامة جزمه حذف النون لأنه من الأفعال الخمسة، وواو الجماعة ضمير متصل في محل رفع فاعل.", "explanation": "الأفعال الخمسة تجزم بحذف النون.", "difficulty": "medium", "order": 1},
                        "exercise": {"type": "multiple_choice", "question": "ما علامة جزم الأفعال الخمسة؟", "choices": ["حذف النون", "السكون", "حذف حرف العلة", "الفتحة"], "correct_answer": "حذف النون", "explanation": "الأفعال الخمسة ترفع بثبوت النون وتنصب وتجزم بحذف النون.", "difficulty": "easy", "order": 1},
                        "rag_keywords": "الأسماء الخمسة, الأفعال الخمسة, ثبوت النون, حذف النون, علامات الإعراب الفرعية"
                    }
                ]
            },
            {
                "unit_order": 4,
                "title": "الوحدة الرابعة: من تاريخ اليمن وحضارته",
                "description": "نصوص من الموروث اليمني والأفعال المتعدية لمفعولين وقواعد الإملاء.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "مآثر يمانية وقلاع المجد",
                        "objectives": "أن يتعرف الطالب على الشواهد التاريخية والحصون والمعالم اليمنية كقصر غمدان وسد مأرب التاريخي.",
                        "content": "# مآثر يمانية وقلاع المجد\n\nاليمن أصل العروبة ومهد الحضارات السامية، شهدت أرضه قيام ممالك عظيمة كمملكة سبأ ومعين وحمير وحضرموت وقِتبان. ومن مآثرها الخالدة هندسة سد مأرب العظيم، وشبكات الري الصخرية، والمعمار اليمني الفريد في صنعاء القديمة وشبام حضرموت وكوكبان.",
                        "sections": [{"type": "concept", "title": "عظمة المعمار اليمني", "content": "ناطحات السحاب الطينية في شبام حضرموت وقصور صنعاء تشهد على عبقرية المعماري اليمني القديم.", "order": 1}],
                        "example": {"title": "دلالة المأثرة", "problem": "ما الذي يعبر عنه بناء سد مأرب القديم؟", "solution": "يدل على التقدم الهندسي والزراعي الفائق والقدرة على التحكم في مياه السيول وتنظيم الزراعة الموسمية.", "explanation": "الحضارة السبئية قامت على الزراعة المتقدمة وإدارة المياه.", "difficulty": "easy", "order": 1},
                        "exercise": {"type": "multiple_choice", "question": "ما المدينة التاريخية اليمنية المشهورة بلقب (مانهاتن الصحراء) بفضل ناطحات السحاب الطينية؟", "choices": ["شبام حضرموت", "صنعاء القديمة", "زبيد", "ظفار"], "correct_answer": "شبام حضرموت", "explanation": "شبام حضرموت هي أول مدينة في التاريخ بنيت فيها ناطحات سحاب طينية شاهقة.", "difficulty": "easy", "order": 1},
                        "rag_keywords": "مآثر يمانية, سد مأرب, شبام حضرموت, تاريخ اليمن القديم, سبأ وحمير"
                    },
                    {
                        "sort_order": 2,
                        "title": "قواعد النحو: الأفعال المتعدية لمفعولين أصلهما المبتدأ والخبر",
                        "objectives": "أن يميز الطالب أفعال الرجحان واليقين والتحويل وتطبيق إعراب المفعولين.",
                        "content": "# الأفعال المتعدية لمفعولين أصلهما المبتدأ والخبر (ظن وأخواتها)\n\n## 1. أقسام أفعال القلوب والتحويل:\n- **أفعال الرجحان (الشك):** ظنَّ، خالَ، حسِبَ، زعَمَ.\n- **أفعال اليقين:** رأى (القلبية)، علِمَ، وجدَ، ألْفى.\n- **أفعال التحويل والصيرورة:** صيَّرَ، جعَلَ، اتّخذَ، ردَّ.\n\n## 2. العمل الإعرابي:\nتدخل هذه الأفعال على الجملة الاسمية فتنصب المبتدأ مفعولاً به أول، وتنصب الخبر مفعولاً به ثانٍ.\n- مثال: «العلمُ نورٌ» -> «علمتُ العلمَ نوراً».",
                        "sections": [{"type": "rule", "title": "الفرق بين رأى البصرية والقلبية", "content": "رأى البصرية (بالعين) تتعدى لمفعول واحد وتأتي بعدها حال (رأيتُ القمرَ مضيئاً). أما رأى القلبية (بمعنى اعتقد وأيقن) فتتعدى لمفعولين (رأيتُ الصدقَ منجياً).", "order": 1}],
                        "example": {"title": "إعراب المفعولين", "problem": "أعرب: «ظننتُ الامتحانَ **سهلاً**».", "solution": "الامتحانَ: مفعول به أول منصوب بالفتحة. سهلاً: مفعول به ثانٍ منصوب وعلامة نصبه الفتحة الظاهرة.", "explanation": "الفعل ظن ينصب مفعولين أصلهما المبتدأ والخبر.", "difficulty": "medium", "order": 1},
                        "exercise": {"type": "multiple_choice", "question": "أي من الأفعال التالية من أفعال اليقين التي تنصب مفعولين؟", "choices": ["علمَ", "ظنَّ", "حسِبَ", "جعلَ"], "correct_answer": "علمَ", "explanation": "علم ووجد ورأى (القلبية) من أفعال اليقين.", "difficulty": "easy", "order": 1},
                        "rag_keywords": "ظن وأخواتها, أفعال اليقين, أفعال الرجحان, المفعول به الأول والثاني"
                    }
                ]
            }
        ]
    },

    # =========================================================================
    # 2. اللغة العربية - الجزء الثاني (arabic_part2_9th.pdf)
    # =========================================================================
    {
        "grade_sort_order": 9,
        "subject_code": "arabic",
        "part_number": 2,
        "part_title": "الجزء الثاني",
        "book_file": "arabic_part2_9th.pdf",
        "units": [
            {
                "unit_order": 5,
                "title": "الوحدة الخامسة: أدب الطبيعة والبيئة",
                "description": "روائع وصف الطبيعة وقواعد التوابع: النعت الحقيقي والسببي.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "جمال الطبيعة اليمنية في الشعر والأدب",
                        "objectives": "أن يتذوق الطالب الصور الجمالية في وصف الروابي والوديان والغيوم في سماء اليمن.",
                        "content": "# جمال الطبيعة اليمنية في الشعر والأدب\n\nتتميز الطبيعة اليمنية بتنوع تضاريسي مذهل يجمع بين خضرة المدرجات الجبلية في إب وريمة وعتمة، وبين صفاء السهول الساحلية وأودية حضرموت والمهارة. تجلت هذه اللوحة الربانية في قصائد الشعراء اليمنيين عبر العصور.",
                        "sections": [{"type": "concept", "title": "المدرجات الزراعية اليمنية", "content": "تعد المدرجات الجبلية ابتكاراً بيانياً وزراعياً فريداً حول الجبال إلى بساط أخضر بديع.", "order": 1}],
                        "example": {"title": "الصورة الفنية", "problem": "وضح الصورة في قول الأديب: «ارتدت الجبال حلة سندسية خضراء مع هطول المطر»", "solution": "شبه الجبال المكسوة بالزرع بإنسان يرتدي ثوباً حريرياً أخضر جميلاً.", "explanation": "استعارة مكنية تبرز نضارة الأرض وجمالها.", "difficulty": "medium", "order": 1},
                        "exercise": {"type": "multiple_choice", "question": "ما المحافظة اليمنية المشهورة بلقب (اللواء الأخضر) لجمال طبيعتها ووفرة أمطارها؟", "choices": ["محافظة إب", "محافظة الحديدة", "محافظة مأرب", "محافظة شبوة"], "correct_answer": "محافظة إب", "explanation": "محافظة إب تشتهر باللواء الأخضر لكثافة الغطاء النباتي والمدرجات الساحرة.", "difficulty": "easy", "order": 1},
                        "rag_keywords": "اللغة العربية, أدب الطبيعة, اللواء الأخضر, إب, التشبيه والاستعارة"
                    },
                    {
                        "sort_order": 2,
                        "title": "قواعد النحو: النعت الحقيقي وتطبيقاته",
                        "objectives": "أن يتعرف الطالب على النعت وأقسامه (مفرد، جملة، شبه جملة) وشروط مطابقة النعت للمنعوت.",
                        "content": "# النعت (الصفة)\n\n## 1. تعريف النعت الحقيقي:\nتابع يذكر لبيان صفة في متبوعه (المنعوت)، ويتبعه في الإعراب.\n- مثال: «قرأتُ كتاباً **مفيداً**».\n\n## 2. أوجه المطابقة في النعت المفرد:\nيطابق النعت منعوته في أربعة أمور من عشرة:\n1. الإعراب (الرفع، النصب، الجر).\n2. التعيين (التعريف، التنكير).\n3. النوع (التذكير، التأنيث).\n4. العدد (الإفراد، التثنية، الجمع).\n\n## 3. أنواع النعت:\n- نعت مفرد: «هذا طالبٌ **مجتهدٌ**».\n- نعت جملة (اسمية أو فعلية): والجمل بعد النكرات صفات، مثل: «سكنتُ في بيتٍ **أشجاره باسقة**»، «سمعتُ طائراً **يغرد**».\n- نعت شبه جملة (ظرف أو جار ومجرور): «أبصرتُ هلالاً **بين السحاب**».",
                        "sections": [{"type": "rule", "title": "القاعدة الذهبية", "content": "الجمل وأشباه الجمل بعد النكرات صفات، وبعد المعارف أحوال.", "order": 1}],
                        "example": {"title": "إعراب جملة النعت", "problem": "أعرب جملة (يغردُ) في: «شاهدتُ عصفوراً **يغردُ**».", "solution": "يغردُ: فعل مضارع مرفوع بالضمة والفاعل ضمير مستتر تقديره هو، والجملة الفعلية (يغرد) في محل نصب نعت لعصفور.", "explanation": "عصفور نكرة منصوبة، والجملة بعد النكرة صفة وتتبع المنعوت في محله الإعرابي.", "difficulty": "medium", "order": 1},
                        "exercise": {"type": "multiple_choice", "question": "ما القاعدة النحوية للجمل بعد الكلمات النكرة؟", "choices": ["الجمل بعد النكرات صفات", "الجمل بعد النكرات أحوال", "الجمل بعد النكرات أخبار", "الجمل بعد النكرات مضاف إليه"], "correct_answer": "الجمل بعد النكرات صفات", "explanation": "القاعدة المشهورة: الجمل وأشباه الجمل بعد النكرات صفات، وبعد المعارف أحوال.", "difficulty": "easy", "order": 1},
                        "rag_keywords": "النعت, التوابع, النعت المفرد, نعت الجملة, الجمل بعد النكرات صفات"
                    }
                ]
            },
            {
                "unit_order": 6,
                "title": "الوحدة السادسة: الشعر الوجداني والتوابع",
                "description": "دراسة العطف والتوكيد والبدل في اللغة العربية.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "همسة في أذن الشباب",
                        "objectives": "أن يستخلص الطالب نصائح الشاعر للشباب حول العمل والاجتهاد والتحلي بالإرادة والعزيمة.",
                        "content": "# همسة في أذن الشباب\n\nالشباب هم عماد النهضة وطاقة الأمة المتدفقة. في هذه القصيدة يوجه الشاعر رسالة صادقة لشباب اليمن يحثهم فيها على استثمار أوقاتهم، والتسلح بالعلم، والترفع عن سفاسف الأمور، ليكونوا قادة الغد وصناع المستقبل المشرق.",
                        "sections": [{"type": "concept", "title": "مسؤولية الشباب", "content": "الوطن يبنى بتكاتف شبابه وبسواعدهم الفتية وعقولهم النيرة.", "order": 1}],
                        "example": {"title": "الأثر البلاغي", "problem": "ما الغرض من أسلوب الأمر في قول الشاعر: «اصعد إلى قمم المعالي»؟", "solution": "النصح والإرشاد والحث على الهمة العالية والتميز.", "explanation": "فعل الأمر الموجه من ناصح يفيد النصح والإرشاد.", "difficulty": "easy", "order": 1},
                        "exercise": {"type": "multiple_choice", "question": "ما الفكرة الأساسية في خطاب الشاعر للشباب؟", "choices": ["استثمار الطاقات في العلم وبناء الوطن", "الراحة والتواكل", "الهجرة وترك الديار", "التنافس في المظاهر"], "correct_answer": "استثمار الطاقات في العلم وبناء الوطن", "explanation": "الشاعر يدعو الشباب للجد والاجتهاد وبناء وطنهم بالعلم والمعرفة.", "difficulty": "easy", "order": 1},
                        "rag_keywords": "همسة في أذن الشباب, الشعر الوجداني, النصح والإرشاد, بلاغة الأمر"
                    },
                    {
                        "sort_order": 2,
                        "title": "قواعد النحو: العطف والتوكيد والبدل",
                        "objectives": "أن يتقن الطالب أحكام حروف العطف، ونوعي التوكيد (اللفظي والمعنوي)، وأنواع البدل الثلاثة.",
                        "content": "# التوابع: العطف والتوكيد والبدل\n\n## 1. العطف:\n- هو ربط كلمة بأخرى بواسطة حرف عطف.\n- **أشهر حروف العطف:** الواو (لمطلق الجمع)، الفاء (للترتيب والتعقيب)، ثُمَّ (للترتيب والتراخي)، أو (للتخيير أو الشك).\n\n## 2. التوكيد:\n- **توكيد لفظي:** بتكرار اللفظ بعينه (اسم، فعل، حرف، جملة) مثل: «الاجتهادَ **الاجتهادَ**».\n- **توكيد معنوي:** بألفاظ محددة تتصل بضمير يعود على المؤكَّد: (نفس، عين، كل، جميع، كلا، كلتا) مثل: «نجح الطلابُ **كلُّهم**».\n\n## 3. البدل:\n- تابع مقصود بالحكم بلا واسطة.\n- **أنواعه:**\n  1. بدل مطابق (كل من كل): مثل: «قال الخليفةُ **عمرُ**».\n  2. بدل بعض من كل: مثل: «قرأتُ الكتابَ **نصفَهُ**».\n  3. بدل اشتمال: مثل: «أعجبني الطالبُ **خلقُهُ**».",
                        "sections": [{"type": "rule", "title": "أنواع البدل", "content": "في بدل البعض من كل وبدل الاشتمال يجب أن يتصل البدل بضمير يعود على المبدل منه ويطابقه.", "order": 1}],
                        "example": {"title": "إعراب البدل", "problem": "أعرب كلمة (عمرُ) في: «عدلَ الفاروقُ **عمرُ**».", "solution": "عمرُ: بدل مطابق مرفوع وعلامة رفعه الضمة الظاهرة على آخره.", "explanation": "اللقب إذا جاء بعده اسم صاحب اللقب يعرب الاسم بدلاً مطابقاً مرفوعاً.", "difficulty": "medium", "order": 1},
                        "exercise": {"type": "multiple_choice", "question": "ما نوع التوكيد في جملة: «حضر الوزيرُ نفسُهُ»؟", "choices": ["توكيد معنوي", "توكيد لفظي", "بدل مطابق", "نعت حقيقي"], "correct_answer": "توكيد معنوي", "explanation": "كلمة (نفس) المتصلة بضمير يعود على المؤكد هي توكيد معنوي.", "difficulty": "easy", "order": 1},
                        "rag_keywords": "التوابع, العطف, التوكيد اللفظي والمعنوي, البدل المطابق, بدل الاشتمال"
                    }
                ]
            },
            {
                "unit_order": 7,
                "title": "الوحدة السابعة: التراث العربي والممنوع من الصرف",
                "description": "قواعد الممنوع من الصرف لعلة واحدة ولعلتين وصياغة الألف اللينة.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "قواعد النحو: الممنوع من الصرف وعلامات إعرابه",
                        "objectives": "أن يتعرف الطالب على الممنوع من الصرف وحالات جره بالفتحة نيابة عن الكسرة وشروط جره بالكسرة.",
                        "content": "# الممنوع من الصرف\n\n## 1. التعريف:\nهو الاسم المعرب الذي لا يلحقه تنوين، ويجر بالفتحة نيابة عن الكسرة.\n\n## 2. الممنوع من الصرف لعلة واحدة:\n1. صيغة منتهى الجموع (مساجد، مصابيح، قناديل).\n2. الاسم المختوم بألف التأنيث المقصورة (ذكرى، كبرى).\n3. الاسم المختوم بألف التأنيث الممدودة (صحراء، علماء).\n\n## 3. الممنوع من الصرف لعلتين:\n- **العلمية مع:** التأنيث (فاطمة)، العجمة (إبراهيم)، التركيب المزجي (حضرموت)، زيادة الألف والنون (عثمان)، وزن الفعل (أحمد، يزيد)، وزن فُعَل (عُمَر).\n- **الوصفية مع:** وزن فَعْلان ومؤنثه فَعْلى (عطشان، غضبان)، وزن أَفْعَل ومؤنثه فَعْلاء (أحمر، أفضل)، أعداد على وزن فُعال ومَفْعَل (مَثنى، ثُلاث).\n\n## 4. متى يجر الممنوع من الصرف بالكسرة؟\nيجر بالكسرة الأصلية في حالتين:\n1. إذا عُرِّف بـ (أل): مثل: «صليتُ في **المساجدِ** الأثريةِ».\n2. إذا أُضيف: مثل: «صليتُ في **مساجدِ** صنعاءَ القديمةِ».",
                        "sections": [{"type": "rule", "title": "شرط الجر بالفتحة", "content": "يشترط لجر الممنوع من الصرف بالفتحة أن يكون مجرداً من (أل) ومن الإضافة.", "order": 1}],
                        "example": {"title": "إعراب صيغة منتهى الجموع", "problem": "أعرب كلمة (مساجد) في: «مررتُ **بمساجدَ** كثيرةٍ».", "solution": "بمساجدَ: الباء حرف جر، مساجد: اسم مجرور وعلامة جره الفتحة نيابة عن الكسرة لأنه ممنوع من الصرف (صيغة منتهى الجموع).", "explanation": "لأن الكلمة مجردة من أل والإضافة.", "difficulty": "medium", "order": 1},
                        "exercise": {"type": "multiple_choice", "question": "متى يجر الاسم الممنوع من الصرف بالكسرة بدلاً من الفتحة؟", "choices": ["إذا اقترن بأل أو أضيف", "إذا كان جمع مذكر سالم", "إذا سبق بحرف نداء", "إذا كان في أول الجملة"], "correct_answer": "إذا اقترن بأل أو أضيف", "explanation": "يرجع الممنوع من الصرف إلى الجر بالكسرة إذا اقترن بأل التعريف أو جاء بعده مضاف إليه.", "difficulty": "easy", "order": 1},
                        "rag_keywords": "الممنوع من الصرف, صيغة منتهى الجموع, الجر بالفتحة, شروط الصرف"
                    }
                ]
            }
        ]
    },

    # =========================================================================
    # 3. اللغة الإنجليزية للصف التاسع (Crescent 3)
    # =========================================================================
    {
        "grade_sort_order": 9,
        "subject_code": "english",
        "part_number": 1,
        "part_title": "Pupil's Book (كتاب التلميذ)",
        "book_file": "english_pubils_9th.pdf",
        "units": [
            {
                "unit_order": 1,
                "title": "Unit 1: Revision & Holidays",
                "description": "Revision of past simple, descriptions, postcards, and daily routines.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "Presents from London & Holiday Postcards",
                        "objectives": "To practice writing postcards, using the past simple tense, and describing holiday experiences.",
                        "content": "# Presents from London & Holiday Postcards\n\n## 1. Past Simple Tense Review:\nWe use the Past Simple to talk about completed actions in the past.\n- **Regular verbs:** add -ed (visited, stayed, arrived).\n- **Irregular verbs:** (went, bought, saw, took, had).\n\n## 2. Key Vocabulary:\n- **Postcard:** A card with a picture on one side sent by mail without an envelope.\n- **Souvenir / Present:** Something you buy to remind yourself or others of a holiday.\n- **Sightseeing:** Visiting interesting places in a city or town.\n\n## 3. Writing a Postcard Template:\n- Start with: `Dear [Name],`\n- Say where you are: `Greetings from London! I am having a wonderful time here.`\n- Talk about what you did: `Yesterday we visited the British Museum and Big Ben.`\n- Close with: `Wish you were here. Best wishes, [Your Name]`",
                        "sections": [
                            {"type": "grammar", "title": "Past Simple Form & Use", "content": "Subject + Verb(past) + Object. Negative: didn't + infinitive. Question: Did + Subject + infinitive?", "order": 1},
                            {"type": "vocabulary", "title": "London Sights & Travel Words", "content": "Flight, airport, passport, tourist, museum, souvenir.", "order": 2}
                        ],
                        "example": {
                            "title": "Correcting Verb Forms",
                            "problem": "Correct the verb: «Last week Fuad (buy) some presents from London.»",
                            "solution": "Last week Fuad **bought** some presents from London.",
                            "explanation": "Buy is an irregular verb. Its past simple form is 'bought'.",
                            "difficulty": "easy",
                            "order": 1
                        },
                        "exercise": {
                            "type": "multiple_choice",
                            "question": "What is the past simple of the verb 'go'?",
                            "choices": ["went", "goed", "gone", "going"],
                            "correct_answer": "went",
                            "explanation": "Go is an irregular verb: go -> went -> gone.",
                            "difficulty": "easy",
                            "order": 1
                        },
                        "rag_keywords": "English 9th, Crescent 3, Unit 1, Past Simple, Postcards, London presents"
                    }
                ]
            },
            {
                "unit_order": 2,
                "title": "Unit 2: Describing People & Making Plans",
                "description": "Describing appearances, personality traits, and using 'going to' for future plans.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "Describing Appearances & Future Plans (Going to)",
                        "objectives": "To describe people's physical features and express future intentions with 'be going to'.",
                        "content": "# Describing Appearances & Future Plans\n\n## 1. Physical Descriptions:\n- **Height & Build:** tall, short, slim, well-built.\n- **Hair:** long, short, curly, straight, dark, fair.\n- **Facial features:** glasses, beard, moustache.\n\n## 2. Grammar: Future with (Going to):\nWe use `am/is/are + going to + verb` to talk about planned intentions in the future.\n- *Example:* «I am going to visit my grandparents in Taiz tomorrow.»\n- *Question:* «What are you going to do during the weekend?»",
                        "sections": [{"type": "grammar", "title": "Going to vs Will", "content": "Going to expresses prior plans and intentions, while will is used for spontaneous decisions and promises.", "order": 1}],
                        "example": {"title": "Making a Future Sentence", "problem": "Form a sentence: (They / visit / Sana'a museum next Friday)", "solution": "They are going to visit Sana'a museum next Friday.", "explanation": "Subject 'They' takes 'are going to' followed by base verb 'visit'.", "difficulty": "easy", "order": 1},
                        "exercise": {"type": "multiple_choice", "question": "Which sentence correctly expresses a planned future action?", "choices": ["He is going to study medicine next year.", "He study medicine next year.", "He going to medicine.", "He is study medicine next year."], "correct_answer": "He is going to study medicine next year.", "explanation": "The correct structure is: Subject + is/are/am + going to + infinitive verb.", "difficulty": "easy", "order": 1},
                        "rag_keywords": "English 9th, Describing people, Future plans, Going to, Crescent 3"
                    }
                ]
            },
            {
                "unit_order": 3,
                "title": "Unit 3: Other Countries & The Weather",
                "description": "Comparing countries, weather patterns in Yemen and abroad, and comparative adjectives.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "Comparative & Superlative Adjectives & Weather",
                        "objectives": "To compare two or more places using comparative and superlative forms.",
                        "content": "# Comparative & Superlative Adjectives\n\n## 1. Short Adjectives:\n- Comparative: add `-er + than` (cold -> colder than, hot -> hotter than).\n- Superlative: add `the + -est` (the coldest, the hottest).\n\n## 2. Long Adjectives (2+ syllables):\n- Comparative: `more + adjective + than` (more beautiful than).\n- Superlative: `the most + adjective` (the most famous).\n\n## 3. Weather in Yemen:\n- Coastal areas (Aden, Hodeidah) are hot and humid in summer.\n- Highlands (Sana'a, Dhamar) are mild in summer and cold in winter.",
                        "sections": [{"type": "rule", "title": "Spelling rules for comparatives", "content": "Double final consonant after short vowel (big -> bigger). Change y to i (sunny -> sunnier).", "order": 1}],
                        "example": {"title": "Comparing Cities", "problem": "Make comparison: (Sana'a / cold / Aden in winter)", "solution": "Sana'a is colder than Aden in winter.", "explanation": "Cold is a one-syllable adjective so we add -er + than.", "difficulty": "easy", "order": 1},
                        "exercise": {"type": "multiple_choice", "question": "Mount Everest is _______ mountain in the world.", "choices": ["the highest", "higher than", "high", "most high"], "correct_answer": "the highest", "explanation": "Superlative form of short adjective 'high' is 'the highest'.", "difficulty": "easy", "order": 1},
                        "rag_keywords": "Comparative, Superlative, Weather in Yemen, English 9th, Crescent 3"
                    }
                ]
            },
            {
                "unit_order": 5,
                "title": "Unit 5: Safety & Giving Advice",
                "description": "Safety rules on roads and at sea, imperative warnings, giving advice with should/shouldn't.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "Road & Water Safety (Should / Shouldn't & Imperatives)",
                        "objectives": "To understand warning signs and give safety advice using modal verbs.",
                        "content": "# Safety & Giving Advice\n\n## 1. Modal Verbs for Advice:\n- **Should:** used for good advice («You should wear a seatbelt.»)\n- **Shouldn't:** used to advise against something dangerous («You shouldn't cross the road when the light is red.»)\n\n## 2. Imperatives for Warnings:\n- Positive: `Wear a life jacket when you go fishing!`\n- Negative: `Don't play with matches!`\n\n## 3. Road Safety Rules:\n1. Look left, right, and left again before crossing.\n2. Always walk on the pavement or sidewalk.\n3. Never run across busy streets.",
                        "sections": [{"type": "safety_rules", "title": "Crucial Life Safety Guidelines", "content": "Always tell someone where you are going when hiking or boating in Yemen's rugged terrain.", "order": 1}],
                        "example": {"title": "Giving Advice", "problem": "Give advice to a friend who is driving too fast in the rain.", "solution": "You shouldn't drive fast when the road is wet and slippery.", "explanation": "Shouldn't is the appropriate modal verb for negative safety advice.", "difficulty": "easy", "order": 1},
                        "exercise": {"type": "multiple_choice", "question": "Children _______ play with sharp knives or fire.", "choices": ["shouldn't", "should", "must", "can"], "correct_answer": "shouldn't", "explanation": "Shouldn't expresses strong safety advice against dangerous actions.", "difficulty": "easy", "order": 1},
                        "rag_keywords": "Safety rules, Should, Shouldn't, Road safety, English Crescent 3"
                    }
                ]
            }
        ]
    },

    # =========================================================================
    # 4. القرآن الكريم وعلومه للصف التاسع (quran_9th.pdf)
    # =========================================================================
    {
        "grade_sort_order": 9,
        "subject_code": "quran",
        "part_number": 1,
        "part_title": "القرآن الكريم وعلومه",
        "book_file": "quran_9th.pdf",
        "units": [
            {
                "unit_order": 1,
                "title": "الوحدة الأولى: أحكام التلاوة والتجويد",
                "description": "دراسة أحكام الميم الساكنة وأحكام المد الأصلي والفرعي.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "أحكام الميم الساكنة: الإخفاء والإدغام والإظهار",
                        "objectives": "أن يتعرف الطالب على الأحكام الثلاثة للميم الساكنة وتطبيقها في تلاوة الآيات القرآنية.",
                        "content": "# أحكام الميم الساكنة\n\nالميم الساكنة هي الميم الخالية من الحركة، ولها عند حروف الهجاء ثلاثة أحكام:\n\n## 1. الإخفاء الشفوي:\n- إذا وقع بعد الميم الساكنة حرف **(الباء)** فقط.\n- يصحبه غنة بمقدار حركتين.\n- مثال: ﴿تَرْمِيهِم **بِـ**حِجَارَةٍ﴾.\n\n## 2. الإدغام الشفوي (إدغام المتماثلين الصغير):\n- إذا وقع بعد الميم الساكنة حرف **(الميم)**.\n- تدغم الميم الأولى في الثانية مع غنة بمقدار حركتين.\n- مثال: ﴿لَهُم **مَّـ**ا يَشَاءُونَ﴾.\n\n## 3. الإظهار الشفوي:\n- إذا وقع بعد الميم الساكنة أي حرف من بقية الحروف الهجائية الـ (26).\n- تظهر الميم واضحة بدون غنة زائدة.\n- **تنبيه:** أشد ما يكون الإظهار عند حرفي (الواو والفاء) لاتحادهما وقربهما في المخرج مع الميم، مثل: ﴿عَلَيْهِمْ وَلَا﴾.",
                        "sections": [{"type": "rule", "title": "جدول أحكام الميم الساكنة", "content": "الباء: إخفاء شفوي، الميم: إدغام شفوي، بقية الـ 26 حرفاً: إظهار شفوي.", "order": 1}],
                        "example": {"title": "تطبيق حكم التجويد", "problem": "ما حكم الميم الساكنة في قوله تعالى: ﴿يَعْتَصِم **بِاللَّهِ**﴾؟", "solution": "إخفاء شفوي مع الغنة، لوقوع حرف الباء بعد الميم الساكنة.", "explanation": "الباء هو الحرف الوحيد للإخفاء الشفوي.", "difficulty": "easy", "order": 1},
                        "exercise": {"type": "multiple_choice", "question": "كم عدد أحرف الإخفاء الشفوي للميم الساكنة؟", "choices": ["حرف واحد وهو الباء", "حرفان الميم والباء", "ستة أحرف", "خمسة عشر حرفاً"], "correct_answer": "حرف واحد وهو الباء", "explanation": "حرف الباء هو الحرف الوحيد للإخفاء الشفوي للميم الساكنة.", "difficulty": "easy", "order": 1},
                        "rag_keywords": "أحكام الميم الساكنة, الإخفاء الشفوي, الإدغام الشفوي, الإظهار الشفوي, تجويد القرآن"
                    }
                ]
            },
            {
                "unit_order": 2,
                "title": "الوحدة الثانية: سورة النور - الآداب الأسرية والاجتماعية",
                "description": "تفسير آيات سورة النور في حفظ الأعراض والاستئذان وغض البصر.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "آداب الاستئذان وغض البصر في سورة النور",
                        "objectives": "أن يستنبط الطالب الأحكام والآداب الإسلامية لحماية خصوصية البيوت وطهارة المجتمع.",
                        "content": "# آداب الاستئذان وغض البصر في سورة النور\n\n## 1. الاستئذان حرمة للبيوت:\nقال تعالى: ﴿يَا أَيُّهَا الَّذِينَ آمَنُوا لَا تَدْخُلُوا بُيُوتًا غَيْرَ بُيُوتِكُمْ حَتَّىٰ تَسْتَأْنِسُوا وَتُسَلِّمُوا عَلَىٰ أَهْلِهَا﴾. شرع الاستئذان من أجل البصر وحفظ عورات المسلمين وخصوصياتهم.\n\n## 2. الأمر بغض البصر:\nقال تعالى: ﴿قُل لِّلْمُؤْمِنِينَ يَغُضُّوا مِنْ أَبْصَارِهِمْ وَيَحْفَظُوا فُرُوجَهُمْ ۚ ذَٰلِكَ أَزْكَىٰ لَهُمْ﴾. غض البصر يورث حلاوة الإيمان ونقاء القلب ويمنع الفتن والفساد الأخلاقي.",
                        "sections": [{"type": "morals", "title": "الحكمة التشريعية", "content": "الاستئذان ثلاثاً، فإن أذن له وإلا فليرجع ولا يغضب إذا قيل له ارجع.", "order": 1}],
                        "example": {"title": "استنباط الحكم", "problem": "ما الحكمة الأساسية من تشريع الاستئذان قبل دخول البيوت؟", "solution": "صيانة خصوصية أهل البيت وحفظ عوراتهم من أن تقع عليها الأعين بغير رضاهم.", "explanation": "قال النبي صلى الله عليه وسلم: «إنما جعل الاستئذان من أجل البصر».", "difficulty": "easy", "order": 1},
                        "exercise": {"type": "multiple_choice", "question": "كم عدد مرات الاستئذان المشروعة قبل الانصراف؟", "choices": ["ثلاث مرات", "مرة واحدة", "خمس مرات", "سبع مرات"], "correct_answer": "ثلاث مرات", "explanation": "الاستئذان ثلاثاً، فإن أذن لك وإلا فارجع.", "difficulty": "easy", "order": 1},
                        "rag_keywords": "سورة النور, آداب الاستئذان, غض البصر, حفظ الفروج, التربية الأسرية"
                    }
                ]
            }
        ]
    },

    # =========================================================================
    # 5. التربية الإسلامية للصف التاسع (islamic_part1_9th.pdf)
    # =========================================================================
    {
        "grade_sort_order": 9,
        "subject_code": "islamic",
        "part_number": 1,
        "part_title": "التربية الإسلامية - الجزء الأول",
        "book_file": "islamic_part1_9th.pdf",
        "units": [
            {
                "unit_order": 1,
                "title": "الوحدة الأولى: العقيدة الإسلامية والإيمان باليوم الآخر",
                "description": "أركان الإيمان، دلائل البعث، ومشاهد اليوم الآخر والجزاء العادل.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "الإيمان باليوم الآخر وأثره في سلوك المسلم",
                        "objectives": "أن يدرك الطالب حقيقة اليوم الآخر وأثره الإيجابي في الاستقامة ومحاسبة النفس وعمارة الأرض بالخير.",
                        "content": "# الإيمان باليوم الآخر وأثره في السلوك\n\n## 1. مكانة الإيمان باليوم الآخر:\nهو الركن الخامس من أركان الإيمان الستة، ولا يصح إيمان عبد بدونه. قال تعالى: ﴿وَبِالْآخِرَةِ هُمْ يُوقِنُونَ﴾.\n\n## 2. مراحل اليوم الآخر:\n- البعث والنشور: إحياء الموتى وخروجهم من القبور.\n- الحشر: جمع الخلائق في أرض المحشر للحساب.\n- الحساب والميزان وتطاير الصحف: ينال كل إنسان جزاء ما قدم.\n- الصراط: الجسر المنصوب على متن جهنم.\n- الجنة والنار: المستقر الأبدي للمؤمنين الصالحين والكافرين الظالمين.\n\n## 3. أثر الإيمان باليوم الآخر في الحياة:\n1. يدفع المسلم للعمل الصالح ومراقبة الله في السر والعلن.\n2. يمنع من الظلم وأكل أموال الناس بالباطل.\n3. يبعث الطمأنينة والصبر عند الشدائد والمصائب لعلمه أن الحقوق ستوفى عند الله.",
                        "sections": [{"type": "concept", "title": "العدالة الإلهية المطلقة", "content": "اليوم الآخر هو يوم إنصاف المظلومين ومجازاة المحسنين وإقامة ميزان القسط الأبدي.", "order": 1}],
                        "example": {"title": "الأثر السلوكي", "problem": "كيف يؤثر الإيمان باليوم الآخر على نزاهة الموظف وأمانته؟", "solution": "يجعله يستشعر رقابة الله في عمله ويمتنع عن الرشوة والتقصير لعلمه بأنه سيحاسب على كل صغيرة وكبيرة أمام الله.", "explanation": "الوازع الديني أقوى حافز للنزاهة والإخلاص.", "difficulty": "easy", "order": 1},
                        "exercise": {"type": "multiple_choice", "question": "ما الركن الخامس من أركان الإيمان الستة؟", "choices": ["الإيمان باليوم الآخر", "الإيمان بالملائكة", "الإيمان بالقدر", "الإيمان بالكتب"], "correct_answer": "الإيمان باليوم الآخر", "explanation": "أركان الإيمان: الإيمان بالله وملائكته وكتبه ورسله واليوم الآخر وبالقدر خيره وشره.", "difficulty": "easy", "order": 1},
                        "rag_keywords": "التربية الإسلامية, الإيمان باليوم الآخر, البعث والحساب, أثر الإيمان في السلوك"
                    }
                ]
            },
            {
                "unit_order": 2,
                "title": "الوحدة الثانية: السيرة النبوية والفتوحات",
                "description": "غزوة مؤتة وفتح مكة وتطهير البيت الحرام والدروس العقدية والقيادية.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "فتح مكة الأعظم (السنة الثامنة للهجرة)",
                        "objectives": "أن يستخلص الطالب مبادئ العفو عند المقدرة والتواضع لله تعالى وتطهير الكعبة من الأوثان.",
                        "content": "# فتح مكة الأعظم (8 هـ)\n\n## 1. سبب الفتح:\nنقض قريش لصلح الحديبية بإعانتهم قبيلة بني بكر ضد قبيلة خزاعة حليفة المسلمين.\n\n## 2. المسير والفتح المبين:\nجهز النبي صلى الله عليه وسلم جيشاً قوامه عشرة آلاف مقاتل، ودخل مكة فاتحاً مطأطئ الرأس تواضعاً لله رب العالمين.\n\n## 3. العفو النبوي الخالد:\nوقف أهل مكة يترقبون حكم النبي فيهم بعد سنوات من التعذيب والتهجير، فقال لهم: «ما تظنون أني فاعل بكم؟» قالوا: خيراً، أخ كريم وابن أخ كريم. فقال كلمته الخالدة: «اذهبوا فأنتم الطلقاء».",
                        "sections": [{"type": "leadership", "title": "مبادئ القيادة النبوية", "content": "العفو عند المقدرة وتأليف القلوب هو الذي دخل به الناس في دين الله أفواجاً.", "order": 1}],
                        "example": {"title": "تطبيق العفو عند المقدرة", "problem": "ماذا قال النبي صلى الله عليه وسلم لأهل مكة يوم الفتح؟", "solution": "«اذهبوا فأنتم الطلقاء»، ضارباً أروع أمثلة التسامح في تاريخ البشرية.", "explanation": "انتصار المبادئ الأخلاقية على رغبة الانتقام الشخصي.", "difficulty": "easy", "order": 1},
                        "exercise": {"type": "multiple_choice", "question": "في أي سنة هجرية تم فتح مكة المكرمة؟", "choices": ["السنة الثامنة للهجرة (8 هـ)", "السنة الثانية للهجرة (2 هـ)", "السنة الخامسة للهجرة (5 هـ)", "السنة العاشرة للهجرة (10 هـ)"], "correct_answer": "السنة الثامنة للهجرة (8 هـ)", "explanation": "فتح مكة كان في شهر رمضان من السنة الثامنة للهجرة.", "difficulty": "easy", "order": 1},
                        "rag_keywords": "فتح مكة, السيرة النبوية, اذهبوا فأنتم الطلقاء, صلح الحديبية, 8 هـ"
                    }
                ]
            }
        ]
    },

    # =========================================================================
    # 6. التاريخ للصف التاسع (history_part1_9th.pdf)
    # =========================================================================
    {
        "grade_sort_order": 9,
        "subject_code": "history",
        "part_number": 1,
        "part_title": "التاريخ",
        "book_file": "history_part1_9th.pdf",
        "units": [
            {
                "unit_order": 1,
                "title": "الوحدة الأولى: الدويلات المستقلة في اليمن في العصر الإسلامي",
                "description": "قيام الدويلات اليمنية المستقلة: الزيادية واليعفرية والنجاحية والصليحية والرسولية.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "الدولة الصليحية ودور الملكة أروى بنت أحمد الصليحي",
                        "objectives": "أن يتعرف الطالب على تأسيس الدولة الصليحية ونقل العاصمة إلى جبلة وإنجازات الحرة الملكة أروى.",
                        "content": "# الدولة الصليحية والملكة أروى بنت أحمد\n\n## 1. نشأة الدولة الصليحية:\nأسسها علي بن محمد الصليحي في القرن الخامس الهجري (439هـ)، ووحد اليمن تحت راية واحدة من صنعاء إلى عدن وحضرموت.\n\n## 2. عهد الملكة أروى بنت أحمد الصليحي (السيدة الحرة):\n- حكمت قرابة نصف قرن، وكانت حاكمة حكيمة قديرة.\n- نقلت عاصمة الدولة من صنعاء إلى مدينة **جِبلة** لخصوبة أراضيها وموقعها الحصين.\n- شقت الطرق المعبدة وبنت الجسور وأصلحت المدرجات الزراعية.\n- وسعت الجامع الكبير بصنعاء وجامع جبلة ووقفت الأوقاف الكثيرة على العلم وطلاب العلم.",
                        "sections": [{"type": "civilization", "title": "النهضة العمرانية في جبلة", "content": "أصبحت جبلة عاصمة علمية وثقافية وزراعية كبرى في عهد السيدة أروى الصليحي.", "order": 1}],
                        "example": {"title": "إنجازات الملكة أروى", "problem": "إلى أي مدينة نقلت الملكة أروى بنت أحمد عاصمة الدولة الصليحية؟ ولماذا؟", "solution": "نقلت العاصمة إلى مدينة جِبلة (في محافظة إب حالياً) لموقعها الجغرافي الاستراتيجي الحصين وخصوبة أراضيها الزراعية.", "explanation": "قرار استراتيجي ساهم في ازدهار الاقتصاد والاستقرار.", "difficulty": "easy", "order": 1},
                        "exercise": {"type": "multiple_choice", "question": "ما هي المدينة التي اتخذتها الملكة أروى بنت أحمد الصليحي عاصمة لدولتها؟", "choices": ["جِبلة", "زبيد", "صعدة", "تعز"], "correct_answer": "جِبلة", "explanation": "اتخذت الملكة أروى مدينة جبلة عاصمة لدولتها وشيدت فيها قصر دار العز وجامع جبلة الشهير.", "difficulty": "easy", "order": 1},
                        "rag_keywords": "تاريخ اليمن, الدولة الصليحية, الملكة أروى بنت أحمد, جبلة, علي بن محمد الصليحي"
                    },
                    {
                        "sort_order": 2,
                        "title": "الدولة الرسولية والنهضة العلمية والمعمارية في اليمن",
                        "objectives": "أن يستعرض الطالب ازدهار الزراعة والعمارة والمدارس الإسلامية في عهد بني رسول في تعز وزبيد.",
                        "content": "# الدولة الرسولية في اليمن (626 - 858 هـ)\n\n## 1. مكانة الدولة الرسولية:\nتعتبر أطول الدول الإسلامية حكماً في اليمن وأعظمها ازدهاراً في مجالات العلم والعمارة والزراعة، واتخذت من مدينة **تعز** عاصمة لها.\n\n## 2. الإنجازات العلمية والثقافية:\n- كان ملوك بني رسول علماء وألفوا كتباً في الطب والفلك والزراعة واللغة (مثل الملك الأشرف إسماعيل والملك المظفر).\n- بنوا المدارس الشهيرة كالمدرسة الأشرفية والمظفرية والمعتبية في تعز، والتي لا تزال شواهدها المعمارية قائمة حتى اليوم بمآذنها وقبابها البيضاء الفريدة.\n- ازدهرت حركة التجارة البحرية والأسطول اليمني عبر ميناء عدن ومخا.",
                        "sections": [{"type": "heritage", "title": "المدرسة الأشرفية في تعز", "content": "تعد المدرسة الأشرفية درة العمارة الإسلامية في اليمن بنقوشها البديعة وقبتها المزخرفة ومئذنتيها الرشيقتين.", "order": 1}],
                        "example": {"title": "شواهد العمارة الرسولية", "problem": "اذكر اثنين من أشهر المعالم المعمارية الرسولية الباقية في مدينة تعز اليوم.", "solution": "المدرسة الأشرفية، والمدرسة المظفرية.", "explanation": "من أهم المعالم التاريخية في اليمن التي جمعت بين التعليم والعبادة.", "difficulty": "easy", "order": 1},
                        "exercise": {"type": "multiple_choice", "question": "ما المدينة التي اتخذها ملوك الدولة الرسولية عاصمة لدولتهم؟", "choices": ["تعز", "المكلا", "مأرب", "ذمار"], "correct_answer": "تعز", "explanation": "كانت مدينة تعز هي الحاضرة والعاصمة السياسية والثقافية للدولة الرسولية.", "difficulty": "easy", "order": 1},
                        "rag_keywords": "الدولة الرسولية, تعز, المدرسة الأشرفية, المظفرية, النهضة العلمية في اليمن"
                    }
                ]
            },
            {
                "unit_order": 2,
                "title": "الوحدة الثانية: الثورة اليمنية والتحرر الوطني",
                "description": "ثورتا 26 سبتمبر و 14 أكتوبر ودرب الكفاح حتى إعلان الوحدة المباركة.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "ثورة 26 سبتمبر و 14 أكتوبر ومسار الوحدة اليمنية",
                        "objectives": "أن يتعرف الطالب على أهداف ثورتي 26 سبتمبر ضد الحكم الإمامي و 14 أكتوبر ضد الاستعمار البريطاني ومسار إعادة تحقيق الوحدة اليمنية.",
                        "content": "# الثورة اليمنية والوحدة المباركة\n\n## 1. ثورة 26 سبتمبر 1962م:\nقامت للقضاء على التخلف والظلم والاستبداد الإمامي، ووضعت ستة أهداف سامية في مقدمتها إقامة حكم جمهوري عادل وبناء جيش وطني قوي وتحقيق الوحدة الوطنية.\n\n## 2. ثورة 14 أكتوبر 1963م:\nانطلقت من جبال ردفان الشماء بقيادة الشهيد راجح بن غالب لبوزة لمقاومة الاحتلال البريطاني في جنوب الوطن، وتوجت بنيل الاستقلال في 30 نوفمبر 1967م.\n\n## 3. إعادة تحقيق الوحدة اليمنية (22 مايو 1990م):\nتتويج لنضال الشعب اليمني الواحد وطموحات أجياله، حيث رُفع علم الجمهورية اليمنية الموحدة في عدن الباسلة.",
                        "sections": [{"type": "national", "title": "واحدية الثورة اليمنية", "content": "امتزجت دماء أبناء اليمن في الشمال والجنوب في ميادين الدفاع عن الثورة والجمهورية والاستقلال.", "order": 1}],
                        "example": {"title": "أهداف الثورة", "problem": "ما هو الهدف الأول من أهداف ثورة 26 سبتمبر الخالدة؟", "solution": "التحرر من الاستبداد والاستعمار ومخلفاتهما وإقامة حكم جمهوري عادل وإزالة الفوارق والامتيازات بين الطبقات.", "explanation": "هو الركيزة الأساسية للدولة اليمنية الحديثة.", "difficulty": "easy", "order": 1},
                        "exercise": {"type": "multiple_choice", "question": "في أي يوم وتاريخ أعيد تحقيق الوحدة اليمنية المباركة؟", "choices": ["22 مايو 1990م", "26 سبتمبر 1962م", "14 أكتوبر 1963م", "30 نوفمبر 1967م"], "correct_answer": "22 مايو 1990م", "explanation": "أعيد تحقيق الوحدة اليمنية وإعلان الجمهورية اليمنية في 22 مايو 1990م.", "difficulty": "easy", "order": 1},
                        "rag_keywords": "ثورة 26 سبتمبر, ثورة 14 أكتوبر, أهداف الثورة, الوحدة اليمنية, 22 مايو"
                    }
                ]
            }
        ]
    },

    # =========================================================================
    # 7. الجغرافيا للصف التاسع (geographic_9th.pdf)
    # =========================================================================
    {
        "grade_sort_order": 9,
        "subject_code": "geography",
        "part_number": 1,
        "part_title": "الجغرافيا",
        "book_file": "geographic_9th.pdf",
        "units": [
            {
                "unit_order": 1,
                "title": "الوحدة الأولى: موقع اليمن وتضاريسه",
                "description": "الموقع الجغرافي والاستراتيجي لليمن وأهميته، والأقاليم التضاريسية والجزر اليمنية.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "الموقع الجغرافي وأهميته الاستراتيجية ومضيق باب المندب",
                        "objectives": "أن يحدد الطالب موقع اليمن الفلكي والجغرافي وأهمية إشرافه على مضيق باب المندب وطرق الملاحة الدولية.",
                        "content": "# الموقع الجغرافي لليمن وأهميته الاستراتيجية\n\n## 1. الموقع الجغرافي:\nتقع الجمهورية اليمنية في الركن الجنوبي الغربي من شبه الجزيرة العربية، ويحدها من الشمال المملكة العربية السعودية، ومن الشرق سلطنة عمان، ومن الجنوب البحر العربي وخليج عدن، ومن الغرب البحر الأحمر.\n\n## 2. الأهمية الاستراتيجية:\n- تتحكم اليمن في **مضيق باب المندب**، وهو أحد أهم المضايق المائية الاستراتيجية في العالم التي تربط بين المحيط الهندي والبحر الأبيض المتوسط عبر قناة السويس.\n- تمتلك سواحل طويلة تمتد لأكثر من 2500 كيلومتر غنية بالموارد الطبيعية والموانئ الحيوية كعدن والحديدة والمكلا ونشطون.\n- تحظى اليمن بموقع يربط بين قارات العالم القديم الثلاث (آسيا وإفريقيا وأوروبا).",
                        "sections": [{"type": "geography", "title": "مضيق باب المندب", "content": "يعبر من خلاله نسبة كبرى من تجارة النفط العالمية وحاويات البضائع الدولية بين الشرق والغرب.", "order": 1}],
                        "example": {"title": "تحديد الأهمية", "problem": "ما الممر المائي الدولي الذي تشرف عليه الجمهورية اليمنية وتتحكم في بوابته الجنوبية؟", "solution": "مضيق باب المندب.", "explanation": "يربط البحر الأحمر بخليج عدن والبحر العربي.", "difficulty": "easy", "order": 1},
                        "exercise": {"type": "multiple_choice", "question": "أي من المسطحات المائية التالية يحد الجمهورية اليمنية من جهة الغرب؟", "choices": ["البحر الأحمر", "الخليج العربي", "المحيط الأطلسي", "البحر الأبيض المتوسط"], "correct_answer": "البحر الأحمر", "explanation": "يحد اليمن من الغرب البحر الأحمر ومن الجنوب البحر العربي وخليج عدن.", "difficulty": "easy", "order": 1},
                        "rag_keywords": "جغرافيا اليمن, مضيق باب المندب, البحر الأحمر, خليج عدن, الموقع الاستراتيجي"
                    },
                    {
                        "sort_order": 2,
                        "title": "الأقاليم التضاريسية الكبرى والجزر اليمنية (سقطرى)",
                        "objectives": "أن يصنف الطالب الأقاليم التضاريسية اليمنية ويتعرف على خصائص أرخبيل سقطرى البيئية الفريدة.",
                        "content": "# تضاريس اليمن وأرخبيل سقطرى\n\n## 1. الأقاليم التضاريسية في اليمن:\n1. **إقليم السهول الساحلية:** سهول تهامة على البحر الأحمر وسهول بحر العرب وأبين وتبن.\n2. **إقليم المرتفعات الجبلية:** أعلى قمم شبه الجزيرة العربية (قمة جبل النبي شعيب 3666 متراً فوق سطح البحر).\n3. **إقليم الهضاب الشرقية:** هضبة حضرموت والمهرة وشبوة.\n4. **إقليم الصحراء (الربع الخالي):** رمال رملة السبعتين وصحراء الربع الخالي.\n\n## 2. أرخبيل سقطرى جوهرة التنوع الحيوي:\n- يقع في المحيط الهندي وقبالة خليج عدن.\n- يصنف ضمن مواقع التراث العالمي الطبيعي لليونسكو بسبب تنوعه الحيوي الفريد.\n- موطن لأندر الأشجار والنباتات والطيور في العالم، مثل **شجرة دم الأخوين** (شجرة دم التنين) التي لا توجد في أي مكان آخر على وجه الأرض.",
                        "sections": [{"type": "ecology", "title": "شجرة دم الأخوين", "content": "شجرة فريدة تأخذ شكل المظلة وتفرز مادة صمغية حمراء دوائية استخدمت منذ آلاف السنين في الطب والطلاء.", "order": 1}],
                        "example": {"title": "أعلى قمة جبلية", "problem": "ما هي أعلى قمة جبلية في اليمن وشبه الجزيرة العربية؟ وكم يبلغ ارتفاعها تقريباً؟", "solution": "قمة جبل النبي شعيب في محافظة صنعاء بارتفاع يقارب 3666 متراً.", "explanation": "أعلى نقطة تضاريسية في شبه الجزيرة العربية وبلاد الشام.", "difficulty": "easy", "order": 1},
                        "exercise": {"type": "multiple_choice", "question": "ما الجزيرة اليمنية الشهيرة المصنفة عالمياً باحتوائها على شجرة دم الأخوين النادرة؟", "choices": ["جزيرة سقطرى", "جزيرة كمران", "جزيرة ميون", "جزيرة حنيش"], "correct_answer": "جزيرة سقطرى", "explanation": "سقطرى تعد من أهم المحميات الطبيعية العالمية وشجرة دم الأخوين رمزها الفريد.", "difficulty": "easy", "order": 1},
                        "rag_keywords": "جبل النبي شعيب, سقطرى, شجرة دم الأخوين, تضاريس اليمن, سهول تهامة"
                    }
                ]
            }
        ]
    },

    # =========================================================================
    # 8. التربية الوطنية للصف التاسع (national_education_9th.pdf)
    # =========================================================================
    {
        "grade_sort_order": 9,
        "subject_code": "national_edu",
        "part_number": 1,
        "part_title": "التربية الوطنية",
        "book_file": "national_education_9th.pdf",
        "units": [
            {
                "unit_order": 1,
                "title": "الوحدة الأولى: الشباب وبناء المجتمع وصحة الإنسان",
                "description": "دور الشباب ومسؤولياتهم، عقل الإنسان وجسده، ومواجهة العادات غير الصحية كالشمة والتدخين.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "مرحلة الشباب والمسؤولية المجتمعية",
                        "objectives": "أن يتعرف الطالب على خصائص مرحلة الشباب وأهمية استثمار الطاقات في بناء الوطن وخدمة المجتمع.",
                        "content": "# مرحلة الشباب والمسؤولية المجتمعية\n\n## 1. مفهوم مرحلة الشباب:\nمرحلة الشباب هي أخصب مراحل العمر عطاءً وحيوية وقوة بدنية وفكرية. الشباب هم عماد التنمية وسياج الوطن المنيع.\n\n## 2. واجبات الشاب نحو مجتمعه:\n- التسلح بالعلم النافع والمعرفة الحديثة.\n- ممارسة العمل التطوعي وخدمة الفئات المحتاجة.\n- المحافظة على الممتلكات العامة والمرافق الوطنية.\n- التمسك بالقيم الأخلاقية والهوية الإيمانية والوطنية.",
                        "sections": [{"type": "civics", "title": "طاقات الشباب", "content": "الاستثمار في تدريب وتأهيل الشباب هو العامل الحاسم في نهضة الأوطان ومواجهة التحديات الاقتصادية.", "order": 1}],
                        "example": {"title": "المبادرة الشبابية", "problem": "اذكر مثالاً لمبادرة تطوعية يستطيع طلاب الصف التاسع تنفيذها في مدرستهم.", "solution": "حملة تشجير ونظافة للمدرسة والمقصف، أو تنظيم دوري رياضي وثقافي ينمي روح التعاون.", "explanation": "العمل الجماعي يغرس المسؤولية المجتمعية.", "difficulty": "easy", "order": 1},
                        "exercise": {"type": "multiple_choice", "question": "ما أهم ما يميز مرحلة الشباب في حياة الإنسان؟", "choices": ["طاقة العطاء والقدرة على التغيير والبناء", "التواكل والكسل", "الاعتماد الكلي على الآخرين", "العزلة عن المجتمع"], "correct_answer": "طاقة العطاء والقدرة على التغيير والبناء", "explanation": "الشباب هم طاقة المجتمع الحيوية ومحرك نهضته.", "difficulty": "easy", "order": 1},
                        "rag_keywords": "التربية الوطنية, مرحلة الشباب, المسؤولية المجتمعية, العمل التطوعي"
                    },
                    {
                        "sort_order": 2,
                        "title": "مواجهة العادات غير الصحية ومكافحة الفساد",
                        "objectives": "أن يستشعر الطالب خطورة العادات المضرة بالصحة والاقتصاد (كالقات والتدخين والشمة)، ويدرك وسائل محاربة الرشوة والغش.",
                        "content": "# مواجهة العادات غير الصحية ومكافحة الفساد\n\n## 1. أضرار العادات غير الصحية:\n- **تعاطي القات والتدخين والشمة:** تؤدي إلى أمراض القلب وسرطانات الفم واللثة واضطرابات الجهاز الهضمي، واستنزاف موارد الأسرة المالية وتبديد الوقت.\n- هدر المياه في زراعة القات على حساب المحاصيل الغذائية الاستراتيجية كالحبوب والفواكه.\n\n## 2. مكافحة الفساد والغش والرشوة:\n- الغش في الامتحانات يدمر التعليم ويخرج أجيالاً غير كفؤة.\n- الرشوة جريمة تضيع الحقوق وتهدم مبدأ تكافؤ الفرص، وقد لعن رسول الله صلى الله عليه وسلم الراشي والمرتشي.\n- واجب المواطن الإبلاغ عن الفساد ورفض التعامل مع الفاسدين وترسيخ النزاهة.",
                        "sections": [{"type": "anti_corruption", "title": "مبادئ النزاهة", "content": "بناء الوطن يبدأ من رفض الغش في المدرسة والالتزام بالأمانة في كل خطوة.", "order": 1}],
                        "example": {"title": "أثر الغش في الامتحانات", "problem": "لماذا يعتبر الغش في الامتحانات خطراً على مستقبل الوطن؟", "solution": "لأنه يمنح شهادات لغير المستحقين، مما يؤدي إلى وجود أطباء ومهندسين ومعلمين غير مؤهلين يعرضون حياة الناس ومستقبل البلاد للخطر.", "explanation": "التعليم النزيه أساس التنمية السليمة.", "difficulty": "easy", "order": 1},
                        "exercise": {"type": "multiple_choice", "question": "ما هو المبدأ الإسلامي والوطني في التعامل مع الرشوة؟", "choices": ["محاربتها وتجريمها لأنها تضيع الحقوق والعدالة", "القبول بها لتيسير الأمور", "السكوت عنها", "تشجيعها في المعاملات"], "correct_answer": "محاربتها وتجريمها لأنها تضيع الحقوق والعدالة", "explanation": "الرشوة محرمة شرعاً ومجرمة قانوناً لما تسببه من ضياع العدالة والفساد.", "difficulty": "easy", "order": 1},
                        "rag_keywords": "مكافحة الفساد, محاربة الرشوة, الغش في الامتحانات, أضرار القات والتدخين, التربية الوطنية"
                    }
                ]
            }
        ]
    }
]

print("Grade 9 Curriculum Definition loaded successfully.")
