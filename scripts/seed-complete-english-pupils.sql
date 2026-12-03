-- ==========================================================
-- Complete Official Yemeni Ministry Curriculum Population:
-- Grade 9 English - Pupil's Book (pupils_book_9.pdf)
-- Total 8 Units, 62 Comprehensive Lessons matching Contents page 3
-- ==========================================================

DO $$
DECLARE
    v_grade_id INT;
    v_subj_id INT;
    v_gs_id INT;
    v_part1_id INT;
    v_part2_id INT;
    v_doc1_id INT;
    v_doc2_id INT;
    v_unit_id INT;
    v_lesson_id INT;
BEGIN
    -- Grade 9
    SELECT id INTO v_grade_id FROM grades WHERE sort_order = 9;
    IF v_grade_id IS NULL THEN
        RAISE EXCEPTION 'Grade 9 not found in database.';
    END IF;

    -- English subject
    SELECT id INTO v_subj_id FROM subjects WHERE code = 'english' OR name LIKE '%إنجليز%';
    IF v_subj_id IS NULL THEN
        RAISE EXCEPTION 'English subject not found in database.';
    END IF;

    -- Grade Subject Link
    SELECT id INTO v_gs_id FROM grade_subjects WHERE grade_id = v_grade_id AND subject_id = v_subj_id;
    IF v_gs_id IS NULL THEN
        INSERT INTO grade_subjects (grade_id, subject_id) VALUES (v_grade_id, v_subj_id) RETURNING id INTO v_gs_id;
    END IF;

    -- ==========================================
    -- PART 1: Semester 1 (Units 1 - 4)
    -- ==========================================
    SELECT id INTO v_part1_id FROM parts WHERE grade_subject_id = v_gs_id AND part_number = 1;
    IF v_part1_id IS NULL THEN
        INSERT INTO parts (grade_subject_id, part_number, title)
        VALUES (v_gs_id, 1, 'اللغة الإنجليزية - الجزء الأول (Units 1-4)')
        RETURNING id INTO v_part1_id;
    ELSE
        UPDATE parts SET title = 'اللغة الإنجليزية - الجزء الأول (Units 1-4)' WHERE id = v_part1_id;
    END IF;

    SELECT id INTO v_doc1_id FROM curriculum_documents WHERE file_url = 'كتب_الصف_التاسع/pupils_book_9.pdf' AND part_id = v_part1_id;
    IF v_doc1_id IS NULL THEN
        INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
        VALUES (v_grade_id, v_subj_id, v_part1_id, 'كتاب الحصة - Pupil''s Book (الجزء الأول)', 'كتب_الصف_التاسع/pupils_book_9.pdf', true)
        RETURNING id INTO v_doc1_id;
    ELSE
        UPDATE curriculum_documents SET title = 'كتاب الحصة - Pupil''s Book (الجزء الأول)', processed = true WHERE id = v_doc1_id;
    END IF;

    -- Clean old units and chunks for Part 1 cleanly
    DELETE FROM lesson_exercises WHERE lesson_id IN (SELECT id FROM lessons WHERE unit_id IN (SELECT id FROM units WHERE part_id = v_part1_id));
    DELETE FROM lesson_examples WHERE lesson_id IN (SELECT id FROM lessons WHERE unit_id IN (SELECT id FROM units WHERE part_id = v_part1_id));
    DELETE FROM lesson_sections WHERE lesson_id IN (SELECT id FROM lessons WHERE unit_id IN (SELECT id FROM units WHERE part_id = v_part1_id));
    DELETE FROM curriculum_chunks WHERE document_id = v_doc1_id OR lesson_id IN (SELECT id FROM lessons WHERE unit_id IN (SELECT id FROM units WHERE part_id = v_part1_id));
    DELETE FROM lessons WHERE unit_id IN (SELECT id FROM units WHERE part_id = v_part1_id);
    DELETE FROM units WHERE part_id = v_part1_id;


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part1_id, 'Unit 1: Revision', 'Reviewing vocabulary, polite suggestions (How about...?), talking about occupations and daily duties, past simple for holidays, and writing holiday postcards.', 1, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Presents from London', 'Learn and master ''Presents from London'', understand key vocabulary (presents (هدايا), holiday (عطلة), jewellery (مجوهرات), earrings (أقراط/حلق), shorts (سروال قصير), suggestions (اقتراحات)), and practice target grammar (Making suggestions using ''How about + noun / -ing?'', expressing likes/dislikes (likes sport, loves jewellery, doesn''t like reading).).', '# Unit 1: Revision: Presents from London
*(Pupil''s Book Page 1)*

## 1. Textbook Passage & Dialogue:
```text
1
1.1   
  Read and talk.  WB Pages 1 and 2
Presents from London
Mr AI Sabri, his wife,Arwa, and their 
children,Taha and Amna, are in London on 
holiday. They are looking for presents for 
their friends at home.
Jewellery       
                                     Clothes
Taha:
Mr  AI Sabri:
Taha:
Mr  AI Sabri:
Taha:
Mr  AI Sabri:
Taha:
What can I buy for Saleh?
How old is he?
Seventeen. 
What does he like?
He likes sport.
How about a pair of 
shorts?
That’s a good idea.
What can I buy for Yasmin?
How about a book?
No, she doesn’t like reading.
How about some earrings?
Oh, yes. She loves jewellery.
Amna:
Arwa:
Amna:
Arwa:
Amna:
Toys and games                                          Other presents
What would you  like from London?
Unit 1
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** presents (هدايا), holiday (عطلة), jewellery (مجوهرات), earrings (أقراط/حلق), shorts (سروال قصير), suggestions (اقتراحات)

## 3. Grammar & Language Focus:
- **Target Structure:** Making suggestions using ''How about + noun / -ing?'', expressing likes/dislikes (likes sport, loves jewellery, doesn''t like reading).

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'presents (هدايا), holiday (عطلة), jewellery (مجوهرات), earrings (أقراط/حلق), shorts (سروال قصير), suggestions (اقتراحات)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Making suggestions using ''How about + noun / -ing?'', expressing likes/dislikes (likes sport, loves jewellery, doesn''t like reading).', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Making suggestions with ''How about''', 'How do you suggest buying earrings for a friend who loves jewellery in English?', 'How about some earrings? / Why don''t we buy some earrings?', '''How about'' is followed by a noun or a gerund (verb+ing) to propose ideas politely.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Choose the correct phrase to suggest a gift: ''How about ________ a book for Saleh?''', '["buying", "buy", "bought", "buys"]'::jsonb, '"buying"'::jsonb, '''How about'' takes a gerund (-ing form of the verb) when making a suggestion.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 1: Revision: Presents from London
*(Pupil''s Book Page 1)*

## 1. Textbook Passage & Dialogue:
```text
1
1.1   
  Read and talk.  WB Pages 1 and 2
Presents from London
Mr AI Sabri, his wife,Arwa, and their 
children,Taha and Amna, are in London on 
holiday. They are looking for presents for 
their friends at home.
Jewellery       
                                     Clothes
Taha:
Mr  AI Sabri:
Taha:
Mr  AI Sabri:
Taha:
Mr  AI Sabri:
Taha:
What can I buy for Saleh?
How old is he?
Seventeen. 
What does he like?
He likes sport.
How about a pair of 
shorts?
That’s a good idea.
What can I buy for Yasmin?
How about a book?
No, she doesn’t like reading.
How about some earrings?
Oh, yes. She loves jewellery.
Amna:
Arwa:
Amna:
Arwa:
Amna:
Toys and games                                          Other presents
What would you  like from London?
Unit 1
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** presents (هدايا), holiday (عطلة), jewellery (مجوهرات), earrings (أقراط/حلق), shorts (سروال قصير), suggestions (اقتراحات)

## 3. Grammar & Language Focus:
- **Target Structure:** Making suggestions using ''How about + noun / -ing?'', expressing likes/dislikes (likes sport, loves jewellery, doesn''t like reading).

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 1: Revision Presents from London Page 1 presents (هدايا), holiday (عطلة), jewellery (مجوهرات), earrings (أقراط/حلق), shorts (سروال قصير), suggestions (اقتراحات)', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'What''s my job?', 'Learn and master ''What''s my job?'', understand key vocabulary (dentist (طبيب أسنان), clinic (عيادة), pull out teeth (يخلع الأسنان), nurse (ممرض/ممرضة), uniform (زي موحد), hard work (عمل شاق)), and practice target grammar (Present simple for routines and occupations; expressing necessity with ''have to / don''t have to''.).', '# Unit 1: Revision: What''s my job?
*(Pupil''s Book Page 2)*

## 1. Textbook Passage & Dialogue:
```text
2
What''s my job?
When the AI Sabri  family go back home, Taha''s father will 
go back to work He''s a doctor What do these people do?
I help people. I work in a clinic. I take care of people''s 
teeth. I clean them and sometimes I have to pull them 
out. I also tell people how to take care of their teeth. I 
don''t have to wear a uniform, but I always wear clean 
clothes. I like my job, but it is very hard work.
I work in a hospital and I have to wear a 
uniform. Sometimes I work in a clinic. I take 
care of other people when they are ill. I help the 
doctors. I like my job. I meet lots of nice people.
go back to work. He s a doctor What do these people do?
I sit at a desk in an oﬃce. I work with other people. I answer 
the telephone and type letters. Sometimes I have to take 
care of visitors. I like working here. Every day is diﬀerent. 
I ﬆart work at 8 o''clock and ﬆop work at 2 o''clock.
1
I t ke care of people''s
I work outside and I have to wear a uniform. 
I help people. I tell people the way and help 
them cross the ﬆreet. Sometimes there are 
accidents and I have to ﬁnd out what happened. 
I like my work. I meet lots of diﬀerent people.
2
3
4
1.4  Read and write.  WB Page 5
2
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** dentist (طبيب أسنان), clinic (عيادة), pull out teeth (يخلع الأسنان), nurse (ممرض/ممرضة), uniform (زي موحد), hard work (عمل شاق)

## 3. Grammar & Language Focus:
- **Target Structure:** Present simple for routines and occupations; expressing necessity with ''have to / don''t have to''.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'dentist (طبيب أسنان), clinic (عيادة), pull out teeth (يخلع الأسنان), nurse (ممرض/ممرضة), uniform (زي موحد), hard work (عمل شاق)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Present simple for routines and occupations; expressing necessity with ''have to / don''t have to''.', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Expressing obligation with ''have to''', 'Which modal verb expresses obligation when a nurse must wear special clothes at the hospital?', 'She has to wear a uniform.', '''Have to / has to'' indicates an external rule or professional necessity.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'A dentist works in a clinic and takes care of people''s:', '["teeth", "cars", "houses", "animals"]'::jsonb, '"teeth"'::jsonb, 'Dentists examine, clean, and treat dental health and teeth.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 1: Revision: What''s my job?
*(Pupil''s Book Page 2)*

## 1. Textbook Passage & Dialogue:
```text
2
What''s my job?
When the AI Sabri  family go back home, Taha''s father will 
go back to work He''s a doctor What do these people do?
I help people. I work in a clinic. I take care of people''s 
teeth. I clean them and sometimes I have to pull them 
out. I also tell people how to take care of their teeth. I 
don''t have to wear a uniform, but I always wear clean 
clothes. I like my job, but it is very hard work.
I work in a hospital and I have to wear a 
uniform. Sometimes I work in a clinic. I take 
care of other people when they are ill. I help the 
doctors. I like my job. I meet lots of nice people.
go back to work. He s a doctor What do these people do?
I sit at a desk in an oﬃce. I work with other people. I answer 
the telephone and type letters. Sometimes I have to take 
care of visitors. I like working here. Every day is diﬀerent. 
I ﬆart work at 8 o''clock and ﬆop work at 2 o''clock.
1
I t ke care of people''s
I work outside and I have to wear a uniform. 
I help people. I tell people the way and help 
them cross the ﬆreet. Sometimes there are 
accidents and I have to ﬁnd out what happened. 
I like my work. I meet lots of diﬀerent people.
2
3
4
1.4  Read and write.  WB Page 5
2
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** dentist (طبيب أسنان), clinic (عيادة), pull out teeth (يخلع الأسنان), nurse (ممرض/ممرضة), uniform (زي موحد), hard work (عمل شاق)

## 3. Grammar & Language Focus:
- **Target Structure:** Present simple for routines and occupations; expressing necessity with ''have to / don''t have to''.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 1: Revision What''s my job? Page 2 dentist (طبيب أسنان), clinic (عيادة), pull out teeth (يخلع الأسنان), nurse (ممرض/ممرضة), uniform (زي موحد), hard work (عمل شاق)', 2);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'The holidays', 'Learn and master ''The holidays'', understand key vocabulary (holidays (إجازة/عطلة), village (قرية), fishing (صيد السمك), swimming (السباحة), climbing (التسلق), zoo (حديقة الحيوان)), and practice target grammar (Past Simple questions and answers (Did you go away...? Yes, I went... / No, I stayed...; went swimming, went climbing, learned to cook).).', '# Unit 1: Revision: The holidays
*(Pupil''s Book Page 3)*

## 1. Textbook Passage & Dialogue:
```text
3
The holidays


	

	
Did you go away
in the holidays?
What did you
do there?
Did you go away
in the holidays?
What did you
do all the time?
Yes, I went 
to a village 
by the sea.
Oh, I went swimming every 
day. And ﬁshing. It was great!
Not very 
much. I ...
No, I ﬆayed
at home.
Oh, lots of 
things. I...
I went shopping.
I learned to cook.
I went swimming.
I went to a zoo.
I went climbing.
I saw my friends
every day.
I went to a 
football match.
we went camping.
I got up late 
every day.
I worked on 
our farm.
We liﬆened to music.
I read lots of books.
I made some clothes.
wimming.
g.
y
much. I ...
ed to cook.
I wen
mbing.
I 
ev
we went camp
I worked on
our farm.
ead lots of books
I made some clothes.
nt sw
ping
1.6   
  Read and talk.
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** holidays (إجازة/عطلة), village (قرية), fishing (صيد السمك), swimming (السباحة), climbing (التسلق), zoo (حديقة الحيوان)

## 3. Grammar & Language Focus:
- **Target Structure:** Past Simple questions and answers (Did you go away...? Yes, I went... / No, I stayed...; went swimming, went climbing, learned to cook).

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'holidays (إجازة/عطلة), village (قرية), fishing (صيد السمك), swimming (السباحة), climbing (التسلق), zoo (حديقة الحيوان)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Past Simple questions and answers (Did you go away...? Yes, I went... / No, I stayed...; went swimming, went climbing, learned to cook).', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Past Simple questions with ''Did''', 'Change to a question in the past: ''You went away in the holidays.''', 'Did you go away in the holidays?', 'In past simple questions, use auxiliary ''Did'' + subject + base verb.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'What is the past tense of the verb ''go'' in the sentence: ''Last summer, I ________ to a village by the sea''?', '["went", "gone", "going", "goes"]'::jsonb, '"went"'::jsonb, '''Went'' is the irregular past simple form of ''go''.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 1: Revision: The holidays
*(Pupil''s Book Page 3)*

## 1. Textbook Passage & Dialogue:
```text
3
The holidays


	

	
Did you go away
in the holidays?
What did you
do there?
Did you go away
in the holidays?
What did you
do all the time?
Yes, I went 
to a village 
by the sea.
Oh, I went swimming every 
day. And ﬁshing. It was great!
Not very 
much. I ...
No, I ﬆayed
at home.
Oh, lots of 
things. I...
I went shopping.
I learned to cook.
I went swimming.
I went to a zoo.
I went climbing.
I saw my friends
every day.
I went to a 
football match.
we went camping.
I got up late 
every day.
I worked on 
our farm.
We liﬆened to music.
I read lots of books.
I made some clothes.
wimming.
g.
y
much. I ...
ed to cook.
I wen
mbing.
I 
ev
we went camp
I worked on
our farm.
ead lots of books
I made some clothes.
nt sw
ping
1.6   
  Read and talk.
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** holidays (إجازة/عطلة), village (قرية), fishing (صيد السمك), swimming (السباحة), climbing (التسلق), zoo (حديقة الحيوان)

## 3. Grammar & Language Focus:
- **Target Structure:** Past Simple questions and answers (Did you go away...? Yes, I went... / No, I stayed...; went swimming, went climbing, learned to cook).

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 1: Revision The holidays Page 3 holidays (إجازة/عطلة), village (قرية), fishing (صيد السمك), swimming (السباحة), climbing (التسلق), zoo (حديقة الحيوان)', 3);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'A postcard from London', 'Learn and master ''A postcard from London'', understand key vocabulary (postcard (بطاقة بريدية), park (حديقة عامة), lake (بحيرة), boat (قارب), grass (عشب), hungry (جائع)), and practice target grammar (Writing an informal postcard: address format, salutation (Dear...), past simple narrative, and sign-off (Love, Amna).).', '# Unit 1: Revision: A postcard from London
*(Pupil''s Book Page 4)*

## 1. Textbook Passage & Dialogue:
```text
4
Dear Mariam 
Today we went for a walk in the park 
There were lots of birds on the lake. I 
wanted to give them some bread, but 
we didn''t have any.  There was a shop 
near the park and we bought some 
bread there.  The birds were very 
hungry.
 Then we went in a boat on the lake 
I liked that a lot .  After that we were 
tired, so we sat on the grass .
  
     Love ,
  
     Amna
1.9    Read and write.      WB Pages 11 and 12
A postcard from London
When she was on holiday in London , Amna wrote a postcard 
to her friend , Mariam .
Mariam Malek     
P O Box 24 
Sana''a 
Yemen
The lake in Hyde Park
35p
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** postcard (بطاقة بريدية), park (حديقة عامة), lake (بحيرة), boat (قارب), grass (عشب), hungry (جائع)

## 3. Grammar & Language Focus:
- **Target Structure:** Writing an informal postcard: address format, salutation (Dear...), past simple narrative, and sign-off (Love, Amna).

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 4, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'postcard (بطاقة بريدية), park (حديقة عامة), lake (بحيرة), boat (قارب), grass (عشب), hungry (جائع)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Writing an informal postcard: address format, salutation (Dear...), past simple narrative, and sign-off (Love, Amna).', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Postcard layout and address writing', 'Where do you write the recipient''s address on an English postcard?', 'On the right-hand side of the postcard (Name, P.O. Box, City, Country).', 'Postcards have the greeting and message on the left and the mailing address on the right.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'On her holiday in London, Amna went in a boat on the lake in:', '["Hyde Park", "Sana''a Park", "Aden Beach", "Cairo Garden"]'::jsonb, '"Hyde Park"'::jsonb, 'Amna visited the famous lake in Hyde Park in London.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 1: Revision: A postcard from London
*(Pupil''s Book Page 4)*

## 1. Textbook Passage & Dialogue:
```text
4
Dear Mariam 
Today we went for a walk in the park 
There were lots of birds on the lake. I 
wanted to give them some bread, but 
we didn''t have any.  There was a shop 
near the park and we bought some 
bread there.  The birds were very 
hungry.
 Then we went in a boat on the lake 
I liked that a lot .  After that we were 
tired, so we sat on the grass .
  
     Love ,
  
     Amna
1.9    Read and write.      WB Pages 11 and 12
A postcard from London
When she was on holiday in London , Amna wrote a postcard 
to her friend , Mariam .
Mariam Malek     
P O Box 24 
Sana''a 
Yemen
The lake in Hyde Park
35p
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** postcard (بطاقة بريدية), park (حديقة عامة), lake (بحيرة), boat (قارب), grass (عشب), hungry (جائع)

## 3. Grammar & Language Focus:
- **Target Structure:** Writing an informal postcard: address format, salutation (Dear...), past simple narrative, and sign-off (Love, Amna).

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 1: Revision A postcard from London Page 4 postcard (بطاقة بريدية), park (حديقة عامة), lake (بحيرة), boat (قارب), grass (عشب), hungry (جائع)', 4);


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part1_id, 'Unit 2: Describing; Making plans', 'Describing physical appearance (height, weight, hair, eyes, clothes), opposites, animal descriptions, telling the time, arranging meetings, future plans with ''going to'', and the adventure story of the snake.', 2, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'What do they look like?', 'Learn and master ''What do they look like?'', understand key vocabulary (tall (طويل), short (قصير), slim (نحيف), dark hair (شعر داكن), brown eyes (عيون بنية), weigh (يزن), metre (متر)), and practice target grammar (Describing physical appearance: ''He is tall/short/slim. He has got short dark hair and brown eyes. He is wearing...'').', '# Unit 2: Describing; Making plans: What do they look like?
*(Pupil''s Book Page 5)*

## 1. Textbook Passage & Dialogue:
```text
5
2.1 - 2.3  Read. talk and write.  WB Pages18 and 19
What do they look like?
He is tall and slim. 
He is 1 metre 87 
centimetres tall and 
weighs 79 kilos.
He has gpt short
dark hair. His eyes 
are brown. He is 
wearing a blue shirt, 
black  trousers and 
white shoes.
short and slim
1 metre 49
40 kilos
tall and a bit fat
1  metre  88
90 kilos
long fair hair
1 metre 50
46 kilos
1
2
3
How tall is he/she?
How much does he/she weigh? 
What colour is his/her hair?
Is his/her hair long or short? 
What colour are his/her eyes? 
What is he/she wearing?
what do you look like?
Unit 2
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** tall (طويل), short (قصير), slim (نحيف), dark hair (شعر داكن), brown eyes (عيون بنية), weigh (يزن), metre (متر)

## 3. Grammar & Language Focus:
- **Target Structure:** Describing physical appearance: ''He is tall/short/slim. He has got short dark hair and brown eyes. He is wearing...''

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'tall (طويل), short (قصير), slim (نحيف), dark hair (شعر داكن), brown eyes (عيون بنية), weigh (يزن), metre (متر)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Describing physical appearance: ''He is tall/short/slim. He has got short dark hair and brown eyes. He is wearing...''', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Asking about physical appearance', 'Which question asks about someone''s physical appearance?', 'What does he / she look like?', '''What does he look like?'' asks for a physical description, whereas ''What is he like?'' asks about personality.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'To ask about someone''s weight in English, we say:', '["How much does he weigh?", "How many weight is he?", "How long does he weigh?", "What is his tall?"]'::jsonb, '"How much does he weigh?"'::jsonb, '''How much does he weigh?'' is the correct question pattern for weight.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 2: Describing; Making plans: What do they look like?
*(Pupil''s Book Page 5)*

## 1. Textbook Passage & Dialogue:
```text
5
2.1 - 2.3  Read. talk and write.  WB Pages18 and 19
What do they look like?
He is tall and slim. 
He is 1 metre 87 
centimetres tall and 
weighs 79 kilos.
He has gpt short
dark hair. His eyes 
are brown. He is 
wearing a blue shirt, 
black  trousers and 
white shoes.
short and slim
1 metre 49
40 kilos
tall and a bit fat
1  metre  88
90 kilos
long fair hair
1 metre 50
46 kilos
1
2
3
How tall is he/she?
How much does he/she weigh? 
What colour is his/her hair?
Is his/her hair long or short? 
What colour are his/her eyes? 
What is he/she wearing?
what do you look like?
Unit 2
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** tall (طويل), short (قصير), slim (نحيف), dark hair (شعر داكن), brown eyes (عيون بنية), weigh (يزن), metre (متر)

## 3. Grammar & Language Focus:
- **Target Structure:** Describing physical appearance: ''He is tall/short/slim. He has got short dark hair and brown eyes. He is wearing...''

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 2: Describing; Making plans What do they look like? Page 5 tall (طويل), short (قصير), slim (نحيف), dark hair (شعر داكن), brown eyes (عيون بنية), weigh (يزن), metre (متر)', 5);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Opposites', 'Learn and master ''Opposites'', understand key vocabulary (opposites (أضداد), fat (سمين), slow (بطيء), expensive (غالٍ), cheap (رخيص), heavy (ثقيل), light (خفيف)), and practice target grammar (Antonyms and adjectives of size, speed, age, and quality (tall x short, fat x slim, young x old, fast x slow, cheap x expensive).).', '# Unit 2: Describing; Making plans: Opposites
*(Pupil''s Book Page 6)*

## 1. Textbook Passage & Dialogue:
```text
6
2.4    look. read and talk .    WB Page 20
Opposites
Tom has got a bad memory. 
He forgets everything
John is untidy, so he is bad 
at ﬁnding things.
Simon is hard-working. He 
is also very helpful.
John is lazy. He is not very 
good at games.
Jim is polite and friendly.
Simon has got a good memory. 
He remembers everything.
Jim is tidy. He puts things in 
the right places.
Tom is rude. He does not 
think of other people.
1
3
4
5
6
7
8
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** opposites (أضداد), fat (سمين), slow (بطيء), expensive (غالٍ), cheap (رخيص), heavy (ثقيل), light (خفيف)

## 3. Grammar & Language Focus:
- **Target Structure:** Antonyms and adjectives of size, speed, age, and quality (tall x short, fat x slim, young x old, fast x slow, cheap x expensive).

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'opposites (أضداد), fat (سمين), slow (بطيء), expensive (غالٍ), cheap (رخيص), heavy (ثقيل), light (خفيف)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Antonyms and adjectives of size, speed, age, and quality (tall x short, fat x slim, young x old, fast x slow, cheap x expensive).', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Identifying adjective opposites', 'What is the opposite of the adjective ''expensive''?', 'cheap', 'Expensive means costing a lot of money; cheap means costing little money.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'The opposite of ''fast'' is:', '["slow", "slim", "high", "short"]'::jsonb, '"slow"'::jsonb, 'Slow is the exact antonym of fast.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 2: Describing; Making plans: Opposites
*(Pupil''s Book Page 6)*

## 1. Textbook Passage & Dialogue:
```text
6
2.4    look. read and talk .    WB Page 20
Opposites
Tom has got a bad memory. 
He forgets everything
John is untidy, so he is bad 
at ﬁnding things.
Simon is hard-working. He 
is also very helpful.
John is lazy. He is not very 
good at games.
Jim is polite and friendly.
Simon has got a good memory. 
He remembers everything.
Jim is tidy. He puts things in 
the right places.
Tom is rude. He does not 
think of other people.
1
3
4
5
6
7
8
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** opposites (أضداد), fat (سمين), slow (بطيء), expensive (غالٍ), cheap (رخيص), heavy (ثقيل), light (خفيف)

## 3. Grammar & Language Focus:
- **Target Structure:** Antonyms and adjectives of size, speed, age, and quality (tall x short, fat x slim, young x old, fast x slow, cheap x expensive).

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 2: Describing; Making plans Opposites Page 6 opposites (أضداد), fat (سمين), slow (بطيء), expensive (غالٍ), cheap (رخيص), heavy (ثقيل), light (خفيف)', 6);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Describing people', 'Learn and master ''Describing people'', understand key vocabulary (curly hair (شعر مجعد), straight hair (شعر أملس), fair hair (شعر أشقر), glasses (نظارات), beard (لحية), moustache (شارب)), and practice target grammar (Compound descriptions: age + build + hair + clothing; using adjectives in correct order.).', '# Unit 2: Describing; Making plans: Describing people
*(Pupil''s Book Page 7)*

## 1. Textbook Passage & Dialogue:
```text
7
Describing people


		











 ­















­







2.5  Read and write.  WB Page  21
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** curly hair (شعر مجعد), straight hair (شعر أملس), fair hair (شعر أشقر), glasses (نظارات), beard (لحية), moustache (شارب)

## 3. Grammar & Language Focus:
- **Target Structure:** Compound descriptions: age + build + hair + clothing; using adjectives in correct order.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'curly hair (شعر مجعد), straight hair (شعر أملس), fair hair (شعر أشقر), glasses (نظارات), beard (لحية), moustache (شارب)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Compound descriptions: age + build + hair + clothing; using adjectives in correct order.', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Describing facial features', 'How do you describe a man with hair above his lip and on his chin?', 'He has got a moustache and a beard.', 'Moustache is facial hair above the lip; beard is on the chin and cheeks.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Someone who has hair with tight curves is described as having:', '["curly hair", "straight hair", "bald head", "flat hair"]'::jsonb, '"curly hair"'::jsonb, 'Curly hair is the opposite of straight hair.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 2: Describing; Making plans: Describing people
*(Pupil''s Book Page 7)*

## 1. Textbook Passage & Dialogue:
```text
7
Describing people


		











 ­















­







2.5  Read and write.  WB Page  21
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** curly hair (شعر مجعد), straight hair (شعر أملس), fair hair (شعر أشقر), glasses (نظارات), beard (لحية), moustache (شارب)

## 3. Grammar & Language Focus:
- **Target Structure:** Compound descriptions: age + build + hair + clothing; using adjectives in correct order.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 2: Describing; Making plans Describing people Page 7 curly hair (شعر مجعد), straight hair (شعر أملس), fair hair (شعر أشقر), glasses (نظارات), beard (لحية), moustache (شارب)', 7);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Describing animals', 'Learn and master ''Describing animals'', understand key vocabulary (leopard (فهد), camel (جمل), goat (ماعز), horns (قرون), tail (ذيل), spots (بقع), fur (فرو)), and practice target grammar (Comparative sentences describing animal features, habitats, speed, and size.).', '# Unit 2: Describing; Making plans: Describing animals
*(Pupil''s Book Page 8)*

## 1. Textbook Passage & Dialogue:
```text
8
trunk
1
2
3
4
5
6
tusks
horns
elephant
giraﬀe
 tiger
monkey
grass
leaves
nuts
fruit
lion
 camel
hump
mane
trunk
neck
Which animal is this?
This animal is not very big. It is 
brown in colour and it hos got 
a long  tail. It eats fruit and nuts.
Which animals eat these things?
Describing animals
dark brown
light brown
colours
2.6  Learn the words.  Talk about the pictures.
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** leopard (فهد), camel (جمل), goat (ماعز), horns (قرون), tail (ذيل), spots (بقع), fur (فرو)

## 3. Grammar & Language Focus:
- **Target Structure:** Comparative sentences describing animal features, habitats, speed, and size.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 4, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'leopard (فهد), camel (جمل), goat (ماعز), horns (قرون), tail (ذيل), spots (بقع), fur (فرو)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Comparative sentences describing animal features, habitats, speed, and size.', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Describing an animal''s features', 'Describe a cheetah/leopard using its coat pattern.', 'It has yellow fur with black spots.', 'Spots describe the distinctive dot markings on leopards and cheetahs.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Which animal is famous as ''the ship of the desert'' in the Arabian Peninsula?', '["The camel", "The lion", "The leopard", "The zebra"]'::jsonb, '"The camel"'::jsonb, 'The camel is adapted to desert survival and transportation.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 2: Describing; Making plans: Describing animals
*(Pupil''s Book Page 8)*

## 1. Textbook Passage & Dialogue:
```text
8
trunk
1
2
3
4
5
6
tusks
horns
elephant
giraﬀe
 tiger
monkey
grass
leaves
nuts
fruit
lion
 camel
hump
mane
trunk
neck
Which animal is this?
This animal is not very big. It is 
brown in colour and it hos got 
a long  tail. It eats fruit and nuts.
Which animals eat these things?
Describing animals
dark brown
light brown
colours
2.6  Learn the words.  Talk about the pictures.
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** leopard (فهد), camel (جمل), goat (ماعز), horns (قرون), tail (ذيل), spots (بقع), fur (فرو)

## 3. Grammar & Language Focus:
- **Target Structure:** Comparative sentences describing animal features, habitats, speed, and size.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 2: Describing; Making plans Describing animals Page 8 leopard (فهد), camel (جمل), goat (ماعز), horns (قرون), tail (ذيل), spots (بقع), fur (فرو)', 8);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'What''s the time?', 'Learn and master ''What''s the time?'', understand key vocabulary (quarter past (وربع), half past (ونصف), quarter to (إلا ربع), o''clock (تماماً), minutes (دقائق)), and practice target grammar (Telling the time: o''clock, quarter past, half past, quarter to; digital vs analogue time.).', '# Unit 2: Describing; Making plans: What''s the time?
*(Pupil''s Book Page 9)*

## 1. Textbook Passage & Dialogue:
```text
9
1
2
3
4
5
6
7
8
10
11
12
9
1
2
3
4
5
6
7
8
10
11
12
9
1
2
3
4
5
6
7
8
10
11
12
9
1
2
3
4
5
6
7
8
10
11
12
9
1
2
3
4
5
6
7
8
10
11
12
9
1
2
3
4
5
6
7
8
10
11
12
9
1
2
3
4
5
6
7
8
10
11
12
9
1
2
3
4
5
6
7
8
10
11
12
9
1
2
3
4
5
6
7
8
10
11
12
9
1
2
3
4
5
6
7
8
10
11
12
9
1
2
3
4
5
6
7
8
10
11
12
9
1
2
3
4
5
6
7
8
10
11
12
9
1
2
3
4
5
6
7
8
10
11
12
9
ﬁve
ﬁve
ten
ten
half
quarter
quarter
twenty
twenty
twenty-ﬁve
twenty-ﬁve
to
3
past
What''s the time?
There are sixty 
seconds in a 
minute.
There are sixty 
minutes in an 
hour.
There are thirty 
minutes in half an 
hour.
How many minutes are 
there in a quarter hour?
What time does school ﬁnish?
Read these two ways of telling the time.
Say these times in two ways.
It''s quarter 
paﬆ twelve.
or
It''s twelve
ﬁfteen.
It''s half paﬆ
twelve.
or
It''s twelve
thirty.
It''s quarter to
one.
or
It''s twelve forty-
ﬁve.
It''s twenty-two
minutes paﬆ one.
or
It''s one twenty-
two.
2.7   look. read and talk. WB Page 22
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** quarter past (وربع), half past (ونصف), quarter to (إلا ربع), o''clock (تماماً), minutes (دقائق)

## 3. Grammar & Language Focus:
- **Target Structure:** Telling the time: o''clock, quarter past, half past, quarter to; digital vs analogue time.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 5, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'quarter past (وربع), half past (ونصف), quarter to (إلا ربع), o''clock (تماماً), minutes (دقائق)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Telling the time: o''clock, quarter past, half past, quarter to; digital vs analogue time.', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Reading 7:15 in English', 'How do you express 7:15 in traditional English time?', 'It''s quarter past seven.', '15 minutes after the hour is called ''quarter past''.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', '3:30 is expressed in words as:', '["half past three", "quarter to three", "three o''clock", "quarter past three"]'::jsonb, '"half past three"'::jsonb, 'Half past three means 30 minutes past 3.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 2: Describing; Making plans: What''s the time?
*(Pupil''s Book Page 9)*

## 1. Textbook Passage & Dialogue:
```text
9
1
2
3
4
5
6
7
8
10
11
12
9
1
2
3
4
5
6
7
8
10
11
12
9
1
2
3
4
5
6
7
8
10
11
12
9
1
2
3
4
5
6
7
8
10
11
12
9
1
2
3
4
5
6
7
8
10
11
12
9
1
2
3
4
5
6
7
8
10
11
12
9
1
2
3
4
5
6
7
8
10
11
12
9
1
2
3
4
5
6
7
8
10
11
12
9
1
2
3
4
5
6
7
8
10
11
12
9
1
2
3
4
5
6
7
8
10
11
12
9
1
2
3
4
5
6
7
8
10
11
12
9
1
2
3
4
5
6
7
8
10
11
12
9
1
2
3
4
5
6
7
8
10
11
12
9
ﬁve
ﬁve
ten
ten
half
quarter
quarter
twenty
twenty
twenty-ﬁve
twenty-ﬁve
to
3
past
What''s the time?
There are sixty 
seconds in a 
minute.
There are sixty 
minutes in an 
hour.
There are thirty 
minutes in half an 
hour.
How many minutes are 
there in a quarter hour?
What time does school ﬁnish?
Read these two ways of telling the time.
Say these times in two ways.
It''s quarter 
paﬆ twelve.
or
It''s twelve
ﬁfteen.
It''s half paﬆ
twelve.
or
It''s twelve
thirty.
It''s quarter to
one.
or
It''s twelve forty-
ﬁve.
It''s twenty-two
minutes paﬆ one.
or
It''s one twenty-
two.
2.7   look. read and talk. WB Page 22
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** quarter past (وربع), half past (ونصف), quarter to (إلا ربع), o''clock (تماماً), minutes (دقائق)

## 3. Grammar & Language Focus:
- **Target Structure:** Telling the time: o''clock, quarter past, half past, quarter to; digital vs analogue time.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 2: Describing; Making plans What''s the time? Page 9 quarter past (وربع), half past (ونصف), quarter to (إلا ربع), o''clock (تماماً), minutes (دقائق)', 9);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Arranging to meet someone', 'Learn and master ''Arranging to meet someone'', understand key vocabulary (arrange (يرتب), appointment (موعد), meet (يقابل), busy (مشغول), free (متفرغ), library (مكتبة)), and practice target grammar (Dialogue for scheduling meetings: ''Can you meet me at...? Let''s meet at... That sounds great / I''m afraid I can''t.'').', '# Unit 2: Describing; Making plans: Arranging to meet someone
*(Pupil''s Book Page 10)*

## 1. Textbook Passage & Dialogue:
```text
10
600 - Help Dad.
Meet Rashid later in the evening.
Football at 5.15
7.45 -Look at Rashid''s motor-bike.
5.00 - Work in the garden.
7.00 - Friends coming.
Visit Khalid in the hospital after 
school.
6.30 - Get photos from the shop 
study for exam.
Eexam.
5.10 -  Driving  lesson.
6.30 - Hospital.
8.00 - Watch football match on TV.
Morning - Pray at the mosque.
Afternoon - Family picnic  in the 
mountains.
sat.
Sun.
Mon.
Tue.
Wed.
Thur.
Fri.
I''m playing football 
at quarter paﬆ 
ﬁve.Then I''m ...
Arranging to meet someone
    Ali:  Would you like to come to my house next 
week, Fuad?
Fuad:  Yes,I''d love to.When?
    Ali:  Can you come on Saturday?
Fuad:  Let me look in my diary. Sorry, Ican''t come 
on Saturday.
    Ali:   What are you doing on Saturday?
Fuad:  I''m helping Dad at six o''clock.Then I''m 
meeting Rashid later in the
            evening.
     Ali:  What are you doing on Sunday?
2.8   
  Read and talk.  WB Pages 23 and 24
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** arrange (يرتب), appointment (موعد), meet (يقابل), busy (مشغول), free (متفرغ), library (مكتبة)

## 3. Grammar & Language Focus:
- **Target Structure:** Dialogue for scheduling meetings: ''Can you meet me at...? Let''s meet at... That sounds great / I''m afraid I can''t.''

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 6, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'arrange (يرتب), appointment (موعد), meet (يقابل), busy (مشغول), free (متفرغ), library (مكتبة)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Dialogue for scheduling meetings: ''Can you meet me at...? Let''s meet at... That sounds great / I''m afraid I can''t.''', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Polite dialogue for meeting up', 'How do you propose a meeting time politely to a friend?', 'How about meeting at four o''clock outside the library?', 'Proposing a specific place and time facilitates clear scheduling.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'To accept a meeting invitation enthusiastically, you can reply:', '["That sounds great!", "I don''t care.", "Never mind.", "I disagree."]'::jsonb, '"That sounds great!"'::jsonb, '''That sounds great!'' expresses polite agreement to an invitation.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 2: Describing; Making plans: Arranging to meet someone
*(Pupil''s Book Page 10)*

## 1. Textbook Passage & Dialogue:
```text
10
600 - Help Dad.
Meet Rashid later in the evening.
Football at 5.15
7.45 -Look at Rashid''s motor-bike.
5.00 - Work in the garden.
7.00 - Friends coming.
Visit Khalid in the hospital after 
school.
6.30 - Get photos from the shop 
study for exam.
Eexam.
5.10 -  Driving  lesson.
6.30 - Hospital.
8.00 - Watch football match on TV.
Morning - Pray at the mosque.
Afternoon - Family picnic  in the 
mountains.
sat.
Sun.
Mon.
Tue.
Wed.
Thur.
Fri.
I''m playing football 
at quarter paﬆ 
ﬁve.Then I''m ...
Arranging to meet someone
    Ali:  Would you like to come to my house next 
week, Fuad?
Fuad:  Yes,I''d love to.When?
    Ali:  Can you come on Saturday?
Fuad:  Let me look in my diary. Sorry, Ican''t come 
on Saturday.
    Ali:   What are you doing on Saturday?
Fuad:  I''m helping Dad at six o''clock.Then I''m 
meeting Rashid later in the
            evening.
     Ali:  What are you doing on Sunday?
2.8   
  Read and talk.  WB Pages 23 and 24
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** arrange (يرتب), appointment (موعد), meet (يقابل), busy (مشغول), free (متفرغ), library (مكتبة)

## 3. Grammar & Language Focus:
- **Target Structure:** Dialogue for scheduling meetings: ''Can you meet me at...? Let''s meet at... That sounds great / I''m afraid I can''t.''

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 2: Describing; Making plans Arranging to meet someone Page 10 arrange (يرتب), appointment (موعد), meet (يقابل), busy (مشغول), free (متفرغ), library (مكتبة)', 10);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Things to do', 'Learn and master ''Things to do'', understand key vocabulary (activities (أنشطة), football match (مباراة كرة قدم), museum (متحف), shopping centre (مركز تسوق), fun (مرح)), and practice target grammar (Talking about leisure activities and schedules using present continuous and infinitive of purpose.).', '# Unit 2: Describing; Making plans: Things to do
*(Pupil''s Book Page 11)*

## 1. Textbook Passage & Dialogue:
```text
11
Things to do
This room in Tom''s house is very untidy.
His parents are coming home soon.
What has Tom got to do?
Can you come out and play football?
No. I can''t.
Why not?
Because I''ve  got to wash the dishes.
Bill:
Tom:
Bill:
Tom:
. . . mend a chair.
. . . tidy the room.
. . . put some pictures up.
. . . take  some poﬆers down.
. . . water the plants.
. . . put  my clothes away.
2.10   look, read and talk.   WB Pages 26 and 27
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** activities (أنشطة), football match (مباراة كرة قدم), museum (متحف), shopping centre (مركز تسوق), fun (مرح)

## 3. Grammar & Language Focus:
- **Target Structure:** Talking about leisure activities and schedules using present continuous and infinitive of purpose.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 7, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'activities (أنشطة), football match (مباراة كرة قدم), museum (متحف), shopping centre (مركز تسوق), fun (مرح)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Talking about leisure activities and schedules using present continuous and infinitive of purpose.', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Expressing purpose with ''to + verb''', 'Complete: ''Tariq went to the sports club ________ football.''', 'to play', '''To + infinitive'' explains the purpose of an action.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'We go to the national museum in order to:', '["see historical treasures and antiquities", "buy fresh vegetables", "play swimming games", "repair cars"]'::jsonb, '"see historical treasures and antiquities"'::jsonb, 'Museums preserve and display historical artifacts and heritage.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 2: Describing; Making plans: Things to do
*(Pupil''s Book Page 11)*

## 1. Textbook Passage & Dialogue:
```text
11
Things to do
This room in Tom''s house is very untidy.
His parents are coming home soon.
What has Tom got to do?
Can you come out and play football?
No. I can''t.
Why not?
Because I''ve  got to wash the dishes.
Bill:
Tom:
Bill:
Tom:
. . . mend a chair.
. . . tidy the room.
. . . put some pictures up.
. . . take  some poﬆers down.
. . . water the plants.
. . . put  my clothes away.
2.10   look, read and talk.   WB Pages 26 and 27
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** activities (أنشطة), football match (مباراة كرة قدم), museum (متحف), shopping centre (مركز تسوق), fun (مرح)

## 3. Grammar & Language Focus:
- **Target Structure:** Talking about leisure activities and schedules using present continuous and infinitive of purpose.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 2: Describing; Making plans Things to do Page 11 activities (أنشطة), football match (مباراة كرة قدم), museum (متحف), shopping centre (مركز تسوق), fun (مرح)', 11);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Planning a garden', 'Learn and master ''Planning a garden'', understand key vocabulary (garden (حديقة), plant flowers (يزرع أزهاراً), vegetables (خضروات), seeds (بذور), water (يسقي), dig (يحفر)), and practice target grammar (Future intentions with ''going to + verb''; sequencing words (First, Next, Then, After that, Finally).).', '# Unit 2: Describing; Making plans: Planning a garden
*(Pupil''s Book Page 12)*

## 1. Textbook Passage & Dialogue:
```text
12
What to do
1  First, dig the soil to break it up.You can 
do this with a spade or a fork. This is 
hard work!
2  Next, give the soil some food to make 
your plants grow well. You can buy artiﬁ-
cial fertilizer; or maybe you can get natu-
ral fertilizer from a farm. It is called 
manure. You can dig the fertilizer into
the soil, or put it on top.
3  Now you can plant your 
seeds. Give them plenty 
of water, but use a water-
ing can. A hose will wash 
the seeds away.
4  When the young plants 
appear, they need a lot 
of water. Water them in
the evening when the sun is not very hot.
5  Weeds will also grow in your garden and 
they will kill your plants. Use a hoe to 
get rid of weeds.
Planning a garden
What do they need?
What are they going to do ﬁrst?
The tools 
you need
Gardening
Aisha and her friends wanted to 
have a garden. Aisha''s father 
gave them this piece of land. The
girls are going to grow vegetables 
and ﬂowers. First, they are going
to read about gardening.
2.11  2.12   Read and talk.    WB Pages 27 and 29
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** garden (حديقة), plant flowers (يزرع أزهاراً), vegetables (خضروات), seeds (بذور), water (يسقي), dig (يحفر)

## 3. Grammar & Language Focus:
- **Target Structure:** Future intentions with ''going to + verb''; sequencing words (First, Next, Then, After that, Finally).

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 8, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'garden (حديقة), plant flowers (يزرع أزهاراً), vegetables (خضروات), seeds (بذور), water (يسقي), dig (يحفر)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Future intentions with ''going to + verb''; sequencing words (First, Next, Then, After that, Finally).', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Using ''going to'' for future plans', 'Say that you intend to plant tomatoes tomorrow.', 'I am going to plant tomatoes tomorrow.', '''Be going to + base verb'' is used for pre-decided plans and intentions.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'They ________ going to plant roses in their school garden next week.', '["are", "is", "am", "was"]'::jsonb, '"are"'::jsonb, '''They'' takes the plural auxiliary ''are'' in the ''going to'' future structure.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 2: Describing; Making plans: Planning a garden
*(Pupil''s Book Page 12)*

## 1. Textbook Passage & Dialogue:
```text
12
What to do
1  First, dig the soil to break it up.You can 
do this with a spade or a fork. This is 
hard work!
2  Next, give the soil some food to make 
your plants grow well. You can buy artiﬁ-
cial fertilizer; or maybe you can get natu-
ral fertilizer from a farm. It is called 
manure. You can dig the fertilizer into
the soil, or put it on top.
3  Now you can plant your 
seeds. Give them plenty 
of water, but use a water-
ing can. A hose will wash 
the seeds away.
4  When the young plants 
appear, they need a lot 
of water. Water them in
the evening when the sun is not very hot.
5  Weeds will also grow in your garden and 
they will kill your plants. Use a hoe to 
get rid of weeds.
Planning a garden
What do they need?
What are they going to do ﬁrst?
The tools 
you need
Gardening
Aisha and her friends wanted to 
have a garden. Aisha''s father 
gave them this piece of land. The
girls are going to grow vegetables 
and ﬂowers. First, they are going
to read about gardening.
2.11  2.12   Read and talk.    WB Pages 27 and 29
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** garden (حديقة), plant flowers (يزرع أزهاراً), vegetables (خضروات), seeds (بذور), water (يسقي), dig (يحفر)

## 3. Grammar & Language Focus:
- **Target Structure:** Future intentions with ''going to + verb''; sequencing words (First, Next, Then, After that, Finally).

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 2: Describing; Making plans Planning a garden Page 12 garden (حديقة), plant flowers (يزرع أزهاراً), vegetables (خضروات), seeds (بذور), water (يسقي), dig (يحفر)', 12);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'What are they going to be?', 'Learn and master ''What are they going to be?'', understand key vocabulary (career (مهنة/مسار وظيفي), engineer (مهندس), pilot (طيار), journalist (صحفي), mechanic (ميكانيكي), architect (معماري)), and practice target grammar (Future career aspirations: ''What are you going to be? I am going to be an engineer / a pilot / a doctor.'').', '# Unit 2: Describing; Making plans: What are they going to be?
*(Pupil''s Book Page 13)*

## 1. Textbook Passage & Dialogue:
```text
13
What are they going to be?
Hassan is seventeen. His favourite school 
subject is history because he is interested in 
Yemen''s past. He also loves animals. Every 
Friday he goes walking in the mountains. He 
takes photographs of birds and animals. He 
has a lot of photographs of foxes and hares, 
but he has only one of a gazelle. He saw it in 
the Hijaz. His favourite animal is the ibex, but 
he does not think that there are any ibex left in Yemen. 
Hassan wants to study animals. He also wants to bring the 
ibex back to the mountains of Yemen.
Laila is eighteen. Her favourite 
school subjects are physics and
chemistry. She is interested in
helping people. She is very kind 
and friendly. On Fridays, she visits 
a hospital. Some patients have no 
visitors. Laila takes ﬂowers to 
these patients and she sits and 
talks with them. Laila is going to 
work in a hospital, but ﬁrst she has
to go to university.
fox
hare
gazelle
ibex
secretary.
police woman.
doctor.
zoologist.  
farmer.
pilot.
Hassan is going to be a
Laila is going to be a
2.13   Read and write.  WB Pages 29 and 30
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** career (مهنة/مسار وظيفي), engineer (مهندس), pilot (طيار), journalist (صحفي), mechanic (ميكانيكي), architect (معماري)

## 3. Grammar & Language Focus:
- **Target Structure:** Future career aspirations: ''What are you going to be? I am going to be an engineer / a pilot / a doctor.''

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 9, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'career (مهنة/مسار وظيفي), engineer (مهندس), pilot (طيار), journalist (صحفي), mechanic (ميكانيكي), architect (معماري)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Future career aspirations: ''What are you going to be? I am going to be an engineer / a pilot / a doctor.''', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Expressing future career ambition', 'How does someone express their dream of flying planes in the future?', 'I am going to be a pilot.', '''A pilot'' is the professional title for someone who flies aircraft.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'A person who designs buildings and houses is an:', '["architect", "carpenter", "baker", "electrician"]'::jsonb, '"architect"'::jsonb, 'An architect designs buildings and structural plans.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 2: Describing; Making plans: What are they going to be?
*(Pupil''s Book Page 13)*

## 1. Textbook Passage & Dialogue:
```text
13
What are they going to be?
Hassan is seventeen. His favourite school 
subject is history because he is interested in 
Yemen''s past. He also loves animals. Every 
Friday he goes walking in the mountains. He 
takes photographs of birds and animals. He 
has a lot of photographs of foxes and hares, 
but he has only one of a gazelle. He saw it in 
the Hijaz. His favourite animal is the ibex, but 
he does not think that there are any ibex left in Yemen. 
Hassan wants to study animals. He also wants to bring the 
ibex back to the mountains of Yemen.
Laila is eighteen. Her favourite 
school subjects are physics and
chemistry. She is interested in
helping people. She is very kind 
and friendly. On Fridays, she visits 
a hospital. Some patients have no 
visitors. Laila takes ﬂowers to 
these patients and she sits and 
talks with them. Laila is going to 
work in a hospital, but ﬁrst she has
to go to university.
fox
hare
gazelle
ibex
secretary.
police woman.
doctor.
zoologist.  
farmer.
pilot.
Hassan is going to be a
Laila is going to be a
2.13   Read and write.  WB Pages 29 and 30
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** career (مهنة/مسار وظيفي), engineer (مهندس), pilot (طيار), journalist (صحفي), mechanic (ميكانيكي), architect (معماري)

## 3. Grammar & Language Focus:
- **Target Structure:** Future career aspirations: ''What are you going to be? I am going to be an engineer / a pilot / a doctor.''

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 2: Describing; Making plans What are they going to be? Page 13 career (مهنة/مسار وظيفي), engineer (مهندس), pilot (طيار), journalist (صحفي), mechanic (ميكانيكي), architect (معماري)', 13);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'The snake - episode 1', 'Learn and master ''The snake - episode 1'', understand key vocabulary (snake (ثعبان/أفعى), dangerous (خطير), path (ممر/طريق), scream (يصرخ), stick (عصا), bite (يلدغ/يعض)), and practice target grammar (Narrative past continuous vs past simple: ''While they were walking, they saw a dangerous snake.'').', '# Unit 2: Describing; Making plans: The snake - episode 1
*(Pupil''s Book Page 14)*

## 1. Textbook Passage & Dialogue:
```text
Hassan shook his young broth-
er.''Get up, Khalid,'' he said. ''It''s 
quarter past seven.''
''Go away. ''It''s too early to get 
up,’ said Khalid.
''OK. I''ll see you when I get 
back,'' said Hassan. I''m going to 
look for a black stork.''
Khalid sat up. ''Can I come?'' 
he shouted.
''Yes, you can. I''m going to 
make some sandwiches,'' 
Hassan replied.
Half an hour later, the two 
boys left the house. Hassan 
was carrying his camera. His 
brother was carrying a plastic 
bag with food and water in it.
''What does a black stork look 
like?'' asked Khalid.
''It''s a big, beautiful bird,'' said 
Hassan. ''It lives in Africa for 
half the year and it lives here for 
the other half.''
''Is it here now?'' Khalid asked.
''I don''t know,'' Hassan replied. 
''We''ll see.''
''Hassan. it''s half past ten,'' 
said Khalid.
''I know,'' replied Hassan .''So 
what?''
''I''m tired and hot. I''m hungry 
and thirsty too,'' replied Khalid.
''All right,'' said Hassan, smiling. 
''We''ll stop here for a little bit.''
They sat down next to a rock.
Hassan handed his brother a 
sandwich.
Khalid bit into it.
''It''s beautiful here,'' said Khalid.
''Yes, it is,'' replied Hassan. ''The 
mountains are wonderful.'' Suddenly, 
he put his hand on Khalid''s arm. 
''Look!'' he whispered.
Khalid looked up.
''It''s a falcon.'' said Hassan 
quietly. ''Now, watch.''
The falcon suddenly fell out of 
the sky like a stone. A few 
seconds later. it was up and 
ﬂying again. It was carrying 
something.
''It looks like a hare,'' said Hassan.
''There are lots of hares in the 
mountains. That''s its lunch.''
''Hare for lunch - that''s better. 
than a cheese and tomato sand-
wich,'' said Khalid.
The snake
2.14  2.15   Read and answer.  WB Pages 31 and 33
14
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** snake (ثعبان/أفعى), dangerous (خطير), path (ممر/طريق), scream (يصرخ), stick (عصا), bite (يلدغ/يعض)

## 3. Grammar & Language Focus:
- **Target Structure:** Narrative past continuous vs past simple: ''While they were walking, they saw a dangerous snake.''

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 10, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'snake (ثعبان/أفعى), dangerous (خطير), path (ممر/طريق), scream (يصرخ), stick (عصا), bite (يلدغ/يعض)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Narrative past continuous vs past simple: ''While they were walking, they saw a dangerous snake.''', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Past Continuous with ''While''', 'Combine using While: ''Tom was walking on the path. He saw a snake.''', 'While Tom was walking on the path, he saw a snake.', '''While'' is followed by past continuous for the ongoing background action interrupted by a past simple event.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'While the boys ________ through the woods, they heard a strange noise.', '["were walking", "walk", "are walking", "walks"]'::jsonb, '"were walking"'::jsonb, 'The ongoing past action requires the past continuous ''were walking''.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 2: Describing; Making plans: The snake - episode 1
*(Pupil''s Book Page 14)*

## 1. Textbook Passage & Dialogue:
```text
Hassan shook his young broth-
er.''Get up, Khalid,'' he said. ''It''s 
quarter past seven.''
''Go away. ''It''s too early to get 
up,’ said Khalid.
''OK. I''ll see you when I get 
back,'' said Hassan. I''m going to 
look for a black stork.''
Khalid sat up. ''Can I come?'' 
he shouted.
''Yes, you can. I''m going to 
make some sandwiches,'' 
Hassan replied.
Half an hour later, the two 
boys left the house. Hassan 
was carrying his camera. His 
brother was carrying a plastic 
bag with food and water in it.
''What does a black stork look 
like?'' asked Khalid.
''It''s a big, beautiful bird,'' said 
Hassan. ''It lives in Africa for 
half the year and it lives here for 
the other half.''
''Is it here now?'' Khalid asked.
''I don''t know,'' Hassan replied. 
''We''ll see.''
''Hassan. it''s half past ten,'' 
said Khalid.
''I know,'' replied Hassan .''So 
what?''
''I''m tired and hot. I''m hungry 
and thirsty too,'' replied Khalid.
''All right,'' said Hassan, smiling. 
''We''ll stop here for a little bit.''
They sat down next to a rock.
Hassan handed his brother a 
sandwich.
Khalid bit into it.
''It''s beautiful here,'' said Khalid.
''Yes, it is,'' replied Hassan. ''The 
mountains are wonderful.'' Suddenly, 
he put his hand on Khalid''s arm. 
''Look!'' he whispered.
Khalid looked up.
''It''s a falcon.'' said Hassan 
quietly. ''Now, watch.''
The falcon suddenly fell out of 
the sky like a stone. A few 
seconds later. it was up and 
ﬂying again. It was carrying 
something.
''It looks like a hare,'' said Hassan.
''There are lots of hares in the 
mountains. That''s its lunch.''
''Hare for lunch - that''s better. 
than a cheese and tomato sand-
wich,'' said Khalid.
The snake
2.14  2.15   Read and answer.  WB Pages 31 and 33
14
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** snake (ثعبان/أفعى), dangerous (خطير), path (ممر/طريق), scream (يصرخ), stick (عصا), bite (يلدغ/يعض)

## 3. Grammar & Language Focus:
- **Target Structure:** Narrative past continuous vs past simple: ''While they were walking, they saw a dangerous snake.''

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 2: Describing; Making plans The snake - episode 1 Page 14 snake (ثعبان/أفعى), dangerous (خطير), path (ممر/طريق), scream (يصرخ), stick (عصا), bite (يلدغ/يعض)', 14);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Language review 1', 'Learn and master ''Language review 1'', understand key vocabulary (review (مراجعة), adjectives (صفات), tense (زمن), summary (ملخص), practice (تدريب)), and practice target grammar (Consolidation of Unit 2: descriptive adjectives, opposites, telling time, ''going to'' future plans, and past narrative tenses.).', '# Unit 2: Describing; Making plans: Language review 1
*(Pupil''s Book Page 15)*

## 1. Textbook Passage & Dialogue:
```text
15
What
doing
are
is
on Friday?
tonight?
tomorrow?
you
Tom
Amna
am
is
cousins.
mother.
homework.
visiting
helping
doing
I
He
She
my
his
her
What are
is
you/we/they
he/ she
going to be?
a teacher.
teachers.
going
to be
I
He/She
We/They
am
is
are
Language review I
Talking about things arranged for a future  time - present  
continuous tense
Look!
Look!
Look!
Nothing. Perhaps
I''ll stay in bed.
When you don''t have any arrangements, 
you can answer:
1    Ask and answer these questions.
What are you doing this evening?   ... tomorrow evening? ... on Friday?
Differences:  have got to is less formal than have to
You need do, does or did to make questions and negatives 
with have to.
3     Ask some pupils this question.
What 
have you got     to do after school today?
                       do you have
Talking about plans -''going to''+ inﬁnitive
2     Ask and answer these questions.
1   Are you going to be a teacher?
2   Which town are you going to work in?
3   Where are you going to live?
Talking about obligation -''have got to'' and ''have to''    
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** review (مراجعة), adjectives (صفات), tense (زمن), summary (ملخص), practice (تدريب)

## 3. Grammar & Language Focus:
- **Target Structure:** Consolidation of Unit 2: descriptive adjectives, opposites, telling time, ''going to'' future plans, and past narrative tenses.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 11, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'review (مراجعة), adjectives (صفات), tense (زمن), summary (ملخص), practice (تدريب)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Consolidation of Unit 2: descriptive adjectives, opposites, telling time, ''going to'' future plans, and past narrative tenses.', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Unit 2 Grammar Summary', 'State the rule for future plans decided before the moment of speaking.', 'Subject + am/is/are + going to + base verb.', '''Going to'' conveys planned future events and intentions.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Which of the following sentences correctly expresses a planned future action?', '["She is going to study medicine next year.", "She goes medicine next year.", "She went study next year.", "She study going medicine."]'::jsonb, '"She is going to study medicine next year."'::jsonb, '''Is going to study'' follows the correct grammatical pattern.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 2: Describing; Making plans: Language review 1
*(Pupil''s Book Page 15)*

## 1. Textbook Passage & Dialogue:
```text
15
What
doing
are
is
on Friday?
tonight?
tomorrow?
you
Tom
Amna
am
is
cousins.
mother.
homework.
visiting
helping
doing
I
He
She
my
his
her
What are
is
you/we/they
he/ she
going to be?
a teacher.
teachers.
going
to be
I
He/She
We/They
am
is
are
Language review I
Talking about things arranged for a future  time - present  
continuous tense
Look!
Look!
Look!
Nothing. Perhaps
I''ll stay in bed.
When you don''t have any arrangements, 
you can answer:
1    Ask and answer these questions.
What are you doing this evening?   ... tomorrow evening? ... on Friday?
Differences:  have got to is less formal than have to
You need do, does or did to make questions and negatives 
with have to.
3     Ask some pupils this question.
What 
have you got     to do after school today?
                       do you have
Talking about plans -''going to''+ inﬁnitive
2     Ask and answer these questions.
1   Are you going to be a teacher?
2   Which town are you going to work in?
3   Where are you going to live?
Talking about obligation -''have got to'' and ''have to''    
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** review (مراجعة), adjectives (صفات), tense (زمن), summary (ملخص), practice (تدريب)

## 3. Grammar & Language Focus:
- **Target Structure:** Consolidation of Unit 2: descriptive adjectives, opposites, telling time, ''going to'' future plans, and past narrative tenses.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 2: Describing; Making plans Language review 1 Page 15 review (مراجعة), adjectives (صفات), tense (زمن), summary (ملخص), practice (تدريب)', 15);


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part1_id, 'Unit 3: Other countries', 'Weather forecasts, months of the year, seasons, climate of Yemen, writing dates, comparative and superlative adjectives, comparing countries (area, population, agriculture, industry), and the world.', 3, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'What is the weather like?', 'Learn and master ''What is the weather like?'', understand key vocabulary (weather (الطقس), forecast (النشرة الجوية), cloudy (غائم), sunny (مشمس), warm (دافئ), cool (معتدل البرودة), temperature (درجة الحرارة)), and practice target grammar (Weather vocabulary and future predictions with ''will'': ''It will be cloudy with some rain in the morning.'').', '# Unit 3: Other countries: What is the weather like?
*(Pupil''s Book Page 16)*

## 1. Textbook Passage & Dialogue:
```text
16
cool
cloudy
Unit 3
What is the weather like?
It will be cloudy with some rain in the morning.
In the afternoon it will be warm and sunny.
In the evening it will be mainly dry but cool.
The temperature will be 8 degrees Celsius.
WEATHER FORECAST
Cloudy
28°C
Cool with 
some rain 
12°C
Dry and 
sunny
20°C
1
2
3
4
5
6
40°C
10°C
0°C
wet
windy
London
Kuala Lumpur
Paris
Cairo
hot
cold
3.1   look, talk and write.  WB Page  35
Unit 3
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** weather (الطقس), forecast (النشرة الجوية), cloudy (غائم), sunny (مشمس), warm (دافئ), cool (معتدل البرودة), temperature (درجة الحرارة)

## 3. Grammar & Language Focus:
- **Target Structure:** Weather vocabulary and future predictions with ''will'': ''It will be cloudy with some rain in the morning.''

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'weather (الطقس), forecast (النشرة الجوية), cloudy (غائم), sunny (مشمس), warm (دافئ), cool (معتدل البرودة), temperature (درجة الحرارة)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Weather vocabulary and future predictions with ''will'': ''It will be cloudy with some rain in the morning.''', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Describing weather forecast', 'How do you say that tomorrow''s temperature will be 25 degrees Celsius and rainy?', 'It will be rainy with a temperature of 25 degrees Celsius.', '''Will be'' expresses future weather predictions.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'When the sky is completely covered with clouds and there is no sun, the weather is:', '["cloudy", "sunny", "dry", "hot"]'::jsonb, '"cloudy"'::jsonb, '''Cloudy'' means full of clouds.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 3: Other countries: What is the weather like?
*(Pupil''s Book Page 16)*

## 1. Textbook Passage & Dialogue:
```text
16
cool
cloudy
Unit 3
What is the weather like?
It will be cloudy with some rain in the morning.
In the afternoon it will be warm and sunny.
In the evening it will be mainly dry but cool.
The temperature will be 8 degrees Celsius.
WEATHER FORECAST
Cloudy
28°C
Cool with 
some rain 
12°C
Dry and 
sunny
20°C
1
2
3
4
5
6
40°C
10°C
0°C
wet
windy
London
Kuala Lumpur
Paris
Cairo
hot
cold
3.1   look, talk and write.  WB Page  35
Unit 3
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** weather (الطقس), forecast (النشرة الجوية), cloudy (غائم), sunny (مشمس), warm (دافئ), cool (معتدل البرودة), temperature (درجة الحرارة)

## 3. Grammar & Language Focus:
- **Target Structure:** Weather vocabulary and future predictions with ''will'': ''It will be cloudy with some rain in the morning.''

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 3: Other countries What is the weather like? Page 16 weather (الطقس), forecast (النشرة الجوية), cloudy (غائم), sunny (مشمس), warm (دافئ), cool (معتدل البرودة), temperature (درجة الحرارة)', 16);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'The months of the year', 'Learn and master ''The months of the year'', understand key vocabulary (January, February, March, April, May, June, July, August, September, October, November, December, seasons (فصول السنة)), and practice target grammar (Names and spellings of the 12 months; prepositions of time (in January, on 15th May).).', '# Unit 3: Other countries: The months of the year
*(Pupil''s Book Page 17)*

## 1. Textbook Passage & Dialogue:
```text
17
3.2   
   Read and answer.   WB Page 36
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** January, February, March, April, May, June, July, August, September, October, November, December, seasons (فصول السنة)

## 3. Grammar & Language Focus:
- **Target Structure:** Names and spellings of the 12 months; prepositions of time (in January, on 15th May).

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'January, February, March, April, May, June, July, August, September, October, November, December, seasons (فصول السنة)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Names and spellings of the 12 months; prepositions of time (in January, on 15th May).', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Prepositions with months vs dates', 'Which preposition do we use with months alone vs specific dates?', 'Use ''in'' for months (in August), and ''on'' for specific calendar dates (on 14th August).', '''In'' is for general time periods like months/years; ''on'' is for specific days and dates.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Yemen''s national revolution day is celebrated ________ September 26th.', '["on", "in", "at", "by"]'::jsonb, '"on"'::jsonb, 'Specific dates always take the preposition ''on''.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 3: Other countries: The months of the year
*(Pupil''s Book Page 17)*

## 1. Textbook Passage & Dialogue:
```text
17
3.2   
   Read and answer.   WB Page 36
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** January, February, March, April, May, June, July, August, September, October, November, December, seasons (فصول السنة)

## 3. Grammar & Language Focus:
- **Target Structure:** Names and spellings of the 12 months; prepositions of time (in January, on 15th May).

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 3: Other countries The months of the year Page 17 January, February, March, April, May, June, July, August, September, October, November, December, seasons (فصول السنة)', 17);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'The weather in Yemen', 'Learn and master ''The weather in Yemen'', understand key vocabulary (mountainous (جبلي), coastal (ساحلي), humid (رطب), monsoon rains (أمطار موسمية), mild (معتدل), freezing (شديد البرودة)), and practice target grammar (Describing climatic variations across Yemeni regions (coasts, mountains, desert) in summer and winter.).', '# Unit 3: Other countries: The weather in Yemen
*(Pupil''s Book Page 18)*

## 1. Textbook Passage & Dialogue:
```text
18
3.3    Read and talk.
18
always
sometimes
In the desert it is always hot in August .
It is usually windy in September . 
In the mountains it often rains in March .
It sometimes rains in December .
It never snows on the coast .
Make more true sentences .
In the mountains
it is 
 On the coast
 In the desert 
always
usually 
hot 
cool
often
never
windy
in
 in the mountains .
on the coast .
in the desert .
often
Land 
Coast
February .
July .
September . 
Sea
It
sometimes
snows 
rains
never
often 
usually  
The weather in Yemen 
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** mountainous (جبلي), coastal (ساحلي), humid (رطب), monsoon rains (أمطار موسمية), mild (معتدل), freezing (شديد البرودة)

## 3. Grammar & Language Focus:
- **Target Structure:** Describing climatic variations across Yemeni regions (coasts, mountains, desert) in summer and winter.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'mountainous (جبلي), coastal (ساحلي), humid (رطب), monsoon rains (أمطار موسمية), mild (معتدل), freezing (شديد البرودة)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Describing climatic variations across Yemeni regions (coasts, mountains, desert) in summer and winter.', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Climatic contrast in Yemen', 'Contrast the summer weather on the Yemeni coast with that in the western mountains (e.g. Ibb).', 'The coast is hot and humid, while the western mountains are mild with heavy monsoon rains.', 'Topography significantly modifies Yemen''s regional climate.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'In summer, the climate of the Yemeni coastal areas like Aden and Hodeidah is:', '["hot and humid", "freezing cold", "snowy and dry", "cool and icy"]'::jsonb, '"hot and humid"'::jsonb, 'Yemen''s coastal plains experience high temperatures and humidity in summer.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 3: Other countries: The weather in Yemen
*(Pupil''s Book Page 18)*

## 1. Textbook Passage & Dialogue:
```text
18
3.3    Read and talk.
18
always
sometimes
In the desert it is always hot in August .
It is usually windy in September . 
In the mountains it often rains in March .
It sometimes rains in December .
It never snows on the coast .
Make more true sentences .
In the mountains
it is 
 On the coast
 In the desert 
always
usually 
hot 
cool
often
never
windy
in
 in the mountains .
on the coast .
in the desert .
often
Land 
Coast
February .
July .
September . 
Sea
It
sometimes
snows 
rains
never
often 
usually  
The weather in Yemen 
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** mountainous (جبلي), coastal (ساحلي), humid (رطب), monsoon rains (أمطار موسمية), mild (معتدل), freezing (شديد البرودة)

## 3. Grammar & Language Focus:
- **Target Structure:** Describing climatic variations across Yemeni regions (coasts, mountains, desert) in summer and winter.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 3: Other countries The weather in Yemen Page 18 mountainous (جبلي), coastal (ساحلي), humid (رطب), monsoon rains (أمطار موسمية), mild (معتدل), freezing (شديد البرودة)', 18);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Dates', 'Learn and master ''Dates'', understand key vocabulary (ordinal numbers (الأرقام الترتيبية), first (1st), second (2nd), third (3rd), calendar (تقويم)), and practice target grammar (Ordinal numbers for dates (first, second, third, fourth... thirty-first); writing vs speaking dates.).', '# Unit 3: Other countries: Dates
*(Pupil''s Book Page 19)*

## 1. Textbook Passage & Dialogue:
```text
19
Dates
31
DAYS
January
March
28
DAYS
February 
29
DAYS
Leap year
30
DAYS
September
April
June
November
Thirty days has September.
April, June and November.
All the rest have thirty-one,
except February alone,
which has but twenty- eight days clear 
and twenty- nine in each leap year.
Sat.
7
14
21
28
Sun.
1
8
15
22
29
Mon.
2
9
16
23
30
Tue.
3
10
17
24
31
Wed.
4
11
18
25
Thur.
5
12
19
26
Fri.
6
13
20
27
France''s National Day is the fourteenth of July.
When is Yemen''s National Day?
3.4   
  Learn a rhyme. Practise dates.  WB Page 38
19
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** ordinal numbers (الأرقام الترتيبية), first (1st), second (2nd), third (3rd), calendar (تقويم)

## 3. Grammar & Language Focus:
- **Target Structure:** Ordinal numbers for dates (first, second, third, fourth... thirty-first); writing vs speaking dates.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 4, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'ordinal numbers (الأرقام الترتيبية), first (1st), second (2nd), third (3rd), calendar (تقويم)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Ordinal numbers for dates (first, second, third, fourth... thirty-first); writing vs speaking dates.', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Pronouncing written dates', 'How is ''2nd December'' read aloud in formal English?', 'The second of December.', 'Spoken dates include the definite article ''the'' and the preposition ''of''.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'The abbreviation for ''third'' in calendar dates is:', '["3rd", "3th", "3st", "3nd"]'::jsonb, '"3rd"'::jsonb, 'Third is abbreviated as 3rd.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 3: Other countries: Dates
*(Pupil''s Book Page 19)*

## 1. Textbook Passage & Dialogue:
```text
19
Dates
31
DAYS
January
March
28
DAYS
February 
29
DAYS
Leap year
30
DAYS
September
April
June
November
Thirty days has September.
April, June and November.
All the rest have thirty-one,
except February alone,
which has but twenty- eight days clear 
and twenty- nine in each leap year.
Sat.
7
14
21
28
Sun.
1
8
15
22
29
Mon.
2
9
16
23
30
Tue.
3
10
17
24
31
Wed.
4
11
18
25
Thur.
5
12
19
26
Fri.
6
13
20
27
France''s National Day is the fourteenth of July.
When is Yemen''s National Day?
3.4   
  Learn a rhyme. Practise dates.  WB Page 38
19
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** ordinal numbers (الأرقام الترتيبية), first (1st), second (2nd), third (3rd), calendar (تقويم)

## 3. Grammar & Language Focus:
- **Target Structure:** Ordinal numbers for dates (first, second, third, fourth... thirty-first); writing vs speaking dates.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 3: Other countries Dates Page 19 ordinal numbers (الأرقام الترتيبية), first (1st), second (2nd), third (3rd), calendar (تقويم)', 19);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Four countries', 'Learn and master ''Four countries'', understand key vocabulary (country (دولة), population (عدد السكان), area (المساحة), crops (محاصيل), industry (صناعة), oil (نفط), rice (أرز)), and practice target grammar (Reading texts about four distinct nations (France, India, Oman, Japan); area, population, agriculture, and exports.).', '# Unit 3: Other countries: Four countries
*(Pupil''s Book Page 20)*

## 1. Textbook Passage & Dialogue:
```text
20
India is a very big country with a huge population.
It is mainly agricultural, but industry is also very 
important. The people grow rice, tea, cotton and 
many other things.They also make cars, buses
and clothes.
Visitors can do lots of things. They can ride 
elephants, see wild animals, visit old temples and 
climb mountains.
INDIA
Oman is quite small and it has a small population. 
It is mainly a desert country.The people are mainly 
ﬁshermen or farmers.The farmers grow fruit and 
vegetables. Oman also produces oil.
Visitors go to Oman to buy traditional jewellery 
and to visit interesting old forts.They can also go 
swimming, sailing and mountain-climbing.
OMAN
Four countries
3.6  3.7    Look and talk.  WB Page 41
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** country (دولة), population (عدد السكان), area (المساحة), crops (محاصيل), industry (صناعة), oil (نفط), rice (أرز)

## 3. Grammar & Language Focus:
- **Target Structure:** Reading texts about four distinct nations (France, India, Oman, Japan); area, population, agriculture, and exports.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 5, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'country (دولة), population (عدد السكان), area (المساحة), crops (محاصيل), industry (صناعة), oil (نفط), rice (أرز)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Reading texts about four distinct nations (France, India, Oman, Japan); area, population, agriculture, and exports.', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Extracting facts from country profiles', 'Which country among the four is famous for growing tea and spices and has a huge population?', 'India.', 'India is renowned for tea plantations, spices, and a massive population.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'In the Arab Gulf, Oman is well known for producing oil and:', '["frankincense and dates", "snowboards", "pineapples", "silk fabrics"]'::jsonb, '"frankincense and dates"'::jsonb, 'Oman has historically produced high-quality frankincense (luban) and dates.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 3: Other countries: Four countries
*(Pupil''s Book Page 20)*

## 1. Textbook Passage & Dialogue:
```text
20
India is a very big country with a huge population.
It is mainly agricultural, but industry is also very 
important. The people grow rice, tea, cotton and 
many other things.They also make cars, buses
and clothes.
Visitors can do lots of things. They can ride 
elephants, see wild animals, visit old temples and 
climb mountains.
INDIA
Oman is quite small and it has a small population. 
It is mainly a desert country.The people are mainly 
ﬁshermen or farmers.The farmers grow fruit and 
vegetables. Oman also produces oil.
Visitors go to Oman to buy traditional jewellery 
and to visit interesting old forts.They can also go 
swimming, sailing and mountain-climbing.
OMAN
Four countries
3.6  3.7    Look and talk.  WB Page 41
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** country (دولة), population (عدد السكان), area (المساحة), crops (محاصيل), industry (صناعة), oil (نفط), rice (أرز)

## 3. Grammar & Language Focus:
- **Target Structure:** Reading texts about four distinct nations (France, India, Oman, Japan); area, population, agriculture, and exports.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 3: Other countries Four countries Page 20 country (دولة), population (عدد السكان), area (المساحة), crops (محاصيل), industry (صناعة), oil (نفط), rice (أرز)', 20);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Comparing countries', 'Learn and master ''Comparing countries'', understand key vocabulary (comparative (مقارنة بين اثنين), superlative (تفضيل), bigger (أكبر), smaller (أصغر), more crowded (أكثر ازدحاماً)), and practice target grammar (Comparative and superlative forms of short and long adjectives (bigger than, the biggest; more populous than, the most populous).).', '# Unit 3: Other countries: Comparing countries
*(Pupil''s Book Page 22)*

## 1. Textbook Passage & Dialogue:
```text
22
Comparing countries
Country
Oman
Japan
India
France
Area in square 
kilometres
300,000 sq km
370,000 sq km
3,100,000 sq km
550,000 sq km
Population
In millions
1 1/2 m
150 m
700 m
53 m
Temperature In July
In degrees Celsius
35°C
25°C
30°C
20°C
Which country is bigger. Oman or Japan?
    Japan.
Which country has got a larger population,
       India or France?
India.
Which country is the biggest?
India.
India
Oman
than
bigger
smaller
hotter
colder
Japan.
is
India
Oman
larger
smaller
has got a
population than France.
3.8    Read and talk.  WB Page 42
22
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** comparative (مقارنة بين اثنين), superlative (تفضيل), bigger (أكبر), smaller (أصغر), more crowded (أكثر ازدحاماً)

## 3. Grammar & Language Focus:
- **Target Structure:** Comparative and superlative forms of short and long adjectives (bigger than, the biggest; more populous than, the most populous).

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 6, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'comparative (مقارنة بين اثنين), superlative (تفضيل), bigger (أكبر), smaller (أصغر), more crowded (أكثر ازدحاماً)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Comparative and superlative forms of short and long adjectives (bigger than, the biggest; more populous than, the most populous).', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Forming comparative sentences', 'Compare India and Oman in terms of population size using ''large''.', 'India has a much larger population than Oman.', '''Larger than'' is the comparative form of the one-syllable adjective ''large''.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Russia is the ________ country in the world by land area.', '["biggest", "bigger", "big", "more big"]'::jsonb, '"biggest"'::jsonb, '''The biggest'' is the superlative form required when comparing one item to all others.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 3: Other countries: Comparing countries
*(Pupil''s Book Page 22)*

## 1. Textbook Passage & Dialogue:
```text
22
Comparing countries
Country
Oman
Japan
India
France
Area in square 
kilometres
300,000 sq km
370,000 sq km
3,100,000 sq km
550,000 sq km
Population
In millions
1 1/2 m
150 m
700 m
53 m
Temperature In July
In degrees Celsius
35°C
25°C
30°C
20°C
Which country is bigger. Oman or Japan?
    Japan.
Which country has got a larger population,
       India or France?
India.
Which country is the biggest?
India.
India
Oman
than
bigger
smaller
hotter
colder
Japan.
is
India
Oman
larger
smaller
has got a
population than France.
3.8    Read and talk.  WB Page 42
22
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** comparative (مقارنة بين اثنين), superlative (تفضيل), bigger (أكبر), smaller (أصغر), more crowded (أكثر ازدحاماً)

## 3. Grammar & Language Focus:
- **Target Structure:** Comparative and superlative forms of short and long adjectives (bigger than, the biggest; more populous than, the most populous).

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 3: Other countries Comparing countries Page 22 comparative (مقارنة بين اثنين), superlative (تفضيل), bigger (أكبر), smaller (أصغر), more crowded (أكثر ازدحاماً)', 22);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'The world', 'Learn and master ''The world'', understand key vocabulary (continents (قارات), oceans (محيطات), Pacific (الهادئ), Atlantic (الأطلسي), Mount Everest (قمة إيفرست), River Nile (نهر النيل)), and practice target grammar (Continents, oceans, hemispheres, and world geography; superlative facts (highest mountain, longest river).).', '# Unit 3: Other countries: The world
*(Pupil''s Book Page 23)*

## 1. Textbook Passage & Dialogue:
```text
23
Norh America
Canada
The United States
of America
South
 America
Scotland
England
France
Spain
Germany
Pakistan
Qatar
Saudi
Arabia
China
India
Japan
Australia
Asia
Africa
Russia
Europe
Italy
Egypt
Yemen
The world
Have you ever 
been to Spain?
Have you ever 
been to Qatar?
Yes, I have.
No, I haven’t.
Which countries have the pupils in your class been to?
3.11     Ask and answer.
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** continents (قارات), oceans (محيطات), Pacific (الهادئ), Atlantic (الأطلسي), Mount Everest (قمة إيفرست), River Nile (نهر النيل)

## 3. Grammar & Language Focus:
- **Target Structure:** Continents, oceans, hemispheres, and world geography; superlative facts (highest mountain, longest river).

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 7, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'continents (قارات), oceans (محيطات), Pacific (الهادئ), Atlantic (الأطلسي), Mount Everest (قمة إيفرست), River Nile (نهر النيل)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Continents, oceans, hemispheres, and world geography; superlative facts (highest mountain, longest river).', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'World geography superlatives', 'What is the longest river and the highest mountain peak in the world?', 'The longest river is the River Nile; the highest mountain is Mount Everest.', 'The Nile is approx 6,670 km long; Everest is 8,848 m high.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'The largest ocean in the world is the:', '["Pacific Ocean", "Indian Ocean", "Atlantic Ocean", "Arctic Ocean"]'::jsonb, '"Pacific Ocean"'::jsonb, 'The Pacific Ocean is the largest and deepest ocean on Earth.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 3: Other countries: The world
*(Pupil''s Book Page 23)*

## 1. Textbook Passage & Dialogue:
```text
23
Norh America
Canada
The United States
of America
South
 America
Scotland
England
France
Spain
Germany
Pakistan
Qatar
Saudi
Arabia
China
India
Japan
Australia
Asia
Africa
Russia
Europe
Italy
Egypt
Yemen
The world
Have you ever 
been to Spain?
Have you ever 
been to Qatar?
Yes, I have.
No, I haven’t.
Which countries have the pupils in your class been to?
3.11     Ask and answer.
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** continents (قارات), oceans (محيطات), Pacific (الهادئ), Atlantic (الأطلسي), Mount Everest (قمة إيفرست), River Nile (نهر النيل)

## 3. Grammar & Language Focus:
- **Target Structure:** Continents, oceans, hemispheres, and world geography; superlative facts (highest mountain, longest river).

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 3: Other countries The world Page 23 continents (قارات), oceans (محيطات), Pacific (الهادئ), Atlantic (الأطلسي), Mount Everest (قمة إيفرست), River Nile (نهر النيل)', 23);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'The snake - episode 2', 'Learn and master ''The snake - episode 2'', understand key vocabulary (crept (تسلل/زحف), motionless (بلا حراك), struck (ضرب/لدغ), brave (شجاع), rescue (إنقاذ)), and practice target grammar (Narrative comprehension: resolving crises, quick thinking in the face of danger, past continuous.).', '# Unit 3: Other countries: The snake - episode 2
*(Pupil''s Book Page 24)*

## 1. Textbook Passage & Dialogue:
```text
24
''The snake bit me,'' he whispered. 
''Where?'' asked Hassan.
Khalid pointed to two small holes in his 
leg. ''Am I going to die?'' asked Khalid. 
''No, you''re not going to die,'' said 
Hassan. ''You''re going to stay here and 
keep still.
I''m going to get help.’
Hassan helped his brother walk to a 
ﬂat rock. ''Stay here and don''t move.''
''Don''t leave me. Stay with me, 
please,'' Khalid begged.
''I can''t. I have to get help,'' said
Hassan. ''You have to get to a hospital 
quickly and you can''t walk. Don''t 
worry.''
Hassan ran so fast that sometimes 
he fell. He did not want his brother to 
die. He had to get help quickly, but it 
was a long way. When he was too hot 
and tired to run any more, he saw his 
house in the distance. He started 
shouting, ''Father! Mother! Help!''
Nobody came out to meet him. When 
he reached the house, he looked for 
the car, but it was not there. Nobody 
was at home.
''Oh, no!'' cried Hassan. ''What am I 
going to do?’
Hassan took a drink of water and 
stood up. He picked up his camera 
and took some photographs of the 
mountains. Then he turned to Khalid 
and said, ''Come on. Let''s go.’
Half an hour later, they came to 
Yemen''s new dam. A huge wall holds 
back the water and makes a 
man-made lake. The two brothers 
looked at each other. Both had the 
same idea. Two minutes later they 
were swimming in the cool, clear 
water. After ﬁfteen minutes, it was 
time to start walking again.
The boys got dressed quickly and 
were soon ready to move on. Khalid 
was reaching for the plastic bag when 
Hassan saw something move.
''Khalid! Look out!'' he shouted.
He was too late. The snake went 
down into a hole in the ground. Khalid 
stood looking at the hole. His eyes 
were wide open and he was shaking 
like
a leaf. He was terriﬁed.
The snake
3.14  3.15   
   Read and answer. WB Pages 49 - 51
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** crept (تسلل/زحف), motionless (بلا حراك), struck (ضرب/لدغ), brave (شجاع), rescue (إنقاذ)

## 3. Grammar & Language Focus:
- **Target Structure:** Narrative comprehension: resolving crises, quick thinking in the face of danger, past continuous.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 8, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'crept (تسلل/زحف), motionless (بلا حراك), struck (ضرب/لدغ), brave (شجاع), rescue (إنقاذ)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Narrative comprehension: resolving crises, quick thinking in the face of danger, past continuous.', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Reading narrative dialogue', 'What did the characters do when they realized the snake was poisonous?', 'They stood completely still without moving until it slithered away into the rocks.', 'Staying still avoids provoking aggressive serpent defense strikes.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'The boys decided to stay completely still because snakes usually attack when they sense:', '["sudden movement and threat", "quiet thinking", "gentle breathing", "closed eyes"]'::jsonb, '"sudden movement and threat"'::jsonb, 'Sudden movements trigger defensive strikes in reptiles.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 3: Other countries: The snake - episode 2
*(Pupil''s Book Page 24)*

## 1. Textbook Passage & Dialogue:
```text
24
''The snake bit me,'' he whispered. 
''Where?'' asked Hassan.
Khalid pointed to two small holes in his 
leg. ''Am I going to die?'' asked Khalid. 
''No, you''re not going to die,'' said 
Hassan. ''You''re going to stay here and 
keep still.
I''m going to get help.’
Hassan helped his brother walk to a 
ﬂat rock. ''Stay here and don''t move.''
''Don''t leave me. Stay with me, 
please,'' Khalid begged.
''I can''t. I have to get help,'' said
Hassan. ''You have to get to a hospital 
quickly and you can''t walk. Don''t 
worry.''
Hassan ran so fast that sometimes 
he fell. He did not want his brother to 
die. He had to get help quickly, but it 
was a long way. When he was too hot 
and tired to run any more, he saw his 
house in the distance. He started 
shouting, ''Father! Mother! Help!''
Nobody came out to meet him. When 
he reached the house, he looked for 
the car, but it was not there. Nobody 
was at home.
''Oh, no!'' cried Hassan. ''What am I 
going to do?’
Hassan took a drink of water and 
stood up. He picked up his camera 
and took some photographs of the 
mountains. Then he turned to Khalid 
and said, ''Come on. Let''s go.’
Half an hour later, they came to 
Yemen''s new dam. A huge wall holds 
back the water and makes a 
man-made lake. The two brothers 
looked at each other. Both had the 
same idea. Two minutes later they 
were swimming in the cool, clear 
water. After ﬁfteen minutes, it was 
time to start walking again.
The boys got dressed quickly and 
were soon ready to move on. Khalid 
was reaching for the plastic bag when 
Hassan saw something move.
''Khalid! Look out!'' he shouted.
He was too late. The snake went 
down into a hole in the ground. Khalid 
stood looking at the hole. His eyes 
were wide open and he was shaking 
like
a leaf. He was terriﬁed.
The snake
3.14  3.15   
   Read and answer. WB Pages 49 - 51
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** crept (تسلل/زحف), motionless (بلا حراك), struck (ضرب/لدغ), brave (شجاع), rescue (إنقاذ)

## 3. Grammar & Language Focus:
- **Target Structure:** Narrative comprehension: resolving crises, quick thinking in the face of danger, past continuous.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 3: Other countries The snake - episode 2 Page 24 crept (تسلل/زحف), motionless (بلا حراك), struck (ضرب/لدغ), brave (شجاع), rescue (إنقاذ)', 24);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Language review 2', 'Learn and master ''Language review 2'', understand key vocabulary (review (مراجعة شاملة), comparative rules, weather charts), and practice target grammar (Consolidation of Unit 3: weather terminology, dates, comparatives (-er / more) and superlatives (-est / most).).', '# Unit 3: Other countries: Language review 2
*(Pupil''s Book Page 25)*

## 1. Textbook Passage & Dialogue:
```text
25
1  Ask and answer questions like these:
Making comparisons with adjectives
Present perfect tense
 Does it ever snow in your town?
 Do you ever go camping?
 Where do you go camping?
 When do you do your homework?
 Do you ever listen to cassettes?
● No, never.
● Yes, sometimes.
● We usually go to the beach, but 
sometimes we go to the desert.
● I always do it in the afternoon.
● Yes, often.
always
usually
often
never
sometimes 
Look!
Language review 2
Look!
2 is bigger than 1 and 3 is 
bigger than 2.3 is the biggest.
1
2
3
2  Ask and answer questions like these:
Who is taller - you or the person next to you?
Who is the tallest pupil in the class?
Who is the tidiest person in your family?
3  Ask and answer questions like these:
How often?
Look!
 Have you ever been to Spain?
 When did you go there?
 Have you ever seen an elephant?
 Where?
● Yes, I have.
● I went there last year. 
● Yes, I have.
● I saw one in Africa .
to England.
have (not) been 
has (not) been
I
You 
We 
They
He
She
to England?
Have
Has
been
I
you 
we 
they
he
she
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** review (مراجعة شاملة), comparative rules, weather charts

## 3. Grammar & Language Focus:
- **Target Structure:** Consolidation of Unit 3: weather terminology, dates, comparatives (-er / more) and superlatives (-est / most).

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 9, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'review (مراجعة شاملة), comparative rules, weather charts', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Consolidation of Unit 3: weather terminology, dates, comparatives (-er / more) and superlatives (-est / most).', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Comparative vs Superlative rule', 'When do we use ''-er than'' versus ''the -est''?', 'Use ''-er than'' to compare two entities; use ''the -est'' to single out one entity among three or more.', 'Comparative = 2 items; Superlative = 3 or more items.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Which sentence is grammatically correct?', '["Sana''a is cooler than Hodeidah in summer.", "Sana''a is more cool than Hodeidah.", "Sana''a is cool than Hodeidah.", "Sana''a is coolest than Hodeidah."]'::jsonb, '"Sana''a is cooler than Hodeidah in summer."'::jsonb, '''Cool'' is a one-syllable adjective, so its comparative form is ''cooler than''.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 3: Other countries: Language review 2
*(Pupil''s Book Page 25)*

## 1. Textbook Passage & Dialogue:
```text
25
1  Ask and answer questions like these:
Making comparisons with adjectives
Present perfect tense
 Does it ever snow in your town?
 Do you ever go camping?
 Where do you go camping?
 When do you do your homework?
 Do you ever listen to cassettes?
● No, never.
● Yes, sometimes.
● We usually go to the beach, but 
sometimes we go to the desert.
● I always do it in the afternoon.
● Yes, often.
always
usually
often
never
sometimes 
Look!
Language review 2
Look!
2 is bigger than 1 and 3 is 
bigger than 2.3 is the biggest.
1
2
3
2  Ask and answer questions like these:
Who is taller - you or the person next to you?
Who is the tallest pupil in the class?
Who is the tidiest person in your family?
3  Ask and answer questions like these:
How often?
Look!
 Have you ever been to Spain?
 When did you go there?
 Have you ever seen an elephant?
 Where?
● Yes, I have.
● I went there last year. 
● Yes, I have.
● I saw one in Africa .
to England.
have (not) been 
has (not) been
I
You 
We 
They
He
She
to England?
Have
Has
been
I
you 
we 
they
he
she
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** review (مراجعة شاملة), comparative rules, weather charts

## 3. Grammar & Language Focus:
- **Target Structure:** Consolidation of Unit 3: weather terminology, dates, comparatives (-er / more) and superlatives (-est / most).

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 3: Other countries Language review 2 Page 25 review (مراجعة شاملة), comparative rules, weather charts', 25);


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part1_id, 'Unit 4: Visiting Japan', 'Cross-cultural communication, pen-friends, letters, air travel, meeting people at international airports, Japanese customs and traditional dining etiquette, and language review.', 4, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'A Japanese pen-friend', 'Learn and master ''A Japanese pen-friend'', understand key vocabulary (pen-friend (صديق بالمراسلة), application form (استمارة طلب), Japan (اليابان), Japanese (ياباني), secondary school (مدرسة ثانوية)), and practice target grammar (Present Simple for personal introductions, age, hobbies, and polite pen-friend invitation letters.).', '# Unit 4: Visiting Japan: A Japanese pen-friend
*(Pupil''s Book Page 26)*

## 1. Textbook Passage & Dialogue:
```text
26
A Japanese pen-friend
Fuad ﬁlled in an application form for a pen-friend.
One day he got this letter from Japan.
PO Box 261 
Soma
Honshu
Japan
10th October
Dear Fuad,
Would you like to be my pen- friend? Please say 
''Yes''. I am a Japanese boy and I am fourteen years 
old. I go to Secondary school and I live in a small 
town called Soma. My house is very near the sea. My 
favourite pastimes are fishing and climbing mountains.
What is Yemen like? Japan is not very big, but it 
is very beautiful. There are several large modern 
cities as well as small towns and villages. We have 
many mountains, rivers and lakes. Japan is very green 
because it rains a lot in summer. The wettest month 
is September. In winter, it is very cold and some-
times it snows.
Would you like to visit Japan one day? There are 
lots of interesting things to see and do. For example,
you can visit Disneyland, go to a baseball match or 
learn to do judo. You can also visit old temples and 
gardens or go to see a traditional Japanese play.
Please write and tell me all about yourself and 
your country.
Yours,
Yuki Ono
Unit 4
4.1 - 4.3    Read and write.      WB Pages  54 - 57
26
Unit 4
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** pen-friend (صديق بالمراسلة), application form (استمارة طلب), Japan (اليابان), Japanese (ياباني), secondary school (مدرسة ثانوية)

## 3. Grammar & Language Focus:
- **Target Structure:** Present Simple for personal introductions, age, hobbies, and polite pen-friend invitation letters.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'pen-friend (صديق بالمراسلة), application form (استمارة طلب), Japan (اليابان), Japanese (ياباني), secondary school (مدرسة ثانوية)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Present Simple for personal introductions, age, hobbies, and polite pen-friend invitation letters.', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Writing to a pen-friend', 'How does Yuki start his introductory letter to Fuad?', '''Dear Fuad, Would you like to be my pen-friend? Please say yes...''', 'Friendly, polite opening expressions establish a welcoming relationship.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Fuad received an introductory letter from a 14-year-old boy living in:', '["Japan", "Canada", "Britain", "Australia"]'::jsonb, '"Japan"'::jsonb, 'Yuki is a Japanese boy who wrote to Fuad.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 4: Visiting Japan: A Japanese pen-friend
*(Pupil''s Book Page 26)*

## 1. Textbook Passage & Dialogue:
```text
26
A Japanese pen-friend
Fuad ﬁlled in an application form for a pen-friend.
One day he got this letter from Japan.
PO Box 261 
Soma
Honshu
Japan
10th October
Dear Fuad,
Would you like to be my pen- friend? Please say 
''Yes''. I am a Japanese boy and I am fourteen years 
old. I go to Secondary school and I live in a small 
town called Soma. My house is very near the sea. My 
favourite pastimes are fishing and climbing mountains.
What is Yemen like? Japan is not very big, but it 
is very beautiful. There are several large modern 
cities as well as small towns and villages. We have 
many mountains, rivers and lakes. Japan is very green 
because it rains a lot in summer. The wettest month 
is September. In winter, it is very cold and some-
times it snows.
Would you like to visit Japan one day? There are 
lots of interesting things to see and do. For example,
you can visit Disneyland, go to a baseball match or 
learn to do judo. You can also visit old temples and 
gardens or go to see a traditional Japanese play.
Please write and tell me all about yourself and 
your country.
Yours,
Yuki Ono
Unit 4
4.1 - 4.3    Read and write.      WB Pages  54 - 57
26
Unit 4
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** pen-friend (صديق بالمراسلة), application form (استمارة طلب), Japan (اليابان), Japanese (ياباني), secondary school (مدرسة ثانوية)

## 3. Grammar & Language Focus:
- **Target Structure:** Present Simple for personal introductions, age, hobbies, and polite pen-friend invitation letters.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 4: Visiting Japan A Japanese pen-friend Page 26 pen-friend (صديق بالمراسلة), application form (استمارة طلب), Japan (اليابان), Japanese (ياباني), secondary school (مدرسة ثانوية)', 26);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'A letter to Yuki', 'Learn and master ''A letter to Yuki'', understand key vocabulary (invitation (دعوة), accept (يقبل), visit (يزور), ticket (تذكرة), flight (رحلة طيران)), and practice target grammar (Informal letter writing conventions: sender address on top-right, date, greeting, paragraphs, ending.).', '# Unit 4: Visiting Japan: A letter to Yuki
*(Pupil''s Book Page 27)*

## 1. Textbook Passage & Dialogue:
```text
27
A letter to Yuki
Think about Yuki''s reply.
PO Box 437
Sana''a, Yemen
22nd December
Dear Yuki,
Great news! I am going to visit Japan soon! My 
uncle works for Yemenia. He is flying to Japan in 
August and he is taking me too.
We are going to stay in a hotel in Tokyo. We will 
be there for two weeks. Are you going to visit 
Tokyo in August? I would love to see you. Please 
write and let me know.
Best wishes,
Fuad
4.4 - 4.5    Read and answer.      WB Pages  57 - 59
27
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** invitation (دعوة), accept (يقبل), visit (يزور), ticket (تذكرة), flight (رحلة طيران)

## 3. Grammar & Language Focus:
- **Target Structure:** Informal letter writing conventions: sender address on top-right, date, greeting, paragraphs, ending.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'invitation (دعوة), accept (يقبل), visit (يزور), ticket (تذكرة), flight (رحلة طيران)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Informal letter writing conventions: sender address on top-right, date, greeting, paragraphs, ending.', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Informal letter sign-off', 'What sign-off phrase is suitable for a letter to a close friend?', 'Best wishes / Yours / Best regards.', 'Informal letters use friendly sign-offs followed by the sender''s first name.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'In an English letter, the date is usually written:', '["below the sender''s address", "at the very bottom of the page", "inside the envelope only", "in the middle of the text"]'::jsonb, '"below the sender''s address"'::jsonb, 'The date is placed directly beneath the sender''s address at the top right.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 4: Visiting Japan: A letter to Yuki
*(Pupil''s Book Page 27)*

## 1. Textbook Passage & Dialogue:
```text
27
A letter to Yuki
Think about Yuki''s reply.
PO Box 437
Sana''a, Yemen
22nd December
Dear Yuki,
Great news! I am going to visit Japan soon! My 
uncle works for Yemenia. He is flying to Japan in 
August and he is taking me too.
We are going to stay in a hotel in Tokyo. We will 
be there for two weeks. Are you going to visit 
Tokyo in August? I would love to see you. Please 
write and let me know.
Best wishes,
Fuad
4.4 - 4.5    Read and answer.      WB Pages  57 - 59
27
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** invitation (دعوة), accept (يقبل), visit (يزور), ticket (تذكرة), flight (رحلة طيران)

## 3. Grammar & Language Focus:
- **Target Structure:** Informal letter writing conventions: sender address on top-right, date, greeting, paragraphs, ending.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 4: Visiting Japan A letter to Yuki Page 27 invitation (دعوة), accept (يقبل), visit (يزور), ticket (تذكرة), flight (رحلة طيران)', 27);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Travelling by air', 'Learn and master ''Travelling by air'', understand key vocabulary (airport (مطار), boarding pass (بطاقة صعود الطائرة), passport (جواز سفر), flight attendant (مضيفة طيران), seatbelt (حزام الأمان), take off (تقلع الطائرة)), and practice target grammar (Airport procedures and vocabulary; modal verbs for passengers (must fasten seatbelts, boarding pass).).', '# Unit 4: Visiting Japan: Travelling by air
*(Pupil''s Book Page 28)*

## 1. Textbook Passage & Dialogue:
```text
28
4.8    Read and do.      WB Pages  63 and  64
1  Buying a ticket.
4  Boarding the plane.
Read about 
Fuad and 
his uncle.
Fuad and his uncle went to the airport at half 
past seven on 11th August. They had bought their 
tickets a week before. After they had checked in, 
they waited in the departure lounge. When they 
heard the call for their flight, they boarded the 
plane.
On the plane, they had to fasten their seat 
belts. Soon after the plane had taken off, the air- 
hostess brought them something to drink. Then 
they had dinner, After dinner, they watched a film.
2  Checking in at the 
airport.
5  Fastening seat 
belts for take-off
6 Getting a drink from the 
air-hostess or steward.
Travelling by air
3  Waiting in the 
departure lounge.
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** airport (مطار), boarding pass (بطاقة صعود الطائرة), passport (جواز سفر), flight attendant (مضيفة طيران), seatbelt (حزام الأمان), take off (تقلع الطائرة)

## 3. Grammar & Language Focus:
- **Target Structure:** Airport procedures and vocabulary; modal verbs for passengers (must fasten seatbelts, boarding pass).

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'airport (مطار), boarding pass (بطاقة صعود الطائرة), passport (جواز سفر), flight attendant (مضيفة طيران), seatbelt (حزام الأمان), take off (تقلع الطائرة)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Airport procedures and vocabulary; modal verbs for passengers (must fasten seatbelts, boarding pass).', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Airport safety instruction', 'What announcement is made before an airplane takes off?', 'Please fasten your seatbelts and ensure your seats are in the upright position.', 'Standard aviation safety regulation requires fastened seatbelts during takeoff and landing.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'The official document you must show to travel to another country is a:', '["passport", "library card", "driving licence", "receipt"]'::jsonb, '"passport"'::jsonb, 'A passport is the official government document for international border crossings.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 4: Visiting Japan: Travelling by air
*(Pupil''s Book Page 28)*

## 1. Textbook Passage & Dialogue:
```text
28
4.8    Read and do.      WB Pages  63 and  64
1  Buying a ticket.
4  Boarding the plane.
Read about 
Fuad and 
his uncle.
Fuad and his uncle went to the airport at half 
past seven on 11th August. They had bought their 
tickets a week before. After they had checked in, 
they waited in the departure lounge. When they 
heard the call for their flight, they boarded the 
plane.
On the plane, they had to fasten their seat 
belts. Soon after the plane had taken off, the air- 
hostess brought them something to drink. Then 
they had dinner, After dinner, they watched a film.
2  Checking in at the 
airport.
5  Fastening seat 
belts for take-off
6 Getting a drink from the 
air-hostess or steward.
Travelling by air
3  Waiting in the 
departure lounge.
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** airport (مطار), boarding pass (بطاقة صعود الطائرة), passport (جواز سفر), flight attendant (مضيفة طيران), seatbelt (حزام الأمان), take off (تقلع الطائرة)

## 3. Grammar & Language Focus:
- **Target Structure:** Airport procedures and vocabulary; modal verbs for passengers (must fasten seatbelts, boarding pass).

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 4: Visiting Japan Travelling by air Page 28 airport (مطار), boarding pass (بطاقة صعود الطائرة), passport (جواز سفر), flight attendant (مضيفة طيران), seatbelt (حزام الأمان), take off (تقلع الطائرة)', 28);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Which one is Yuki?', 'Learn and master ''Which one is Yuki?'', understand key vocabulary (arrivals hall (صالة الوصول), recognize (يتعرف على), kimono (كيمونو - اللباس التقليدي الياباني), luggage (أمتعة)), and practice target grammar (Identifying people in a crowd using visual descriptors and present continuous (''He is wearing a kimono / a black jacket'').).', '# Unit 4: Visiting Japan: Which one is Yuki?
*(Pupil''s Book Page 29)*

## 1. Textbook Passage & Dialogue:
```text
29
Help Fuad find Yuki .
Yuki sent this description to Fuad.
I am quite short and I have got short
black hair. I will be wearing aT-shirt and a green 
jacket at the airport.You can recognize my 
parents easi!y. My father is very tall and he has 
got glasses.He always wears a dark suit. My 
mother is shorter than my father. She is a little 
plump and her hair is grey. She always wears a 
kimono.
4.9    Read and write.      WB Page  64 
Which one is Yuki?
Arrivals 
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** arrivals hall (صالة الوصول), recognize (يتعرف على), kimono (كيمونو - اللباس التقليدي الياباني), luggage (أمتعة)

## 3. Grammar & Language Focus:
- **Target Structure:** Identifying people in a crowd using visual descriptors and present continuous (''He is wearing a kimono / a black jacket'').

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 4, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'arrivals hall (صالة الوصول), recognize (يتعرف على), kimono (كيمونو - اللباس التقليدي الياباني), luggage (أمتعة)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Identifying people in a crowd using visual descriptors and present continuous (''He is wearing a kimono / a black jacket'').', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Identifying someone at the airport', 'How does Yuki describe his father so Fuad can recognize him at Tokyo airport?', 'He is tall with glasses and will be wearing a dark suit.', 'Combining physical attributes with distinctive clothing enables easy recognition.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Yuki''s mother at the airport was wearing a traditional Japanese dress called a:', '["kimono", "sari", "kilt", "scarf"]'::jsonb, '"kimono"'::jsonb, 'The kimono is the traditional national dress of Japan.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 4: Visiting Japan: Which one is Yuki?
*(Pupil''s Book Page 29)*

## 1. Textbook Passage & Dialogue:
```text
29
Help Fuad find Yuki .
Yuki sent this description to Fuad.
I am quite short and I have got short
black hair. I will be wearing aT-shirt and a green 
jacket at the airport.You can recognize my 
parents easi!y. My father is very tall and he has 
got glasses.He always wears a dark suit. My 
mother is shorter than my father. She is a little 
plump and her hair is grey. She always wears a 
kimono.
4.9    Read and write.      WB Page  64 
Which one is Yuki?
Arrivals 
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** arrivals hall (صالة الوصول), recognize (يتعرف على), kimono (كيمونو - اللباس التقليدي الياباني), luggage (أمتعة)

## 3. Grammar & Language Focus:
- **Target Structure:** Identifying people in a crowd using visual descriptors and present continuous (''He is wearing a kimono / a black jacket'').

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 4: Visiting Japan Which one is Yuki? Page 29 arrivals hall (صالة الوصول), recognize (يتعرف على), kimono (كيمونو - اللباس التقليدي الياباني), luggage (أمتعة)', 29);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Fuad meets Yuki', 'Learn and master ''Fuad meets Yuki'', understand key vocabulary (bow (ينحني تحية), shake hands (يصافح باليد), welcome (يرحب), polite (مؤدب), custom (عادة اجتماعية)), and practice target grammar (Greetings and cultural etiquette: bowing (Japanese custom) vs shaking hands; polite introductions (''Pleased to meet you'').).', '# Unit 4: Visiting Japan: Fuad meets Yuki
*(Pupil''s Book Page 30)*

## 1. Textbook Passage & Dialogue:
```text
30
Fuad meets Yuki
Yuki introduced Fuad to his 
parents at the airport. Then 
they all went to Yukiʼs un-
cleʼs house by car. Yukiʼs 
father drove the car on 
the left. On the way  Fuad 
noticed many other strange 
things. Some people were 
wearing traditional clothes. 
The signs above the shops 
were in Japanese. Fuad 
could not understand a 
word, but it was a very in-
teresting journey.
At the house Fuad and his 
uncle met the rest of Yuki’s 
family. Yukiʼs uncle is a 
huge man .At first Fuad was 
a little afraid of him, but Mr 
Mitsubishi was very kind and 
friendly. Yukiʼs brother, Giro, 
is sixteen. He is tall, thin and 
very quiet. His sister, Reiko, 
is the opposite. She is sev-
en and she talks a lot. She 
spoke to Fuad in Japanese 
because she does not speak 
English. She laughs a lot too. 
Everyone was very friendly.
4.10   
   Read and answer.    WB Pages  66 and 67
Hello, are you Fuad?
Yes. And you  must  be 
Yuki  Hello.
How do you do? 
Come and meet my 
parents. 
This is my father. Dad, 
this is Mr Salim.
and this is Fuad.
How do you do, sir? 
How do you do? You 
are very welcome.
Yuki:
Fuad:
Yuki:
Yuki:
Fuad:
Mr Ono:
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** bow (ينحني تحية), shake hands (يصافح باليد), welcome (يرحب), polite (مؤدب), custom (عادة اجتماعية)

## 3. Grammar & Language Focus:
- **Target Structure:** Greetings and cultural etiquette: bowing (Japanese custom) vs shaking hands; polite introductions (''Pleased to meet you'').

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 5, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'bow (ينحني تحية), shake hands (يصافح باليد), welcome (يرحب), polite (مؤدب), custom (عادة اجتماعية)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Greetings and cultural etiquette: bowing (Japanese custom) vs shaking hands; polite introductions (''Pleased to meet you'').', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Responding to formal introductions', 'What is the polite standard response to ''Pleased to meet you''?', 'Pleased to meet you, too.', 'Repeating the courtesy with ''too'' affirms mutual pleasure.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'In Japanese cultural etiquette, people greet each other respectfully by:', '["bowing", "hugging", "waving flags", "snapping fingers"]'::jsonb, '"bowing"'::jsonb, 'Bowing is the customary traditional Japanese greeting.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 4: Visiting Japan: Fuad meets Yuki
*(Pupil''s Book Page 30)*

## 1. Textbook Passage & Dialogue:
```text
30
Fuad meets Yuki
Yuki introduced Fuad to his 
parents at the airport. Then 
they all went to Yukiʼs un-
cleʼs house by car. Yukiʼs 
father drove the car on 
the left. On the way  Fuad 
noticed many other strange 
things. Some people were 
wearing traditional clothes. 
The signs above the shops 
were in Japanese. Fuad 
could not understand a 
word, but it was a very in-
teresting journey.
At the house Fuad and his 
uncle met the rest of Yuki’s 
family. Yukiʼs uncle is a 
huge man .At first Fuad was 
a little afraid of him, but Mr 
Mitsubishi was very kind and 
friendly. Yukiʼs brother, Giro, 
is sixteen. He is tall, thin and 
very quiet. His sister, Reiko, 
is the opposite. She is sev-
en and she talks a lot. She 
spoke to Fuad in Japanese 
because she does not speak 
English. She laughs a lot too. 
Everyone was very friendly.
4.10   
   Read and answer.    WB Pages  66 and 67
Hello, are you Fuad?
Yes. And you  must  be 
Yuki  Hello.
How do you do? 
Come and meet my 
parents. 
This is my father. Dad, 
this is Mr Salim.
and this is Fuad.
How do you do, sir? 
How do you do? You 
are very welcome.
Yuki:
Fuad:
Yuki:
Yuki:
Fuad:
Mr Ono:
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** bow (ينحني تحية), shake hands (يصافح باليد), welcome (يرحب), polite (مؤدب), custom (عادة اجتماعية)

## 3. Grammar & Language Focus:
- **Target Structure:** Greetings and cultural etiquette: bowing (Japanese custom) vs shaking hands; polite introductions (''Pleased to meet you'').

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 4: Visiting Japan Fuad meets Yuki Page 30 bow (ينحني تحية), shake hands (يصافح باليد), welcome (يرحب), polite (مؤدب), custom (عادة اجتماعية)', 30);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Fuad''s first meal in Japan', 'Learn and master ''Fuad''s first meal in Japan'', understand key vocabulary (chopsticks (عيدان الأكل), raw fish (سمك نيئ - ساشيمي), green tea (شاي أخضر), delicious (لذيذ), floor cushions (وسائد جلوس)), and practice target grammar (Dining etiquette; using chopsticks; expressing opinions about new food (''delicious, strange, tasty'').).', '# Unit 4: Visiting Japan: Fuad''s first meal in Japan
*(Pupil''s Book Page 31)*

## 1. Textbook Passage & Dialogue:
```text
31
Fuad’s first meal in Japan
Come and eat, 
Fuad. Are you 
hungry?
Yes, I am. But 
where do I sit?
letʼs eat, then.
What are these?
We don’t sit on chairs 
when we eat. We kneel 
on the floor, like this.
I see. We sit on the floor 
in my house.
Chopsticks. In Japan 
we always eat with 
chopsticks.
Oh! In my country we 
eat with knives, forks 
and spoons.
Mrs Ono:
Fuad:
Mrs Ono:
Fuad:
Yuki:
Fuad:
Yuki:
Fuad:
4.11   
   Read and write.    WB Pages  67 and 68
How many differences can you find between 
Japan and Yemen?
1
3
2
4
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** chopsticks (عيدان الأكل), raw fish (سمك نيئ - ساشيمي), green tea (شاي أخضر), delicious (لذيذ), floor cushions (وسائد جلوس)

## 3. Grammar & Language Focus:
- **Target Structure:** Dining etiquette; using chopsticks; expressing opinions about new food (''delicious, strange, tasty'').

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 6, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'chopsticks (عيدان الأكل), raw fish (سمك نيئ - ساشيمي), green tea (شاي أخضر), delicious (لذيذ), floor cushions (وسائد جلوس)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Dining etiquette; using chopsticks; expressing opinions about new food (''delicious, strange, tasty'').', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Describing dining customs', 'How do traditional Japanese families sit and eat their meals?', 'They take off their shoes, sit on cushions on the floor, and eat with chopsticks.', 'Traditional Japanese dining involves tatami mats, low tables, and chopsticks.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Instead of knives and forks, people in Japan traditionally eat their food using:', '["chopsticks", "toothpicks", "metal spoons only", "fingers only"]'::jsonb, '"chopsticks"'::jsonb, 'Chopsticks are the traditional eating utensils in East Asia.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 4: Visiting Japan: Fuad''s first meal in Japan
*(Pupil''s Book Page 31)*

## 1. Textbook Passage & Dialogue:
```text
31
Fuad’s first meal in Japan
Come and eat, 
Fuad. Are you 
hungry?
Yes, I am. But 
where do I sit?
letʼs eat, then.
What are these?
We don’t sit on chairs 
when we eat. We kneel 
on the floor, like this.
I see. We sit on the floor 
in my house.
Chopsticks. In Japan 
we always eat with 
chopsticks.
Oh! In my country we 
eat with knives, forks 
and spoons.
Mrs Ono:
Fuad:
Mrs Ono:
Fuad:
Yuki:
Fuad:
Yuki:
Fuad:
4.11   
   Read and write.    WB Pages  67 and 68
How many differences can you find between 
Japan and Yemen?
1
3
2
4
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** chopsticks (عيدان الأكل), raw fish (سمك نيئ - ساشيمي), green tea (شاي أخضر), delicious (لذيذ), floor cushions (وسائد جلوس)

## 3. Grammar & Language Focus:
- **Target Structure:** Dining etiquette; using chopsticks; expressing opinions about new food (''delicious, strange, tasty'').

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 4: Visiting Japan Fuad''s first meal in Japan Page 31 chopsticks (عيدان الأكل), raw fish (سمك نيئ - ساشيمي), green tea (شاي أخضر), delicious (لذيذ), floor cushions (وسائد جلوس)', 31);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'The snake - episode 3', 'Learn and master ''The snake - episode 3'', understand key vocabulary (safe (آمن), relieved (مرتاح البال), reward (مكافأة), village leader (شيخ/عاقل القرية)), and practice target grammar (Concluding narrative story; past simple and past perfect sequence of events.).', '# Unit 4: Visiting Japan: The snake - episode 3
*(Pupil''s Book Page 33)*

## 1. Textbook Passage & Dialogue:
```text
33
The snake
4.14  4.15   
     Read and answer. WB Pages 70 and 71
Hassan raced to a neighbour’s 
house. A few minutes later, he 
was banging on the front door. 
Mr AI Jaufi opened the door 
angrily.
‘Why are you making that 
noise?’ he began, but when he 
saw Hassan’s face, he knew 
something was wrong.
‘Come in, Hassan. What’s the 
matter?’
‘It’s my brother, Khalid,’ said 
Hassan. ‘A snake bit him.’
‘Where?’
‘In the leg.’
‘No, no. Where is Khalid?’ 
asked Mr AI Jaufi.
‘He’s by the dam,’ Hassan told 
him.
‘My car won’t get there. We 
need a four-wheel drive. Don’t 
worry, Hassan. My brother has 
one.’ Then he called to his wife. 
‘When Hassan ‘s parents come 
home, tell them to go to the 
hospital.’ Mr AI Jaufi picked up a 
rug. ‘Let’s go, Hassan.’
 Five minutes later they were 
in a jeep bumping over the rough 
ground. It took about forty min-
utes to get to the dam.
‘Stop! There he is,’ shouted 
Hassan. Khalid was lying down. 
His eyes were closed. He was 
not moving.
‘Is he dead?’ asked Hassan.
‘No, but he is very ill. We have 
to get him to hospital very quickly.’
They put Khalid on to the rug, 
lifted him into the Jeep and drove 
off. The ground was so rough 
that  they could not go very fast. 
Hassan was worried, but when 
they reached the road, they went 
faster.
Hassan’s parents were waiting 
for them at the hospital. A doctor 
was waiting too.
‘Will he live?’ asked Khalid’s 
father.
‘I don’t know,’ said the doctor. 
‘You must wait and pray.’
Four hours passed. It seemed 
like forty hours to Hassan. Then 
at last the doctor appeared and 
he was smiling: ‘Thank God,’ 
whispered Hassan.
‘You can come and see him 
now.’ Hassan and his parents sat 
by Khalid’s bed .He seemed to 
be asleep, but then he opened 
his eyes and whispered, ‘We 
didn’t see the black stork.’
‘We will,’ replied Hassan. 
‘Soon.’ 
33
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** safe (آمن), relieved (مرتاح البال), reward (مكافأة), village leader (شيخ/عاقل القرية)

## 3. Grammar & Language Focus:
- **Target Structure:** Concluding narrative story; past simple and past perfect sequence of events.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 7, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'safe (آمن), relieved (مرتاح البال), reward (مكافأة), village leader (شيخ/عاقل القرية)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Concluding narrative story; past simple and past perfect sequence of events.', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Story conclusion lesson', 'What moral lesson did the children learn from their snake encounter?', 'Always watch the path carefully in the countryside and never panic when encountering wildlife.', 'Staying calm and alert prevents outdoor accidents.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'At the end of the adventure, the boys were happy because they were finally:', '["safe and unharmed", "lost in the woods", "bitten by the snake", "hungry and crying"]'::jsonb, '"safe and unharmed"'::jsonb, 'The story resolves with the boys returning home safely.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 4: Visiting Japan: The snake - episode 3
*(Pupil''s Book Page 33)*

## 1. Textbook Passage & Dialogue:
```text
33
The snake
4.14  4.15   
     Read and answer. WB Pages 70 and 71
Hassan raced to a neighbour’s 
house. A few minutes later, he 
was banging on the front door. 
Mr AI Jaufi opened the door 
angrily.
‘Why are you making that 
noise?’ he began, but when he 
saw Hassan’s face, he knew 
something was wrong.
‘Come in, Hassan. What’s the 
matter?’
‘It’s my brother, Khalid,’ said 
Hassan. ‘A snake bit him.’
‘Where?’
‘In the leg.’
‘No, no. Where is Khalid?’ 
asked Mr AI Jaufi.
‘He’s by the dam,’ Hassan told 
him.
‘My car won’t get there. We 
need a four-wheel drive. Don’t 
worry, Hassan. My brother has 
one.’ Then he called to his wife. 
‘When Hassan ‘s parents come 
home, tell them to go to the 
hospital.’ Mr AI Jaufi picked up a 
rug. ‘Let’s go, Hassan.’
 Five minutes later they were 
in a jeep bumping over the rough 
ground. It took about forty min-
utes to get to the dam.
‘Stop! There he is,’ shouted 
Hassan. Khalid was lying down. 
His eyes were closed. He was 
not moving.
‘Is he dead?’ asked Hassan.
‘No, but he is very ill. We have 
to get him to hospital very quickly.’
They put Khalid on to the rug, 
lifted him into the Jeep and drove 
off. The ground was so rough 
that  they could not go very fast. 
Hassan was worried, but when 
they reached the road, they went 
faster.
Hassan’s parents were waiting 
for them at the hospital. A doctor 
was waiting too.
‘Will he live?’ asked Khalid’s 
father.
‘I don’t know,’ said the doctor. 
‘You must wait and pray.’
Four hours passed. It seemed 
like forty hours to Hassan. Then 
at last the doctor appeared and 
he was smiling: ‘Thank God,’ 
whispered Hassan.
‘You can come and see him 
now.’ Hassan and his parents sat 
by Khalid’s bed .He seemed to 
be asleep, but then he opened 
his eyes and whispered, ‘We 
didn’t see the black stork.’
‘We will,’ replied Hassan. 
‘Soon.’ 
33
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** safe (آمن), relieved (مرتاح البال), reward (مكافأة), village leader (شيخ/عاقل القرية)

## 3. Grammar & Language Focus:
- **Target Structure:** Concluding narrative story; past simple and past perfect sequence of events.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 4: Visiting Japan The snake - episode 3 Page 33 safe (آمن), relieved (مرتاح البال), reward (مكافأة), village leader (شيخ/عاقل القرية)', 33);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Language review 3', 'Learn and master ''Language review 3'', understand key vocabulary (review (مراجعة), etiquette (آداب السلوك), international travel), and practice target grammar (Consolidation of Unit 4: letter writing conventions, cultural etiquette, travel terminology, and past narrative tenses.).', '# Unit 4: Visiting Japan: Language review 3
*(Pupil''s Book Page 34)*

## 1. Textbook Passage & Dialogue:
```text
34
Continuous tenses
Present 
Past  
       Future
t
Today ... 
Yesterday ...     Tomorrow ...
1 will+ inf (neutral)                   2  present continuous (arrangements)
    I will meet you at eight.             
   I will meet you at eight.       
   I will meet you at eight.       
I  am playing football  tomorrow.
3 going to + inf (plans/predictions)   4  present simple (habitual)
    I am going to be a teacher.        
   I am going to be a teacher.  
   I am going to be a teacher.  
The plane leaves at six
    It is going to rain.
Look!
Look!
Language review 3
Look!
Past perfect tense - had + past participle
This tense shows that one event happened 
earlier than another one.
1   Complete these sentences:
●  Until I went to England last summer ...
●  I phoned Huda early this morning, but ...
●  When I arrived home yesterday, ...
2   Ask and answer questions like these:
●  Is anyone wearing red shoes?
●  What were you wearing yesterday?
●  What will you be wearing tomorrow?
I
You/We/They
He/She
am (not) wearing
ar (not) wearing
is (not) wearing
was (not) wearing
were (not) wearing
was (not) wearing
will (not) be wearing a jacket.
I had learned to write by the time I was ﬁve.
When Ali went to see his friends, they had gone out.
Four ways of talking about the future
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** review (مراجعة), etiquette (آداب السلوك), international travel

## 3. Grammar & Language Focus:
- **Target Structure:** Consolidation of Unit 4: letter writing conventions, cultural etiquette, travel terminology, and past narrative tenses.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 8, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'review (مراجعة), etiquette (آداب السلوك), international travel', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Consolidation of Unit 4: letter writing conventions, cultural etiquette, travel terminology, and past narrative tenses.', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Unit 4 Comprehensive Rule', 'What distinguishes formal and informal letters in English?', 'Informal letters use casual greetings (Dear friend), contractions (I''m, can''t), and warm sign-offs (Love, Best wishes).', 'Audience dictates the tone and register of written English.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Which phrase is commonly used to end a friendly, informal letter to a pen-friend?', '["Best wishes,", "Yours faithfully,", "To whom it may concern,", "Sincerely sir,"]'::jsonb, '"Best wishes,"'::jsonb, '''Best wishes'' is a standard warm sign-off for friends and peers.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 4: Visiting Japan: Language review 3
*(Pupil''s Book Page 34)*

## 1. Textbook Passage & Dialogue:
```text
34
Continuous tenses
Present 
Past  
       Future
t
Today ... 
Yesterday ...     Tomorrow ...
1 will+ inf (neutral)                   2  present continuous (arrangements)
    I will meet you at eight.             
   I will meet you at eight.       
   I will meet you at eight.       
I  am playing football  tomorrow.
3 going to + inf (plans/predictions)   4  present simple (habitual)
    I am going to be a teacher.        
   I am going to be a teacher.  
   I am going to be a teacher.  
The plane leaves at six
    It is going to rain.
Look!
Look!
Language review 3
Look!
Past perfect tense - had + past participle
This tense shows that one event happened 
earlier than another one.
1   Complete these sentences:
●  Until I went to England last summer ...
●  I phoned Huda early this morning, but ...
●  When I arrived home yesterday, ...
2   Ask and answer questions like these:
●  Is anyone wearing red shoes?
●  What were you wearing yesterday?
●  What will you be wearing tomorrow?
I
You/We/They
He/She
am (not) wearing
ar (not) wearing
is (not) wearing
was (not) wearing
were (not) wearing
was (not) wearing
will (not) be wearing a jacket.
I had learned to write by the time I was ﬁve.
When Ali went to see his friends, they had gone out.
Four ways of talking about the future
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** review (مراجعة), etiquette (آداب السلوك), international travel

## 3. Grammar & Language Focus:
- **Target Structure:** Consolidation of Unit 4: letter writing conventions, cultural etiquette, travel terminology, and past narrative tenses.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 4: Visiting Japan Language review 3 Page 34 review (مراجعة), etiquette (آداب السلوك), international travel', 34);


    -- ==========================================
    -- PART 2: Semester 2 (Units 5 - 8)
    -- ==========================================
    SELECT id INTO v_part2_id FROM parts WHERE grade_subject_id = v_gs_id AND part_number = 2;
    IF v_part2_id IS NULL THEN
        INSERT INTO parts (grade_subject_id, part_number, title)
        VALUES (v_gs_id, 2, 'اللغة الإنجليزية - الجزء الثاني (Units 5-8)')
        RETURNING id INTO v_part2_id;
    ELSE
        UPDATE parts SET title = 'اللغة الإنجليزية - الجزء الثاني (Units 5-8)' WHERE id = v_part2_id;
    END IF;

    SELECT id INTO v_doc2_id FROM curriculum_documents WHERE file_url = 'كتب_الصف_التاسع/pupils_book_9.pdf' AND part_id = v_part2_id;
    IF v_doc2_id IS NULL THEN
        INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
        VALUES (v_grade_id, v_subj_id, v_part2_id, 'كتاب الحصة - Pupil''s Book (الجزء الثاني)', 'كتب_الصف_التاسع/pupils_book_9.pdf', true)
        RETURNING id INTO v_doc2_id;
    ELSE
        UPDATE curriculum_documents SET title = 'كتاب الحصة - Pupil''s Book (الجزء الثاني)', processed = true WHERE id = v_doc2_id;
    END IF;

    -- Clean old units and chunks for Part 2 cleanly
    DELETE FROM lesson_exercises WHERE lesson_id IN (SELECT id FROM lessons WHERE unit_id IN (SELECT id FROM units WHERE part_id = v_part2_id));
    DELETE FROM lesson_examples WHERE lesson_id IN (SELECT id FROM lessons WHERE unit_id IN (SELECT id FROM units WHERE part_id = v_part2_id));
    DELETE FROM lesson_sections WHERE lesson_id IN (SELECT id FROM lessons WHERE unit_id IN (SELECT id FROM units WHERE part_id = v_part2_id));
    DELETE FROM curriculum_chunks WHERE document_id = v_doc2_id OR lesson_id IN (SELECT id FROM lessons WHERE unit_id IN (SELECT id FROM units WHERE part_id = v_part2_id));
    DELETE FROM lessons WHERE unit_id IN (SELECT id FROM units WHERE part_id = v_part2_id);
    DELETE FROM units WHERE part_id = v_part2_id;


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part2_id, 'Unit 5: Safety', 'Safety warnings and imperatives, home hazards, parental precautions, giving advice with should/shouldn''t, newspaper accident reports, road and maritime safety, and language review.', 5, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Warnings to children', 'Learn and master ''Warnings to children'', understand key vocabulary (warnings (تحذيرات), scissors (مقص), matches (أعواد ثقاب), sharp knife (سكين حاد), burn (يحترق), cut (يجرح)), and practice target grammar (Negative imperatives for safety warnings: ''Don''t touch that! You''ll cut yourself. Don''t play in the kitchen! You''ll burn yourself.'').', '# Unit 5: Safety: Warnings to children
*(Pupil''s Book Page 35)*

## 1. Textbook Passage & Dialogue:
```text
35
Warnings to children
Unit 5
5.1    Read and answer.     WB Page  73
Look at these things. Which ones can make 
children sick? Which ones can hurt them badly? 
Which ones can kill them?
Match these warnings to the pictures.
1   Don’t touch that! You’ll cut yourself.
2   Don’t play in the kitchen! You’ll scald yourself.
3   Don’t swallow that! You’ll poison yourself.
4   Don’t eat those! You’ll make yourself sick.
5   Put that down! You’ll cut yourself.
6   Don’t go to the pool alone! You’ll drown yourself.
7   Don’t play with matches! You’ll burn yourself.
8   Don’t put that on your head! You’ll kill yourself.
Unit 5
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** warnings (تحذيرات), scissors (مقص), matches (أعواد ثقاب), sharp knife (سكين حاد), burn (يحترق), cut (يجرح)

## 3. Grammar & Language Focus:
- **Target Structure:** Negative imperatives for safety warnings: ''Don''t touch that! You''ll cut yourself. Don''t play in the kitchen! You''ll burn yourself.''

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'warnings (تحذيرات), scissors (مقص), matches (أعواد ثقاب), sharp knife (سكين حاد), burn (يحترق), cut (يجرح)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Negative imperatives for safety warnings: ''Don''t touch that! You''ll cut yourself. Don''t play in the kitchen! You''ll burn yourself.''', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Imperative warning with consequence', 'Warn a child not to touch hot boiling water, giving the consequence.', 'Don''t touch that hot water! You will burn yourself.', '''Don''t + verb'' gives an immediate warning; ''You will...'' states the resulting danger.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Don''t play with matches, because you will:', '["burn yourself and start a fire", "win a gold medal", "learn to cook delicious food", "read a nice story"]'::jsonb, '"burn yourself and start a fire"'::jsonb, 'Playing with matches risks severe burns and dangerous house fires.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Unit 5: Safety: Warnings to children
*(Pupil''s Book Page 35)*

## 1. Textbook Passage & Dialogue:
```text
35
Warnings to children
Unit 5
5.1    Read and answer.     WB Page  73
Look at these things. Which ones can make 
children sick? Which ones can hurt them badly? 
Which ones can kill them?
Match these warnings to the pictures.
1   Don’t touch that! You’ll cut yourself.
2   Don’t play in the kitchen! You’ll scald yourself.
3   Don’t swallow that! You’ll poison yourself.
4   Don’t eat those! You’ll make yourself sick.
5   Put that down! You’ll cut yourself.
6   Don’t go to the pool alone! You’ll drown yourself.
7   Don’t play with matches! You’ll burn yourself.
8   Don’t put that on your head! You’ll kill yourself.
Unit 5
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** warnings (تحذيرات), scissors (مقص), matches (أعواد ثقاب), sharp knife (سكين حاد), burn (يحترق), cut (يجرح)

## 3. Grammar & Language Focus:
- **Target Structure:** Negative imperatives for safety warnings: ''Don''t touch that! You''ll cut yourself. Don''t play in the kitchen! You''ll burn yourself.''

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 5: Safety Warnings to children Page 35 warnings (تحذيرات), scissors (مقص), matches (أعواد ثقاب), sharp knife (سكين حاد), burn (يحترق), cut (يجرح)', 35);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Warnings to parents', 'Learn and master ''Warnings to parents'', understand key vocabulary (medicines (أدوية), out of reach (بعيداً عن متناول الأيدي), suffocate (يختنق), poison (سم), plastic bags (أكياس بلاستيكية)), and practice target grammar (Imperatives and advice directed to parents: ''Keep medicines out of reach of children. Never leave plastic bags near babies.'').', '# Unit 5: Safety: Warnings to parents
*(Pupil''s Book Page 36)*

## 1. Textbook Passage & Dialogue:
```text
36
Warnings to parents
 5.2   Read and answer. WB Pages 73 and 74
Where do most accidents happen?
In the street? On the beach? At school?
No!Most accidents happen in the home.
DON’T LET ACCIDENTS
HAPPEN IN YOUR HOME!
36
Never let children
Always keep 
medicine out of the 
reach of children.
Always 
keep 
plastic 
bags out 
of the 
reach of 
children.
play in pools alone.
Never let
children 
Play
 In The 
kitchen.
Always 
keep 
knives   
away  
from   
children
Never let 
children
play in with
 matches.
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** medicines (أدوية), out of reach (بعيداً عن متناول الأيدي), suffocate (يختنق), poison (سم), plastic bags (أكياس بلاستيكية)

## 3. Grammar & Language Focus:
- **Target Structure:** Imperatives and advice directed to parents: ''Keep medicines out of reach of children. Never leave plastic bags near babies.''

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'medicines (أدوية), out of reach (بعيداً عن متناول الأيدي), suffocate (يختنق), poison (سم), plastic bags (أكياس بلاستيكية)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Imperatives and advice directed to parents: ''Keep medicines out of reach of children. Never leave plastic bags near babies.''', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Medicine safety warning', 'State the standard safety rule for storing household medicines.', 'Always keep medicines in a locked cabinet out of the reach of children.', 'Children mistake colorful pills for candy, leading to poisoning.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Parents should keep household chemicals and medicines:', '["out of reach of young children", "on the kitchen floor", "in toy boxes", "on the dining table"]'::jsonb, '"out of reach of young children"'::jsonb, 'Chemicals and medicines must be stored high up and locked away.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Unit 5: Safety: Warnings to parents
*(Pupil''s Book Page 36)*

## 1. Textbook Passage & Dialogue:
```text
36
Warnings to parents
 5.2   Read and answer. WB Pages 73 and 74
Where do most accidents happen?
In the street? On the beach? At school?
No!Most accidents happen in the home.
DON’T LET ACCIDENTS
HAPPEN IN YOUR HOME!
36
Never let children
Always keep 
medicine out of the 
reach of children.
Always 
keep 
plastic 
bags out 
of the 
reach of 
children.
play in pools alone.
Never let
children 
Play
 In The 
kitchen.
Always 
keep 
knives   
away  
from   
children
Never let 
children
play in with
 matches.
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** medicines (أدوية), out of reach (بعيداً عن متناول الأيدي), suffocate (يختنق), poison (سم), plastic bags (أكياس بلاستيكية)

## 3. Grammar & Language Focus:
- **Target Structure:** Imperatives and advice directed to parents: ''Keep medicines out of reach of children. Never leave plastic bags near babies.''

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 5: Safety Warnings to parents Page 36 medicines (أدوية), out of reach (بعيداً عن متناول الأيدي), suffocate (يختنق), poison (سم), plastic bags (أكياس بلاستيكية)', 36);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Giving advice', 'Learn and master ''Giving advice'', understand key vocabulary (advice (نصيحة), helmet (خوذة), seatbelt (حزام أمان), cross the road (يعبر الشارع), sensible (عاقل/حكيم)), and practice target grammar (Modal verbs for advice: ''You should / You shouldn''t + base verb''; ''If I were you, I would...'').', '# Unit 5: Safety: Giving advice
*(Pupil''s Book Page 37)*

## 1. Textbook Passage & Dialogue:
```text
37
Giving advice
5.4    Talk about the pictures.   WB Page 76
These things can also be dangerous. Do you know why?
should
shouldn’t
switch off the electricity before you change a bulb.
put too many plugs in one socket.
pour water on burning oil.
You
Now give them advice.
1
light bulb
switch
socket
burning oil
blug
1
2
2
3
3
3
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** advice (نصيحة), helmet (خوذة), seatbelt (حزام أمان), cross the road (يعبر الشارع), sensible (عاقل/حكيم)

## 3. Grammar & Language Focus:
- **Target Structure:** Modal verbs for advice: ''You should / You shouldn''t + base verb''; ''If I were you, I would...''

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'advice (نصيحة), helmet (خوذة), seatbelt (حزام أمان), cross the road (يعبر الشارع), sensible (عاقل/حكيم)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Modal verbs for advice: ''You should / You shouldn''t + base verb''; ''If I were you, I would...''', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Giving advice with ''should''', 'Give advice to a classmate who is riding a bicycle in busy traffic.', 'You should always wear a protective helmet.', '''Should'' expresses recommended and prudent behavior.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'You look very tired and ill. You ________ see a doctor.', '["should", "shouldn''t", "mustn''t", "don''t"]'::jsonb, '"should"'::jsonb, '''Should'' is used to give constructive health advice.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Unit 5: Safety: Giving advice
*(Pupil''s Book Page 37)*

## 1. Textbook Passage & Dialogue:
```text
37
Giving advice
5.4    Talk about the pictures.   WB Page 76
These things can also be dangerous. Do you know why?
should
shouldn’t
switch off the electricity before you change a bulb.
put too many plugs in one socket.
pour water on burning oil.
You
Now give them advice.
1
light bulb
switch
socket
burning oil
blug
1
2
2
3
3
3
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** advice (نصيحة), helmet (خوذة), seatbelt (حزام أمان), cross the road (يعبر الشارع), sensible (عاقل/حكيم)

## 3. Grammar & Language Focus:
- **Target Structure:** Modal verbs for advice: ''You should / You shouldn''t + base verb''; ''If I were you, I would...''

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 5: Safety Giving advice Page 37 advice (نصيحة), helmet (خوذة), seatbelt (حزام أمان), cross the road (يعبر الشارع), sensible (عاقل/حكيم)', 37);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Accidents in the news', 'Learn and master ''Accidents in the news'', understand key vocabulary (accident (حادث), headline (عنوان رئيسي), ambulance (سيارة إسعاف), firefighter (رجل إطفاء), injure (يصيب)), and practice target grammar (Past simple and passive voice in journalistic reports: ''A young boy was rescued from a burning building yesterday.'').', '# Unit 5: Safety: Accidents in the news
*(Pupil''s Book Page 38)*

## 1. Textbook Passage & Dialogue:
```text
38
5.6   5.7    Read and write.    WB Pages  78 and 79
38
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** accident (حادث), headline (عنوان رئيسي), ambulance (سيارة إسعاف), firefighter (رجل إطفاء), injure (يصيب)

## 3. Grammar & Language Focus:
- **Target Structure:** Past simple and passive voice in journalistic reports: ''A young boy was rescued from a burning building yesterday.''

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 4, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'accident (حادث), headline (عنوان رئيسي), ambulance (سيارة إسعاف), firefighter (رجل إطفاء), injure (يصيب)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Past simple and passive voice in journalistic reports: ''A young boy was rescued from a burning building yesterday.''', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Journalistic headline comprehension', 'Turn this news event into a passive report: ''Firefighters saved three children.''', 'Three children were saved by firefighters.', 'News reports emphasize the victims/result using the passive voice.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'When a severe traffic accident happens, people immediately call an:', '["ambulance", "aeroplane", "air balloon", "ice-cream truck"]'::jsonb, '"ambulance"'::jsonb, 'Ambulances transport injured people to emergency hospital care.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Unit 5: Safety: Accidents in the news
*(Pupil''s Book Page 38)*

## 1. Textbook Passage & Dialogue:
```text
38
5.6   5.7    Read and write.    WB Pages  78 and 79
38
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** accident (حادث), headline (عنوان رئيسي), ambulance (سيارة إسعاف), firefighter (رجل إطفاء), injure (يصيب)

## 3. Grammar & Language Focus:
- **Target Structure:** Past simple and passive voice in journalistic reports: ''A young boy was rescued from a burning building yesterday.''

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 5: Safety Accidents in the news Page 38 accident (حادث), headline (عنوان رئيسي), ambulance (سيارة إسعاف), firefighter (رجل إطفاء), injure (يصيب)', 38);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Road safety', 'Learn and master ''Road safety'', understand key vocabulary (pedestrian (مشاة), zebra crossing (ممر مشاة مخطط), traffic lights (إشارات المرور), pavement (رصيف), kerb (حافة الرصيف)), and practice target grammar (Imperatives and rules for pedestrian safety: ''Look left, look right, then look left again before crossing.'').', '# Unit 5: Safety: Road safety
*(Pupil''s Book Page 39)*

## 1. Textbook Passage & Dialogue:
```text
39
Road safety
5.9    Talk about the pictures.  WB Page 81
These streets are in England. How are 
they different from streets in Yemen?
People are very careless on the roads 
and in cars. Look at these pictures. 
How many dangers can you see?
Which pictures did Ali write about?
There are three things wrong. The driver is driving too 
fast. He is not wearing his seat belt. A small child is stand-
ing in the back of the car.
There are three things wrong. Two boys are riding one 
bicycle. They are cycling on the wrong side of the road. 
Nobody is holding the handlebars.
Write about the other picture.
handlebars
cyclist
seat belt
zebra crossing
pavement
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** pedestrian (مشاة), zebra crossing (ممر مشاة مخطط), traffic lights (إشارات المرور), pavement (رصيف), kerb (حافة الرصيف)

## 3. Grammar & Language Focus:
- **Target Structure:** Imperatives and rules for pedestrian safety: ''Look left, look right, then look left again before crossing.''

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 5, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'pedestrian (مشاة), zebra crossing (ممر مشاة مخطط), traffic lights (إشارات المرور), pavement (رصيف), kerb (حافة الرصيف)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Imperatives and rules for pedestrian safety: ''Look left, look right, then look left again before crossing.''', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Safe road crossing rule', 'What is the golden rule of pedestrian road crossing?', 'Stop at the kerb, look left, look right, listen for traffic, and cross only when the road is clear.', 'Looking both ways prevents vehicle collisions.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Pedestrians should always walk on the ________ instead of walking in the middle of the road.', '["pavement / sidewalk", "highway lanes", "car roofs", "railway tracks"]'::jsonb, '"pavement / sidewalk"'::jsonb, 'Pavements provide safe walking areas separated from motorized traffic.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Unit 5: Safety: Road safety
*(Pupil''s Book Page 39)*

## 1. Textbook Passage & Dialogue:
```text
39
Road safety
5.9    Talk about the pictures.  WB Page 81
These streets are in England. How are 
they different from streets in Yemen?
People are very careless on the roads 
and in cars. Look at these pictures. 
How many dangers can you see?
Which pictures did Ali write about?
There are three things wrong. The driver is driving too 
fast. He is not wearing his seat belt. A small child is stand-
ing in the back of the car.
There are three things wrong. Two boys are riding one 
bicycle. They are cycling on the wrong side of the road. 
Nobody is holding the handlebars.
Write about the other picture.
handlebars
cyclist
seat belt
zebra crossing
pavement
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** pedestrian (مشاة), zebra crossing (ممر مشاة مخطط), traffic lights (إشارات المرور), pavement (رصيف), kerb (حافة الرصيف)

## 3. Grammar & Language Focus:
- **Target Structure:** Imperatives and rules for pedestrian safety: ''Look left, look right, then look left again before crossing.''

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 5: Safety Road safety Page 39 pedestrian (مشاة), zebra crossing (ممر مشاة مخطط), traffic lights (إشارات المرور), pavement (رصيف), kerb (حافة الرصيف)', 39);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Going fishing', 'Learn and master ''Going fishing'', understand key vocabulary (lifejacket (سترة نجاة), sea (بحر), motor (محرك), oars (مجدافان), radio (جهاز لاسلكي), storm (عاصفة)), and practice target grammar (Maritime safety vocabulary; ''always / never'' imperatives for boat trips.).', '# Unit 5: Safety: Going fishing
*(Pupil''s Book Page 40)*

## 1. Textbook Passage & Dialogue:
```text
40
Going fishing
5.11  5.12   
    Read aloud. WB Pages 83 and 84
Ali has a shop near the sea. 
When people want to go 
fishing, they can buy or hire 
everything they need in his 
OK. But fishing
 is dangerous.
 Have you got everything?
Hi,Ali.
We’d like to 
hire a boat.
I think so.
oars
compass
life jackets
motor
shop.  Fuad and Ahmed are 
going to go fishing. They are 
in Ali’s shop. Read their con-
versation.
Ali:
Ahmed:
Ali:
Ahmed:
Ali:
Fuad:
Ali:
Fuad:
Ali:
Ahmed:
Ali:
Ahmed:
Ali:
Fuad:
Ali:
Fuad:
What will you do if 
the boat sinks?
If the boat sinks, 
we’ll swim.
Yes, but you’ll need 
these life jackets.
Oh, yes. Thanks.
What will you do if 
you get lost?
If we get lost, we’ll 
use a compass.
Right. Here you are.
One compass.
Thanks.
Now, what will you 
do if the motor stops?
If the motor stops, 
we’ll row.
OK. So you’ll need 
oars, won’t you?
Oh,yes!
Right..One pair of 
oars. I think you’ll 
be safe now.
How much is 
that,Ali?
Let me see ...Well, 
if you take me fish-
ing, I’ll let you One 
compass. have 
everything free.
Fantastic! Let’s go!
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** lifejacket (سترة نجاة), sea (بحر), motor (محرك), oars (مجدافان), radio (جهاز لاسلكي), storm (عاصفة)

## 3. Grammar & Language Focus:
- **Target Structure:** Maritime safety vocabulary; ''always / never'' imperatives for boat trips.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 6, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'lifejacket (سترة نجاة), sea (بحر), motor (محرك), oars (مجدافان), radio (جهاز لاسلكي), storm (عاصفة)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Maritime safety vocabulary; ''always / never'' imperatives for boat trips.', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Boating safety rule', 'What vital safety item must every person wear on a fishing boat trip?', 'A lifejacket.', 'Lifejackets keep people afloat in the water if the boat capsizes.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Before going out to sea on a fishing trip, fishermen must always check the:', '["weather forecast", "cinema schedule", "sports scores", "dinner menu"]'::jsonb, '"weather forecast"'::jsonb, 'Checking the weather forecast prevents getting caught in dangerous sea storms.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Unit 5: Safety: Going fishing
*(Pupil''s Book Page 40)*

## 1. Textbook Passage & Dialogue:
```text
40
Going fishing
5.11  5.12   
    Read aloud. WB Pages 83 and 84
Ali has a shop near the sea. 
When people want to go 
fishing, they can buy or hire 
everything they need in his 
OK. But fishing
 is dangerous.
 Have you got everything?
Hi,Ali.
We’d like to 
hire a boat.
I think so.
oars
compass
life jackets
motor
shop.  Fuad and Ahmed are 
going to go fishing. They are 
in Ali’s shop. Read their con-
versation.
Ali:
Ahmed:
Ali:
Ahmed:
Ali:
Fuad:
Ali:
Fuad:
Ali:
Ahmed:
Ali:
Ahmed:
Ali:
Fuad:
Ali:
Fuad:
What will you do if 
the boat sinks?
If the boat sinks, 
we’ll swim.
Yes, but you’ll need 
these life jackets.
Oh, yes. Thanks.
What will you do if 
you get lost?
If we get lost, we’ll 
use a compass.
Right. Here you are.
One compass.
Thanks.
Now, what will you 
do if the motor stops?
If the motor stops, 
we’ll row.
OK. So you’ll need 
oars, won’t you?
Oh,yes!
Right..One pair of 
oars. I think you’ll 
be safe now.
How much is 
that,Ali?
Let me see ...Well, 
if you take me fish-
ing, I’ll let you One 
compass. have 
everything free.
Fantastic! Let’s go!
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** lifejacket (سترة نجاة), sea (بحر), motor (محرك), oars (مجدافان), radio (جهاز لاسلكي), storm (عاصفة)

## 3. Grammar & Language Focus:
- **Target Structure:** Maritime safety vocabulary; ''always / never'' imperatives for boat trips.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 5: Safety Going fishing Page 40 lifejacket (سترة نجاة), sea (بحر), motor (محرك), oars (مجدافان), radio (جهاز لاسلكي), storm (عاصفة)', 40);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Peter''s boat', 'Learn and master ''Peter''s boat'', understand key vocabulary (sensible (حكيم/حريص), check (يفحص), equipment (معدات), flare (مشعل استغاثة), engine (محرك)), and practice target grammar (Narrative reading: assessing nautical risks; contrasting sensible preparation with carelessness.).', '# Unit 5: Safety: Peter''s boat
*(Pupil''s Book Page 41)*

## 1. Textbook Passage & Dialogue:
```text
41
Peter’s boat
5.13    Read and answer.     WB Page 85
It was early in the afternoon. ‘Is everybody here?’ asked 
Peter. ‘OK. Let’s go.’ He started the motor and the boat 
moved away from the beach. Half an hour later Peter said, 
‘This is a good place. We’ll stop here.’
They began fishing. Five minutes went by. Suddenly Dave 
felt something. ‘I’ve got one. I’ve got one,’ he shouted and 
he lifted a large fish into the boat. That was the first of many.
‘How many fish have we got now?’ asked Sam, two hours 
later. They counted them.
‘We’ve caught fourteen big ones and twelve small ones,’ 
said Rod.
‘That’s enough,’ said Peter. ‘We’ll go back now. I don’t like 
that sky. I think there’s going to be a storm.’
He was right. Soon the wind began to blow. Then the 
first heavy drops of rain began to fall. When the boys 
reached the beach, they were very wet and very cold but 
very happy.
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** sensible (حكيم/حريص), check (يفحص), equipment (معدات), flare (مشعل استغاثة), engine (محرك)

## 3. Grammar & Language Focus:
- **Target Structure:** Narrative reading: assessing nautical risks; contrasting sensible preparation with carelessness.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 7, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'sensible (حكيم/حريص), check (يفحص), equipment (معدات), flare (مشعل استغاثة), engine (محرك)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Narrative reading: assessing nautical risks; contrasting sensible preparation with carelessness.', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Preparedness vs carelessness', 'Why was Peter''s boat trip safe and successful?', 'Because Peter carefully checked his engine, brought spare fuel, oars, lifejackets, and a radio.', 'Thorough preparation ensures safety in hazardous environments.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Peter brought spare fuel and oars because if the engine stops, he can:', '["row the boat safely back to shore", "abandon the boat", "swim across the ocean", "fly into the sky"]'::jsonb, '"row the boat safely back to shore"'::jsonb, 'Oars provide manual propulsion if mechanical motors fail.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Unit 5: Safety: Peter''s boat
*(Pupil''s Book Page 41)*

## 1. Textbook Passage & Dialogue:
```text
41
Peter’s boat
5.13    Read and answer.     WB Page 85
It was early in the afternoon. ‘Is everybody here?’ asked 
Peter. ‘OK. Let’s go.’ He started the motor and the boat 
moved away from the beach. Half an hour later Peter said, 
‘This is a good place. We’ll stop here.’
They began fishing. Five minutes went by. Suddenly Dave 
felt something. ‘I’ve got one. I’ve got one,’ he shouted and 
he lifted a large fish into the boat. That was the first of many.
‘How many fish have we got now?’ asked Sam, two hours 
later. They counted them.
‘We’ve caught fourteen big ones and twelve small ones,’ 
said Rod.
‘That’s enough,’ said Peter. ‘We’ll go back now. I don’t like 
that sky. I think there’s going to be a storm.’
He was right. Soon the wind began to blow. Then the 
first heavy drops of rain began to fall. When the boys 
reached the beach, they were very wet and very cold but 
very happy.
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** sensible (حكيم/حريص), check (يفحص), equipment (معدات), flare (مشعل استغاثة), engine (محرك)

## 3. Grammar & Language Focus:
- **Target Structure:** Narrative reading: assessing nautical risks; contrasting sensible preparation with carelessness.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 5: Safety Peter''s boat Page 41 sensible (حكيم/حريص), check (يفحص), equipment (معدات), flare (مشعل استغاثة), engine (محرك)', 41);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Terry''s boat', 'Learn and master ''Terry''s boat'', understand key vocabulary (careless (مهمل/مستهتر), run out of petrol (نفد الوقود), drifted (انجرف مع التيارات), rescue helicopter (طائرة إنقاذ)), and practice target grammar (Past continuous vs past simple in an emergency narrative: ''While they were fishing, the motor stopped.'').', '# Unit 5: Safety: Terry''s boat
*(Pupil''s Book Page 42)*

## 1. Textbook Passage & Dialogue:
```text
42
Terry’s boat
5.13   
   Read and answer.    WB Page 85
‘Where’s Tom?’ asked Terry. ‘He’s late.’
The other three boys did not answer. Just then Tom arrived.
‘Sorry I’m late,’ he said.’ I don’t like getting up early in the morning.’
Two minutes later they were in the boat and on their way to the 
fishing grounds.
Twenty minutes after they had begun fishing, they caught their first 
fish. ‘Isn’t it beautiful?’ laughed Mike, holding up a large fish. Soon all 
five boys were pulling fish into the boat.
‘How many have we got now?’ asked John, three hours later. They 
counted them.
‘Twenty-six,’ said Bill. ‘Twelve big fish and fourteen small ones.’
‘Great!’ said Terry. ‘We’ve caught enough. Let’s go back.’ But they 
couldn’t start the motor.
‘I don’t understand,’ said Terry. ‘It worked on the way out.’ ‘Never 
mind,’ Jack answered. Get the oars out. We’ll row back.’
They rowed for three hours. It was hard work. When the
boys reached the beach, they were very hot and very tired but very 
happy.
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** careless (مهمل/مستهتر), run out of petrol (نفد الوقود), drifted (انجرف مع التيارات), rescue helicopter (طائرة إنقاذ)

## 3. Grammar & Language Focus:
- **Target Structure:** Past continuous vs past simple in an emergency narrative: ''While they were fishing, the motor stopped.''

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 8, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'careless (مهمل/مستهتر), run out of petrol (نفد الوقود), drifted (انجرف مع التيارات), rescue helicopter (طائرة إنقاذ)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Past continuous vs past simple in an emergency narrative: ''While they were fishing, the motor stopped.''', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Consequences of negligence', 'What mistake did Terry make before setting sail?', 'He did not check his fuel tank, forgot lifejackets, and took no emergency radio.', 'Neglecting basic safety rules leads to life-threatening distress at sea.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Terry''s boat was in grave danger at sea because he ran out of:', '["petrol (fuel)", "water to swim in", "salt", "passengers"]'::jsonb, '"petrol (fuel)"'::jsonb, 'The motor stopped working because the fuel tank was empty.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Unit 5: Safety: Terry''s boat
*(Pupil''s Book Page 42)*

## 1. Textbook Passage & Dialogue:
```text
42
Terry’s boat
5.13   
   Read and answer.    WB Page 85
‘Where’s Tom?’ asked Terry. ‘He’s late.’
The other three boys did not answer. Just then Tom arrived.
‘Sorry I’m late,’ he said.’ I don’t like getting up early in the morning.’
Two minutes later they were in the boat and on their way to the 
fishing grounds.
Twenty minutes after they had begun fishing, they caught their first 
fish. ‘Isn’t it beautiful?’ laughed Mike, holding up a large fish. Soon all 
five boys were pulling fish into the boat.
‘How many have we got now?’ asked John, three hours later. They 
counted them.
‘Twenty-six,’ said Bill. ‘Twelve big fish and fourteen small ones.’
‘Great!’ said Terry. ‘We’ve caught enough. Let’s go back.’ But they 
couldn’t start the motor.
‘I don’t understand,’ said Terry. ‘It worked on the way out.’ ‘Never 
mind,’ Jack answered. Get the oars out. We’ll row back.’
They rowed for three hours. It was hard work. When the
boys reached the beach, they were very hot and very tired but very 
happy.
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** careless (مهمل/مستهتر), run out of petrol (نفد الوقود), drifted (انجرف مع التيارات), rescue helicopter (طائرة إنقاذ)

## 3. Grammar & Language Focus:
- **Target Structure:** Past continuous vs past simple in an emergency narrative: ''While they were fishing, the motor stopped.''

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 5: Safety Terry''s boat Page 42 careless (مهمل/مستهتر), run out of petrol (نفد الوقود), drifted (انجرف مع التيارات), rescue helicopter (طائرة إنقاذ)', 42);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Tom and Tariq - the suitcases', 'Learn and master ''Tom and Tariq - the suitcases'', understand key vocabulary (suitcases (حقائب سفر), identical (متطابقة), baggage reclaim (استلام الأمتعة), mix-up (خلط/التباس)), and practice target grammar (Humorous narrative story; confusing identical suitcases; reported speech clues.).', '# Unit 5: Safety: Tom and Tariq - the suitcases
*(Pupil''s Book Page 43)*

## 1. Textbook Passage & Dialogue:
```text
43
Tom and Tariq the suitcases
5.14  5.15   
  Read a story. WB Pages 86 and 87
‘I’m sorry,’ I said.
‘It doesn’t matter,’ said the 
air-hostess.
‘I’ll get you another one.’ She 
tried to smile at me. There was 
orange juice everywhere - on 
the floor, on the seat, all over 
the dinner tray and all over the 
air-hostess.
‘Never mind.’ said Tariq. ‘Acci-
dents can happen to anyone.’
‘But why do they always hap-
pen to me?’ I asked.
Tariq and I were flying to Aus-
tralia to the World Youth Camp. 
I met Tariq when he got on at 
Bahrain .Now we were on our 
way to Brisbane. I was asleep 
when we landed.
‘We’re here,’ said Tariq. The 
air hostess smiled again when we 
got off the plane.
The man who looked at our 
passports was very friendly, 
but Tariq could not understand 
him. He spoke a different kind of 
English.
‘I hope they don’t all speak 
like that,’ said Tariq. ‘Let’s go 
and get our suitcases.’
AustrAliA
Brisbane
southport
Melbourne
Perth
sydney
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** suitcases (حقائب سفر), identical (متطابقة), baggage reclaim (استلام الأمتعة), mix-up (خلط/التباس)

## 3. Grammar & Language Focus:
- **Target Structure:** Humorous narrative story; confusing identical suitcases; reported speech clues.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 9, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'suitcases (حقائب سفر), identical (متطابقة), baggage reclaim (استلام الأمتعة), mix-up (خلط/التباس)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Humorous narrative story; confusing identical suitcases; reported speech clues.', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Airport baggage mix-up', 'What happened to Tom and Tariq''s luggage at the airport terminal?', 'They accidentally took someone else''s black suitcase that looked identical to theirs.', 'Identical bags without distinctive tags cause frequent luggage mix-ups.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'To avoid suitcase mix-ups at airports, passengers should attach a clear:', '["name and address luggage tag", "sticker with no name", "blank envelope", "mirror"]'::jsonb, '"name and address luggage tag"'::jsonb, 'Luggage tags with names ensure correct suitcase identification.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Unit 5: Safety: Tom and Tariq - the suitcases
*(Pupil''s Book Page 43)*

## 1. Textbook Passage & Dialogue:
```text
43
Tom and Tariq the suitcases
5.14  5.15   
  Read a story. WB Pages 86 and 87
‘I’m sorry,’ I said.
‘It doesn’t matter,’ said the 
air-hostess.
‘I’ll get you another one.’ She 
tried to smile at me. There was 
orange juice everywhere - on 
the floor, on the seat, all over 
the dinner tray and all over the 
air-hostess.
‘Never mind.’ said Tariq. ‘Acci-
dents can happen to anyone.’
‘But why do they always hap-
pen to me?’ I asked.
Tariq and I were flying to Aus-
tralia to the World Youth Camp. 
I met Tariq when he got on at 
Bahrain .Now we were on our 
way to Brisbane. I was asleep 
when we landed.
‘We’re here,’ said Tariq. The 
air hostess smiled again when we 
got off the plane.
The man who looked at our 
passports was very friendly, 
but Tariq could not understand 
him. He spoke a different kind of 
English.
‘I hope they don’t all speak 
like that,’ said Tariq. ‘Let’s go 
and get our suitcases.’
AustrAliA
Brisbane
southport
Melbourne
Perth
sydney
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** suitcases (حقائب سفر), identical (متطابقة), baggage reclaim (استلام الأمتعة), mix-up (خلط/التباس)

## 3. Grammar & Language Focus:
- **Target Structure:** Humorous narrative story; confusing identical suitcases; reported speech clues.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 5: Safety Tom and Tariq - the suitcases Page 43 suitcases (حقائب سفر), identical (متطابقة), baggage reclaim (استلام الأمتعة), mix-up (خلط/التباس)', 43);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Language review 4', 'Learn and master ''Language review 4'', understand key vocabulary (review (مراجعة), safety rules (قواعد السلامة), road signs), and practice target grammar (Consolidation of Unit 5: imperatives (Don''t... / Always...), modals of advice (should / shouldn''t), safety vocabulary.).', '# Unit 5: Safety: Language review 4
*(Pupil''s Book Page 45)*

## 1. Textbook Passage & Dialogue:
```text
45
Look!
Look!
Language review 4
Look!
1  Complete these sentences:
●  Did you make this cake ...?
●  I don''t like going out by ...
●  Did they hurt ... when they fell?
●  The picture fell oﬀ the wall by ...
I didn''t touch it.
●  We made ... sick by eating too
many cakes.
Conditions:  Type 1
singular
plural
myself 
ourselves
yourself 
yourselves
himself 
themselves
herself
itself
You shouldn’t run across 
the street.
You should walk across 
the street.
Don''t run across the street.
Never play in the kitchen.
Always keep medicine in a 
safe place.
Reﬂexive pronouns
Talking about something that may happen at a time in 
the future and the result
If we get loﬆ, we will use a compass.
If I see Peter, I won''t talk to him.
If I don''t pass my exams, my parents will be angry.
giving warnings  
Giving advice
imperatives
should + inﬁnitivee
Remember! No comma in this sentence: 
We will use a compass if we get lost.
2  Complete these sentences:
●  If I get a pen-friend, ...
●  If it rains on Friday, ...
●  If you help me with my homework, ...
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** review (مراجعة), safety rules (قواعد السلامة), road signs

## 3. Grammar & Language Focus:
- **Target Structure:** Consolidation of Unit 5: imperatives (Don''t... / Always...), modals of advice (should / shouldn''t), safety vocabulary.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 10, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'review (مراجعة), safety rules (قواعد السلامة), road signs', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Consolidation of Unit 5: imperatives (Don''t... / Always...), modals of advice (should / shouldn''t), safety vocabulary.', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Unit 5 Grammar Summary', 'Differentiate between an imperative warning and friendly advice.', 'Imperative warning: ''Don''t run across the road!'' (urgent command). Advice: ''You should look both ways.'' (recommendation).', 'Imperatives convey urgency; ''should'' conveys counsel.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Which of these is a direct safety imperative?', '["Don''t touch that broken glass!", "You might like to read.", "I think it is nice.", "She was sleeping."]'::jsonb, '"Don''t touch that broken glass!"'::jsonb, '''Don''t touch...'' is a direct negative imperative command for safety.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Unit 5: Safety: Language review 4
*(Pupil''s Book Page 45)*

## 1. Textbook Passage & Dialogue:
```text
45
Look!
Look!
Language review 4
Look!
1  Complete these sentences:
●  Did you make this cake ...?
●  I don''t like going out by ...
●  Did they hurt ... when they fell?
●  The picture fell oﬀ the wall by ...
I didn''t touch it.
●  We made ... sick by eating too
many cakes.
Conditions:  Type 1
singular
plural
myself 
ourselves
yourself 
yourselves
himself 
themselves
herself
itself
You shouldn’t run across 
the street.
You should walk across 
the street.
Don''t run across the street.
Never play in the kitchen.
Always keep medicine in a 
safe place.
Reﬂexive pronouns
Talking about something that may happen at a time in 
the future and the result
If we get loﬆ, we will use a compass.
If I see Peter, I won''t talk to him.
If I don''t pass my exams, my parents will be angry.
giving warnings  
Giving advice
imperatives
should + inﬁnitivee
Remember! No comma in this sentence: 
We will use a compass if we get lost.
2  Complete these sentences:
●  If I get a pen-friend, ...
●  If it rains on Friday, ...
●  If you help me with my homework, ...
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** review (مراجعة), safety rules (قواعد السلامة), road signs

## 3. Grammar & Language Focus:
- **Target Structure:** Consolidation of Unit 5: imperatives (Don''t... / Always...), modals of advice (should / shouldn''t), safety vocabulary.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 5: Safety Language review 4 Page 45 review (مراجعة), safety rules (قواعد السلامة), road signs', 45);


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part2_id, 'Unit 6: Helping others', 'Community services and helping professions (firefighters, social workers, paramedics), emergency responses, people with disabilities, special education teachers and schools, and language review.', 6, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'People who help others', 'Learn and master ''People who help others'', understand key vocabulary (firefighter (رجل إطفاء), paramedic (مسعف), social worker (أخصائي اجتماعي), volunteer (متطوع), community service (خدمة المجتمع)), and practice target grammar (Relative clauses with ''who'': ''A fireman is a person who puts out fires. A nurse is someone who takes care of the sick.'').', '# Unit 6: Helping others: People who help others
*(Pupil''s Book Page 46)*

## 1. Textbook Passage & Dialogue:
```text
People who help others
Unit 6
6.1   Read and write.     WB Pages  90 and 91
Unit 6
We serve you.
We serve the country.
Would you like to join us?
Some people have problems.  
Do you want to help them?  
Train to be a social worker 
Fire kills . 
 We save lives . 
Would you
 like to be
 a fireman
Do you like working outside ?  
Are you a good swimmer ? 
 be a life-guard and save a life
Do you like children?  
Are you kind and patient?  
Why not be a teacher?  
We need you.
 LIFE
 GUARD
A
B
Do you want 
to be a nurse?
C
D
E
F
46
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** firefighter (رجل إطفاء), paramedic (مسعف), social worker (أخصائي اجتماعي), volunteer (متطوع), community service (خدمة المجتمع)

## 3. Grammar & Language Focus:
- **Target Structure:** Relative clauses with ''who'': ''A fireman is a person who puts out fires. A nurse is someone who takes care of the sick.''

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'firefighter (رجل إطفاء), paramedic (مسعف), social worker (أخصائي اجتماعي), volunteer (متطوع), community service (خدمة المجتمع)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Relative clauses with ''who'': ''A fireman is a person who puts out fires. A nurse is someone who takes care of the sick.''', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Defining professions with ''who''', 'Define the role of a paramedic using a relative clause with ''who''.', 'A paramedic is a trained professional who provides emergency medical care at accidents.', '''Who'' links a person to their characteristic action or duty.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'A firefighter is a brave person who:', '["puts out fires and saves lives", "sells vegetables in market", "repairs watches and clocks", "flies passenger airplanes"]'::jsonb, '"puts out fires and saves lives"'::jsonb, 'Firefighters extinguish fires and rescue trapped individuals.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Unit 6: Helping others: People who help others
*(Pupil''s Book Page 46)*

## 1. Textbook Passage & Dialogue:
```text
People who help others
Unit 6
6.1   Read and write.     WB Pages  90 and 91
Unit 6
We serve you.
We serve the country.
Would you like to join us?
Some people have problems.  
Do you want to help them?  
Train to be a social worker 
Fire kills . 
 We save lives . 
Would you
 like to be
 a fireman
Do you like working outside ?  
Are you a good swimmer ? 
 be a life-guard and save a life
Do you like children?  
Are you kind and patient?  
Why not be a teacher?  
We need you.
 LIFE
 GUARD
A
B
Do you want 
to be a nurse?
C
D
E
F
46
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** firefighter (رجل إطفاء), paramedic (مسعف), social worker (أخصائي اجتماعي), volunteer (متطوع), community service (خدمة المجتمع)

## 3. Grammar & Language Focus:
- **Target Structure:** Relative clauses with ''who'': ''A fireman is a person who puts out fires. A nurse is someone who takes care of the sick.''

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 6: Helping others People who help others Page 46 firefighter (رجل إطفاء), paramedic (مسعف), social worker (أخصائي اجتماعي), volunteer (متطوع), community service (خدمة المجتمع)', 46);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'What to do in an emergency', 'Learn and master ''What to do in an emergency'', understand key vocabulary (emergency (حالة طوارئ), caller (المتصل), operator (مأمور المقسم), address (العنوان), calm (هادئ), service (خدمة)), and practice target grammar (Instructions and telephone dialogue for reporting emergencies (police, fire, ambulance); staying calm.).', '# Unit 6: Helping others: What to do in an emergency
*(Pupil''s Book Page 47)*

## 1. Textbook Passage & Dialogue:
```text
47
What to do in an emergency
6.4  6.5   Read and answer.   WB Pages  93 - 95
A    Fire
If there is a small fire, try to put it out quickly. 
Pour water on the fire or cover it with a blanket. 
Remember not to pour water on burning fat, oil or 
petrol. If you do, it will make the fire worse. A fire 
needs air, so close all windows and doors.
If there is a serious fire, follow these simple rules.
 First get everybody out of the house.
 Next call the fire brigade.
 Then warn people in the houses nearby.
B     Road accidents
If you see a serious car accident, call the police. 
If one of the cars does not stop, write down the 
number.
If somebody is hurt, follow these simple rules.
   If somebody is hurt, do not move them.
 Keep them warm .Put a blanket over them.
 Stop any bleeding with a bandage.
 Then call an ambulance.
C    Drowning
If you see somebody drowning, what do you do?
Follow these rules.
 If you are a poor swimmer, do not go into the 
water.
 Shout for help.
 Then .try to reach ‘the drowning person with a 
stick or a rope, or throw him a lifebelt.
 If you are a strong swimmer, swim to the drown-
ing person with a stick, a rope or a lifebelt.
  Tell the person to hold it. Then pull him to the 
beach.
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** emergency (حالة طوارئ), caller (المتصل), operator (مأمور المقسم), address (العنوان), calm (هادئ), service (خدمة)

## 3. Grammar & Language Focus:
- **Target Structure:** Instructions and telephone dialogue for reporting emergencies (police, fire, ambulance); staying calm.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'emergency (حالة طوارئ), caller (المتصل), operator (مأمور المقسم), address (العنوان), calm (هادئ), service (خدمة)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Instructions and telephone dialogue for reporting emergencies (police, fire, ambulance); staying calm.', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Calling emergency services', 'What two vital pieces of information must an emergency caller give immediately?', '1. What the emergency is (fire, injury, crime). 2. The exact location or address.', 'Emergency responders need location and nature of distress to dispatch teams.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'When dialling emergency telephone services, the most important thing to do is to:', '["stay calm and give your exact address clearly", "scream loudly and hang up", "sing a song", "whisper in secret"]'::jsonb, '"stay calm and give your exact address clearly"'::jsonb, 'Remaining calm allows clear communication of vital rescue details.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Unit 6: Helping others: What to do in an emergency
*(Pupil''s Book Page 47)*

## 1. Textbook Passage & Dialogue:
```text
47
What to do in an emergency
6.4  6.5   Read and answer.   WB Pages  93 - 95
A    Fire
If there is a small fire, try to put it out quickly. 
Pour water on the fire or cover it with a blanket. 
Remember not to pour water on burning fat, oil or 
petrol. If you do, it will make the fire worse. A fire 
needs air, so close all windows and doors.
If there is a serious fire, follow these simple rules.
 First get everybody out of the house.
 Next call the fire brigade.
 Then warn people in the houses nearby.
B     Road accidents
If you see a serious car accident, call the police. 
If one of the cars does not stop, write down the 
number.
If somebody is hurt, follow these simple rules.
   If somebody is hurt, do not move them.
 Keep them warm .Put a blanket over them.
 Stop any bleeding with a bandage.
 Then call an ambulance.
C    Drowning
If you see somebody drowning, what do you do?
Follow these rules.
 If you are a poor swimmer, do not go into the 
water.
 Shout for help.
 Then .try to reach ‘the drowning person with a 
stick or a rope, or throw him a lifebelt.
 If you are a strong swimmer, swim to the drown-
ing person with a stick, a rope or a lifebelt.
  Tell the person to hold it. Then pull him to the 
beach.
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** emergency (حالة طوارئ), caller (المتصل), operator (مأمور المقسم), address (العنوان), calm (هادئ), service (خدمة)

## 3. Grammar & Language Focus:
- **Target Structure:** Instructions and telephone dialogue for reporting emergencies (police, fire, ambulance); staying calm.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 6: Helping others What to do in an emergency Page 47 emergency (حالة طوارئ), caller (المتصل), operator (مأمور المقسم), address (العنوان), calm (هادئ), service (خدمة)', 47);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'People who need help', 'Learn and master ''People who need help'', understand key vocabulary (elderly (كبار السن), blind (كفيف/فاقد البصر), deaf (أصم), wheelchair (كرسي متحرك), support (دعم/مساندة)), and practice target grammar (Modal verbs of ability and empathy: can / cannot; supporting elderly and disabled community members.).', '# Unit 6: Helping others: People who need help
*(Pupil''s Book Page 48)*

## 1. Textbook Passage & Dialogue:
```text
48
People who need help
Susan is very clever. She reads a lot 
and she enjoys school work, but she 
is going deaf. She cannot understand 
the teacher because she cannot hear 
her very well. She needs to go to a 
special school.
Mike is not a clever boy. He learns 
very slowly and he is unhappy at 
school. The other boys laugh at him. 
Mike wants to learn and he wants 
friends. His teachers know that he 
is a slow learner. They are trying to 
find another school for him.
Jane is ten years old. She is strong 
and fit and she is clever, but she has a 
problem. She is going blind. She cannot 
see what the teacher writes on the board. 
She wants to stay at school and study 
because she would like to be a social 
worker.
David likes school and has lots of 
friends. A year ago he had an acci-
dent. A car hit him. Now he is disa-
bled and cannot move his legs. He 
has to use a wheelchair. He would 
like to do some sport.
Who?
Who?
Whose?
Whose?
Who?
6.9   Read and answer.   WB Page  99
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** elderly (كبار السن), blind (كفيف/فاقد البصر), deaf (أصم), wheelchair (كرسي متحرك), support (دعم/مساندة)

## 3. Grammar & Language Focus:
- **Target Structure:** Modal verbs of ability and empathy: can / cannot; supporting elderly and disabled community members.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'elderly (كبار السن), blind (كفيف/فاقد البصر), deaf (أصم), wheelchair (كرسي متحرك), support (دعم/مساندة)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Modal verbs of ability and empathy: can / cannot; supporting elderly and disabled community members.', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Community solidarity and kindness', 'How can students help an elderly or blind person at a busy road junction?', 'Ask politely: ''May I help you cross the street safely?'' and guide them across.', 'Polite offers of assistance demonstrate civic responsibility and respect.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'A person who is unable to see with their eyes is described as:', '["blind", "deaf", "lame", "mute"]'::jsonb, '"blind"'::jsonb, '''Blind'' refers to the condition of visual impairment or lack of sight.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Unit 6: Helping others: People who need help
*(Pupil''s Book Page 48)*

## 1. Textbook Passage & Dialogue:
```text
48
People who need help
Susan is very clever. She reads a lot 
and she enjoys school work, but she 
is going deaf. She cannot understand 
the teacher because she cannot hear 
her very well. She needs to go to a 
special school.
Mike is not a clever boy. He learns 
very slowly and he is unhappy at 
school. The other boys laugh at him. 
Mike wants to learn and he wants 
friends. His teachers know that he 
is a slow learner. They are trying to 
find another school for him.
Jane is ten years old. She is strong 
and fit and she is clever, but she has a 
problem. She is going blind. She cannot 
see what the teacher writes on the board. 
She wants to stay at school and study 
because she would like to be a social 
worker.
David likes school and has lots of 
friends. A year ago he had an acci-
dent. A car hit him. Now he is disa-
bled and cannot move his legs. He 
has to use a wheelchair. He would 
like to do some sport.
Who?
Who?
Whose?
Whose?
Who?
6.9   Read and answer.   WB Page  99
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** elderly (كبار السن), blind (كفيف/فاقد البصر), deaf (أصم), wheelchair (كرسي متحرك), support (دعم/مساندة)

## 3. Grammar & Language Focus:
- **Target Structure:** Modal verbs of ability and empathy: can / cannot; supporting elderly and disabled community members.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 6: Helping others People who need help Page 48 elderly (كبار السن), blind (كفيف/فاقد البصر), deaf (أصم), wheelchair (كرسي متحرك), support (دعم/مساندة)', 48);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Four special teachers', 'Learn and master ''Four special teachers'', understand key vocabulary (Braille (طريقة برايل للقراءة باللمس), sign language (لغة الإشارة), patient (صبور), dedicated (مخلص), inspire (يلهم)), and practice target grammar (Reading comprehension: dedication of specialized educators teaching Braille, sign language, and remedial skills.).', '# Unit 6: Helping others: Four special teachers
*(Pupil''s Book Page 49)*

## 1. Textbook Passage & Dialogue:
```text
49
Four special teachers
Can they help Susan, Mike, Jane and David?
I’m Jill. I teach my pupils how to read. 
They have to use special books. The 
words in these books are made of dots.
The girls read them with their fingers,
not with their eyes.
What?
When you  speak. your mouth  moves.  
If you watch somebody’s mouth, you can 
see what they are saying. This is called 
lip-reading. I teach my pupils how to do 
this and  how to make words with their 
hands. My name is Mandy.
What?
My name is Nick. Most of my pupils 
cannot walk. They have to use a wheel-
chair, but they want to play games like 
basketball or volleyball. I teach the
boys how to do this.
Who?
I’m Alan. My pupils need special help, 
so there are only five in my class. They 
work hard, but they learn very slowly. 
I teach  the boys how to learn  more 
quickly. I have to be very patient with 
them.
Who?
6.10   Read and answer.   WB Page  100
Jill
Nick
Mandy
Alan
blind.
disabled.
deaf.
slow learners.
boys
girls
teaches
who are
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** Braille (طريقة برايل للقراءة باللمس), sign language (لغة الإشارة), patient (صبور), dedicated (مخلص), inspire (يلهم)

## 3. Grammar & Language Focus:
- **Target Structure:** Reading comprehension: dedication of specialized educators teaching Braille, sign language, and remedial skills.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 4, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'Braille (طريقة برايل للقراءة باللمس), sign language (لغة الإشارة), patient (صبور), dedicated (مخلص), inspire (يلهم)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Reading comprehension: dedication of specialized educators teaching Braille, sign language, and remedial skills.', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Braille reading system', 'How do blind students read books in specialized schools?', 'They use the Braille system, feeling raised dots on paper with their fingertips.', 'Braille uses patterns of raised dots to represent letters and numbers.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Deaf people communicate with their teachers and friends using:', '["sign language", "loud speakers", "telephones only", "radio waves"]'::jsonb, '"sign language"'::jsonb, 'Sign language uses manual hand gestures and facial expressions to communicate.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Unit 6: Helping others: Four special teachers
*(Pupil''s Book Page 49)*

## 1. Textbook Passage & Dialogue:
```text
49
Four special teachers
Can they help Susan, Mike, Jane and David?
I’m Jill. I teach my pupils how to read. 
They have to use special books. The 
words in these books are made of dots.
The girls read them with their fingers,
not with their eyes.
What?
When you  speak. your mouth  moves.  
If you watch somebody’s mouth, you can 
see what they are saying. This is called 
lip-reading. I teach my pupils how to do 
this and  how to make words with their 
hands. My name is Mandy.
What?
My name is Nick. Most of my pupils 
cannot walk. They have to use a wheel-
chair, but they want to play games like 
basketball or volleyball. I teach the
boys how to do this.
Who?
I’m Alan. My pupils need special help, 
so there are only five in my class. They 
work hard, but they learn very slowly. 
I teach  the boys how to learn  more 
quickly. I have to be very patient with 
them.
Who?
6.10   Read and answer.   WB Page  100
Jill
Nick
Mandy
Alan
blind.
disabled.
deaf.
slow learners.
boys
girls
teaches
who are
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** Braille (طريقة برايل للقراءة باللمس), sign language (لغة الإشارة), patient (صبور), dedicated (مخلص), inspire (يلهم)

## 3. Grammar & Language Focus:
- **Target Structure:** Reading comprehension: dedication of specialized educators teaching Braille, sign language, and remedial skills.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 6: Helping others Four special teachers Page 49 Braille (طريقة برايل للقراءة باللمس), sign language (لغة الإشارة), patient (صبور), dedicated (مخلص), inspire (يلهم)', 49);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Two special schools', 'Learn and master ''Two special schools'', understand key vocabulary (special school (مدرسة خاصة لرعاية ذوي الاحتياجات), facilities (مرافق), equal opportunities (تكافؤ الفرص), talent (موهبة)), and practice target grammar (Comparative reading: specialized school facilities for hearing and visually impaired children in Yemen.).', '# Unit 6: Helping others: Two special schools
*(Pupil''s Book Page 50)*

## 1. Textbook Passage & Dialogue:
```text
50
A very special school
Henshaw School
Henshaw school is a very special 
school. It is near Manchester and 
it does a very important job. It 
teaches boys and girls who are 
blind. These children cannot l earn 
in an ordinary school because 
they cannot read the books. They 
need a lot of help from teachers 
who have special training. There 
are twelve teachers and one 
hundred and thirty pupils at this 
school.
6.12   Read and answer.   WB Pages  102 and 103
 The pupils learn most of the 
subjects that you learn in your 
school, but because they are blind, 
they also learn Braille. This means 
they learn to read by touching dots 
with their fingers. All thei r books 
are in Braille. The school also has a 
lot of cassette recorders. When the 
pupils leave Henshaw School. they 
go to university or get jobs. Many 
of them train to be teachers.
This picture shows a page in Braille. How is the person 
reading the words! What is wrong with the reader?
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** special school (مدرسة خاصة لرعاية ذوي الاحتياجات), facilities (مرافق), equal opportunities (تكافؤ الفرص), talent (موهبة)

## 3. Grammar & Language Focus:
- **Target Structure:** Comparative reading: specialized school facilities for hearing and visually impaired children in Yemen.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 5, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'special school (مدرسة خاصة لرعاية ذوي الاحتياجات), facilities (مرافق), equal opportunities (تكافؤ الفرص), talent (موهبة)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Comparative reading: specialized school facilities for hearing and visually impaired children in Yemen.', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Inclusion in education', 'Why is establishing specialized schools for students with disabilities essential for society?', 'To guarantee every child''s right to quality education, build self-reliance, and integrate them fully into national development.', 'Equitable education unlocks the potential of all citizens.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Special schools help students with sensory impairments develop their abilities so they can be:', '["independent and productive citizens", "isolated from society", "prevented from learning", "neglected at home"]'::jsonb, '"independent and productive citizens"'::jsonb, 'Specialized education fosters autonomy, confidence, and civic participation.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Unit 6: Helping others: Two special schools
*(Pupil''s Book Page 50)*

## 1. Textbook Passage & Dialogue:
```text
50
A very special school
Henshaw School
Henshaw school is a very special 
school. It is near Manchester and 
it does a very important job. It 
teaches boys and girls who are 
blind. These children cannot l earn 
in an ordinary school because 
they cannot read the books. They 
need a lot of help from teachers 
who have special training. There 
are twelve teachers and one 
hundred and thirty pupils at this 
school.
6.12   Read and answer.   WB Pages  102 and 103
 The pupils learn most of the 
subjects that you learn in your 
school, but because they are blind, 
they also learn Braille. This means 
they learn to read by touching dots 
with their fingers. All thei r books 
are in Braille. The school also has a 
lot of cassette recorders. When the 
pupils leave Henshaw School. they 
go to university or get jobs. Many 
of them train to be teachers.
This picture shows a page in Braille. How is the person 
reading the words! What is wrong with the reader?
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** special school (مدرسة خاصة لرعاية ذوي الاحتياجات), facilities (مرافق), equal opportunities (تكافؤ الفرص), talent (موهبة)

## 3. Grammar & Language Focus:
- **Target Structure:** Comparative reading: specialized school facilities for hearing and visually impaired children in Yemen.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 6: Helping others Two special schools Page 50 special school (مدرسة خاصة لرعاية ذوي الاحتياجات), facilities (مرافق), equal opportunities (تكافؤ الفرص), talent (موهبة)', 50);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Tom and Tariq - the eggs', 'Learn and master ''Tom and Tariq - the eggs'', understand key vocabulary (carton of eggs (طبق بيض), fragile (قابل للكسر), trip over (يتعثر), scrambled (مبعثر/مخفوق), laugh (يضحك)), and practice target grammar (Humorous narrative; past simple sequence of mishaps; carrying fragile objects.).', '# Unit 6: Helping others: Tom and Tariq - the eggs
*(Pupil''s Book Page 52)*

## 1. Textbook Passage & Dialogue:
```text
52
Tom and Tariq - the eggs
‘Hello,’ we said. There were four other 
boys in our tent - Paul from France, 
Chuck from America, Hans from 
Germany and David from Kenya. I 
told them about my suitcase. They 
were all very kind and gave me 
everything that I needed.
On our first morning in the camp, 
we woke up early. I put on French 
trousers, an Arab shirt and a Kenyan 
sweater. The trousers were too big 
and the sweater was too small.
‘Never mind,’ said Tariq, laughing. 
‘Your case will be here soon.’ ‘I hope 
so,’ I said.
We had to cook breakfast for the 
whole camp. Hans and David had 
to make the fire and Paul had to 
6.14  6.15   
 Read a story.   WB Pages  103  and  104
make the tea. Chuck had to do the 
washing-up.
‘Tariq and Tom, you’re the cooks,’
said Rod  Border. ‘Scrambled eggs 
for fifty, please.’
‘What are scrambled eggs?’ asked 
Tariq.
‘Read this. Page twenty-three,’ said 
Rod. He gave Tariq a book - Camp 
Cooking.
‘Don’t burn them,’ said Rod, and 
went away.
‘Leave it to me,’ said Tariq. 
I put butter into a pan. Tariq broke 
seventy-five eggs into the pan and 
then I added milk, salt and pepper. 
Tariq began to cook the scrambled’ 
eggs - slowly. He didn’t burn them. 
They were delicious. Perfect.
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** carton of eggs (طبق بيض), fragile (قابل للكسر), trip over (يتعثر), scrambled (مبعثر/مخفوق), laugh (يضحك)

## 3. Grammar & Language Focus:
- **Target Structure:** Humorous narrative; past simple sequence of mishaps; carrying fragile objects.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 6, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'carton of eggs (طبق بيض), fragile (قابل للكسر), trip over (يتعثر), scrambled (مبعثر/مخفوق), laugh (يضحك)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Humorous narrative; past simple sequence of mishaps; carrying fragile objects.', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Narrative sequence comprehension', 'What mishap occurred when Tariq was carrying the fresh eggs home from the grocer?', 'He tripped over a stone, dropped the box, and all the eggs cracked.', 'Physical comedy in narratives highlights common childhood accidents.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Because eggs are very fragile, people must handle them:', '["carefully", "roughly", "carelessly", "angrily"]'::jsonb, '"carefully"'::jsonb, 'Fragile items break easily unless handled with gentle care.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Unit 6: Helping others: Tom and Tariq - the eggs
*(Pupil''s Book Page 52)*

## 1. Textbook Passage & Dialogue:
```text
52
Tom and Tariq - the eggs
‘Hello,’ we said. There were four other 
boys in our tent - Paul from France, 
Chuck from America, Hans from 
Germany and David from Kenya. I 
told them about my suitcase. They 
were all very kind and gave me 
everything that I needed.
On our first morning in the camp, 
we woke up early. I put on French 
trousers, an Arab shirt and a Kenyan 
sweater. The trousers were too big 
and the sweater was too small.
‘Never mind,’ said Tariq, laughing. 
‘Your case will be here soon.’ ‘I hope 
so,’ I said.
We had to cook breakfast for the 
whole camp. Hans and David had 
to make the fire and Paul had to 
6.14  6.15   
 Read a story.   WB Pages  103  and  104
make the tea. Chuck had to do the 
washing-up.
‘Tariq and Tom, you’re the cooks,’
said Rod  Border. ‘Scrambled eggs 
for fifty, please.’
‘What are scrambled eggs?’ asked 
Tariq.
‘Read this. Page twenty-three,’ said 
Rod. He gave Tariq a book - Camp 
Cooking.
‘Don’t burn them,’ said Rod, and 
went away.
‘Leave it to me,’ said Tariq. 
I put butter into a pan. Tariq broke 
seventy-five eggs into the pan and 
then I added milk, salt and pepper. 
Tariq began to cook the scrambled’ 
eggs - slowly. He didn’t burn them. 
They were delicious. Perfect.
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** carton of eggs (طبق بيض), fragile (قابل للكسر), trip over (يتعثر), scrambled (مبعثر/مخفوق), laugh (يضحك)

## 3. Grammar & Language Focus:
- **Target Structure:** Humorous narrative; past simple sequence of mishaps; carrying fragile objects.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 6: Helping others Tom and Tariq - the eggs Page 52 carton of eggs (طبق بيض), fragile (قابل للكسر), trip over (يتعثر), scrambled (مبعثر/مخفوق), laugh (يضحك)', 52);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Language review 5', 'Learn and master ''Language review 5'', understand key vocabulary (review (مراجعة), relative clause rules, summary), and practice target grammar (Consolidation of Unit 6: relative pronouns (who/which), emergency dialogues, community helping vocabulary.).', '# Unit 6: Helping others: Language review 5
*(Pupil''s Book Page 54)*

## 1. Textbook Passage & Dialogue:
```text
54
Language review 5
1  Complete these sentences:
●That''s the man ... taught me how to swim.
● Let''s go to the shop ... sells the best cakes.
● What''s the name of the person ...reads the news on TY?
Instructions with ''if'' - imperative or must (not)
2   Complete these instructions in 2 ways:
●  If there is a serious ﬁre, ...
●  If somebody is hurt, ...
Verb + to + inﬁnitive
Jill teaches people who are blind.
Braille is the language that blind people learn.
Susan goes to a school which has special teachers.
Use who for people. Use that or which for animals or things.
If you see an accident, call the police.
                                    you must call the police.
If oil is on ﬁre, don''t throw water on it.
                       you mustn''t throw water on it.
want to 
    + inf.
would  like to  + inf.
have to 
    + inf.
have got to     + inf.
I want to 
 travel round the world.
I''d like to 
 be a pilot.
I have to 
 go to bed at 9 o''clock.
I''ve got to
Look!
Look!
Adjective clauses
Look!
3   Ask and answer these questions:
●  What do you want to be?
●  Why do you want to be a ...?
●  What would you like to do now?
●  Do you have to help your mother in the house?
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** review (مراجعة), relative clause rules, summary

## 3. Grammar & Language Focus:
- **Target Structure:** Consolidation of Unit 6: relative pronouns (who/which), emergency dialogues, community helping vocabulary.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 7, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'review (مراجعة), relative clause rules, summary', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Consolidation of Unit 6: relative pronouns (who/which), emergency dialogues, community helping vocabulary.', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Relative pronouns: ''Who'' vs ''Which''', 'When do we use ''who'' versus ''which'' in relative clauses?', 'Use ''who'' for people; use ''which'' (or ''that'') for animals, objects, and concepts.', '''Who'' refers to human beings; ''which'' refers to non-humans.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'The doctor ________ treated my broken arm was very kind and skilled.', '["who", "which", "where", "when"]'::jsonb, '"who"'::jsonb, '''The doctor'' is a person, so the correct relative pronoun is ''who''.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Unit 6: Helping others: Language review 5
*(Pupil''s Book Page 54)*

## 1. Textbook Passage & Dialogue:
```text
54
Language review 5
1  Complete these sentences:
●That''s the man ... taught me how to swim.
● Let''s go to the shop ... sells the best cakes.
● What''s the name of the person ...reads the news on TY?
Instructions with ''if'' - imperative or must (not)
2   Complete these instructions in 2 ways:
●  If there is a serious ﬁre, ...
●  If somebody is hurt, ...
Verb + to + inﬁnitive
Jill teaches people who are blind.
Braille is the language that blind people learn.
Susan goes to a school which has special teachers.
Use who for people. Use that or which for animals or things.
If you see an accident, call the police.
                                    you must call the police.
If oil is on ﬁre, don''t throw water on it.
                       you mustn''t throw water on it.
want to 
    + inf.
would  like to  + inf.
have to 
    + inf.
have got to     + inf.
I want to 
 travel round the world.
I''d like to 
 be a pilot.
I have to 
 go to bed at 9 o''clock.
I''ve got to
Look!
Look!
Adjective clauses
Look!
3   Ask and answer these questions:
●  What do you want to be?
●  Why do you want to be a ...?
●  What would you like to do now?
●  Do you have to help your mother in the house?
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** review (مراجعة), relative clause rules, summary

## 3. Grammar & Language Focus:
- **Target Structure:** Consolidation of Unit 6: relative pronouns (who/which), emergency dialogues, community helping vocabulary.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 6: Helping others Language review 5 Page 54 review (مراجعة), relative clause rules, summary', 54);


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part2_id, 'Unit 7: Communications', 'Signs and non-verbal messages, postal systems and how letters travel across borders, history and evolution of communications technology, distress radio signals, and language review.', 7, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Signs and messages', 'Learn and master ''Signs and messages'', understand key vocabulary (signs (إشارات/رموز), public notices (لوحات إرشادية), international symbols (رموز دولية), prohibited (ممنوع), exit (مخرج)), and practice target grammar (Interpreting symbols and public signs: ''No smoking, No parking, Emergency exit, Fragile''.).', '# Unit 7: Communications: Signs and messages
*(Pupil''s Book Page 55)*

## 1. Textbook Passage & Dialogue:
```text
55
Signs and messages
7.1   7.2  Look and answer.   WB Pages  106-108
Unit 7
55
Unit 7
Arrivals 
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** signs (إشارات/رموز), public notices (لوحات إرشادية), international symbols (رموز دولية), prohibited (ممنوع), exit (مخرج)

## 3. Grammar & Language Focus:
- **Target Structure:** Interpreting symbols and public signs: ''No smoking, No parking, Emergency exit, Fragile''.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'signs (إشارات/رموز), public notices (لوحات إرشادية), international symbols (رموز دولية), prohibited (ممنوع), exit (مخرج)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Interpreting symbols and public signs: ''No smoking, No parking, Emergency exit, Fragile''.', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Interpreting public symbol signs', 'What does a red circle with a diagonal red line across a cigarette indicate?', 'No smoking is allowed in this area.', 'The red slashed circle universally indicates prohibition.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'A sign showing a running green figure towards an open door indicates an:', '["emergency exit", "entrance fee", "underground tunnel", "airport runway"]'::jsonb, '"emergency exit"'::jsonb, 'The green running figure is the international sign for an emergency exit.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Unit 7: Communications: Signs and messages
*(Pupil''s Book Page 55)*

## 1. Textbook Passage & Dialogue:
```text
55
Signs and messages
7.1   7.2  Look and answer.   WB Pages  106-108
Unit 7
55
Unit 7
Arrivals 
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** signs (إشارات/رموز), public notices (لوحات إرشادية), international symbols (رموز دولية), prohibited (ممنوع), exit (مخرج)

## 3. Grammar & Language Focus:
- **Target Structure:** Interpreting symbols and public signs: ''No smoking, No parking, Emergency exit, Fragile''.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 7: Communications Signs and messages Page 55 signs (إشارات/رموز), public notices (لوحات إرشادية), international symbols (رموز دولية), prohibited (ممنوع), exit (مخرج)', 55);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Sending a letter', 'Learn and master ''Sending a letter'', understand key vocabulary (stamp (طابع بريد), envelope (ظرف), postbox (صندوق بريد), postman (ساعي البريد), deliver (يسلّم)), and practice target grammar (Passive voice: Present Simple (''A letter is written, stamped, posted, sorted, and delivered'').).', '# Unit 7: Communications: Sending a letter
*(Pupil''s Book Page 56)*

## 1. Textbook Passage & Dialogue:
```text
56
Sending a letter
Every Friday Fuad writes to his pen-friend, Tom, in London. He posts 
the letter on Saturday morning. Tom usually gets it four days later.
These pictures show what happens in these four days, but they are 
in the wrong order. Put them in the correct order.
I write a letter to Tom on Friday 
and then post it in this postbox 
on Saturday.
Hi, I’m Mark. I’m a postman and I 
deliver letters to people’s homes.
Hello, I’m  Ali and my job is to 
collect letters from the postboxes. 
I put them into a sack and then 
take the sack to the main Post 
Office.
I’m Abdullah and this is Qasim. 
First we sort the letters. We put 
them into different sacks for dif-
ferent countries.
I’m Mohammed and this is Taha. 
We send these sacks of letters to 
different towns and countries by 
road, air and sea.
My name is Kate. I work in London 
and I sort the letters.
7.3   Read and answer.     WB Page  109
A
B
C
D
F
E
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** stamp (طابع بريد), envelope (ظرف), postbox (صندوق بريد), postman (ساعي البريد), deliver (يسلّم)

## 3. Grammar & Language Focus:
- **Target Structure:** Passive voice: Present Simple (''A letter is written, stamped, posted, sorted, and delivered'').

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'stamp (طابع بريد), envelope (ظرف), postbox (صندوق بريد), postman (ساعي البريد), deliver (يسلّم)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Passive voice: Present Simple (''A letter is written, stamped, posted, sorted, and delivered'').', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Passive Voice in a process', 'Describe the journey of a letter using the Present Simple Passive.', 'The letter is written, an envelope is stamped, and it is posted in the postbox.', 'Process descriptions use ''is/are + past participle'' to focus on the object and actions.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'After letters are dropped in the postbox, they are collected and ________ by postal workers.', '["sorted", "sorting", "sorts", "sort"]'::jsonb, '"sorted"'::jsonb, 'Passive voice structure: ''are'' + past participle (''sorted'').', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Unit 7: Communications: Sending a letter
*(Pupil''s Book Page 56)*

## 1. Textbook Passage & Dialogue:
```text
56
Sending a letter
Every Friday Fuad writes to his pen-friend, Tom, in London. He posts 
the letter on Saturday morning. Tom usually gets it four days later.
These pictures show what happens in these four days, but they are 
in the wrong order. Put them in the correct order.
I write a letter to Tom on Friday 
and then post it in this postbox 
on Saturday.
Hi, I’m Mark. I’m a postman and I 
deliver letters to people’s homes.
Hello, I’m  Ali and my job is to 
collect letters from the postboxes. 
I put them into a sack and then 
take the sack to the main Post 
Office.
I’m Abdullah and this is Qasim. 
First we sort the letters. We put 
them into different sacks for dif-
ferent countries.
I’m Mohammed and this is Taha. 
We send these sacks of letters to 
different towns and countries by 
road, air and sea.
My name is Kate. I work in London 
and I sort the letters.
7.3   Read and answer.     WB Page  109
A
B
C
D
F
E
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** stamp (طابع بريد), envelope (ظرف), postbox (صندوق بريد), postman (ساعي البريد), deliver (يسلّم)

## 3. Grammar & Language Focus:
- **Target Structure:** Passive voice: Present Simple (''A letter is written, stamped, posted, sorted, and delivered'').

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 7: Communications Sending a letter Page 56 stamp (طابع بريد), envelope (ظرف), postbox (صندوق بريد), postman (ساعي البريد), deliver (يسلّم)', 56);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'How letters get to different countries', 'Learn and master ''How letters get to different countries'', understand key vocabulary (airmail (البريد الجوي), cargo plane (طائرة شحن), international delivery (تسليم دولي), sorted by country (مفروزة حسب الدولة)), and practice target grammar (International airmail and overland transport routes; passive voice continued.).', '# Unit 7: Communications: How letters get to different countries
*(Pupil''s Book Page 57)*

## 1. Textbook Passage & Dialogue:
```text
57
How letters get to different countries
7.4   Describe the pictures.   WB Pages 110 and 111
Use the table to talk about the pictures.
You don’t know all the names of the peo-
ple who work in your Post Office. do you? It 
doesn’t matter. You can still talk about how 
letters get from Yemen to other countries.
The sack
(It)
The letters
(They)
posted in a postbox.
put on a plane to London. 
delivered to people’s houses. 
collected and put into a sack. 
taken to the Post Office.
put into another sack.
sorted at the Post Office.
sorted again in London.
is
are
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** airmail (البريد الجوي), cargo plane (طائرة شحن), international delivery (تسليم دولي), sorted by country (مفروزة حسب الدولة)

## 3. Grammar & Language Focus:
- **Target Structure:** International airmail and overland transport routes; passive voice continued.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'airmail (البريد الجوي), cargo plane (طائرة شحن), international delivery (تسليم دولي), sorted by country (مفروزة حسب الدولة)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'International airmail and overland transport routes; passive voice continued.', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Airmail transit process', 'How are international letters transported across continents quickly?', 'They are sent as airmail aboard cargo airplanes.', 'Aviation facilitates rapid international mail distribution.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Letters sent to overseas countries are transported rapidly by:', '["airmail planes", "sailing rafts", "horses", "runners on foot"]'::jsonb, '"airmail planes"'::jsonb, 'Airmail is the standard mode for long-distance international postal transport.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Unit 7: Communications: How letters get to different countries
*(Pupil''s Book Page 57)*

## 1. Textbook Passage & Dialogue:
```text
57
How letters get to different countries
7.4   Describe the pictures.   WB Pages 110 and 111
Use the table to talk about the pictures.
You don’t know all the names of the peo-
ple who work in your Post Office. do you? It 
doesn’t matter. You can still talk about how 
letters get from Yemen to other countries.
The sack
(It)
The letters
(They)
posted in a postbox.
put on a plane to London. 
delivered to people’s houses. 
collected and put into a sack. 
taken to the Post Office.
put into another sack.
sorted at the Post Office.
sorted again in London.
is
are
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** airmail (البريد الجوي), cargo plane (طائرة شحن), international delivery (تسليم دولي), sorted by country (مفروزة حسب الدولة)

## 3. Grammar & Language Focus:
- **Target Structure:** International airmail and overland transport routes; passive voice continued.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 7: Communications How letters get to different countries Page 57 airmail (البريد الجوي), cargo plane (طائرة شحن), international delivery (تسليم دولي), sorted by country (مفروزة حسب الدولة)', 57);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'When and where?', 'Learn and master ''When and where?'', understand key vocabulary (invent (يخترع), discover (يكتشف), telephone (هاتف), printing press (مطبعة), centuries ago (منذ قرون)), and practice target grammar (Wh- questions for time and place in history: ''When was the telephone invented? Where was paper first made?'').', '# Unit 7: Communications: When and where?
*(Pupil''s Book Page 58)*

## 1. Textbook Passage & Dialogue:
```text
When and where?
7.6   Ask and answer.     WB Pages  113 and 114
This letter was written  on 
the twenty-first of January, 
nineteen ninety-seven. 
It was posted in Bahrain 
on the twenty-second of 
January. It was received in 
Sana’a on the twenty-fifth 
of January.
58
B
D
C
A
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** invent (يخترع), discover (يكتشف), telephone (هاتف), printing press (مطبعة), centuries ago (منذ قرون)

## 3. Grammar & Language Focus:
- **Target Structure:** Wh- questions for time and place in history: ''When was the telephone invented? Where was paper first made?''

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 4, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'invent (يخترع), discover (يكتشف), telephone (هاتف), printing press (مطبعة), centuries ago (منذ قرون)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Wh- questions for time and place in history: ''When was the telephone invented? Where was paper first made?''', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Historical passive questions', 'Form a question asking about the time of the telephone''s invention.', 'When was the telephone invented?', '''When + was/were + subject + past participle'' asks about historical dates.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Paper was first invented in ________ nearly two thousand years ago.', '["China", "England", "Australia", "Brazil"]'::jsonb, '"China"'::jsonb, 'Historical records credit ancient China with the invention of paper.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Unit 7: Communications: When and where?
*(Pupil''s Book Page 58)*

## 1. Textbook Passage & Dialogue:
```text
When and where?
7.6   Ask and answer.     WB Pages  113 and 114
This letter was written  on 
the twenty-first of January, 
nineteen ninety-seven. 
It was posted in Bahrain 
on the twenty-second of 
January. It was received in 
Sana’a on the twenty-fifth 
of January.
58
B
D
C
A
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** invent (يخترع), discover (يكتشف), telephone (هاتف), printing press (مطبعة), centuries ago (منذ قرون)

## 3. Grammar & Language Focus:
- **Target Structure:** Wh- questions for time and place in history: ''When was the telephone invented? Where was paper first made?''

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 7: Communications When and where? Page 58 invent (يخترع), discover (يكتشف), telephone (هاتف), printing press (مطبعة), centuries ago (منذ قرون)', 58);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Ways of sending messages', 'Learn and master ''Ways of sending messages'', understand key vocabulary (smoke signals (إشارات دخانية), carrier pigeons (الحمام الزاجل), telegraph (التلغراف), satellite (قمر صناعي), internet (الإنترنت)), and practice target grammar (Chronological development of communication: smoke signals, carrier pigeons, telegraph, radio, internet, mobile phones.).', '# Unit 7: Communications: Ways of sending messages
*(Pupil''s Book Page 59)*

## 1. Textbook Passage & Dialogue:
```text
59
Ways of sending messages
7.7   Read and answer.     WB Pages  114 and 116
In 670  Albarid was started. It was the first messenger ser-
vice in the Arab world. Men on horses carried messages 
along important routes. These were marked by posts stuck 
in the ground. Every ten kilometres there was a rest house. 
There the letters were given to another messenger. In this 
way messages were sent all over the Arab world.
These two ways of sending messages were
used in other parts of the old world.
In the tenth century, pigeons 
were used to send messag-
es between Egypt and Syria. 
Written messages were tied 
to the birds’ legs. Every day 
hundreds of pigeons flew 
from one country to the other. 
Urgent messages were sent 
with the best pigeons. They 
could fly from Cairo to Da-
mascus without stopping.
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** smoke signals (إشارات دخانية), carrier pigeons (الحمام الزاجل), telegraph (التلغراف), satellite (قمر صناعي), internet (الإنترنت)

## 3. Grammar & Language Focus:
- **Target Structure:** Chronological development of communication: smoke signals, carrier pigeons, telegraph, radio, internet, mobile phones.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 5, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'smoke signals (إشارات دخانية), carrier pigeons (الحمام الزاجل), telegraph (التلغراف), satellite (قمر صناعي), internet (الإنترنت)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Chronological development of communication: smoke signals, carrier pigeons, telegraph, radio, internet, mobile phones.', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Evolution of telecommunications', 'Contrast ancient long-distance communication with modern communication.', 'Ancients used smoke signals, drum beats, and carrier pigeons; modern people communicate instantly via satellites and the internet.', 'Technological evolution transformed transmission speed from days to milliseconds.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Before electronic cables and telegraphs, people sent urgent written messages across long distances using:', '["carrier pigeons", "submarines", "bicycles", "television sets"]'::jsonb, '"carrier pigeons"'::jsonb, 'Homing pigeons were historically trained to carry light messages over hundreds of miles.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Unit 7: Communications: Ways of sending messages
*(Pupil''s Book Page 59)*

## 1. Textbook Passage & Dialogue:
```text
59
Ways of sending messages
7.7   Read and answer.     WB Pages  114 and 116
In 670  Albarid was started. It was the first messenger ser-
vice in the Arab world. Men on horses carried messages 
along important routes. These were marked by posts stuck 
in the ground. Every ten kilometres there was a rest house. 
There the letters were given to another messenger. In this 
way messages were sent all over the Arab world.
These two ways of sending messages were
used in other parts of the old world.
In the tenth century, pigeons 
were used to send messag-
es between Egypt and Syria. 
Written messages were tied 
to the birds’ legs. Every day 
hundreds of pigeons flew 
from one country to the other. 
Urgent messages were sent 
with the best pigeons. They 
could fly from Cairo to Da-
mascus without stopping.
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** smoke signals (إشارات دخانية), carrier pigeons (الحمام الزاجل), telegraph (التلغراف), satellite (قمر صناعي), internet (الإنترنت)

## 3. Grammar & Language Focus:
- **Target Structure:** Chronological development of communication: smoke signals, carrier pigeons, telegraph, radio, internet, mobile phones.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 7: Communications Ways of sending messages Page 59 smoke signals (إشارات دخانية), carrier pigeons (الحمام الزاجل), telegraph (التلغراف), satellite (قمر صناعي), internet (الإنترنت)', 59);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Flight to Black Mountain', 'Learn and master ''Flight to Black Mountain'', understand key vocabulary (air traffic control (برج المراقبة الجوية), radar (رادار), distress call (نداء استغاثة - Mayday), turbulence (اضطراب جوي), landing strip (مدرج الهبوط)), and practice target grammar (Dramatic adventure narrative: radio communication between pilots and air traffic control tower in bad weather.).', '# Unit 7: Communications: Flight to Black Mountain
*(Pupil''s Book Page 61)*

## 1. Textbook Passage & Dialogue:
```text
61
Flight to Black Mountain
7.9  7.10  
   Read and check.  WB Pages 116  and 117
Mike:
Ed:
Mike:
Ed:
Mike:
Ed:
Mike:
Ed:
How far is it now, Ed?
What’s that, Mike?
(louder) How far is it now?
To Black Mountain? About eighty 
kilometres.
When will we get there?
Er, let’s see. What time is it now? 
Three o’clock.  
We’ll be there in half an hour.
Good. I don’t want to spend the 
night down there.
just look at that forest.
Yes. All those dangerous animals 
- lions, snakes and lots of little 
things that bite.
Ed:
Mike:
Ed:
Mike:
Ed:
Mike:
Are you OK. Mike?
Yes. I think so.
Thank God for that.
Now what do we do?
Don’t worry. I’ll call the airport.
Black Mountain Airport. Are you 
receiving me? Over... Nothing. 
The radio’s broken.
Ed, we’ve got a problem.
Mike:
Ed:
Mike:
Ed:
Hey! What’s happening?
No petrol.
Didn’t you put any in before we 
started?
Of course. But we haven’t
got any now. We’re going down. 
Hold on!
Mike and Ed work for an oil company. They are on 
their way to the oil field at Black Mountain.
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** air traffic control (برج المراقبة الجوية), radar (رادار), distress call (نداء استغاثة - Mayday), turbulence (اضطراب جوي), landing strip (مدرج الهبوط)

## 3. Grammar & Language Focus:
- **Target Structure:** Dramatic adventure narrative: radio communication between pilots and air traffic control tower in bad weather.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 6, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'air traffic control (برج المراقبة الجوية), radar (رادار), distress call (نداء استغاثة - Mayday), turbulence (اضطراب جوي), landing strip (مدرج الهبوط)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Dramatic adventure narrative: radio communication between pilots and air traffic control tower in bad weather.', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Aviation emergency radio call', 'What international distress call does a pilot transmit during a grave in-flight emergency?', '''Mayday! Mayday! Mayday!'' followed by the aircraft call sign, position, and problem.', '''Mayday'' is the universal voice distress signal in aviation and maritime operations.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'The universal emergency distress call used by pilots and ship captains on the radio is:', '["Mayday", "Hello", "Good morning", "Goodbye"]'::jsonb, '"Mayday"'::jsonb, '''Mayday'' (derived from French ''venez m''aider'') signifies life-threatening distress.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Unit 7: Communications: Flight to Black Mountain
*(Pupil''s Book Page 61)*

## 1. Textbook Passage & Dialogue:
```text
61
Flight to Black Mountain
7.9  7.10  
   Read and check.  WB Pages 116  and 117
Mike:
Ed:
Mike:
Ed:
Mike:
Ed:
Mike:
Ed:
How far is it now, Ed?
What’s that, Mike?
(louder) How far is it now?
To Black Mountain? About eighty 
kilometres.
When will we get there?
Er, let’s see. What time is it now? 
Three o’clock.  
We’ll be there in half an hour.
Good. I don’t want to spend the 
night down there.
just look at that forest.
Yes. All those dangerous animals 
- lions, snakes and lots of little 
things that bite.
Ed:
Mike:
Ed:
Mike:
Ed:
Mike:
Are you OK. Mike?
Yes. I think so.
Thank God for that.
Now what do we do?
Don’t worry. I’ll call the airport.
Black Mountain Airport. Are you 
receiving me? Over... Nothing. 
The radio’s broken.
Ed, we’ve got a problem.
Mike:
Ed:
Mike:
Ed:
Hey! What’s happening?
No petrol.
Didn’t you put any in before we 
started?
Of course. But we haven’t
got any now. We’re going down. 
Hold on!
Mike and Ed work for an oil company. They are on 
their way to the oil field at Black Mountain.
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** air traffic control (برج المراقبة الجوية), radar (رادار), distress call (نداء استغاثة - Mayday), turbulence (اضطراب جوي), landing strip (مدرج الهبوط)

## 3. Grammar & Language Focus:
- **Target Structure:** Dramatic adventure narrative: radio communication between pilots and air traffic control tower in bad weather.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 7: Communications Flight to Black Mountain Page 61 air traffic control (برج المراقبة الجوية), radar (رادار), distress call (نداء استغاثة - Mayday), turbulence (اضطراب جوي), landing strip (مدرج الهبوط)', 61);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'What would you do?', 'Learn and master ''What would you do?'', understand key vocabulary (hypothetical (افتراضي), survive (ينجو), dilemma (معضلة/مأزق), decision (قرار), flash (يومض)), and practice target grammar (Second Conditional for hypothetical scenarios: ''If you were lost in a storm, what would you do? I would call for help.'').', '# Unit 7: Communications: What would you do?
*(Pupil''s Book Page 63)*

## 1. Textbook Passage & Dialogue:
```text
63
What would you do?
7.11  7.12   
   Read and check.   WB Pages 118  and 119
Ahmed, Fuad and Talal 
are discussing Mike
and Ed’s problem.
Ahmed:
Fuad:
Ahmed:
Talal:
Ahmed:
Talal:
Ahmed:
Fuad:
Ahmed:
Talal:
Fuad:
Talal:
Fuad:
OK. Let’s think. If you were Mike and Ed, 
what would you do?
Well, if I had a tent and some food, I’d stay 
there and wait.
But nobody knows where they are. I think 
that if I had some rope and a knife, I’d  
make a boat. Then I’d go down the river to 
the airport.
That would take too long. It’s 50 kilometres.
Yes, you’re right. I know! A fire! If I 
had some matches, I’d make a fire.
Why would you do that? It’s not cold.
If I made a fire and put wet leaves on 
it, there would be lots of smoke. The 
people at the airport would see the 
smoke and come and rescue us.
But perhaps the whole forest would 
catch fire. No, that’s too dangerous.
Well, any other ideas?
If I had a compass, I’d walk to the radio station 
and send a message. That’s the nearest  build-
ing  to the crash. It’s on.ly 20 kilometres away.
That would take you farther away from the 
airport. I think I’d try to get to the petrol station 
if the forest wasn’t so dangerous. It’s 30 kilo-
metres  from the crash, but it’s nearer the airport 
than the radio station is.
But the forest is full of dangerous animals. So 
that’s not a very good idea, is it?
Not really.
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** hypothetical (افتراضي), survive (ينجو), dilemma (معضلة/مأزق), decision (قرار), flash (يومض)

## 3. Grammar & Language Focus:
- **Target Structure:** Second Conditional for hypothetical scenarios: ''If you were lost in a storm, what would you do? I would call for help.''

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 7, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'hypothetical (افتراضي), survive (ينجو), dilemma (معضلة/مأزق), decision (قرار), flash (يومض)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Second Conditional for hypothetical scenarios: ''If you were lost in a storm, what would you do? I would call for help.''', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Second conditional pattern', 'Complete the conditional sentence: ''If I saw a car accident, I (call) ________ the emergency services immediately.''', 'would call', 'Second conditional structure: ''If + past simple, ... would + base verb''.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'If you ________ lost in the desert at night, what would you do?', '["were", "are", "will be", "have been"]'::jsonb, '"were"'::jsonb, 'In hypothetical conditional sentences, the past tense ''were'' is used with all subjects.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Unit 7: Communications: What would you do?
*(Pupil''s Book Page 63)*

## 1. Textbook Passage & Dialogue:
```text
63
What would you do?
7.11  7.12   
   Read and check.   WB Pages 118  and 119
Ahmed, Fuad and Talal 
are discussing Mike
and Ed’s problem.
Ahmed:
Fuad:
Ahmed:
Talal:
Ahmed:
Talal:
Ahmed:
Fuad:
Ahmed:
Talal:
Fuad:
Talal:
Fuad:
OK. Let’s think. If you were Mike and Ed, 
what would you do?
Well, if I had a tent and some food, I’d stay 
there and wait.
But nobody knows where they are. I think 
that if I had some rope and a knife, I’d  
make a boat. Then I’d go down the river to 
the airport.
That would take too long. It’s 50 kilometres.
Yes, you’re right. I know! A fire! If I 
had some matches, I’d make a fire.
Why would you do that? It’s not cold.
If I made a fire and put wet leaves on 
it, there would be lots of smoke. The 
people at the airport would see the 
smoke and come and rescue us.
But perhaps the whole forest would 
catch fire. No, that’s too dangerous.
Well, any other ideas?
If I had a compass, I’d walk to the radio station 
and send a message. That’s the nearest  build-
ing  to the crash. It’s on.ly 20 kilometres away.
That would take you farther away from the 
airport. I think I’d try to get to the petrol station 
if the forest wasn’t so dangerous. It’s 30 kilo-
metres  from the crash, but it’s nearer the airport 
than the radio station is.
But the forest is full of dangerous animals. So 
that’s not a very good idea, is it?
Not really.
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** hypothetical (افتراضي), survive (ينجو), dilemma (معضلة/مأزق), decision (قرار), flash (يومض)

## 3. Grammar & Language Focus:
- **Target Structure:** Second Conditional for hypothetical scenarios: ''If you were lost in a storm, what would you do? I would call for help.''

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 7: Communications What would you do? Page 63 hypothetical (افتراضي), survive (ينجو), dilemma (معضلة/مأزق), decision (قرار), flash (يومض)', 63);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Tom and Tariq - in the mountains', 'Learn and master ''Tom and Tariq - in the mountains'', understand key vocabulary (mirror reflection (انعكاس المرآة), flashlight (كشاف ضوئي), Morse code (شفرة مورس), mountain peak (قمة جبلية)), and practice target grammar (Narrative conclusion; using mirror reflections and flashlight signals to communicate across mountains.).', '# Unit 7: Communications: Tom and Tariq - in the mountains
*(Pupil''s Book Page 64)*

## 1. Textbook Passage & Dialogue:
```text
64
Tom and Tariq - in the mountains
7.14  7.15   
   Read a story.     WB Pages 120  and 121
‘Come on lads! Faster! Faster!’ 
Jim Cooper’s voice frightened 
the birds. I was walking along 
slowly, looking at the trees and 
the flowers. I did not see the 
stream. The water was very cold 
and my clothes were very wet.
‘Oh no,’ I said. ‘Why do these 
things always happen to me?’
‘You can go swimming at the 
camp,’said Tariq.
The sun was 
hot and soon my 
clothes were dry 
again. Jim Cooper 
was running up 
the mountain like a 
goat, but suddenly 
he slipped and fell.
‘Aaah!’ he 
screamed. ‘My leg?
It’s broken!’
Chuck and David 
found two sticks and tied them to 
Jim’s leg.
‘That’s better,’ said Jim, ‘but I 
can’t move. Two of you will have 
to go to the nearest farm and 
send a message. Can any of you 
drive?’
‘I can,’ said Tariq. ‘I drove a 
tractor on my uncle’s farm.’
‘Really?’ , asked, surprised.
‘And who can read a map and 
use a compass?’ asked Jim.
‘I can’t,’ said Paul.
‘Not me,’ said Hans.
‘I can,’ I said.
Now the others were sur-
prised. I don’t know why.
Tariq and I went back to the 
bus. I found the nearest town on 
the map and gave directions.
‘Turn left here. Right here. 
Now, straight on for ten kilo-
metres.’
The roads were bad and very 
dusty, but Tariq drove very well.
After an hour we saw some 
houses. ‘Stop at the first one,’ I 
said.
A young man opened the 
door.
‘Yes?’ he said.
‘Can you help us?’ said Tariq.
‘There’s been an accident. 
We have to send a message to 
Southport. It’s urgent!’
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** mirror reflection (انعكاس المرآة), flashlight (كشاف ضوئي), Morse code (شفرة مورس), mountain peak (قمة جبلية)

## 3. Grammar & Language Focus:
- **Target Structure:** Narrative conclusion; using mirror reflections and flashlight signals to communicate across mountains.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 8, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'mirror reflection (انعكاس المرآة), flashlight (كشاف ضوئي), Morse code (شفرة مورس), mountain peak (قمة جبلية)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Narrative conclusion; using mirror reflections and flashlight signals to communicate across mountains.', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Optical signalling in emergencies', 'How did the boys signal their location when their phone batteries died in the mountains?', 'They used a pocket mirror to flash sunlight towards the rescue team in the valley.', 'Mirrors reflect sunlight over great distances and require zero electrical power.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'On sunny days, lost hikers can signal distress across long distances using a:', '["pocket mirror reflecting sunlight", "black paper", "silent watch", "bottle of ink"]'::jsonb, '"pocket mirror reflecting sunlight"'::jsonb, 'Signal mirrors create brilliant flashes visible for miles.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Unit 7: Communications: Tom and Tariq - in the mountains
*(Pupil''s Book Page 64)*

## 1. Textbook Passage & Dialogue:
```text
64
Tom and Tariq - in the mountains
7.14  7.15   
   Read a story.     WB Pages 120  and 121
‘Come on lads! Faster! Faster!’ 
Jim Cooper’s voice frightened 
the birds. I was walking along 
slowly, looking at the trees and 
the flowers. I did not see the 
stream. The water was very cold 
and my clothes were very wet.
‘Oh no,’ I said. ‘Why do these 
things always happen to me?’
‘You can go swimming at the 
camp,’said Tariq.
The sun was 
hot and soon my 
clothes were dry 
again. Jim Cooper 
was running up 
the mountain like a 
goat, but suddenly 
he slipped and fell.
‘Aaah!’ he 
screamed. ‘My leg?
It’s broken!’
Chuck and David 
found two sticks and tied them to 
Jim’s leg.
‘That’s better,’ said Jim, ‘but I 
can’t move. Two of you will have 
to go to the nearest farm and 
send a message. Can any of you 
drive?’
‘I can,’ said Tariq. ‘I drove a 
tractor on my uncle’s farm.’
‘Really?’ , asked, surprised.
‘And who can read a map and 
use a compass?’ asked Jim.
‘I can’t,’ said Paul.
‘Not me,’ said Hans.
‘I can,’ I said.
Now the others were sur-
prised. I don’t know why.
Tariq and I went back to the 
bus. I found the nearest town on 
the map and gave directions.
‘Turn left here. Right here. 
Now, straight on for ten kilo-
metres.’
The roads were bad and very 
dusty, but Tariq drove very well.
After an hour we saw some 
houses. ‘Stop at the first one,’ I 
said.
A young man opened the 
door.
‘Yes?’ he said.
‘Can you help us?’ said Tariq.
‘There’s been an accident. 
We have to send a message to 
Southport. It’s urgent!’
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** mirror reflection (انعكاس المرآة), flashlight (كشاف ضوئي), Morse code (شفرة مورس), mountain peak (قمة جبلية)

## 3. Grammar & Language Focus:
- **Target Structure:** Narrative conclusion; using mirror reflections and flashlight signals to communicate across mountains.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 7: Communications Tom and Tariq - in the mountains Page 64 mirror reflection (انعكاس المرآة), flashlight (كشاف ضوئي), Morse code (شفرة مورس), mountain peak (قمة جبلية)', 64);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Language review 6', 'Learn and master ''Language review 6'', understand key vocabulary (review (مراجعة), passive voice transformation, conditional forms), and practice target grammar (Consolidation of Unit 7: Passive voice (Present and Past), communication history, Second Conditional (If + past, would + verb).).', '# Unit 7: Communications: Language review 6
*(Pupil''s Book Page 65)*

## 1. Textbook Passage & Dialogue:
```text
65
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** review (مراجعة), passive voice transformation, conditional forms

## 3. Grammar & Language Focus:
- **Target Structure:** Consolidation of Unit 7: Passive voice (Present and Past), communication history, Second Conditional (If + past, would + verb).

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 9, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'review (مراجعة), passive voice transformation, conditional forms', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Consolidation of Unit 7: Passive voice (Present and Past), communication history, Second Conditional (If + past, would + verb).', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Passive Voice transformation', 'Convert to passive: ''Alexander Graham Bell invented the telephone in 1876.''', 'The telephone was invented by Alexander Graham Bell in 1876.', 'Past simple passive: ''was/were + past participle''.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Millions of electronic emails ________ sent across the world every single minute.', '["are", "is", "was", "has"]'::jsonb, '"are"'::jsonb, 'Plural subject ''emails'' requires ''are'' in the present passive.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Unit 7: Communications: Language review 6
*(Pupil''s Book Page 65)*

## 1. Textbook Passage & Dialogue:
```text
65
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** review (مراجعة), passive voice transformation, conditional forms

## 3. Grammar & Language Focus:
- **Target Structure:** Consolidation of Unit 7: Passive voice (Present and Past), communication history, Second Conditional (If + past, would + verb).

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 7: Communications Language review 6 Page 65 review (مراجعة), passive voice transformation, conditional forms', 65);


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part2_id, 'Unit 8: Winning medals', 'Sports, athletics, Olympic Games history and records, school sports day competitions, sportsmanship, and celebrating champions.', 8, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Sporting facts', 'Learn and master ''Sporting facts'', understand key vocabulary (Olympic Games (الألعاب الأولمبية), marathon (سباق الماراثون - 42.195 كم), gold medal (ميدالية ذهبية), silver (فضية), bronze (برونزية), record (رقم قياسي)), and practice target grammar (Superlative adjectives in sports records: ''The longest race, the fastest runner, the highest jump, the farthest throw.'').', '# Unit 8: Winning medals: Sporting facts
*(Pupil''s Book Page 66)*

## 1. Textbook Passage & Dialogue:
```text
66
Sporting facts
Unit 8
8.1   Read and write.     WB Page  125
What?     The loungest?      The highest?       The largest?   
         Who?         The farthest?        The fastest?
The Olympic Games take place every four 
years. The longest race in the Olympics is 
the Marathon. It is more than 40 kilometres 
long. The shortest race is the 100 metres. 
The 1992 Games took place in Barcelona 
from 25th July to 9th August. The fastest man 
in the 100 metres race was Linford Christie. 
Hasibah Bulmarakah won the 1500 metres 
and Khaled Sakkah won the 5,000 metres.
Everest is the highest mountain
in the world. On 29th May, 1953 
a New Zealander called Edmund 
Hillary and a Nepalese called
Tenzing Norkay were the first men 
to stand on the top of Everest.
Boats in the round-the-world sailing race 
cross the Indian, the Atlantic ‘and the 
Pacific Oceans. The Pacific Ocean is 
larger than the other two put together. It 
is the largest ocean in the world.
Mike Powell is one of the best long 
jumpers in the world. On 30th August, 
1991 he jumped 8.95 metres. This was 
the longest jump ever. Nobody has yet 
jumped farther.
1
2
3
4
Unit 8
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** Olympic Games (الألعاب الأولمبية), marathon (سباق الماراثون - 42.195 كم), gold medal (ميدالية ذهبية), silver (فضية), bronze (برونزية), record (رقم قياسي)

## 3. Grammar & Language Focus:
- **Target Structure:** Superlative adjectives in sports records: ''The longest race, the fastest runner, the highest jump, the farthest throw.''

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'Olympic Games (الألعاب الأولمبية), marathon (سباق الماراثون - 42.195 كم), gold medal (ميدالية ذهبية), silver (فضية), bronze (برونزية), record (رقم قياسي)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Superlative adjectives in sports records: ''The longest race, the fastest runner, the highest jump, the farthest throw.''', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Superlative in sporting records', 'What is the longest running race in the Olympic athletics program?', 'The Marathon, which is over 42 kilometres long.', 'The Olympic marathon commemorates the ancient Greek messenger''s historic run.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'The Olympic Games are a global sporting competition that takes place every:', '["four years", "two years", "ten years", "single year"]'::jsonb, '"four years"'::jsonb, 'The Olympic Games occur once every four years.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Unit 8: Winning medals: Sporting facts
*(Pupil''s Book Page 66)*

## 1. Textbook Passage & Dialogue:
```text
66
Sporting facts
Unit 8
8.1   Read and write.     WB Page  125
What?     The loungest?      The highest?       The largest?   
         Who?         The farthest?        The fastest?
The Olympic Games take place every four 
years. The longest race in the Olympics is 
the Marathon. It is more than 40 kilometres 
long. The shortest race is the 100 metres. 
The 1992 Games took place in Barcelona 
from 25th July to 9th August. The fastest man 
in the 100 metres race was Linford Christie. 
Hasibah Bulmarakah won the 1500 metres 
and Khaled Sakkah won the 5,000 metres.
Everest is the highest mountain
in the world. On 29th May, 1953 
a New Zealander called Edmund 
Hillary and a Nepalese called
Tenzing Norkay were the first men 
to stand on the top of Everest.
Boats in the round-the-world sailing race 
cross the Indian, the Atlantic ‘and the 
Pacific Oceans. The Pacific Ocean is 
larger than the other two put together. It 
is the largest ocean in the world.
Mike Powell is one of the best long 
jumpers in the world. On 30th August, 
1991 he jumped 8.95 metres. This was 
the longest jump ever. Nobody has yet 
jumped farther.
1
2
3
4
Unit 8
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** Olympic Games (الألعاب الأولمبية), marathon (سباق الماراثون - 42.195 كم), gold medal (ميدالية ذهبية), silver (فضية), bronze (برونزية), record (رقم قياسي)

## 3. Grammar & Language Focus:
- **Target Structure:** Superlative adjectives in sports records: ''The longest race, the fastest runner, the highest jump, the farthest throw.''

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 8: Winning medals Sporting facts Page 66 Olympic Games (الألعاب الأولمبية), marathon (سباق الماراثون - 42.195 كم), gold medal (ميدالية ذهبية), silver (فضية), bronze (برونزية), record (رقم قياسي)', 66);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'The school games', 'Learn and master ''The school games'', understand key vocabulary (sports day (يوم رياضي مدرسي), 100 metres race (سباق 100 متر), high jump (الوثب العالي), long jump (الوثب الطويل), winner (فائز), applaud (يصفق)), and practice target grammar (Past simple narrative of athletic events: ''Saleh ran in the 100 metres race. Ali won the high jump.'').', '# Unit 8: Winning medals: The school games
*(Pupil''s Book Page 67)*

## 1. Textbook Passage & Dialogue:
```text
67
The school games
8.3  Read and answer.
Bill,Tom and Simon were best in four events in their school 
games. They were best in two jumping events: the high jump and 
the long jump. They were best in two races: the 100 metres and 
the 200 metres.
Event
High jump
Long jump
100 metres
100 metres
Bill
1m 35
3m 90
14 secs
29 secs
Tom
1m 45
3m 50
13 secs
28 secs
Simon
1m 40
3m 60
15 secs
26 secs
Points
First place - 3 points
Second place - 2 points 
Third place - I point
Did Simon jump higher than Bill?
Who won the high jump?
Who jumped farther -Tom or Simon?
Who jumped the farthest?
Who won the 100 metres?
Did Simon run faster than Tom in the 200 metres?
At the end of the games which boy had the most points? Who 
had more points - Bill or Simon?
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** sports day (يوم رياضي مدرسي), 100 metres race (سباق 100 متر), high jump (الوثب العالي), long jump (الوثب الطويل), winner (فائز), applaud (يصفق)

## 3. Grammar & Language Focus:
- **Target Structure:** Past simple narrative of athletic events: ''Saleh ran in the 100 metres race. Ali won the high jump.''

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'sports day (يوم رياضي مدرسي), 100 metres race (سباق 100 متر), high jump (الوثب العالي), long jump (الوثب الطويل), winner (فائز), applaud (يصفق)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Past simple narrative of athletic events: ''Saleh ran in the 100 metres race. Ali won the high jump.''', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Reporting race outcomes', 'How do you report the winner of a 100m sprint race in the past tense?', 'Tariq ran the fastest and won first place in the 100 metres race.', '''Won'' is the irregular past tense of ''win''.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'The event in which athletes jump over a high horizontal bar without knocking it down is the:', '["high jump", "marathon", "swimming race", "relay race"]'::jsonb, '"high jump"'::jsonb, 'The high jump tests vertical leaping capability over an elevated crossbar.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Unit 8: Winning medals: The school games
*(Pupil''s Book Page 67)*

## 1. Textbook Passage & Dialogue:
```text
67
The school games
8.3  Read and answer.
Bill,Tom and Simon were best in four events in their school 
games. They were best in two jumping events: the high jump and 
the long jump. They were best in two races: the 100 metres and 
the 200 metres.
Event
High jump
Long jump
100 metres
100 metres
Bill
1m 35
3m 90
14 secs
29 secs
Tom
1m 45
3m 50
13 secs
28 secs
Simon
1m 40
3m 60
15 secs
26 secs
Points
First place - 3 points
Second place - 2 points 
Third place - I point
Did Simon jump higher than Bill?
Who won the high jump?
Who jumped farther -Tom or Simon?
Who jumped the farthest?
Who won the 100 metres?
Did Simon run faster than Tom in the 200 metres?
At the end of the games which boy had the most points? Who 
had more points - Bill or Simon?
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** sports day (يوم رياضي مدرسي), 100 metres race (سباق 100 متر), high jump (الوثب العالي), long jump (الوثب الطويل), winner (فائز), applaud (يصفق)

## 3. Grammar & Language Focus:
- **Target Structure:** Past simple narrative of athletic events: ''Saleh ran in the 100 metres race. Ali won the high jump.''

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 8: Winning medals The school games Page 67 sports day (يوم رياضي مدرسي), 100 metres race (سباق 100 متر), high jump (الوثب العالي), long jump (الوثب الطويل), winner (فائز), applaud (يصفق)', 67);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'What went wrong?', 'Learn and master ''What went wrong?'', understand key vocabulary (slipped (انزلق), false start (انطلاقة خاطئة), dropped the baton (أسقط عصا التتابع), sportsmanship (روح رياضية), consolation (مواساة)), and practice target grammar (Explaining reasons and excuses with ''because / so'': ''He slipped because the track was wet.'').', '# Unit 8: Winning medals: What went wrong?
*(Pupil''s Book Page 68)*

## 1. Textbook Passage & Dialogue:
```text
68
What went wrong at the school games?
8.5   
   Read aloud.
   Bill’s lucky to be in this race today.
 What do you mean?
   I was talking to him earlier.
 Yes?
   He went into the changing rooms, but 
he couldn’t find his running shoes.
 Why not?
   Tom had sold them to Simon.
    You’re joking! 
   That’s right. I am.
There are two events
in this sentence. Which 
happened first? How 
do you know?
   What are you doing here, John? You 
should be outside on the field.
 I missed my event. 
   Why? What happened?
 I woke up late. I didn’t have any money 
for the bus.
    When I got here, the race had started.
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** slipped (انزلق), false start (انطلاقة خاطئة), dropped the baton (أسقط عصا التتابع), sportsmanship (روح رياضية), consolation (مواساة)

## 3. Grammar & Language Focus:
- **Target Structure:** Explaining reasons and excuses with ''because / so'': ''He slipped because the track was wet.''

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'slipped (انزلق), false start (انطلاقة خاطئة), dropped the baton (أسقط عصا التتابع), sportsmanship (روح رياضية), consolation (مواساة)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Explaining reasons and excuses with ''because / so'': ''He slipped because the track was wet.''', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Expressing cause with ''because''', 'Explain why the relay team did not win the race.', 'They lost the race because one runner accidentally dropped the baton.', '''Because'' introduces the cause of an unfortunate outcome.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'In a 4x100m relay race, runners must pass a smooth wooden or metal stick called a ________ to the next teammate.', '["baton", "racket", "whistle", "rope"]'::jsonb, '"baton"'::jsonb, 'A baton is the cylinder handed over from one runner to another in relay races.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Unit 8: Winning medals: What went wrong?
*(Pupil''s Book Page 68)*

## 1. Textbook Passage & Dialogue:
```text
68
What went wrong at the school games?
8.5   
   Read aloud.
   Bill’s lucky to be in this race today.
 What do you mean?
   I was talking to him earlier.
 Yes?
   He went into the changing rooms, but 
he couldn’t find his running shoes.
 Why not?
   Tom had sold them to Simon.
    You’re joking! 
   That’s right. I am.
There are two events
in this sentence. Which 
happened first? How 
do you know?
   What are you doing here, John? You 
should be outside on the field.
 I missed my event. 
   Why? What happened?
 I woke up late. I didn’t have any money 
for the bus.
    When I got here, the race had started.
http://Yaman.E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** slipped (انزلق), false start (انطلاقة خاطئة), dropped the baton (أسقط عصا التتابع), sportsmanship (روح رياضية), consolation (مواساة)

## 3. Grammar & Language Focus:
- **Target Structure:** Explaining reasons and excuses with ''because / so'': ''He slipped because the track was wet.''

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 8: Winning medals What went wrong? Page 68 slipped (انزلق), false start (انطلاقة خاطئة), dropped the baton (أسقط عصا التتابع), sportsmanship (روح رياضية), consolation (مواساة)', 68);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Tom and Tariq - the medals', 'Learn and master ''Tom and Tariq - the medals'', understand key vocabulary (celebration (احتفال), teamwork (عمل جماعي), proud (فخور), trophy (كأس البطولة), medal ceremony (حفل توزيع الميداليات)), and practice target grammar (Course conclusion story; celebrating teamwork, achievement, friendship, and true sportsmanship.).', '# Unit 8: Winning medals: Tom and Tariq - the medals
*(Pupil''s Book Page 69)*

## 1. Textbook Passage & Dialogue:
```text
69
Tom and Tariq - the medals
8.8   
   Read a story.   WB Pages  132 - 135
‘If you see them, shout.’ shouted 
Dick Bird.
‘OK,’ shouted Tariq. They both 
had to shout because there was 
a lot of noise. We were in Dick 
Bird’s helicopter, flying over the 
mountains looking for the oth-
ers. Somewhere down there Jim 
Cooper was lying on the ground 
with a broken leg.
‘Follow that path, Dick,’ Tariq 
shouted again.
‘OK,’ said Dick.
Five minutes later I saw them.
‘Over: there!’ This time I 
shouted. Chuck, Paul, Hans and  
David were waving arms and 
jackets like flags in the wind.
We landed.
‘G’day, mate,’ said Dick.
‘G’day, mate,’ said Jim.
‘It means Hello,’ I told Tariq. 
Chuck and Hans tried to pick Jim up.
‘No, no,’ said Dick.’ You 
mustn’t move him. Not like that. 
You never know. It might be seri-
ous. We’ll make a stretcher.’
 Very carefully Tariq and I lift-
ed Jim on to our stretcher, made 
from two pieces of wood and 
three sweaters, and carried him 
to the helicopter. Then we got in.
‘I’ve been on the radio to 
Southport Hospital ,’ said Dick.’ 
They know we’re coming.’
‘What about the bus?’ asked 
Tariq.
‘Somebody from the town will 
drive it back,’ said Dick. Then 
the helicopter started and we 
couldn’t hear anything.
We left Jim at the hospital   
and a friend of Dick’s drove us 
back to the camp.
‘Tom! Tariq!’ somebody shout-
ed. It was Rod Border. He was 
running towards us.
‘What have we done now?’ I 
asked Tariq.
‘Well done,’ said Rod. ‘You 
were fantastic. You’re going to 
get a medal. Both of you. The 
WYC special medal.’
The next day everybody 
cheered as Rod Border pinned 
on Tariq’s medal.’
‘Thank you, Rod,’ said Tariq, 
smiling. Then Rod pinned on my 
medal. He pressed too hard.
‘ouch!!’ I screamed. ‘Ants! 
Ants!’ I shouted as I jumped into 
the pool. ‘Tom,’ said Tariq, laugh-
ing. ‘It was only this.’ He was 
holding up the pin of the medal.
‘Oh no,’ I said. ‘Why me? Why do 
these things always happen to me?’
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** celebration (احتفال), teamwork (عمل جماعي), proud (فخور), trophy (كأس البطولة), medal ceremony (حفل توزيع الميداليات)

## 3. Grammar & Language Focus:
- **Target Structure:** Course conclusion story; celebrating teamwork, achievement, friendship, and true sportsmanship.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 4, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', 'celebration (احتفال), teamwork (عمل جماعي), proud (فخور), trophy (كأس البطولة), medal ceremony (حفل توزيع الميداليات)', 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', 'Course conclusion story; celebrating teamwork, achievement, friendship, and true sportsmanship.', 2, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'True sportsmanship moral', 'What is the true spirit of sportsmanship celebrated in Unit 8?', 'Playing fairly, doing one''s best, respecting opponents, and congratulating the winners cheerfully.', 'Sportsmanship values respect, effort, and integrity above winning alone.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'At the award ceremony, the athlete who finishes in first place is awarded a:', '["gold medal", "bronze medal", "wooden stick", "yellow card"]'::jsonb, '"gold medal"'::jsonb, 'First place receives gold, second receives silver, and third receives bronze.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Unit 8: Winning medals: Tom and Tariq - the medals
*(Pupil''s Book Page 69)*

## 1. Textbook Passage & Dialogue:
```text
69
Tom and Tariq - the medals
8.8   
   Read a story.   WB Pages  132 - 135
‘If you see them, shout.’ shouted 
Dick Bird.
‘OK,’ shouted Tariq. They both 
had to shout because there was 
a lot of noise. We were in Dick 
Bird’s helicopter, flying over the 
mountains looking for the oth-
ers. Somewhere down there Jim 
Cooper was lying on the ground 
with a broken leg.
‘Follow that path, Dick,’ Tariq 
shouted again.
‘OK,’ said Dick.
Five minutes later I saw them.
‘Over: there!’ This time I 
shouted. Chuck, Paul, Hans and  
David were waving arms and 
jackets like flags in the wind.
We landed.
‘G’day, mate,’ said Dick.
‘G’day, mate,’ said Jim.
‘It means Hello,’ I told Tariq. 
Chuck and Hans tried to pick Jim up.
‘No, no,’ said Dick.’ You 
mustn’t move him. Not like that. 
You never know. It might be seri-
ous. We’ll make a stretcher.’
 Very carefully Tariq and I lift-
ed Jim on to our stretcher, made 
from two pieces of wood and 
three sweaters, and carried him 
to the helicopter. Then we got in.
‘I’ve been on the radio to 
Southport Hospital ,’ said Dick.’ 
They know we’re coming.’
‘What about the bus?’ asked 
Tariq.
‘Somebody from the town will 
drive it back,’ said Dick. Then 
the helicopter started and we 
couldn’t hear anything.
We left Jim at the hospital   
and a friend of Dick’s drove us 
back to the camp.
‘Tom! Tariq!’ somebody shout-
ed. It was Rod Border. He was 
running towards us.
‘What have we done now?’ I 
asked Tariq.
‘Well done,’ said Rod. ‘You 
were fantastic. You’re going to 
get a medal. Both of you. The 
WYC special medal.’
The next day everybody 
cheered as Rod Border pinned 
on Tariq’s medal.’
‘Thank you, Rod,’ said Tariq, 
smiling. Then Rod pinned on my 
medal. He pressed too hard.
‘ouch!!’ I screamed. ‘Ants! 
Ants!’ I shouted as I jumped into 
the pool. ‘Tom,’ said Tariq, laugh-
ing. ‘It was only this.’ He was 
holding up the pin of the medal.
‘Oh no,’ I said. ‘Why me? Why do 
these things always happen to me?’
http://E-learning-moe.edu.ye
اإلدارة العامــة للمناهج
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** celebration (احتفال), teamwork (عمل جماعي), proud (فخور), trophy (كأس البطولة), medal ceremony (حفل توزيع الميداليات)

## 3. Grammar & Language Focus:
- **Target Structure:** Course conclusion story; celebrating teamwork, achievement, friendship, and true sportsmanship.

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen.', 'English Grade 9 Pupil''s Book Unit 8: Winning medals Tom and Tariq - the medals Page 69 celebration (احتفال), teamwork (عمل جماعي), proud (فخور), trophy (كأس البطولة), medal ceremony (حفل توزيع الميداليات)', 69);


    RAISE NOTICE 'English Pupil''s Book (Units 1-8) successfully populated: 8 Units, 62 official Ministry lessons matching Contents page.';
END $$;
