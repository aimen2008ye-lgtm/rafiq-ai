@echo off
chcp 65001 >nul
title رفيق AI للطالب اليمني - الخادم المحلي
cd /d "%~dp0"

echo ==================================================
echo    تشغيل منصة رفيق AI للطالب اليمني (Rafiq AI)
echo ==================================================
echo.

if not exist "artifacts\api-server\dist\index.mjs" (
    echo [1/2] جارٍ بناء المشروع لأول مرة...
    call npx pnpm --filter @workspace/api-server run build
    call npx pnpm --filter @workspace/rafiq-ai run build
)

set PORT=3001
set API_PORT=3001
set DATABASE_URL=postgresql://postgres:123456@localhost:5432/rafiq_ai
set JWT_SECRET=rafiq-ai-secret-key-yemeni-curriculum-2026-secure

echo [2/2] تشغيل الخادم على http://localhost:3001 ...
echo (لا تغلق هذه النافذة أثناء استخدام المنصة)
echo.

start "" http://localhost:3001
node artifacts\api-server\dist\index.mjs
pause
