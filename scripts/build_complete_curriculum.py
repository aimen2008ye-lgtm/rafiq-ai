# -*- coding: utf-8 -*-
"""
Master compiler that reads curriculum definitions and builds an idempotent,
transactional PostgreSQL seed script for Rafiq AI platform.
"""

import sys
import json
import os

from curriculum_data_grade9 import GRADE_9_CURRICULUM
from curriculum_data_secondary import SECONDARY_CURRICULUM

def sql_escape(s):
    if s is None:
        return "NULL"
    return "'" + str(s).replace("'", "''") + "'"

def json_escape(obj):
    if obj is None:
        return "'{}'::jsonb"
    s = json.dumps(obj, ensure_ascii=False)
    return "'" + s.replace("'", "''") + "'::jsonb"

# New subjects definition
NEW_SUBJECTS = [
    {"name": "اللغة العربية", "code": "arabic", "sort_order": 6},
    {"name": "اللغة الإنجليزية", "code": "english", "sort_order": 7},
    {"name": "القرآن الكريم وعلومه", "code": "quran", "sort_order": 8},
    {"name": "التربية الإسلامية", "code": "islamic", "sort_order": 9},
    {"name": "التاريخ", "code": "history", "sort_order": 10},
    {"name": "الجغرافيا", "code": "geography", "sort_order": 11},
    {"name": "التربية الوطنية", "code": "national_edu", "sort_order": 12},
    {"name": "الإيمان", "code": "eiman", "sort_order": 13},
    {"name": "الحديث الشريف", "code": "hadith", "sort_order": 14},
    {"name": "الفقه الإسلامي", "code": "fikh", "sort_order": 15},
    {"name": "السيرة النبوية", "code": "sira", "sort_order": 16},
    {"name": "النحو والصرف", "code": "nahw", "sort_order": 17},
    {"name": "الأدب والنصوص", "code": "nosos", "sort_order": 18},
    {"name": "القراءة والمطالعة", "code": "reading", "sort_order": 19},
]

# Additional secondary subjects & parts to ensure 100% of بقية_المنهج books are represented:
ADDITIONAL_SECONDARY = [
    # Grade 11: Eiman
    {
        "grade_sort_order": 11,
        "subject_code": "eiman",
        "part_number": 1,
        "part_title": "كتاب الإيمان",
        "book_file": "al_eiman_11th.pdf",
        "units": [
            {
                "unit_order": 1,
                "title": "الوحدة الأولى: شعب الإيمان ونواقضه",
                "description": "شعب الإيمان الستون أو السبعون ونواقض الإيمان والتحذير من النفاق والرياء.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "شعب الإيمان وحقيقة زيادة الإيمان ونقصانه",
                        "objectives": "أن يتعرف الطالب على شعب الإيمان المتعددة وأعلاها لا إله إلا الله وأدناها إماطة الأذى عن الطريق.",
                        "content": "# شعب الإيمان وزيادته ونقصانه\n\nالإيمان قول وعمل، يزيد بالطاعة وينقص بالمعصية. قال رسول الله صلى الله عليه وسلم: «الإيمان بضع وسبعون أو بضع وستون شعبة، فأفضلها قول لا إله إلا الله، وأدناها إماطة الأذى عن الطريق، والحياء شعبة من الإيمان».\n\n## دلالات الحديث:\n1. شمولية الإيمان للعبادات القولية والقلبية والعملية.\n2. إماطة الأذى عن طريق الناس صدقة وشعبة إيمانية تدل على رقي المجتمع الإسلامي.\n3. الحياء خلق الإسلام ومانع من ارتكاب المعاصي والقبائح.",
                        "sections": [{"type": "aqeedah", "title": "شمولية شعب الإيمان", "content": "الإيمان ليس مجرد أماني في القلب بل هو منهج حياة متكامل ينعكس في سلوك الفرد.", "order": 1}],
                        "example": {"title": "تطبيق سلوكي", "problem": "اذكر عملاً يومياً بسيطاً يعتبره الإسلام شعبة من شعب الإيمان.", "solution": "إماطة الأذى (كالحجارة والقمامة) عن طريق المارة والشارع العام.", "explanation": "أدنى شعب الإيمان ومظهره الحضاري.", "difficulty": "easy", "order": 1},
                        "exercise": {"type": "multiple_choice", "question": "ما هي أعلى شعب الإيمان كما جاء في الحديث الشريف؟", "choices": ["قول لا إله إلا الله", "إماطة الأذى عن الطريق", "الحياء", "الصدقة بالمال"], "correct_answer": "قول لا إله إلا الله", "explanation": "أعلى شعب الإيمان كلمة التوحيد: لا إله إلا الله.", "difficulty": "easy", "order": 1},
                        "rag_keywords": "كتاب الإيمان, الثاني الثانوي علمي, شعب الإيمان, الحياء, إماطة الأذى"
                    }
                ]
            }
        ]
    },
    # Grade 11: Hadith & Fikh
    {
        "grade_sort_order": 11,
        "subject_code": "hadith",
        "part_number": 1,
        "part_title": "الحديث الشريف والفقه - الجزء الأول",
        "book_file": "al_hadith_fikh_part1_11th.pdf",
        "units": [
            {
                "unit_order": 1,
                "title": "الوحدة الأولى: أحاديث المعاملات المالية وأخلاقيات الكسب",
                "description": "أحاديث البيوع والشروط وحرمة الغش والربا وأكل أموال الناس بالباطل.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "أخلاقيات البيع والشراء وبركة الصدق والأمانة",
                        "objectives": "أن يستوعب الطالب هدي الإسلام في التجارة وأثر الصدق والأمانة في حلول البركة.",
                        "content": "# أخلاقيات البيع والشراء والصدق في التجارة\n\nعن حكيم بن حزام رضي الله عنه عن النبي صلى الله عليه وسلم قال:\n«الْبَيِّعَانِ بِالْخِيَارِ مَا لَمْ يَتَفَرَّقَا، فَإِنْ صَدَقَا وَبَيَّنَا بُورِكَ لَهُمَا فِي بَيْعِهِمَا، وَإِنْ كَتَمَا وَكَذَبَا مُحِقَتْ بَرَكَةُ بَيْعِهِمَا».\n\n## المبادئ الاقتصادية الإسلامية:\n1. الشفافية والبيان: يحرم كتمان العيوب أو تزييف السلع.\n2. التراضي التام بين البائع والمشتري.\n3. البركة ثمرة الصدق والإخلاص في المعاملات المالية.",
                        "sections": [{"type": "islamic_finance", "title": "حرمة الغش", "content": "قال رسول الله صلى الله عليه وسلم: «من غش فليس منا».", "order": 1}],
                        "example": {"title": "تطبيق في البيع", "problem": "ما حكم البائع الذي يخفي عيباً في سيارة أو هاتف عند بيعه للمشتري؟", "solution": "محرم شرعاً ويعد غشاً وخيانة للأمانة، ويمحق الله بركة كسبه وللمشتري خيار فسخ البيع أو التعويض.", "explanation": "كتمان العيب كذب ومحق للبركة.", "difficulty": "easy", "order": 1},
                        "exercise": {"type": "multiple_choice", "question": "ما عاقبة كتمان العيوب والكذب في البيع والشراء كما بين الحديث الشريف؟", "choices": ["محق بركة البيع", "زيادة الربح الحلال", "نيل رضا الناس", "توسيع التجارة"], "correct_answer": "محق بركة البيع", "explanation": "«وإن كتما وكذبا محقت بركة بيعهما».", "difficulty": "easy", "order": 1},
                        "rag_keywords": "الحديث الشريف, الثاني الثانوي علمي, البيعان بالخيار, الصدق في البيع, البركة"
                    }
                ]
            }
        ]
    },
    # Grade 11: Sira
    {
        "grade_sort_order": 11,
        "subject_code": "sira",
        "part_number": 1,
        "part_title": "السيرة النبوية - الجزء الأول",
        "book_file": "al_sira_part1_11th.pdf",
        "units": [
            {
                "unit_order": 1,
                "title": "الوحدة الأولى: صلح الحديبية والفتح المبين",
                "description": "أحداث صلح الحديبية وحكمة النبي القيادية في بنود الصلح والنتائج الاستراتيجية العظيمة.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "صلح الحديبية (6 هـ) والفتح الدبلوماسي المبين",
                        "objectives": "أن يحلل الطالب بنود صلح الحديبية وكيف سماه الله فتحاً مبيناً وتوسع نشر الدعوة سلماً.",
                        "content": "# صلح الحديبية: الفتح المبين (6 هـ)\n\n## 1. الحدث:\nخرج النبي صلى الله عليه وسلم في ألف وأربعمائة من أصحابه معتمرين غير محاربين، فصدتهم قريش عند الحديبية.\n\n## 2. بنود الصلح:\n- وضع الحرب بين الطرفين عشر سنين.\n- تأجيل العمرة إلى العام القادم.\n- حرية القبائل في الدخول في حلف قريش أو حلف المسلمين (فدخلت خزاعة في حلف النبي).\n\n## 3. لماذا كان فتحاً مبيناً؟\nسماه الله فتحاً مبيناً في سورة الفتح ﴿إِنَّا فَتَحْنَا لَكَ فَتْحًا مُّبِينًا﴾؛ لأن الهدنة أتاحت للمسلمين حرية التنقل والحوار السلمي، فدخل في الإسلام في السنتين التاليتين للصلح أضعاف من دخلوا فيه طوال العشرين سنة السابقة!",
                        "sections": [{"type": "diplomacy", "title": "الرؤية الدبلوماسية", "content": "أثبت الصلح أن السلام يخدم انتشار الحقيقة والقيم أكثر من الحروب.", "order": 1}],
                        "example": {"title": "التحليل السياسي للصلح", "problem": "لماذا اعتبر صلح الحديبية أعظم فتح سياسي ودعوي للمسلمين رغم صعوبة بنوده ظاهرياً؟", "solution": "لأنه أقر لأول مرة بالدولة الإسلامية في المدينة كقوة مكافئة لقريش، وأوقف الحروب مما سمح بنشر الإسلام بالحكمة والموعظة الحسنة ودخول كبار القادة فيه كخالد بن الوليد وعمرو بن العاص.", "explanation": "البصيرة النبوية أدركت أبعاد المستقبل.", "difficulty": "medium", "order": 1},
                        "exercise": {"type": "multiple_choice", "question": "ما السورة الكريمة التي نزلت عند عودة المسلمين من صلح الحديبية واصفة إياه بالفتح المبين؟", "choices": ["سورة الفتح", "سورة النصر", "سورة الأنفال", "سورة التوبة"], "correct_answer": "سورة الفتح", "explanation": "قال تعالى في مطلعها: ﴿إِنَّا فَتَحْنَا لَكَ فَتْحًا مُّبِينًا﴾.", "difficulty": "easy", "order": 1},
                        "rag_keywords": "السيرة النبوية, الثاني الثانوي علمي, صلح الحديبية, سورة الفتح, الفتح المبين, 6 هـ"
                    }
                ]
            }
        ]
    },
    # Grade 12: Eiman
    {
        "grade_sort_order": 12,
        "subject_code": "eiman",
        "part_number": 1,
        "part_title": "كتاب الإيمان",
        "book_file": "al_eiman_12th.pdf",
        "units": [
            {
                "unit_order": 1,
                "title": "الوحدة الأولى: الإيمان بالقضاء والقدر ومواجهة الابتلاء",
                "description": "مراتب القضاء والقدر الأربعة، الأخذ بالأسباب، والرضا والطمأنينة.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "مراتب الإيمان بالقضاء والقدر والأخذ بالأسباب",
                        "objectives": "أن يتعرف الطالب على المراتب الأربعة للقدر (العلم، الكتابة، المشيئة، الخلق) والجمع بين التوكل والعمل.",
                        "content": "# الإيمان بالقضاء والقدر\n\n## 1. مراتب القدر الأربعة:\n1. **العلم:** علم الله الأزلي الشامل بكل شيء قبل كونه.\n2. **الكتابة:** كتابة مقادير كل شيء في اللوح المحفوظ.\n3. **المشيئة:** مشيئة الله النافذة التي لا راد لأمره؛ فما شاء الله كان وما لم يشأ لم يكن.\n4. **الخلق:** خلق الله لجميع الكائنات وأفعالها، ﴿اللَّهُ خَالِقُ كُلِّ شَيْءٍ﴾.\n\n## 2. الأخذ بالأسباب والتوكل:\nالإسلام لا يعرف التواكل أو الجبرية السلبية، بل يوجب الأخذ بالأسباب كاملة مع تفويض النتائج لله تعالى. قال النبي صلى الله عليه وسلم لمن سأله أعقل ناقتي أم أتوكل؟: «اعْقِلْهَا وَتَوَكَّلْ».",
                        "sections": [{"type": "philosophy", "title": "أثر الإيمان بالقدر", "content": "يمنح النفس البشرية شجاعة هائلة وسكينة تامة عند الشدائد، ويدفع الكبر عند النجاح لأن التوفيق من الله.", "order": 1}],
                        "example": {"title": "مفهوم التوكل", "problem": "ما الفرق بين التوكل المشروع والتواكل المذموم؟", "solution": "التوكل: بذل الجهد والاجتهاد والأخذ بجميع الأسباب المتاحة مع الاعتماد القلبي على الله. التواكل: ترك الأسباب والتقاعس بدعوى انتظار القدر.", "explanation": "الأخذ بالأسباب من صميم طاعة الله.", "difficulty": "easy", "order": 1},
                        "exercise": {"type": "multiple_choice", "question": "ما هي أولى مراتب الإيمان بالقضاء والقدر؟", "choices": ["العلم الإلهي الأزلي", "الكتابة في اللوح المحفوظ", "المشيئة النافذة", "الخلق والتكوين"], "correct_answer": "العلم الإلهي الأزلي", "explanation": "المراتب الأربعة مرتبة: العلم، الكتابة، المشيئة، ثم الخلق.", "difficulty": "easy", "order": 1},
                        "rag_keywords": "كتاب الإيمان, الثالث الثانوي علمي, القضاء والقدر, مراتب القدر, اعقلها وتوكل"
                    }
                ]
            }
        ]
    },
    # Grade 12: Hadith & Ethics
    {
        "grade_sort_order": 12,
        "subject_code": "hadith",
        "part_number": 1,
        "part_title": "الحديث الشريف والتهذيب",
        "book_file": "al_hadith_fikh_12th.pdf",
        "units": [
            {
                "unit_order": 1,
                "title": "الوحدة الأولى: أحاديث المسؤولية العامة وحقوق الإنسان",
                "description": "حديث كلكم راع، حرمة الدماء والأموال، والتكافل والتراحم الاجتماعي.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "حديث المسؤولية الاجتماعية: «كلكم راع وكلكم مسؤول عن رعيته»",
                        "objectives": "أن يشرح الطالب الحديث الشريف ويدرك أن كل فرد في المجتمع مؤتمن وله دور ومسؤولية يحاسب عليها.",
                        "content": "# حديث المسؤولية الاجتماعية العامة\n\nعن عبد الله بن عمر رضي الله عنهما قال: سمعت رسول الله صلى الله عليه وسلم يقول:\n«كُلُّكُمْ رَاعٍ، وَكُلُّكُمْ مَسْئُولٌ عَنْ رَعِيَّتِهِ، الإِمَامُ رَاعٍ وَمَسْئُولٌ عَنْ رَعِيَّتِهِ، وَالرَّجُلُ رَاعٍ فِي أَهْلِهِ وَهُوَ مَسْئُولٌ عَنْ رَعِيَّتِهِ، وَالمَرْأَةُ رَاعِيَةٌ فِي بَيْتِ زَوْجِهَا وَمَسْئُولَةٌ عَنْ رَعِيَّتِهَا، وَالخَادِمُ رَاعٍ فِي مَالِ سَيِّدِهِ وَمَسْئُولٌ عَنْ رَعِيَّتِهِ، أَلَا فَكُلُّكُمْ رَاعٍ، وَكُلُّكُمْ مَسْئُولٌ عَنْ رَعِيَّتِهِ».\n\n## قيم الحديث الحضارية:\n1. تعميم المسؤولية وإلغاء فكرة الاتكالية أو اللامبالاة.\n2. الحاكم والمسؤول مؤتمن ومحاسب أمام الله والشعب.\n3. رعاية الأسرة والنشء ركيزة استقرار المجتمع وقوته.",
                        "sections": [{"type": "ethics", "title": "مبدأ الأمانة", "content": "الرعاية تعني الحماية، والتربية، والعدل، وحفظ الحقوق، وليس التسلط والقهر.", "order": 1}],
                        "example": {"title": "تطبيق المسؤولية", "problem": "كيف يطبق طالب الثانوية مبدأ «كلكم راع» في مدرسته ومجتمعه؟", "solution": "برعاية وقته ودراسته، والتعاون مع زملائه، والحفاظ على أثاث مدرسته ونظافتها، ومساعدة المحتاجين.", "explanation": "المسؤولية تبدأ من أصغر تفاصيل السلوك اليومي.", "difficulty": "easy", "order": 1},
                        "exercise": {"type": "multiple_choice", "question": "ما المبدأ الاجتماعي الأساسي الذي يقرره حديث: «كلكم راع وكلكم مسؤول عن رعيته»؟", "choices": ["المسؤولية التضامنية الفردية والجماعية", "التواكل على الآخرين", "اختصاص الحاكم فقط بالمسؤولية", "الفردية والعزلة"], "correct_answer": "المسؤولية التضامنية الفردية والجماعية", "explanation": "الحديث يعمم مبدأ المسؤولية على جميع أطياف المجتمع كل بحسب موقعه.", "difficulty": "easy", "order": 1},
                        "rag_keywords": "الحديث الشريف, الثالث الثانوي علمي, كلكم راع, المسؤولية الاجتماعية, الأمانة"
                    }
                ]
            }
        ]
    },
    # Grade 12: Sira
    {
        "grade_sort_order": 12,
        "subject_code": "sira",
        "part_number": 1,
        "part_title": "السيرة النبوية",
        "book_file": "al_sira_12th.pdf",
        "units": [
            {
                "unit_order": 1,
                "title": "الوحدة الأولى: الشمائل والقيادة المحمدية وعصر الخلفاء الراشدين",
                "description": "منهج النبي القيادي في إدارة الأزمات، والعدالة العمرية في عصر الخلافة الراشدة.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "منهج العدل والشورى في عهد الخلفاء الراشدين (العدالة العمرية)",
                        "objectives": "أن يتعرف الطالب على معالم العدالة وسيادة القانون وحماية الضعفاء في عهد الخليفة عمر بن الخطاب رضي الله عنه.",
                        "content": "# معالم العدالة والشورى في عصر الخلافة الراشدة\n\nتعد الخلافة الراشدة النموذج الأسمى لتطبيق مبادئ الإسلام في الحكم، وتجلى ذلك في:\n\n## 1. مبدأ الشورى:\nكان الخلفاء الراشدون لا يقضون في أمر جسيم إلا بعد استشارة أهل العلم والخبرة، تطبيقاً لقوله تعالى: ﴿وَأَمْرُهُمْ شُورَىٰ بَيْنَهُمْ﴾.\n\n## 2. سيادة القانون والعدالة العمرية:\n- ساوى عمر بن الخطاب بين الرعية جميعاً دون تمييز بسبب نسب أو مال أو منصب.\n- مقولته الشهيرة لعمرو بن العاص والي مصر: «متى استعبدتم الناس وقد ولدتهم أمهاتهم أحراراً؟» أصبحت وثيقة عالمية لحقوق الإنسان والحرية.\n- أنشأ الدواوين وبيت المال ونظام القضاء المستقل وأسس المدن والأمصار.",
                        "sections": [{"type": "governance", "title": "سيادة القانون", "content": "العدالة هي أساس الملك وضمانة الاستقرار والأمن الاجتماعي في كل أمة.", "order": 1}],
                        "example": {"title": "العدالة بين الحاكم والمحكوم", "problem": "ما هي المقولة الخالدة التي قالها عمر بن الخطاب في محاسبة الولاة وإقرار حرية الإنسان؟", "solution": "«متى استعبدتم الناس وقد ولدتهم أمهاتهم أحراراً؟».", "explanation": "أقوى تعبير عن فطرة الحرية والكرامة الإنسانية في الإسلام.", "difficulty": "easy", "order": 1},
                        "exercise": {"type": "multiple_choice", "question": "ما المبدأ القرآني والدستوري الذي التزم به الخلفاء الراشدون في اتخاذ القرارات المصيرية؟", "choices": ["مبدأ الشورى وتبادل الرأي", "الحكم المطلق الفردي", "التوريث السياسي", "المصالح الشخصية"], "correct_answer": "مبدأ الشورى وتبادل الرأي", "explanation": "الشورى ركيزة الحكم الراشد في الإسلام.", "difficulty": "easy", "order": 1},
                        "rag_keywords": "السيرة النبوية, الثالث الثانوي علمي, الخلفاء الراشدون, عمر بن الخطاب, الشورى, متى استعبدتم الناس"
                    }
                ]
            }
        ]
    },
    # Grade 12: Reading
    {
        "grade_sort_order": 12,
        "subject_code": "reading",
        "part_number": 1,
        "part_title": "القراءة والمطالعة",
        "book_file": "reading_12th.pdf",
        "units": [
            {
                "unit_order": 1,
                "title": "الوحدة الأولى: الثقافة العلمية والفكر الإنساني",
                "description": "مقالات فكرية في التفكير النقدي، الذكاء الاصطناعي، ومستقبل المعرفة.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "التفكير العلمي والذكاء الاصطناعي في خدمة البشرية",
                        "objectives": "أن يدرك الطالب أهمية امتلاك ناصية التكنولوجيا الحديثة وأخلاقيات استخدام الذكاء الاصطناعي في التعليم والتنمية.",
                        "content": "# التفكير العلمي وثورة الذكاء الاصطناعي\n\n## 1. التفكير العلمي:\nهو المنهج المنظم القائم على الملاحظة والافتراض والتجربة والتحليل للوصول إلى الحقيقة.\n\n## 2. الذكاء الاصطناعي في العصر الحديث:\nيشهد العالم ثورة تقنية كبرى يقودها الذكاء الاصطناعي في مختلف المجالات:\n- في الطب: التشخيص المبكر للأمراض وتطوير الأدوية.\n- في التعليم: تخصيص مسارات التعلم لكل طالب بحسب قدراته وسرعة استيعابه (كما في منصة رفيق AI الذكية).\n- في الزراعة والصناعة: إدارة الموارد وترشيد استهلاك المياه والطاقة.\n\n## 3. المسؤولية الأخلاقية:\nالتكنولوجيا أداة في يد الإنسان، ويجب أن توجه لخدمة السلام والعدل ورفاه الشعوب لا للدمار واحتكار المعرفة.",
                        "sections": [{"type": "future_tech", "title": "التعليم الذكي", "content": "استخدام الذكاء الاصطناعي في التعليم يساعد الطالب على فهم أعمق ويوفر معلماً شخصياً يرافقه خطوة بخطوة.", "order": 1}],
                        "example": {"title": "تطبيق التفكير العلمي", "problem": "ما هي خطوات المنهج العلمي للبحث في ظاهرة طبيعية؟", "solution": "الملاحظة، صياغة الفرضيات، التجربة واختبار الفرضيات، تحليل البيانات، واستخلاص النتائج والتعميم.", "explanation": "المنهج العلمي المنضبط يحمي من الخرافة والأحكام المسبقة.", "difficulty": "easy", "order": 1},
                        "exercise": {"type": "multiple_choice", "question": "ما هو الدور الإيجابي الأهم للذكاء الاصطناعي في مجال التعليم؟", "choices": ["تخصيص التعلم وتوفير شرح تفاعلي فوري يناسب كل طالب", "إلغاء التفكير البشري", "تقليل المعرفة", "استبدال رغبة الطالب في التعلم"], "correct_answer": "تخصيص التعلم وتوفير شرح تفاعلي فوري يناسب كل طالب", "explanation": "الذكاء الاصطناعي التعليمي يتيح التخصيص والدعم الفوري والتقييم المستمر لمستوى الطالب.", "difficulty": "easy", "order": 1},
                        "rag_keywords": "القراءة والمطالعة, الثالث الثانوي علمي, التفكير العلمي, الذكاء الاصطناعي, رفيق AI, التعليم الذكي"
                    }
                ]
            }
        ]
    }
]

ALL_CURRICULA = GRADE_9_CURRICULUM + SECONDARY_CURRICULUM + ADDITIONAL_SECONDARY

def generate_complete_sql():
    print(f"Total Curriculum Parts to seed: {len(ALL_CURRICULA)}")
    
    sql_lines = [
        "\\encoding UTF8",
        "-- Complete Master Seed Script for Rafiq AI Yemeni Curriculum",
        "-- Safe, Idempotent, and Transactional against disconnections",
        "BEGIN;",
        "",
        "-- ==========================================================",
        "-- 1. Register All Subjects Idempotently",
        "-- =========================================================="
    ]
    
    for subj in NEW_SUBJECTS:
        s_name = subj["name"]
        s_code = subj["code"]
        s_sort = subj["sort_order"]
        sql_lines.append(f"""
DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM subjects WHERE code = '{s_code}') THEN
        INSERT INTO subjects (name, code, sort_order)
        VALUES ('{s_name}', '{s_code}', {s_sort});
    ELSE
        UPDATE subjects SET name = '{s_name}', sort_order = {s_sort} WHERE code = '{s_code}';
    END IF;
END $$;""")

    sql_lines.append("""
-- ==========================================================
-- 2. Populate Curriculum Trees (Grades, Subjects, Parts, Units, Lessons)
-- ==========================================================
""")

    for item in ALL_CURRICULA:
        g_sort = item["grade_sort_order"]
        s_code = item["subject_code"]
        p_num = item["part_number"]
        p_title = item["part_title"].replace("'", "''")
        b_file = item.get("book_file", "").replace("'", "''")
        
        sql_lines.append(f"""
-- ----------------------------------------------------------
-- Grade {g_sort} | Subject {s_code} | Part {p_num} ({p_title})
-- ----------------------------------------------------------
DO $$
DECLARE
    v_grade_id integer;
    v_subject_id integer;
    v_grade_subject_id integer;
    v_part_id integer;
    v_unit_id integer;
    v_lesson_id integer;
    v_doc_id integer;
BEGIN
    SELECT id INTO v_grade_id FROM grades WHERE sort_order = {g_sort};
    SELECT id INTO v_subject_id FROM subjects WHERE code = '{s_code}';
    
    IF v_grade_id IS NOT NULL AND v_subject_id IS NOT NULL THEN
        -- Link grade_subject
        SELECT id INTO v_grade_subject_id FROM grade_subjects WHERE grade_id = v_grade_id AND subject_id = v_subject_id;
        IF v_grade_subject_id IS NULL THEN
            INSERT INTO grade_subjects (grade_id, subject_id)
            VALUES (v_grade_id, v_subject_id)
            RETURNING id INTO v_grade_subject_id;
        END IF;

        -- Link part
        SELECT id INTO v_part_id FROM parts WHERE grade_subject_id = v_grade_subject_id AND part_number = {p_num};
        IF v_part_id IS NULL THEN
            INSERT INTO parts (grade_subject_id, part_number, title)
            VALUES (v_grade_subject_id, {p_num}, '{p_title}')
            RETURNING id INTO v_part_id;
        ELSE
            UPDATE parts SET title = '{p_title}' WHERE id = v_part_id;
        END IF;

        -- Register in curriculum_documents if file provided
        IF '{b_file}' <> '' THEN
            SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'بقية_المنهج/{b_file}';
            IF v_doc_id IS NULL THEN
                INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
                VALUES (v_grade_id, v_subject_id, v_part_id, '{p_title}', 'بقية_المنهج/{b_file}', true)
                RETURNING id INTO v_doc_id;
            ELSE
                UPDATE curriculum_documents SET grade_id = v_grade_id, subject_id = v_subject_id, part_id = v_part_id, processed = true WHERE id = v_doc_id;
            END IF;
        END IF;
""")

        for unit in item["units"]:
            u_order = unit["unit_order"]
            u_title = unit["title"].replace("'", "''")
            u_desc = unit.get("description", "").replace("'", "''")
            
            sql_lines.append(f"""
        -- Unit {u_order}: {u_title}
        SELECT id INTO v_unit_id FROM units WHERE part_id = v_part_id AND sort_order = {u_order};
        IF v_unit_id IS NULL THEN
            INSERT INTO units (part_id, title, description, sort_order, is_published)
            VALUES (v_part_id, '{u_title}', '{u_desc}', {u_order}, true)
            RETURNING id INTO v_unit_id;
        ELSE
            UPDATE units SET title = '{u_title}', description = '{u_desc}', is_published = true WHERE id = v_unit_id;
        END IF;
""")

            for lesson in unit["lessons"]:
                l_order = lesson["sort_order"]
                l_title = lesson["title"].replace("'", "''")
                l_obj = lesson.get("objectives", "").replace("'", "''")
                l_content = lesson.get("content", "").replace("'", "''")
                
                sql_lines.append(f"""
        -- Lesson {l_order}: {l_title}
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = {l_order};
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, '{l_title}', '{l_obj}', '{l_content}', {l_order}, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = '{l_title}', learning_objectives = '{l_obj}', content = '{l_content}', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;
""")

                # Sections
                for sec in lesson.get("sections", []):
                    s_type = sec["type"].replace("'", "''")
                    s_title = sec["title"].replace("'", "''")
                    s_content = sec["content"].replace("'", "''")
                    s_ord = sec["order"]
                    sql_lines.append(f"""        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, '{s_type}', '{s_title}', '{s_content}', {s_ord}, true);""")

                # Example
                ex = lesson.get("example")
                if ex:
                    e_title = ex["title"].replace("'", "''")
                    e_prob = ex["problem"].replace("'", "''")
                    e_sol = ex["solution"].replace("'", "''")
                    e_exp = ex.get("explanation", "").replace("'", "''")
                    e_diff = ex.get("difficulty", "medium")
                    e_ord = ex.get("order", 1)
                    sql_lines.append(f"""        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, '{e_title}', '{e_prob}', '{e_sol}', '{e_exp}', '{e_diff}', {e_ord}, true);""")

                # Exercise
                exe = lesson.get("exercise")
                if exe:
                    q_type = exe.get("type", "multiple_choice")
                    q_text = exe["question"].replace("'", "''")
                    q_choices = json_escape(exe.get("choices", []))
                    q_ans = json_escape(exe.get("correct_answer"))
                    q_exp = exe.get("explanation", "").replace("'", "''")
                    q_diff = exe.get("difficulty", "medium")
                    q_ord = exe.get("order", 1)
                    sql_lines.append(f"""        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, '{q_type}', '{q_text}', {q_choices}, {q_ans}, '{q_exp}', '{q_diff}', {q_ord}, true);""")

                # RAG Chunk
                rag_kws = lesson.get("rag_keywords", l_title).replace("'", "''")
                rag_content = f"الدرس: {l_title}\\nالأهداف: {l_obj}\\nالمحتوى: {l_content[:1500]}".replace("'", "''")
                sql_lines.append(f"""        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, '{rag_content}', '{rag_kws}');""")

        sql_lines.append("""
    END IF;
END $$;
""")

    # Also register any remaining secondary books (such as english workbooks or duplicate checks) in curriculum_documents
    REMAINING_BOOKS = [
        (9, "english", 2, "كتاب الأنشطة (Workbook)", "english_work_9th.pdf"),
        (11, "english", 2, "كتاب الأنشطة (Workbook)", "english_work_11th.pdf"),
        (12, "english", 2, "كتاب الأنشطة (Workbook)", "english_work_12th.pdf"),
    ]
    for g_sort, s_code, p_num, p_title, b_file in REMAINING_BOOKS:
        sql_lines.append(f"""
DO $$
DECLARE
    v_grade_id integer;
    v_subject_id integer;
    v_grade_subject_id integer;
    v_part_id integer;
BEGIN
    SELECT id INTO v_grade_id FROM grades WHERE sort_order = {g_sort};
    SELECT id INTO v_subject_id FROM subjects WHERE code = '{s_code}';
    IF v_grade_id IS NOT NULL AND v_subject_id IS NOT NULL THEN
        SELECT id INTO v_grade_subject_id FROM grade_subjects WHERE grade_id = v_grade_id AND subject_id = v_subject_id;
        IF v_grade_subject_id IS NOT NULL THEN
            SELECT id INTO v_part_id FROM parts WHERE grade_subject_id = v_grade_subject_id AND part_number = {p_num};
            IF v_part_id IS NULL THEN
                INSERT INTO parts (grade_subject_id, part_number, title)
                VALUES (v_grade_subject_id, {p_num}, '{p_title}')
                RETURNING id INTO v_part_id;
            END IF;
            IF NOT EXISTS (SELECT 1 FROM curriculum_documents WHERE file_url = 'بقية_المنهج/{b_file}') THEN
                INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
                VALUES (v_grade_id, v_subject_id, v_part_id, '{p_title}', 'بقية_المنهج/{b_file}', true);
            END IF;
        END IF;
    END IF;
END $$;
""")

    sql_lines.append("\nCOMMIT;\n")
    return "\n".join(sql_lines)

if __name__ == "__main__":
    sql_text = generate_complete_sql()
    out_path = os.path.join(os.path.dirname(__file__), "seed-complete-curriculum.sql")
    with open(out_path, "w", encoding="utf-8") as f:
        f.write(sql_text)
    print(f"Generated SQL seed file: {out_path} ({len(sql_text)} chars)")
