@echo off
REM QM Portfolio - Simple Push Batch File
REM Instructions: Set your GitHub token in the TOKEN variable below
REM Then run this file

setlocal enabledelayedexpansion

REM ============================================
REM ENTER YOUR GITHUB TOKEN HERE
REM Get it from: https://github.com/settings/tokens
REM ============================================
set TOKEN=

if "%TOKEN%"=="" (
    echo.
    echo ======================================
    echo ERROR: GitHub token not set!
    echo ======================================
    echo.
    echo Instructions:
    echo 1. Go to: https://github.com/settings/tokens
    echo 2. Click: Generate new token - Tokens (classic)
    echo 3. Name: portfolio-deployment
    echo 4. Scope: repo
    echo 5. Generate and COPY the token
    echo 6. Edit this file and paste in TOKEN=
    echo 7. Run this file again
    echo.
    pause
    exit /b 1
)

echo.
echo ========================================
echo QM Portfolio - GitHub Push
echo ========================================
echo.

cd /d C:\QM_portfolio

echo Authenticating with GitHub...
git remote set-url origin "https://kyoo44:%TOKEN%@github.com/kyoo44/QM_portfolio.git"

echo Pushing to GitHub...
git push origin main

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo SUCCESS! Code pushed to GitHub!
    echo ========================================
    echo.
    echo Next steps:
    echo 1. Go to: https://github.com/kyoo44/QM_portfolio/settings/pages
    echo 2. Source: Deploy from a branch
    echo 3. Branch: main
    echo 4. Folder: docs
    echo 5. Save
    echo.
    echo Your portfolio: https://kyoo44.github.io/QM_portfolio/
    echo.
) else (
    echo.
    echo ERROR: Push failed! Check your token and try again.
    echo.
)

pause
