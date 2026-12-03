<#
.SYNOPSIS
  تجهيز ومزامنة مشروع تطبيق الأندرويد (Capacitor) لمنصة رفيق AI
.EXAMPLE
  $env:RAFIQ_LIVE_URL = "https://rafiq-ai.onrender.com"
  .\scripts\build-android-app.ps1
#>

$ErrorActionPreference = "Stop"
$RootDir = Split-Path -Parent $PSScriptRoot
$FrontendDir = Join-Path $RootDir "artifacts\rafiq-ai"

Write-Host "=====================================================" -ForegroundColor Cyan
Write-Host "  تجهيز تطبيق الأندرويد - رفيق AI للطالب اليمني" -ForegroundColor Cyan
Write-Host "=====================================================" -ForegroundColor Cyan

if (-not $env:RAFIQ_LIVE_URL) {
    Write-Host "[تنبيه] لم تقم بتحديد رابط الخادم السحابي RAFIQ_LIVE_URL." -ForegroundColor Yellow
    Write-Host "مثال: `$env:RAFIQ_LIVE_URL = 'https://rafiq-ai.onrender.com'" -ForegroundColor Yellow
    Write-Host "سيتم البناء بالملفات المحلية (dist/public)." -ForegroundColor Yellow
} else {
    Write-Host "[✓] سيتم ربط التطبيق بالخادم الحي: $env:RAFIQ_LIVE_URL" -ForegroundColor Green
}

Write-Host "`n[1/4] بناء الواجهة الأمامية (PWA)..." -ForegroundColor White
Set-Location $RootDir
npx pnpm --filter @workspace/rafiq-ai run build

Set-Location $FrontendDir

if (-not (Test-Path (Join-Path $FrontendDir "node_modules\@capacitor\android"))) {
    Write-Host "`n[2/4] تثبيت حزم Capacitor للأندرويد..." -ForegroundColor White
    npx pnpm add @capacitor/core @capacitor/android
    npx pnpm add -D @capacitor/cli
} else {
    Write-Host "`n[2/4] حزم Capacitor مثبتة مسبقاً." -ForegroundColor Green
}

if (-not (Test-Path (Join-Path $FrontendDir "android"))) {
    Write-Host "`n[3/4] إنشاء مشروع الأندرويد لأول مرة..." -ForegroundColor White
    npx cap add android
} else {
    Write-Host "`n[3/4] مشروع الأندرويد موجود مسبقاً." -ForegroundColor Green
}

Write-Host "`n[4/4] مزامنة الملفات والإعدادات مع مشروع الأندرويد..." -ForegroundColor White
npx cap sync android

Write-Host "`n=====================================================" -ForegroundColor Green
Write-Host "  تم تجهيز مشروع الأندرويد بنجاح!" -ForegroundColor Green
Write-Host "  الخطوة التالية: افتح مجلد artifacts\rafiq-ai\android" -ForegroundColor Green
Write-Host "  في Android Studio ثم اختر:" -ForegroundColor Green
Write-Host "  Build -> Build Bundle(s) / APK(s) -> Build APK(s)" -ForegroundColor Green
Write-Host "=====================================================" -ForegroundColor Green
