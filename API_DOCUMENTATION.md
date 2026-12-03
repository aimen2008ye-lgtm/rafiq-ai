# توثيق واجهات برمجة التطبيقات – API_DOCUMENTATION.md

يعمل خادم الخلفية على توفير نقاط نهاية RESTful موحدة تستقبل وترسل البيانات بصيغة JSON.

المسار الأساسي: `/api`

---

## 1. الفحص والمراقبة (Health)
- **`GET /api/healthz`**
  - الاستجابة: `{ "status": "ok" }`

---

## 2. المصادقة والمستخدمين (Auth)
- **`POST /api/auth/register`**
  - جسم الطلب: `{ "username": "student1", "password": "...", "fullName": "...", "gradeId": 9 }`
  - الاستجابة: الرمز المميز `token` وبيانات الطالب المنشأة.
- **`POST /api/auth/login`**
  - جسم الطلب: `{ "username": "admin", "password": "..." }`
  - الاستجابة: `{ "token": "...", "user": { ... } }`
- **`GET /api/auth/me`**
  - الترويسة: `Authorization: Bearer <TOKEN>`
  - الاستجابة: بيانات المستخدم الحالي المسجل.
- **`POST /api/auth/logout`**
  - مسح جلسة المستخدم.

---

## 3. المناهج والدروس (Lessons)
- **`GET /api/lessons?unitId=1`**
  - إرجاع قائمة دروس الوحدة المحددة.
- **`GET /api/lessons/:id`**
  - إرجاع الدرس بجميع أقسام الشرح (`sections`)، والأمثلة المحلولة (`examples`)، وتدريبات الفهم (`exercises`).

---

## 4. تدريب الطلاب والتقييم (Student & Practice)
- **`POST /api/student/practice/submit`**
  - جسم الطلب: `{ "exerciseId": 1, "answer": "{أ : أ عدد فردي، ١٠ < أ < ٢٠}" }`
  - الاستجابة:
    ```json
    {
      "exerciseId": 1,
      "isCorrect": true,
      "explanation": "عناصر المجموعة أعداد فردية أكبر من ١٠ وأصغر من ٢٠.",
      "feedback": "أحسنت! إجابتك صحيحة ودقيقة."
    }
    ```
- **`POST /api/student/progress`**
  - تسجيل إكمال الدرس أو تحديث الخطوة التي وصل إليها الطالب.
- **`GET /api/student/progress`**
  - إحصائيات الإنجاز، الدروس المكتملة، ونسبة الدقة.

---

## 5. الذكاء الاصطناعي (AI & Vision)
- **`POST /api/ai/chat`**
  - جسم الطلب:
    ```json
    {
      "message": "اشرح لي طريقة كتابة المجموعة بالصفة المميزة",
      "imageBase64": "...", // اختياري لصور المسائل
      "imageMimeType": "image/jpeg",
      "lessonId": 1,
      "mode": "ask"
    }
    ```
  - الاستجابة:
    ```json
    {
      "reply": "نص الشرح التفصيلي خطوة بخطوة بالمنهج اليمني...",
      "sources": [{ "title": "كتابة المجموعة بالصفة المميزة" }],
      "confidence": 0.95
    }
    ```

---

## 6. لوحة التحكم الإدارية (Admin)
*(تتطلب صلاحية مسؤول `role: admin`)*
- **`GET /api/admin/stats`**: إحصائيات الطلاب والدروس والأسئلة والأنشطة.
- **`GET /api/admin/curriculum-tree`**: جلب الشجرة الكاملة للمناهج.
- **`POST /api/admin/lessons`**: إضافة درس جديد للمنهج ونشره.
- **`POST /api/admin/exercises`**: إضافة تمرين أو مسألة لدرس محدد.
- **`POST /api/admin/settings`**: تحديث إعدادات النظام ومفاتيح الذكاء الاصطناعي.
