# OmniFlow Studio — All-in-One Video Downloader & Chinese → Khmer / English Translator

A single-screen, zero-API-key web application for downloading videos and translating Chinese content into readable **Khmer (`ភាសាខ្មែរ`)** and **English** text.

## Features
- **Zero Paid API Keys**: Runs locally on your machine using `yt-dlp`, `imageio-ffmpeg`, and keyless translation.
- **Multi-Platform Video Downloader**:
  - **YouTube** (1080p / 720p / 480p / Best MP4 / MP3 Audio)
  - **TikTok** & **Instagram** (Reels, Posts, Videos)
  - **Chinese Platforms**: Douyin (`抖音`), Bilibili (`哔哩哔哩`), Xiaohongshu (`小红书`), Kuaishou (`快手`), Weibo (`微博`), plus generic web video fallback.
  - **Smart Share-Text Cleaner**: Paste full share messages from Douyin or Xiaohongshu — the URL is extracted automatically.
- **Chinese → Khmer (`ភាសាខ្មែរ`) & English Text Studio**:
  - Extract subtitles/captions directly from video URLs (or optionally transcribe spoken audio offline with `faster-whisper`).
  - Translate Chinese (`简体` / `繁體中文`) into **Khmer**, **English**, or **Both** side-by-side.
  - Editable output text, 1-click Copy, `.TXT` export, `.SRT` & bilingual `.SRT` export, and browser speech playback.
  - Switchable UI language (`EN` / `ខ្មែរ` / `中文`) and layout modes (`1-Screen Studio`, `Downloader`, `Translator`).

## Quick Start (Windows)
1. Double-click `start.bat` (or run `.\start.ps1` in PowerShell).
2. It automatically sets up `.venv`, installs dependencies from `requirements.txt`, starts the server on `http://127.0.0.1:8080`, and opens your browser.

### Optional: Offline Spoken Audio Transcription (for videos with no subtitles)
```powershell
.\.venv\Scripts\pip install faster-whisper
```
Once installed, toggle **"Use Offline AI Audio-to-Text"** on any video card to transcribe spoken Chinese audio locally without any API key.
