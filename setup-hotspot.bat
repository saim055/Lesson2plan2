@echo off
echo ========================================
echo AL ADHWA LESSON PLANNER - Hotspot Setup
echo ========================================
echo.
echo This will create a mobile hotspot for teachers
echo.
echo Hotspot Name: LessonPlanner-Teacher
echo Password: Teachers123
echo.
echo Press any key to continue or Ctrl+C to cancel...
pause >nul
echo.
echo Setting up hotspot...
netsh wlan set hostednetwork mode=allow ssid="LessonPlanner-Teacher" key="Teachers123"
if %errorlevel% neq 0 (
    echo.
    echo ❌ ERROR: Failed to setup hotspot!
    echo.
    echo SOLUTION:
    echo 1. Close this window
    echo 2. Right-click this file
    echo 3. Select "Run as administrator"
    echo 4. Try again
    echo.
    pause
    exit /b 1
)
echo ✅ Hotspot configured successfully!
echo.
echo Starting hotspot...
netsh wlan start hostednetwork
if %errorlevel% neq 0 (
    echo.
    echo ❌ ERROR: Failed to start hotspot!
    echo.
    echo SOLUTION:
    echo 1. Make sure you ran this as administrator
    echo 2. Check if your computer supports hotspot
    echo 3. Try restarting your computer
    echo.
    pause
    exit /b 1
)
echo.
echo ========================================
echo ✅ HOTSPOT IS READY!
echo ========================================
echo.
echo Teachers should connect to:
echo WiFi Name: LessonPlanner-Teacher
echo Password: Teachers123
echo.
echo Then open browser and go to:
echo http://192.168.137.1:5000
echo.
echo To stop hotspot later, run: netsh wlan stop hostednetwork
echo.
pause
