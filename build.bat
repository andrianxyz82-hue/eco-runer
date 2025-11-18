@echo off
echo ========================================
echo   ECO ROUTE PLANNER - BUILD SCRIPT
echo ========================================
echo.

echo [1/4] Cleaning previous builds...
call flutter clean
echo.

echo [2/4] Getting dependencies...
call flutter pub get
echo.

echo [3/4] Building Android APK (Release)...
echo This may take several minutes on first build...
call flutter build apk --release
echo.

if %ERRORLEVEL% EQU 0 (
    echo ========================================
    echo   BUILD SUCCESS!
    echo ========================================
    echo.
    echo APK Location:
    echo build\app\outputs\flutter-apk\app-release.apk
    echo.
    echo Install with:
    echo adb install build\app\outputs\flutter-apk\app-release.apk
    echo.
    echo Or transfer APK to your Android device
    echo ========================================
) else (
    echo ========================================
    echo   BUILD FAILED!
    echo ========================================
    echo Please check the error messages above
)

pause
