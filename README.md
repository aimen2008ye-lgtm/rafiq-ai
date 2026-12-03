# رفيق AI للطالب اليمني – Rafiq AI

> المنصة التعليمية الذكية المتخصصة في المناهج والكتب المدرسية في الجمهورية اليمنية.

---

## 📖 حول المشروع

«رفيق AI» هو مساعد تعليمي افتراضي ذكي صُمم خصيصاً لمساعدة الطلاب اليمنيين على فهم مناهجهم الدراسية خطوة بخطوة. يعتمد النظام على بنية تعليمية متسلسلة تبدأ من:
**الصف الدراسي ← المادة ← الوحدة ← الجزء ← الدرس**

### الميزات الأساسية:
1. **قسم «اشرح لي»:** شرح تفاعلي للدروس من الصفر، المفاهيم الأساسية، الأمثلة المحلولة، وتوجيهات واضحة بالأرقام المشرقية.
2. **قسم «تدرّب»:** نظام تدريب تفاعلي يعرض سؤالاً واحداً في كل مرة، يتحقق من الإجابة، يقدم تفسيراً فورياً للأخطاء، ويحفظ نتائج التدريب.
3. **قسم «اسأل رفيق»:** مساعد دراسي متكامل يدعم الأسئلة النصية ورفع صور المسائل الرياضية والعلمية وتحليلها خطوة بخطوة بالذكاء الاصطناعي مع الاستناد للكتب الرسمية.
4. **الملف الدراسي والتقدم:** حفظ الدروس المنجزة وسجل الإتقان لكل طالب.
5. **لوحة تحكم المسؤول (Admin Dashboard):** إدارة المناهج والصفوف والمواد والدروس، وتعديل إعدادات ونماذج الذكاء الاصطناعي ومتابعة الإحصائيات.
6. **دعم كامل للأجهزة:** واجهة عربية متجاوبة 100% مع الهواتف الذكية والحواسيب مع جاهزية حزمة Android APK.

---

## 🛠️ البنية التقنية (Tech Stack)

- **Frontend:** React 19, TypeScript, Vite 7, Tailwind CSS, Radix UI / shadcn.
- **Backend:** Node.js 22, Express 5, Pino Logger, CORS.
- **Database:** PostgreSQL 18, Drizzle ORM, Drizzle Zod.
- **AI & RAG:** محرك هجين يجمع بين Google Gemini 1.5 Flash (نصوص وصور) ومحرك استرجاع محلي للمنهج اليمني.
- **Mobile:** Capacitor (Android).
- **Package Manager:** pnpm 12.18.0.

---

## 🚀 البدء السريع (Quick Start)

### 1. المتطلبات:
- Node.js >= 20
- pnpm >= 10
- PostgreSQL >= 15

### 2. إعداد قاعدة البيانات وملف البيئة:
أنشئ ملف `.env` في المجلد الرئيسي وفي `artifacts/api-server/.env`:
```env
PORT=3001
NODE_ENV=development
DATABASE_URL=postgresql://postgres:123456@localhost:5432/rafiq_ai
JWT_SECRET=rafiq-ai-secret-key-yemeni-curriculum-2026-secure
```

### 3. تثبيت الحزم ودفع المخطط:
```bash
pnpm install
cd lib/db
pnpm run push
```

### 4. تشغيل النظام:
- **تشغيل خادم الويب والخلفية الموحد (Production/Full-stack):**
```bash
pnpm --filter @workspace/api-server run start
```
- **تشغيل الواجهة في وضع التطوير (Dev mode):**
```bash
pnpm --filter @workspace/rafiq-ai run dev
```

---

## 👤 الحسابات التجريبية الافتراضية
- **حساب المسؤول (Admin):**
  - اسم المستخدم: `admin`
  - كلمة المرور: `AdminPassword123!`
- **حساب الطالب (Student):**
  - اسم المستخدم: `student`
  - كلمة المرور: `StudentPassword123!`

---

## 📚 التوثيق المرفق
- [هندسة النظام (ARCHITECTURE.md)](./ARCHITECTURE.md)
- [قاعدة البيانات (DATABASE.md)](./DATABASE.md)
- [توثيق الـ API (API_DOCUMENTATION.md)](./API_DOCUMENTATION.md)
- [إعداد البيئة (ENVIRONMENT_SETUP.md)](./ENVIRONMENT_SETUP.md)
- [دليل النشر والاستضافة (DEPLOYMENT.md)](./DEPLOYMENT.md)
- [بناء تطبيق Android (ANDROID_BUILD.md)](./ANDROID_BUILD.md)
- [حالة المشروع الشاملة (PROJECT_STATUS.md)](./PROJECT_STATUS.md)
