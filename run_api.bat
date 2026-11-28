@echo off
rem ------------------------------------------------------------
rem Run HourGlass FastAPI backend
rem ------------------------------------------------------------

rem Path to the bundled Python executable (adjust if needed)
set "PYTHON_EXE=C:\Users\Admin\AppData\Local\Microsoft\WindowsApps\PythonSoftwareFoundation.Python.3.13_qbz5n2kfra8p0\python.exe"

rem Install required packages (only the first time or after changes)
%PYTHON_EXE% -m pip install -r backend\requirements.txt

rem Ensure the "backend" folder is on PYTHONPATH so imports work (app.* packages are under backend)
set "PYTHONPATH=backend"

rem Start the FastAPI server (will block the terminal)
%PYTHON_EXE% -m uvicorn app.main:app --host 127.0.0.1 --port 8000
