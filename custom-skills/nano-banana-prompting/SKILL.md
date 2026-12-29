---
name: nano-banana-prompting
description: Use when writing or improving image-generation/editing prompts for Nano Banana (Gemini image models) — scene formula, precise edits, keep-clauses, transparent cutouts, exact HEX brand colors and typography in images.
metadata:
  author: Google Cloud Blog (reference summary)
  source: https://cloud.google.com/blog/products/ai-machine-learning/ultimate-prompting-guide-for-nano-banana
---

# Nano Banana Prompting (referensi)

Panduan resmi lengkap: https://cloud.google.com/blog/products/ai-machine-learning/ultimate-prompting-guide-for-nano-banana — buka itu untuk detail terbaru; ringkasan kerja di bawah ini parafrase, bukan salinan.

- Tulis adegan naratif, bukan tumpukan kata kunci: [Subjek] + [Aksi] + [Lokasi/konteks] + [Komposisi] + [Gaya/spesifikasi].
- Realisme: sebut kamera, lensa, film, cahaya, tekstur tidak sempurna; daftar hindari singkat (kulit airbrush, HDR, kilau CGI).
- Framing positif; negatif hanya untuk pengecualian bersih (tanpa logo/watermark) dan penghapusan objek.
- Edit: akhiri dengan keep-clause — sebut persis yang harus tetap sama (arsitektur, cahaya, sudut kamera) dan "ubah tidak ada yang lain".
- Sasaran satu elemen tak ambigu: posisi, nomor gambar referensi, atau tanda warna; mask bila piksel sekitar harus terkunci (mask mencakup objek lama + bayangan/refleksinya).
- Warna merek pakai nilai HEX persis, font disebut namanya; teks dikutip per blok beserta perannya (headline, subline, CTA).
- Draf 1K-2K dulu, cabang varian 1-2 lompatan dari master yang disetujui, upscale terakhir.
