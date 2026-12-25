#!/usr/bin/env bash
# Voice-over gratis tanpa API key via edge-tts. Usage: tts-free.sh <text-file> <out.mp3> [voice]
set -euo pipefail
pip install -q edge-tts 2>/dev/null || true
edge-tts --voice "${3:-id-ID-ArdiNeural}" --file "$1" --write-media "$2"
