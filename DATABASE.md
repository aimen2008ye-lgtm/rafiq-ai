# دليل وهيكل قاعدة البيانات – DATABASE.md

تعتمد المنصة على قاعدة بيانات **PostgreSQL 18** مع استخدام **Drizzle ORM** لكتابة الاستعلامات وإدارة المخططات البرمجية.

---

## 1. مخطط الجداول (Entity Relationship)

```mermaid
erDiagram
    GRADES ||--o{ GRADE_SUBJECTS : contains
    SUBJECTS ||--o{ GRADE_SUBJECTS : contains
    GRADE_SUBJECTS ||--o{ PARTS : divides
    PARTS ||--o{ UNITS : includes
    UNITS ||--o{ LESSONS : contains
    LESSONS ||--o{ LESSON_SECTIONS : details
    LESSONS ||--o{ LESSON_EXAMPLES : demonstrates
    LESSONS ||--o{ LESSON_EXERCISES : evaluates
    USERS ||--o{ STUDENT_PROGRESS : tracks
    USERS ||--o{ STUDENT_EXERCISE_ATTEMPTS : logs
    USERS ||--o{ CONVERSATIONS : owns
    CONVERSATIONS ||--o{ MESSAGES : contains
```

---

## 2. تفاصيل الجداول

### أ. الهيكل التعليمي للمناهج:
1. **`grades`:** الصفوف الدراسية (الصف الأول حتى الصف الثالث الثانوي).
2. **`subjects`:** المواد الدراسية (الرياضيات، الفيزياء، الكيمياء، الأحياء، إلخ).
3. **`grade_subjects`:** جدول الربط بين الصف والمادة.
4. **`parts`:** أجزاء المواد (كل مادة تتكون من جزأين: الجزء الأول والجزء الثاني).
5. **`units`:** الوحدات الدراسية التابعة لكل جزء.
6. **`lessons`:** الدروس المدرسية وتتضمن الأهداف التعليمية والمحتوى العام وحالة النشر.
7. **`lesson_sections`:** أقسام الشرح التفصيلي للدرس (تمهيد، شرح المفاهيم، خلاصة).
8. **`lesson_examples`:** الأمثلة المحلولة خطوة بخطوة ودرجة صعوبتها وشرحها.
9. **`lesson_exercises`:** التمارين والأسئلة (اختيار من متعدد، إجابة قصيرة، حل بالخطوات).

### ب. المستخدمون والنشاط الطلابي:
10. **`users`:** حسابات الطلاب والمسؤولين وكلمات المرور المشفرة بواسطة `scrypt` والصلاحيات.
11. **`student_progress`:** حفظ تقدم الطالب في كل درس ونسبة إكماله.
12. **`student_exercise_attempts`:** سجل محاولات التمارين وإجابات الطالب ونسبة الدقة.

### ج. الذكاء الاصطناعي و RAG المناهج:
13. **`conversations`:** جلسات الدردشة والمحادثات التعليمية مع رفيق.
14. **`messages`:** الرسائل المتبادلة والنصوص والصور والمصادر المستند إليها.
15. **`curriculum_documents`:** ملفات وكتب المناهج الرسمية المرفوعة.
16. **`curriculum_chunks`:** نصوص وقطع الكتب المفهرسة للاسترجاع الدلالي.
17. **`system_settings`:** إعدادات النظام ومفاتيح الـ AI العامة.

---

## 3. الصيانة وتطبيق التغييرات
لدفع أي تحديث في المخطط البرمجي إلى قاعدة البيانات:
```bash
cd lib/db
pnpm run push
```
