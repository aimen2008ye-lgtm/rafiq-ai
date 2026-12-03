# دليل إعداد البيئة المحلية والتشغيل – ENVIRONMENT_SETUP.md

يوضح هذا الدليل كيفية إعداد بيئة التطوير والتشغيل المحلي على أي جهاز جديد من الصفر.

---

## 1. متطلبات النظام
- **نظام التشغيل:** Windows 10/11، macOS، أو Linux.
- **Node.js:** الإصدار 20 LTS أو 22 LTS (تم الاختبار على v22.13.0).
- **pnpm:** الإصدار 10 أو 12 (تم التثبيت عبر `npm install -g pnpm`).
- **PostgreSQL:** الإصدار 15 أو أحدث (تم الاختبار على v18.0).

---

## 2. خطوات التثبيت والتشغيل المحلي

### أ. استنساخ المشروع وتثبيت الاعتماديات:
```bash
git clone <REPO_PATH> rafiq-ai
cd rafiq-ai

pnpm install
```

### ب. تهيئة قاعدة البيانات:
1. تأكد من أن خدمة PostgreSQL تعمل على المنفذ `5432`.
2. أنشئ قاعدة بيانات باسم `rafiq_ai`:
```sql
CREATE DATABASE rafiq_ai;
```
3. عدّل ملف `.env` في المجلد الرئيسي وداخل `artifacts/api-server/.env` بكلمة مرور خادمك:
```env
PORT=3001
NODE_ENV=development
DATABASE_URL=postgresql://postgres:YOUR_PASSWORD@localhost:5432/rafiq_ai
JWT_SECRET=rafiq-ai-secret-key-yemeni-curriculum-2026-secure
```
4. ادفع مخطط الجداول:
```bash
cd lib/db
pnpm run push
cd ../..
```

### ج. إدخال بيانات المستخدمين والدروس المعتمدة:
```bash
# تنفيذ بذر البيانات الأولية
psql -U postgres -h localhost -p 5432 -d rafiq_ai -f scripts/seed-initial-users.sql
```

### د. تشغيل التطبيق محلياً:

- **لتشغيل الواجهة الأمامية (Vite Dev Server على المنفذ 3000):**
```bash
pnpm --filter @workspace/rafiq-ai run dev
```

- **لتشغيل الخادم الخلفي (API Server على المنفذ 3001):**
```bash
pnpm --filter @workspace/api-server run start
```

- **لتشغيل المنصة المتكاملة بالكامل (Full-Stack Standalone على المنفذ 3001):**
```bash
pnpm run build
node --env-file=artifacts/api-server/.env artifacts/api-server/dist/index.mjs
```
ثم افتح المتصفح على: `http://localhost:3001/`

---

## 3. حل المشكلات الشائعة (Troubleshooting)

- **خطأ Rollup / Vite على نظام Windows:**
  - تم حل المشكلة بضبط المنفذ الافتراضي `PORT=3000` والمسار `BASE_PATH=/` في `artifacts/rafiq-ai/vite.config.ts`.
- **خطأ Corepack Signature Verification:**
  - يتم التجاوز باستخدام إصدار pnpm المثبت مباشرة في مجلد الـ npm العالمي:
    `C:\Users\<USER>\AppData\Roaming\npm\pnpm.cmd`
