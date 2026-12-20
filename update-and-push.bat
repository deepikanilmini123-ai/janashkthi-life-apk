@echo off
cd /d "%~dp0"
copy /Y "E:\my projects\janashkthi life\index.html" "www\index.html" >nul 2>&1
copy /Y "E:\my projects\janashkthi life\manifest.json" "www\manifest.json" >nul 2>&1
copy /Y "E:\my projects\janashkthi life\sw.js" "www\sw.js" >nul 2>&1
git status
git add .
git commit -m "Update app %date% %time%"
if errorlevel 1 (
  echo [INFO] No changes to commit.
)
git push origin main
if errorlevel 1 (
  echo [ERROR] Push failed! Check git remote or login.
  pause
  exit /b 1
)
echo [OK] Pushed to main. GitHub Actions is building APK & Release.
pause