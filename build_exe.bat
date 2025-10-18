@echo off
REM Build script for Git Repository Manager executable
REM Creates virtual environment (if missing), installs dependencies, and builds the exe.

setlocal ENABLEDELAYEDEXPANSION

set VENV_DIR=venv
set APP_MAIN=git_repository_manager.py
set EXE_NAME=GitRepositoryManager
set PYINSTALLER_VERSION=5.13.2

if not exist %VENV_DIR% (
    echo Creating virtual environment...
    py -3 -m venv %VENV_DIR%
)

call %VENV_DIR%\Scripts\activate.bat

python -m pip install --upgrade pip >nul

REM Install runtime dependencies
python -m pip install -r requirements.txt

REM Ensure specific PyInstaller version (can be adjusted)
python -m pip install pyinstaller==%PYINSTALLER_VERSION%

echo.
echo Building (directory mode for easier persistence of app_data.json)...
REM pyinstaller --noconfirm --clean --name %EXE_NAME% --windowed --add-data "app_data.json;." %APP_MAIN%

IF %ERRORLEVEL% NEQ 0 (
    echo Build failed.
    goto :end
)

echo.
echo Optional: build single-file executable (slower startup) - uncomment below if desired
pyinstaller --noconfirm --clean --onefile --name %EXE_NAME% --windowed --add-data "app_data.json;." %APP_MAIN%

echo.
echo Build complete.
echo Directory build: dist\%EXE_NAME%\%EXE_NAME%.exe
REM echo One-file build (if enabled): dist\%EXE_NAME%.exe

echo.
echo To run:
echo   dist\%EXE_NAME%\%EXE_NAME%.exe

:end
pause
