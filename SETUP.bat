@echo off
echo ========================================
echo Clinical Report Analyzer - Setup
echo ========================================
echo.
echo This will set up everything you need.
echo It may take 10-15 minutes.
echo.
pause

echo.
echo Step 1/5: Checking Python installation...
python --version
if errorlevel 1 (
    echo.
    echo ERROR: Python is not installed or not in PATH!
    echo Please install Python 3.9 or 3.10 from python.org
    echo Make sure to check "Add Python to PATH" during installation
    echo.
    pause
    exit
)

echo.
echo Step 2/5: Creating virtual environment...
python -m venv venv
if errorlevel 1 (
    echo ERROR: Failed to create virtual environment
    pause
    exit
)

echo.
echo Step 3/5: Activating virtual environment...
call venv\Scripts\activate.bat

echo.
echo Step 4/5: Installing required packages...
echo (This will take 5-10 minutes - please be patient!)
echo.
pip install -r requirements.txt
if errorlevel 1 (
    echo ERROR: Failed to install packages
    pause
    exit
)

echo.
echo Step 5/5: Downloading NLTK data...
python -c "import nltk; nltk.download('punkt'); nltk.download('punkt_tab'); nltk.download('wordnet'); nltk.download('omw-1.4')"

echo.
echo ========================================
echo Setup Complete!
echo ========================================
echo.
echo IMPORTANT: Don't forget to download the model file!
echo.
echo 1. Go to: https://drive.google.com/file/d/1FzQteAgbYFHAwPO7Xtd51AJ-hL94X5Xe/view?usp=sharing
echo 2. Download tf_model.h5 (1.3 GB)
echo 3. Place it in the models folder
echo.
echo After that, double-click START.bat to run the project!
echo.
pause
