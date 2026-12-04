# MiniGPT

Private, local ChatGPT-style assistant: React + TypeScript + Vite + Tailwind frontend, FastAPI backend, SQLite storage, Ollama models. No API keys, no telemetry; the backend listens on 127.0.0.1 only.

## First-time setup (Windows 11)
1. Install Python 3.10+ (tick "Add to PATH"), Node.js LTS and Ollama.
2. Double-click `start.bat`. First run creates `backend\.venv` and runs `npm install` (needs internet; nothing system-wide is changed).
3. In MiniGPT open Settings > Models and download a model (the only step that needs internet besides setup).

## Models for RTX 4060 8GB / 16GB RAM
Check names and sizes at ollama.com/library before downloading.
- Default: `qwen2.5:7b` (about 4.7 GB, fits in VRAM)
- Smaller: `llama3.2:3b` (about 2 GB, fastest)
- Optional larger: a 14B Q4 model (about 9 GB) spills into system RAM and runs slower.
Add/remove in Settings > Models (or `ollama pull` / `ollama rm`); choose the active model in Settings.

## Start / stop
`start.bat` / `stop.bat`. App: http://localhost:5173

## Architecture
- `frontend/` UI; Vite proxies `/api` to the backend.
- `backend/app/main.py` REST + SSE API, SQLite (`data/minigpt.db`, parameterised queries), Ollama client.
- `scripts/stub_ollama.py` fake Ollama for automated tests only.

## Shortcuts
Ctrl+K new chat, Ctrl+Shift+S settings, Esc stop, Enter send, Shift+Enter newline.

## Known limits
No "continue" button (a stopped reply is saved as-is; type "continue"). Titles are the first 48 characters of your first message, not model-generated. GPU use is automatic inside Ollama; MiniGPT doesn't display GPU status.
