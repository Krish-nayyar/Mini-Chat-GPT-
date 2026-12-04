@echo off
taskkill /FI "WINDOWTITLE eq MiniGPT Backend*" /T /F >nul 2>&1
taskkill /FI "WINDOWTITLE eq MiniGPT Frontend*" /T /F >nul 2>&1
echo MiniGPT stopped. Ollama keeps running; quit it from the system tray if you want.
