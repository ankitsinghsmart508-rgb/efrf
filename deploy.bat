@echo off
echo.
echo ========================================
echo   SmartLink Deployment Script
echo ========================================
echo.

echo Checking if Git is initialized...
if not exist .git (
    echo Initializing Git repository...
    git init
    echo Git repository initialized.
) else (
    echo Git repository already exists.
)

echo.
echo Adding all files to Git...
git add .

echo.
echo Committing changes...
set /p commit_message="Enter commit message (or press Enter for default): "
if "%commit_message%"=="" set commit_message=Deploy SmartLink URL Shortener

git commit -m "%commit_message%"

echo.
echo ========================================
echo   Next Steps:
echo ========================================
echo.
echo 1. Create a GitHub repository named 'smartlink-shortener'
echo 2. Run these commands:
echo.
echo    git remote add origin https://github.com/YOUR_USERNAME/smartlink-shortener.git
echo    git branch -M main
echo    git push -u origin main
echo.
echo 3. Go to vercel.com and import your GitHub repository
echo.
echo 4. Your site will be live at: https://smartlink-shortener.vercel.app
echo.
echo ========================================
echo   Deployment Ready!
echo ========================================
echo.
pause
