# MoneyPrinterTurbo (terpasang 25 Des 2026)

Sumber: harry0703/MoneyPrinterTurbo, MIT, paket PyPI resmi `mpt`.
Pipeline: topik/naskah -> voice Edge TTS (gratis, tanpa key) -> subtitle
-> footage -> render video vertikal HD.

Tanpa API key tambahan:
- Naskah: tulis sendiri (paket produksi kita) atau LLM Gemini memakai
  secret VIDEO_API_KEY yang sudah ada (tier gratis cukup untuk teks).
- Footage: file lokal kita (storyboard/klip sendiri), bukan Pexels.
- Voice: Edge TTS gratis.

Jalan di GitHub Actions: workflow docs/moneyprinterturbo-workflow.yml
(pip install mpt, footage lokal, naskah dari production/).
