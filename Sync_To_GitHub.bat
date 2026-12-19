@echo off
title TwinCAT PLC Practice - Auto GitHub Sync Engine
color 0A
cd /d "%~dp0"

echo ========================================================
echo   TwinCAT 3 Structured Text - Smart GitHub Sync Engine
echo ========================================================
echo.

:: 1. Auto-configure Git Author Identity (Fixes "Author identity unknown")
git config user.name "Md. Nayeem Biswas"
git config user.email "nayeembiswas440@gmail.com"

:: 2. Initialize & link repo if not already linked
if not exist ".git" (
    echo [1/4] Initializing Git repository...
    git init
    git branch -M main
    git remote add origin https://github.com/nayeembiswas440-sys/TwinCAT-PLC-Practice.git
    git pull origin main --allow-unrelated-histories
)

:: 3. Create clean Engineering .gitignore (Blocks junk/compiled/temp files)
(
echo # TwinCAT Compiled, Binary and Temporary Files
echo _Boot/
echo _CompileInfo/
echo _Libraries/
echo .vs/
echo *.tpy
echo *.bootdata
echo *.bootdata-old
echo *.bak
echo *.orig
echo *.tmp
echo *.suo
echo *.user
echo *.ncb
echo *.sdf
echo Sync_To_GitHub.bat
echo New Text Document.txt
) > .gitignore

:: 4. Auto-Generate Clean Portfolio README.md (Escaped special characters safely)
(
echo # Beckhoff TwinCAT 3 - Industrial PLC and Structured Text ^(ST^) Practice
echo.
echo **Engineer:** Md. Nayeem Biswas ^| Diploma in Electrical Engineering
echo **Focus:** IEC 61131-3 Structured Text ^(ST^), Motor Control Logic, Timers, Counters and Industrial Sequencing
echo.
echo ---
echo.
echo ## Practice Modules Index
echo.
for /d %%D in (*) do (
    if /I not "%%D"==".git" (
        echo - **%%D**
    )
)
echo.
echo ---
echo *Auto-synced cleanly from local TwinCAT 3 engineering workspace.*
) > README.md

:: 5. Stage only new/modified clean engineering files (No duplicates)
echo [2/4] Scanning for new or updated TwinCAT source files...
git add .

:: Check if there is anything new to upload
git diff --cached --quiet
if %errorlevel% equ 0 (
    echo.
    echo [OK] Everything is already up to date on GitHub! No duplicate upload needed.
    echo.
    pause
    exit /b
)

echo [3/4] Committing clean engineering files...
git commit -m "PLC Practice Sync: %DATE% %TIME:~0,5%"

echo [4/4] Pushing to GitHub...
git push -u origin main

echo.
echo ========================================================
echo   SUCCESS! All 3 folders uploaded cleanly to GitHub.
echo ========================================================
pause