# AI-Youtube-Shorts-Generator (terpasang 25 Des 2026)

Sumber: Anil-matcha/AI-Youtube-Shorts-Generator, lisensi MIT.
Fungsi: mengubah video panjang YouTube menjadi Shorts vertikal 9:16
(transkrip Whisper, deteksi highlight LLM, crop vertikal otomatis).
BUKAN pembuat klip AI dari prompt: inputnya video yang sudah ada.

Mode:
- api: butuh MUAPI_API_KEY
- local: yt-dlp + faster-whisper + ffmpeg, butuh OPENAI_API_KEY atau
  GEMINI_API_KEY untuk ranking highlight. Key Google AI Studio yang ada
  bisa dipakai untuk langkah LLM ini (bukan untuk generate video).

Jalan lokal: pip install -r requirements-local.txt lalu
python main.py --mode local <url-atau-file>
