# دليل بناء ونشر تطبيق Android – رفيق AI (APK Release & Debug)

يقدم هذا الدليل التفاصيل الكاملة والخطوات الدقيقة لبناء نسخة Android (APK) من منصة **«رفيق AI للطالب اليمني»** باستخدام إطار عمل **Capacitor** الرسمي المتوافق مع بنية React الحالية.

---

## 1. المتطلبات الأساسية لبيئة بناء Android

لبناء حزمة APK على جهاز محلي أو خادم CI/CD:

1. **Java Development Kit (JDK):** الإصدار 17 أو 21 (OpenJDK أو Eclipse Temurin).
2. **Android Studio & Android SDK:**
   - Android SDK Build-Tools (إصدار 34 أو أعلى)
   - Android SDK Platform 34 (Android 14)
   - متغير البيئة `ANDROID_HOME` يشير إلى مسار الـ SDK (مثال: `C:\Users\<USER>\AppData\Local\Android\Sdk`).
3. **Node.js & pnpm:** مثبتان وجاهزان في النظام.

---

## 2. خطوات تجهيز مشروع Android

### أ. تثبيت حزم Capacitor
من مسار واجهة التطبيق `artifacts/rafiq-ai`:

```bash
cd d:\rafiq-ai-project-clean\artifacts\rafiq-ai
pnpm add @capacitor/core
pnpm add -D @capacitor/cli @capacitor/android
```

### ب. تهيئة حزمة أندرويد
```bash
# إنشاء مجلد أندرويد المستقل
npx cap add android

# مزامنة ملفات الويب المبنية مع تطبيق أندرويد
pnpm run build
npx cap sync android
```

---

## 3. توليد مفتاح التوقيع الرقمي للإنتاج (Keystore Generation)

لإنتاج نسخة APK نهائية موثقة وموقعة ومقبولة للتثبيت وللنشر على المتاجر:

```bash
keytool -genkey -v -keystore rafiq-release-key.jks \
  -alias rafiq-key \
  -keyalg RSA \
  -keysize 2048 \
  -validity 10000 \
  -storepass RafiqAI@Secret2026 \
  -keypass RafiqAI@Secret2026 \
  -dname "CN=Rafiq AI, OU=EdTech, O=Rafiq Yemen, L=Sanaa, ST=Sanaa, C=YE"
```

> [!CAUTION]
> احفظ ملف `rafiq-release-key.jks` وكلمة المرور في مكان آمن ومشفر خارج مستودع Git، ولا تقم أبداً برفعه إلى المستودعات العامة.

---

## 4. بناء ملفات APK

### أ. بناء نسخة الاختبار (Debug APK)
```bash
cd artifacts/rafiq-ai/android
./gradlew assembleDebug
```
الملف الناتج:  
`artifacts/rafiq-ai/android/app/build/outputs/apk/debug/app-debug.apk`

### ب. بناء وتوقيع نسخة الإنتاج (Signed Release APK)

1. **بناء النسخة غير الموقعة:**
```bash
./gradlew assembleRelease
```
الملف الناتج:  
`artifacts/rafiq-ai/android/app/build/outputs/apk/release/app-release-unsigned.apk`

2. **توقيع الحزمة باستخدام `apksigner`:**
```bash
apksigner sign --ks rafiq-release-key.jks \
  --ks-key-alias rafiq-key \
  --ks-pass pass:RafiqAI@Secret2026 \
  --key-pass pass:RafiqAI@Secret2026 \
  --out rafiq-ai-v1.0.0-release.apk \
  artifacts/rafiq-ai/android/app/build/outputs/apk/release/app-release-unsigned.apk
```

3. **التحقق من صحة التوقيع:**
```bash
apksigner verify --verbose rafiq-ai-v1.0.0-release.apk
```

---

## 5. حالة البيئة المحلية الحالية

- تم تجهيز وإعداد ملف التكوين الرئيسي `capacitor.config.ts` بهوية التطبيق `org.rafiq.ai` واسم التطبيق العربي **رفيق AI** وخلفية الشاشة الزرقاء الرسمية.
- لم تكن حزمة Java JDK و Android SDK مثبتة ضمن مسار النظام المحلي `PATH` أثناء هذه الجلسة، لذلك يُنصح بتثبيت JDK 17 أو تشغيل خطوة البناء عبر بيئة Android Studio أو GitHub Actions الآلية.
