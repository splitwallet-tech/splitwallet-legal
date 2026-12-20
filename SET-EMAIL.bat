@echo off
rem Puts your support email into the two web pages (run this once, before uploading them).
cd /d "%~dp0"
set /p MAIL=Type your support email address and press Enter: 
if "%MAIL%"=="" (
  echo No email typed.
  pause
  exit /b 1
)
powershell -NoProfile -Command "foreach($f in 'privacy-policy.html','delete-account.html'){ $t=[IO.File]::ReadAllText($f); $t=$t.Replace('YOUR-SUPPORT-EMAIL@example.com','%MAIL%'); [IO.File]::WriteAllText($f,$t,(New-Object Text.UTF8Encoding($false))) }"
echo.
echo Done. Your email is now in both pages. Upload the files in this folder to GitHub.
pause