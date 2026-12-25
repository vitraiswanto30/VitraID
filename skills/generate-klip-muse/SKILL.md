---
name: generate-klip-muse
description: Generate klip AI ala Muse — satu klip unik per adegan, character sheet sebagai referensi, prompt terstruktur, frame-check, batas ronde, dan penanganan blokir wilayah/batas harian.
---

# Generate Klip ala Muse

Skill pembuatan klip seperti yang dipakai produksi Vitra ID (Bahasa
Indonesia) dan The Real Side (English). Bahasa konten mengikuti channel;
jangan dicampur.

## Prinsip
- Hanya alat generate video Muse. Tanpa Krea/Runway/alat berbayar.
  ffmpeg/Remotion hanya untuk perakitan, bukan pengganti klip.
- Narasi dulu: voice over per segmen selesai sebelum klip; durasi adegan
  mengikuti narasi terukur, suara tidak pernah dipercepat.
- Satu klip unik per adegan, tanpa loop untuk memanjangkan durasi.
- Kualitas minimal 720HD: vertikal 720x1280, landscape 1280x720;
  master rakitan 1080x1920 / 1920x1080. Tidak ada 4K native.

## Anatomi prompt (urutan tetap)
1. Jangkar gaya (mis. stickman anime hitam-putih, gaya garis sama
   seperti character sheet).
2. Karakter + pakaian persis sama tiap klip (nama, rambut, pakaian).
3. Aksi yang sudah bergerak di frame pertama.
4. Latar/setting adegan.
5. Gerakan kamera.
6. Orientasi eksplisit: "vertical portrait 9:16" atau "16:9 landscape".
7. "No text, no captions, no watermark in clip" — teks/judul/papan
   ditambahkan manual saat editing.
Framing lebar dari lebih jauh, subjek utuh terpusat dengan ruang di atas
dan bawah, supaya crop tidak memotong kepala/kaki dan tidak terdistorsi.

## Konsistensi karakter
- Character sheet dilampirkan sebagai gambar referensi di setiap klip.
- Ganti pakaian yang disengaja (musim/bab baru) memakai variant sheet
  sendiri, konsisten di semua episode bab itu.
- Tiap 10 episode satu bab (Vitra ID): Bab 1 ep1-10, Bab 2 ep11-20.

## Ronde dan batas
- Maksimal 6 klip berhasil per ronde/pesan, lalu berhenti dan lapor;
  ronde berikut hanya atas "lanjut" pemilik.
- Brief delegasi menyebut sisa jatah klip (0 bila habis).
- Error overload: cek folder output dulu, klip bisa datang terlambat;
  generate ulang hanya yang benar-benar hilang.
- 3 kali gagal untuk satu adegan: berhenti, tutup jujur dari materi
  yang diterima, sampaikan caranya ke pemilik.

## Frame-check (wajib)
Ambil frame ~1 detik dan tengah klip, tile, lihat: subjek utuh,
pakaian/karakter konsisten, tidak ada orang ekstra/hilang, aksi cocok
dengan unsur pertama yang disebut narasi. Klip gagal masuk
clips/rejected/, tidak dipakai diam-diam.

## Blokir (bedakan dengan jelas)
- Pembatasan wilayah (403): bisa buka-tutup dalam sehari. Verifikasi
  dengan tepat satu klip nyata saat pemilik mengabari akses berubah;
  ditolak = berhenti, tanpa retry, tanpa probe diam-diam.
- Batas harian (429): terpisah; tunggu reset, tanpa jalan pintas.
Upload platform tidak terpengaruh keduanya.

## Kejujuran
Visualisasi AI dilabeli AI, bukan rekaman nyata. Premis keliru
diluruskan di naskah, bukan diilustrasikan. Batas output disampaikan
apa adanya.
