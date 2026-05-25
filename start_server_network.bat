@echo off
REM ==============================================================
REM   Robo Learn - Server Startup Script
REM   Automatically starts the Flask server with network access
REM ==============================================================

setlocal enabledelayedexpansion

echo.
echo ================================================================
echo   ROBO LEARN - START SERVER
echo ================================================================
echo.

REM Check if Python is installed
python --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Python is not installed or not in PATH!
    echo Please install Python from https://www.python.org
    pause
    exit /b 1
)

REM Check if pip requirements are installed
echo Checking dependencies...
python -c "import flask, flask_cors" >nul 2>&1
if errorlevel 1 (
    echo Missing dependencies. Installing...
    pip install -r requirements.txt
)

echo.
echo ================================================================
echo   Starting Server...
echo ================================================================
echo.

REM Run Python server
python app.py

pause
