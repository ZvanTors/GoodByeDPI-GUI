@echo off
setlocal
cd /d "%~dp0"

echo Building GoodByeDPI GUI...
pyinstaller --onefile --windowed --uac-admin --clean ^
  --name "GoodByeDPI GUI" ^
  --add-data "assets;assets" ^
  --add-data "bin;bin" ^
  --add-data "app/ui/qml;app/ui/qml" ^
  --icon=assets/logo.ico ^
  main.py

if errorlevel 1 (
  echo.
  echo BUILD FAILED - see the PyInstaller output above.
  exit /b 1
)

if exist "dist\GoodByeDPI GUI.exe" (
  move /y "dist\GoodByeDPI GUI.exe" "dist\GoodByeDPI.GUI.exe" >nul
)

echo.
echo BUILD OK: dist\GoodByeDPI.GUI.exe
endlocal
