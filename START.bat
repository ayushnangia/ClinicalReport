@echo off
echo ========================================
echo Clinical Report Analyzer
echo ========================================
echo.

REM Check if virtual environment exists
if not exist "venv\Scripts\activate.bat" (
    echo Virtual environment not found!
    echo Please run SETUP.bat first.
    echo.
    pause
    exit
)

echo Activating virtual environment...
call venv\Scripts\activate.bat

echo.
echo Starting Jupyter Notebook...
echo.
echo Your browser will open automatically.
echo To stop: Close browser and press Ctrl+C here
echo.

jupyter notebook "Clinical Report Analyzer.ipynb"

pause
