@echo off
title Engaz ERP Launcher
echo "جاري تشغيل نظام إنجاز.. يرجى الانتظار ثواني..."

:: تشغيل السيرفر في الخلفية
start /min cmd /c "node server.js"

:: تشغيل واجهة الموقع في الخلفية
start /min cmd /c "npx vite"

:: الانتظار 5 ثواني لضمان تشغيل السيرفرات
timeout /t 5 /nobreak > nul

:: فتح المتصفح على رابط الموقع
start http://localhost:5173

echo "النظام يعمل الآن! يمكنك تصغير هذه النافذة."
exit