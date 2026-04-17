@echo off
echo ============================================
echo  Paperless Prescription - COMPILE
echo ============================================

if not exist out mkdir out

:: Find the mysql-connector jar in lib\
set JAR=
for %%f in (lib\*.jar) do set JAR=%%f

if "%JAR%"=="" (
    echo ERROR: No JAR found in lib\ folder.
    echo Please download mysql-connector-j-x.x.x.jar and place it in the lib\ folder.
    pause
    exit /b 1
)
echo Using: %JAR%

javac -cp "src;%JAR%" src\*.java -d out

if %ERRORLEVEL% EQU 0 (
    echo.
    echo  Compilation SUCCESSFUL!
    echo  Run 'run.bat' to launch the application.
) else (
    echo.
    echo  Compilation FAILED. Review errors above.
)
pause
