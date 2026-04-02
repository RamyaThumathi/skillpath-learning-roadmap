@echo off
echo ========================================
echo Starting SkillPath Backend Server
echo ========================================
echo.

echo Step 1: Checking MySQL...
net start MySQL80 >nul 2>&1
if %errorlevel% == 0 (
    echo [OK] MySQL is running
) else (
    echo [WARNING] MySQL might not be running
    echo Try: net start MySQL80
)
echo.

echo Step 2: Starting Spring Boot Backend...
echo.
cd backend
echo Current directory: %CD%
echo.

echo Starting Maven Spring Boot...
echo Please wait, this may take a minute...
echo.

mvn spring-boot:run

pause

