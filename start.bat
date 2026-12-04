@echo off
setlocal
cd /d "%~dp0"
echo === MiniGPT ===

where python >nul 2>&1
if errorlevel 1 goto nopython
where node >nul 2>&1
if errorlevel 1 goto nonode
where ollama >nul 2>&1
if errorlevel 1 goto noollama
curl -s http://127.0.0.1:11434/api/tags >nul 2>&1
if errorlevel 1 goto ollamadown

for /f %%i in ('ollama list ^| find /c /v ""') do set N=%%i
if %N% LEQ 1 echo [!] No model installed yet. Download one in MiniGPT Settings, or run: ollama pull qwen2.5:7b

if exist backend\.venv goto venvok
echo First run: creating Python environment and installing packages. This needs internet.
python -m venv backend\.venv
if errorlevel 1 goto fail
backend\.venv\Scripts\python -m pip install -r backend\requirements.txt
if errorlevel 1 goto fail
:venvok

if exist frontend\node_modules goto nodeok
echo First run: installing frontend packages. This needs internet.
pushd frontend
call npm install
if errorlevel 1 goto fail
popd
:nodeok

start "MiniGPT Backend" /min cmd /k "cd /d %~dp0backend && .venv\Scripts\python -m uvicorn app.main:app --host 127.0.0.1 --port 8000"
start "MiniGPT Frontend" /min cmd /k "cd /d %~dp0frontend && npm run dev"
timeout /t 6 >nul
echo.
echo MiniGPT is running at http://localhost:5173
echo Run stop.bat to quit.
start chrome http://localhost:5173
pause
exit /b 0

:nopython
echo [X] Python not found. Install Python 3.10 or newer from python.org and tick "Add python.exe to PATH".
goto fail
:nonode
echo [X] Node.js not found. Install the LTS version from nodejs.org.
goto fail
:noollama
echo [X] Ollama not found. Install it from ollama.com, then run this again.
goto fail
:ollamadown
echo [X] Ollama is not running. Open the Ollama app from the Start menu, then run this again.
goto fail
:fail
echo.
echo Setup stopped. Fix the problem above and run start.bat again.
pause
exit /b 1
