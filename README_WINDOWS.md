# Clinical Report Analyzer - Windows Setup Guide 🏥💻

A step-by-step guide for beginners to run the Clinical Report Analyzer on Windows.

## What This Does

This project analyzes medical reports using AI to:
- Extract disease labels from clinical text
- Answer questions about patient records using BERT (a smart AI model)

---

## Prerequisites (Things You Need First)

### 1. Install Python

**Check if you already have Python:**
1. Press `Windows Key + R`
2. Type `cmd` and press Enter
3. Type `python --version` and press Enter

If you see something like `Python 3.9.x` or `Python 3.10.x`, you're good! Skip to the next section.

**If you don't have Python:**
1. Go to [python.org/downloads](https://www.python.org/downloads/)
2. Download Python 3.9 or 3.10 (these versions work best)
3. **IMPORTANT**: During installation, check the box that says "Add Python to PATH"
4. Click "Install Now"

### 2. Download the Project

**Option A - If you have the folder already:**
- Just navigate to the folder location

**Option B - Download from GitHub:**
1. Go to the project's GitHub page
2. Click the green "Code" button
3. Click "Download ZIP"
4. Extract the ZIP file to a location like `C:\Users\YourName\Documents\ClinicalReport`

### 3. Download the AI Model File

This is a **REQUIRED** step - the project won't work without it!

1. Go to this link: [Download Model File](https://drive.google.com/file/d/1FzQteAgbYFHAwPO7Xtd51AJ-hL94X5Xe/view?usp=sharing)
2. Download the file (it's about 1.3 GB - may take a few minutes)
3. Once downloaded, find the file called `tf_model.h5`
4. Place it in the `models` folder inside your ClinicalReport folder
   - The path should look like: `ClinicalReport\models\tf_model.h5`

---

## Installation Steps

### Step 1: Open Command Prompt in Your Project Folder

1. Open File Explorer
2. Navigate to your `ClinicalReport` folder
3. Click on the address bar at the top (where it shows the path)
4. Type `cmd` and press Enter
   - A black window (Command Prompt) will open in your project folder

### Step 2: Create a Virtual Environment

A virtual environment keeps all the project dependencies organized in one place.

In the Command Prompt, type these commands one at a time:

```cmd
python -m venv venv
```

Wait for it to finish (you'll see the cursor blinking on a new line when it's done).

### Step 3: Activate the Virtual Environment

```cmd
venv\Scripts\activate
```

You should see `(venv)` appear at the beginning of your command line. This means it worked!

### Step 4: Install Required Packages

Now we'll install all the tools the project needs. This will take 5-10 minutes.

```cmd
pip install -r requirements.txt
```

**What's happening:** Python is downloading and installing libraries for data analysis, AI, and more.

☕ **Grab a coffee!** This step takes a while.

### Step 5: Download NLTK Data

NLTK is a language processing tool. We need to download some extra data for it:

```cmd
python -c "import nltk; nltk.download('punkt'); nltk.download('punkt_tab'); nltk.download('wordnet'); nltk.download('omw-1.4')"
```

---

## Running the Project

### Start Jupyter Notebook

Still in the Command Prompt with `(venv)` active, type:

```cmd
jupyter notebook
```

**What happens next:**
1. A lot of text will appear in the Command Prompt (this is normal!)
2. Your web browser will automatically open
3. You'll see a page showing your files

### Open the Notebook

1. In the browser, click on `Clinical Report Analyzer.ipynb`
2. The notebook will open - it looks like a document with code blocks

### Run the Analysis

**Option 1 - Run Everything at Once:**
1. Click on the menu: `Kernel` → `Restart & Run All`
2. Click "Restart and Run All Cells" when asked
3. Wait 5-10 minutes for everything to complete
   - You'll see numbers appearing next to code blocks
   - Some blocks take longer (especially loading the AI model)

**Option 2 - Run Step by Step:**
1. Click on the first code block (it will have a blue border)
2. Press `Shift + Enter` to run it
3. Wait for it to finish (a number appears next to it)
4. Repeat for each code block

### What You'll See

As the notebook runs, you'll see:
- Charts showing disease distribution in reports
- Tables with performance metrics (F1 scores)
- The AI answering medical questions about patient records

---

## Common Issues and Solutions

### "Python is not recognized"
**Problem:** Windows can't find Python
**Solution:**
1. Reinstall Python
2. Make sure to check "Add Python to PATH" during installation

### "No module named 'xyz'"
**Problem:** A package didn't install correctly
**Solution:**
```cmd
venv\Scripts\activate
pip install -r requirements.txt
```

### "Model file not found" or errors about models
**Problem:** The AI model file is missing
**Solution:**
1. Download `tf_model.h5` from the Google Drive link (see Prerequisites section)
2. Place it in the `models` folder

### The notebook seems stuck
**Problem:** Some cells take a long time
**Solution:**
- Be patient! The first code block (imports) can take 1-2 minutes
- Loading the AI model can take 2-3 minutes
- Processing 1000 reports can take 5-10 minutes
- Look for `[*]` next to a cell - this means it's still running
- When done, you'll see a number like `[1]` instead

### How do I stop the notebook?
1. Close the browser tab
2. Go back to the Command Prompt
3. Press `Ctrl + C` (hold Control and press C)
4. Type `y` and press Enter when asked

---

## Quick Reference Commands

**Open Command Prompt in project folder:**
- File Explorer → Address bar → Type `cmd` → Enter

**Activate virtual environment:**
```cmd
venv\Scripts\activate
```

**Start Jupyter:**
```cmd
jupyter notebook
```

**Stop Jupyter:**
- Press `Ctrl + C` in Command Prompt
- Type `y` and press Enter

---

## Files Structure

After setup, your folder should look like this:

```
ClinicalReport/
│
├── venv/                          # Virtual environment (created by you)
├── models/
│   └── tf_model.h5               # AI model (download from Google Drive)
│   └── config.json
│   └── vocab.txt
│   └── ...
├── NegBio/                        # Text processing tools
├── Clinical Report Analyzer.ipynb # Main notebook - open this!
├── requirements.txt               # List of packages to install
├── stanford_report_test.csv       # Sample medical reports
└── README_WINDOWS.md              # This guide!
```

---

## Need Help?

**Error messages:**
- Copy the entire error message
- Google it with "Python" at the start
- Check Stack Overflow for solutions

**Still stuck:**
- Make sure you downloaded the model file
- Make sure virtual environment is activated (you see `(venv)`)
- Try closing Command Prompt and starting over from Step 1

---

## Tips for Success

✅ **Always activate the virtual environment** before running commands
✅ **Be patient** - AI models take time to load
✅ **Don't close Command Prompt** while Jupyter is running
✅ **Download the model file first** - it's 1.3 GB and required!
✅ **Run cells in order** from top to bottom

Good luck! You've got this! 💪🎉
