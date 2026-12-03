/**
 * Capacitor Configuration for «رفيق AI للطالب اليمني – Rafiq AI»
 *
 * الاستخدام:
 * 1. بعد رفع المنصة سحابياً على رابط HTTPS (مثل https://rafiq-ai.onrender.com):
 *    $env:RAFIQ_LIVE_URL = "https://rafiq-ai.onrender.com"
 *    .\scripts\build-android-app.ps1
 * 2. افتح مجلد android في Android Studio لبناء ملف APK أو AAB لمتجر Google Play.
 */

const liveUrl = process.env.RAFIQ_LIVE_URL?.trim() || 'https://rafiq-ai-production-cf2b255f.up.railway.app';

const config = {
  appId: 'ye.rafiqai.student',
  appName: 'رفيق AI للطالب اليمني',
  webDir: 'dist/public',
  bundledWebRuntime: false,
  server: {
    androidScheme: 'https',
    ...(liveUrl ? { url: liveUrl, cleartext: false } : {}),
  },
  android: {
    backgroundColor: '#155da9',
    allowMixedContent: false,
    captureInput: true,
    webContentsDebuggingEnabled: false,
  },
  plugins: {
    SplashScreen: {
      launchShowDuration: 1500,
      launchAutoHide: true,
      backgroundColor: '#155da9',
      androidScaleType: 'CENTER_CROP',
      showSpinner: false,
    },
    StatusBar: {
      style: 'DARK',
      backgroundColor: '#155da9',
    },
  },
};

export default config;
