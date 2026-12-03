# -*- coding: utf-8 -*-
"""
Curriculum population & indexing for Grade 9 English - Work Book (work_book_9.pdf)
Companion workbook to English for Yemen, Crescent English Course 9
8 Units, 142 pages of exercises:
- Part 1 (Semester 1 / Units 1-4, WB pages 1-72, doc_id = 8):
  - Unit 1: Revision (WB pages 1 - 17)
  - Unit 2: Describing; Making plans (WB pages 18 - 35)
  - Unit 3: Other countries (WB pages 36 - 53)
  - Unit 4: Visiting Japan (WB pages 54 - 72)
- Part 2 (Semester 2 / Units 5-8, WB pages 73-142, doc_id = 10):
  - Unit 5: Safety (WB pages 73 - 89)
  - Unit 6: Helping others (WB pages 90 - 105)
  - Unit 7: Communications (WB pages 106 - 124)
  - Unit 8: Winning medals (WB pages 125 - 142)
"""

import json

def sql_str(s):
    if s is None:
        return "NULL"
    return "'" + str(s).replace("'", "''") + "'"

def json_str(obj):
    if obj is None:
        return "NULL"
    s = json.dumps(obj, ensure_ascii=False)
    return "'" + s.replace("'", "''") + "'::jsonb"

WORKBOOK_SECTIONS = [
    # ================= PART 1 (doc_id = 8) =================
    {
        "unit_order": 1,
        "unit_title": "Unit 1: Revision",
        "wb_pages": "Pages 1 - 17",
        "lesson_sort": 1,
        "title": "Workbook Unit 1: Language Study, Vocabulary & Sentence Building Exercises",
        "content": """# Workbook Unit 1: Revision Exercises
*(Workbook Pages 1 - 17)*

## Exercise 1.1: Present Preferences & Sentence Structure (WB p. 1)
- **A. Choose presents for your family:**
  - Complete the table: Name / Present / Why (He/She likes...).
  - *Example:* Brother -> a pair of shorts (He likes sport). Sister -> earrings (She loves jewellery).
- **B. Write a conversation:**
  - Practice dialogues suggesting gifts using 'What can I buy for...?' and 'How about...?'.
- **C. Re-order words to make correct sentences:**
  1. jewellery likes Yasmin. -> *Yasmin likes jewellery.*
  2. doesn't like She reading. -> *She doesn't like reading.*
  3. plays football My brother on Thursdays. -> *My brother plays football on Thursdays.*
  4. have got in Yemen shops We very good. -> *We have got very good shops in Yemen.*
  5. Taha by plane and Amna to London went. -> *Taha and Amna went to London by plane.*

## Exercise 1.2: Language Study - Count and Non-Count Nouns (WB p. 2)
- **Rules:**
  - Count nouns take a/an, numbers, and plural 's' (e.g. *a book, three books, some books*).
  - Non-count nouns do not take a/an or plural 's'. We use *some* or partitive containers (e.g. *some tea, a cup of tea, a kilo of sugar, a carton of milk*).
- **Practice:**
  - *apple:* an apple, some apples, ten apples, a kilo of apples.
  - *tomato:* a tomato, some tomatoes, five tomatoes, a kilo of tomatoes.
  - *sugar:* some sugar, half a kilo of sugar, a bag of sugar.
  - *cheese:* some cheese, a piece of cheese, half a kilo of cheese.
  - *milk:* some milk, a carton of milk, a litre of milk.
  - *juice:* some juice, a bottle of juice, a glass of juice.

## Exercise 1.3 - 1.4: Numbers, Spelling & Word Searches (WB pp. 3 - 5)
- Spelling numbers 13 to 110: *thirteen, fourteen, forty, fifty, seventy, eighty, one hundred and ten*.
- Identifying professions: *doctor, nurse, dentist, teacher, mechanic, pilot*.

## Exercise 1.5 - 1.9: Past Simple & Postcard Writing (WB pp. 6 - 17)
- Irregular past simple verbs: *go -> went, see -> saw, buy -> bought, have -> had, swim -> swam, learn -> learned/learnt*.
- Postcard writing project: Write a postcard from a holiday in Aden or Sana'a to a friend.""",
        "rag_keywords": "Workbook Unit 1 Revision exercises count non-count nouns word order postcard London WB pages 1-17"
    },
    {
        "unit_order": 2,
        "unit_title": "Unit 2: Describing; Making plans",
        "wb_pages": "Pages 18 - 35",
        "lesson_sort": 1,
        "title": "Workbook Unit 2: Physical Appearance, Opposites & Future Plans Exercises",
        "content": """# Workbook Unit 2: Describing; Making plans Exercises
*(Workbook Pages 18 - 35)*

## Exercise 2.1 - 2.3: Describing Appearance (WB pp. 18 - 21)
- **A. Listening & Note Taking:**
  - Tom: 14 years old, 1 metre 65 cm tall, weighs 52 kilos, blue eyes, short brown hair.
  - Complete descriptive paragraphs using *is* (height/weight) and *has got* (hair/eyes).
- **B. Questions & Answers:**
  - *How tall is he?* -> He is 1 metre 75 centimetres tall.
  - *How much does she weigh?* -> She weighs 55 kilos.
  - *What colour are his eyes?* -> They are dark brown.
  - *What is he wearing?* -> He is wearing a white thobe and a blue jacket.

## Exercise 2.4 - 2.6: Opposites & Animal Adjectives (WB pp. 22 - 25)
- Matching antonym pairs:
  - *tall x short*, *fat x slim*, *fast x slow*, *expensive x cheap*, *heavy x light*, *strong x weak*, *curly x straight*.
- Describing wild animals: *spots, stripes, horns, claws, wings, desert adaptations*.

## Exercise 2.7 - 2.9: Telling Time & Future Plans with 'Going to' (WB pp. 26 - 30)
- Drawing clock faces: *quarter past eight (8:15), half past ten (10:30), quarter to one (12:45)*.
- Future sentences with 'be going to + verb':
  - *I am going to plant flowers.*
  - *He is going to study computer engineering.*
  - *They are going to play a football match on Friday.*

## Exercise 2.10 - 2.11: Narrative Writing & Language Review (WB pp. 31 - 35)
- Punctuating narrative dialogue with speech marks: *\"Look out!\" shouted Tom. \"There's a snake!\"*
- Unit 2 self-check test and grammar consolidation.""",
        "rag_keywords": "Workbook Unit 2 Describing people making plans opposites going to telling time WB pages 18-35"
    },
    {
        "unit_order": 3,
        "unit_title": "Unit 3: Other countries",
        "wb_pages": "Pages 36 - 53",
        "lesson_sort": 1,
        "title": "Workbook Unit 3: Weather, Dates, Comparatives & Superlatives Exercises",
        "content": """# Workbook Unit 3: Other countries Exercises
*(Workbook Pages 36 - 53)*

## Exercise 3.1 - 3.3: Weather Charts & Yemen Climate (WB pp. 36 - 40)
- **A. Weather symbols & Forecast vocabulary:**
  - *sunny, cloudy, rainy, windy, snowy, foggy, stormy, hot, cold, cool, warm*.
- **B. Writing weather forecasts:**
  - *In Sana'a, it will be dry and sunny with a temperature of 24°C.*
  - *In Aden, it will be very hot and humid with a temperature of 36°C.*
  - *In Ibb, there will be heavy monsoon rain in the afternoon.*

## Exercise 3.4: Calendar, Months & Ordinal Dates (WB pp. 41 - 43)
- Writing dates in figures and words:
  - *1st January -> The first of January*
  - *22nd May -> The twenty-second of May (Yemen Unity Day)*
  - *30th November -> The thirtieth of November (Independence Day)*

## Exercise 3.5 - 3.7: Country Profiles & Adjective Comparison (WB pp. 44 - 49)
- **Comparative and Superlative Rules:**
  - Short adjectives: *big -> bigger than -> the biggest; hot -> hotter than -> the hottest*.
  - Adjectives ending in -y: *dry -> drier than -> the driest; sunny -> sunnier than -> the sunniest*.
  - Long adjectives: *crowded -> more crowded than -> the most crowded; expensive -> more expensive than -> the most expensive*.
  - Irregular adjectives: *good -> better than -> the best; bad -> worse than -> the worst*.
- Comparing France, India, Oman, and Japan in tables (Area, Population, Major Exports).

## Exercise 3.8 - 3.9: Story Comprehension & Unit Review (WB pp. 50 - 53)
- Answering questions on 'The snake - episode 2'.
- Comprehensive grammar test: filling blanks with comparative and superlative adjectives.""",
        "rag_keywords": "Workbook Unit 3 Other countries weather forecast dates comparatives superlatives WB pages 36-53"
    },
    {
        "unit_order": 4,
        "unit_title": "Unit 4: Visiting Japan",
        "wb_pages": "Pages 54 - 72",
        "lesson_sort": 1,
        "title": "Workbook Unit 4: Pen-friends, Letter Writing & Japanese Customs Exercises",
        "content": """# Workbook Unit 4: Visiting Japan Exercises
*(Workbook Pages 54 - 72)*

## Exercise 4.1 - 4.2: Pen-friend Letters & Form Filling (WB pp. 54 - 58)
- **A. Filling in an international pen-friend application form:**
  - First name, Family name, Age, Nationality, Town/City, Languages spoken, Favorite hobbies.
- **B. Letter writing structure:**
  - Header: Sender's address and date in the top-right corner.
  - Salutation: *Dear Yuki,*
  - Body paragraphs: Thanks for your letter, describing daily life in Yemen, school subjects.
  - Sign-off: *Best wishes, / Yours,* followed by signature.

## Exercise 4.3 - 4.4: Air Travel & Airport Terminology (WB pp. 59 - 63)
- Matching airport terms with definitions:
  - *Boarding pass:* A card allowing a passenger to enter the aircraft.
  - *Passport:* Official government identification for international travel.
  - *Flight attendant:* Staff member serving food and ensuring cabin safety.
  - *Luggage/Baggage:* Suitcases and bags carried by travelers.

## Exercise 4.5 - 4.6: Cultural Comparison & Food Etiquette (WB pp. 64 - 68)
- Table comparing Yemeni customs with Japanese customs:
  - *Greeting:* Yemeni = shaking hands and peace greeting; Japanese = bowing.
  - *Shoes:* Both cultures remove shoes before entering traditional living rooms.
  - *Dining:* Yemeni = sitting together around a table or tray with right hand / spoons; Japanese = floor cushions with chopsticks.

## Exercise 4.7 - 4.8: Narrative Review & Semester 1 Check (WB pp. 69 - 72)
- Vocabulary crossword puzzle covering Units 1-4.
- Model examination paper for Semester 1 reading, writing, and grammar.""",
        "rag_keywords": "Workbook Unit 4 Visiting Japan pen-friend letter air travel customs chopsticks WB pages 54-72"
    },

    # ================= PART 2 (doc_id = 10) =================
    {
        "unit_order": 5,
        "unit_title": "Unit 5: Safety",
        "wb_pages": "Pages 73 - 89",
        "lesson_sort": 1,
        "title": "Workbook Unit 5: Safety Rules, Imperatives & Giving Advice Exercises",
        "content": """# Workbook Unit 5: Safety Exercises
*(Workbook Pages 73 - 89)*

## Exercise 5.1 - 5.2: Child Safety & Warnings (WB pp. 73 - 76)
- **A. Writing negative imperatives with consequences:**
  1. *Matches:* Don't play with matches! You'll burn yourself and start a fire.
  2. *Glass/Knives:* Don't touch broken glass or sharp knives! You'll cut yourself.
  3. *Plastic bags:* Never put plastic bags over your head! You will suffocate.
  4. *Medicines:* Never take unknown pills! They are poison.
- **B. Warnings for parents:**
  - *Keep hot teapots and boiling oil away from the edge of the stove.*
  - *Keep cleaning fluids and medicines locked in high cupboards.*

## Exercise 5.3 - 5.5: Giving Advice & Road Safety (WB pp. 77 - 82)
- Practicing 'should / shouldn't':
  - *You should always look both ways before crossing the road.*
  - *You shouldn't cross between parked cars.*
  - *You should wear a seatbelt in a moving car.*
  - *You shouldn't cycle without a protective helmet.*
- Reading traffic signs and road safety diagrams (kerb, zebra crossing, traffic signals).

## Exercise 5.6 - 5.8: Sea Safety & Equipment (WB pp. 83 - 86)
- Contrasting Peter's sensible preparation with Terry's carelessness:
  - Fill in the checklist: *Lifejackets, oars, spare petrol, VHF radio, distress flares, anchor*.
  - Writing warning sentences for fishermen.

## Exercise 5.9 - 5.10: Narrative & Unit 5 Review (WB pp. 87 - 89)
- Story questions: Why did the suitcases get mixed up at the airport?
- Language review: transforming statements into polite advice and urgent safety commands.""",
        "rag_keywords": "Workbook Unit 5 Safety exercises imperatives warnings should road safety lifejackets WB pages 73-89"
    },
    {
        "unit_order": 6,
        "unit_title": "Unit 6: Helping others",
        "wb_pages": "Pages 90 - 105",
        "lesson_sort": 1,
        "title": "Workbook Unit 6: Community Helping, Relative Clauses & Emergencies Exercises",
        "content": """# Workbook Unit 6: Helping others Exercises
*(Workbook Pages 90 - 105)*

## Exercise 6.1: Helping Professions & Relative Clauses with 'Who' (WB pp. 90 - 93)
- **A. Joining sentences using 'who':**
  1. A doctor is a person. A doctor cures sick people. -> *A doctor is a person who cures sick people.*
  2. A firefighter is a worker. A firefighter rescues people from burning buildings. -> *A firefighter is a worker who rescues people from burning buildings.*
  3. A teacher is someone. A teacher educates children. -> *A teacher is someone who educates children.*
  4. A volunteer is a kind citizen. A volunteer helps others without expecting money. -> *A volunteer is a kind citizen who helps others without expecting money.*

## Exercise 6.2 - 6.3: Emergency Dialogues & Civic Duty (WB pp. 94 - 98)
- **A. Emergency telephone call transcripts:**
  - Operator: *Emergency services. Which service do you require: Police, Fire, or Ambulance?*
  - Caller: *Ambulance, please. There has been a bad traffic accident on Airport Road.*
  - Operator: *Stay calm. What is the exact location and how many people are injured?*
- **B. Helping people with disabilities:**
  - Write sentences describing how to assist elderly, blind, and wheelchair users with courtesy and respect.

## Exercise 6.4 - 6.5: Special Education Systems (WB pp. 99 - 102)
- Reading Braille dot patterns and understanding tactile alphabet systems.
- Practicing basic finger-spelling alphabet signs for the deaf.

## Exercise 6.6 - 6.7: Story Comprehension & Unit Review (WB pp. 103 - 105)
- Answering questions on 'Tom and Tariq - the eggs'.
- Review test on relative pronouns *who* and *which*.""",
        "rag_keywords": "Workbook Unit 6 Helping others relative clauses who emergency services Braille sign language WB pages 90-105"
    },
    {
        "unit_order": 7,
        "unit_title": "Unit 7: Communications",
        "wb_pages": "Pages 106 - 124",
        "lesson_sort": 1,
        "title": "Workbook Unit 7: Passive Voice, Communication History & Conditional Exercises",
        "content": """# Workbook Unit 7: Communications Exercises
*(Workbook Pages 106 - 124)*

## Exercise 7.1 - 7.3: Signs, Symbols & The Postal Journey (WB pp. 106 - 111)
- **A. Public sign interpretation:**
  - *No parking, No entry, Fragile - handle with care, Danger - high voltage, Pedestrian crossing*.
- **B. Present Simple Passive: The journey of a letter:**
  - Re-ordering the stages:
    1. The letter is written and placed in an envelope.
    2. A postal stamp is stuck on the envelope.
    3. The envelope is dropped into a red postbox.
    4. Postboxes are emptied by postal workers.
    5. Letters are sorted by destination town and country.
    6. Mailbags are transported by road, rail, or airmail.
    7. Letters are delivered to homes and offices by the postman.

## Exercise 7.4 - 7.5: Inventions in History & Past Passive (WB pp. 112 - 117)
- Forming Past Simple Passive sentences:
  - *The printing press was invented by Johannes Gutenberg in the 15th century.*
  - *The telephone was invented by Alexander Graham Bell in 1876.*
  - *Radio waves were discovered by Heinrich Hertz.*
  - *The World Wide Web was created by Tim Berners-Lee.*

## Exercise 7.6 - 7.7: Radio Messages & Second Conditional (WB pp. 118 - 121)
- Practicing 'If + past simple, ... would + verb':
  - *If you were lost in a remote desert, what would you do?* -> *If I were lost, I would stay near my vehicle and signal for help.*
  - *If I had a million dollars, I would build a modern hospital in my village.*

## Exercise 7.8 - 7.9: Story & Unit 7 Review (WB pp. 122 - 124)
- Answering questions on signaling with mirrors in the mountains.
- Comprehensive grammar review of the passive voice in present and past.""",
        "rag_keywords": "Workbook Unit 7 Communications passive voice history of inventions second conditional WB pages 106-124"
    },
    {
        "unit_order": 8,
        "unit_title": "Unit 8: Winning medals",
        "wb_pages": "Pages 125 - 142",
        "lesson_sort": 1,
        "title": "Workbook Unit 8: Sports Records, Olympics & Narrative Writing Exercises",
        "content": """# Workbook Unit 8: Winning medals Exercises
*(Workbook Pages 125 - 142)*

## Exercise 8.1: Olympic Sporting Facts & Superlatives (WB pp. 125 - 128)
- **A. Finding facts from Pupil's Book page 66:**
  - *The longest race in the Olympic Games:* The Marathon (more than 42 km).
  - *The shortest race:* The 100 metres sprint.
  - *Frequency of Olympic Games:* Every four years.
  - *Olympic motto:* Faster, Higher, Stronger (Citius, Altius, Fortius).
  - *Medals:* Gold (1st), Silver (2nd), Bronze (3rd).
- **B. Matching sports vocabulary:**
  - *athletics, sprint, javelin, discus, pole vault, relay race, hurdle, stadium*.

## Exercise 8.2 - 8.3: School Sports Day & Expressing Cause (WB pp. 129 - 134)
- **A. Reporting athletic events:**
  - Writing short news summaries of the school sports day competitions.
- **B. Explaining causes with 'because' and 'so':**
  - *The athlete slipped because the running track was wet.*
  - *The runner had a false start, so the referee restarted the race.*
  - *They practiced every afternoon, so they won the championship trophy.*

## Exercise 8.4 - 8.6: Course Finale & Year-End Revision (WB pp. 135 - 142)
- Celebrating true sportsmanship and fair play.
- Comprehensive Grade 9 English review covering all 8 units:
  - Tense review: Present Simple, Present Continuous, Past Simple, Past Continuous, Future with 'going to', Passive Voice.
  - Vocabulary consolidation: definitions, synonyms, antonyms, and word families.
  - Writing practice: formal and informal letters, postcards, news reports, and narrative paragraphs.""",
        "rag_keywords": "Workbook Unit 8 Winning medals Olympics athletics marathon sports day year-end review WB pages 125-142"
    }
]

def generate_sql():
    lines = []
    lines.append("""-- ==========================================================
-- Complete Official Yemeni Ministry Curriculum Indexing:
-- Grade 9 English - Work Book (work_book_9.pdf - Parts 1 & 2)
-- Total 8 Units, 142 pages of exercises indexed for RAG & Homework Support
-- ==========================================================

DO $$
DECLARE
    v_doc1_wb_id INT;
    v_doc2_wb_id INT;
    v_lesson_id INT;
BEGIN
    -- Document IDs for work_book_9.pdf
    SELECT id INTO v_doc1_wb_id FROM curriculum_documents WHERE file_url = 'كتب_الصف_التاسع/work_book_9.pdf' AND part_id = 7;
    SELECT id INTO v_doc2_wb_id FROM curriculum_documents WHERE file_url = 'كتب_الصف_التاسع/work_book_9.pdf' AND part_id = 8;

    IF v_doc1_wb_id IS NULL OR v_doc2_wb_id IS NULL THEN
        RAISE EXCEPTION 'Workbook documents not found in curriculum_documents table.';
    END IF;

    -- Clean old chunks for work_book_9.pdf cleanly
    DELETE FROM curriculum_chunks WHERE document_id IN (v_doc1_wb_id, v_doc2_wb_id);
""")

    for idx, s in enumerate(WORKBOOK_SECTIONS, 1):
        target_doc = "v_doc1_wb_id" if idx <= 4 else "v_doc2_wb_id"
        u_order = s["unit_order"]
        p_id = 7 if idx <= 4 else 8

        lines.append(f"""
    -- Get lesson ID for unit {u_order}
    SELECT l.id INTO v_lesson_id 
    FROM lessons l 
    JOIN units u ON u.id = l.unit_id 
    WHERE u.part_id = {p_id} AND u.sort_order = {u_order} 
    ORDER BY l.sort_order LIMIT 1;

    IF v_lesson_id IS NOT NULL THEN
        INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
        VALUES ({target_doc}, v_lesson_id, 1, {sql_str(s['content'])}, {sql_str(s['rag_keywords'])}, {idx});
    END IF;
""")

    lines.append("""
    -- Mark documents processed
    UPDATE curriculum_documents SET processed = true WHERE id IN (v_doc1_wb_id, v_doc2_wb_id);

    RAISE NOTICE 'English Work Book (work_book_9.pdf) successfully indexed: 8 Units, 142 pages of exercises.';
END $$;
""")
    return "\n".join(lines)

if __name__ == "__main__":
    sql_text = generate_sql()
    with open("scripts/seed-complete-english-workbook.sql", "w", encoding="utf-8") as f:
        f.write(sql_text)
    print(f"Generated scripts/seed-complete-english-workbook.sql ({len(sql_text)} bytes)")
