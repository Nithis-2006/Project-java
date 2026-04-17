@echo off
echo ============================================
echo  Paperless Prescription - RUN
echo ============================================

set JAR=
for %%f in (lib\*.jar) do set JAR=%%f

if "%JAR%"=="" (
    echo ERROR: No JAR found in lib\ folder.
    pause
    exit /b 1.\run
)

java -cp "out;%JAR%" Main
