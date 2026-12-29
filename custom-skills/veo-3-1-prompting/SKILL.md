---
name: veo-3-1-prompting
description: Use when writing video-generation prompts for Veo 3.1 — five-part scene formula, cinematography language, dialogue/SFX/ambient audio direction, first/last frame, ingredients-to-video and timestamp prompting.
metadata:
  author: Google Cloud Blog (reference summary)
  source: https://cloud.google.com/blog/products/ai-machine-learning/ultimate-prompting-guide-for-veo-3-1
---

# Veo 3.1 Prompting (referensi)

Panduan resmi lengkap: https://cloud.google.com/blog/products/ai-machine-learning/ultimate-prompting-guide-for-veo-3-1 — buka itu untuk detail terbaru; ringkasan kerja di bawah ini parafrase, bukan salinan.

- Formula lima bagian: [Sinematografi] + [Subjek] + [Aksi] + [Konteks] + [Gaya & suasana].
- Sinematografi paling menentukan nada: gerakan kamera (dolly, tracking, crane, aerial, pan, POV), komposisi (wide, close-up, low angle, two-shot), lensa/fokus (depth of field dangkal, wide-angle, makro).
- Audio diarahkan eksplisit: dialog dalam tanda kutip, baris `SFX: ...`, baris `Ambient noise: ...`.
- Negatif dirumuskan sebagai deskripsi positif keadaan yang diinginkan, bukan daftar larangan abstrak.
- Konsistensi: ingredients-to-video (gambar referensi karakter/objek/gaya), first+last frame untuk transisi terkendali, timestamp prompting `[00:00-00:02] ...` untuk multi-shot satu generasi.
- Klip 4/6/8 detik, 720p/1080p, 16:9 atau 9:16; hasil ber-watermark SynthID.
