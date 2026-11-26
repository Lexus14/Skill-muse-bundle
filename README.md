# Skill Muse Bundle

Bundle **20 repo GitHub** yang mengubah Muse menjadi motion studio pro — dikumpulkan dalam satu repo sebagai *submodule*, jadi cukup clone repo ini lalu jalankan satu skrip untuk mengambil semuanya dari sumber aslinya.

Sumber daftar: utas Threads @papahyungyt (Hutri Pamungkas), 22 November 2026 — "20 repo GitHub ini ngubah Muse jadi motion studio pro."

## Cara pakai

```bash
git clone https://github.com/Lexus14/Skill-muse-bundle.git
cd Skill-muse-bundle
./add-submodules.sh
```

Skrip itu mendaftarkan ke-20 repo di bawah ini sebagai submodule (sesuai `.gitmodules` yang sudah disertakan) dan mengunduh isinya. Setelah selesai, commit perubahan `.gitmodules` + folder submodule bila ingin mengunci versi:

```bash
git add -A && git commit -m "Add 20 submodules"
```

Catatan ukuran: beberapa repo besar (terutama `3d/blender` dan `sound-export/ffmpeg`). Bila hanya butuh sebagian, edit `add-submodules.sh` dan hapus baris yang tidak perlu sebelum menjalankannya.

## Isi bundle

### Skills — otaknya
1. **motion-design-skill** — prinsip motion buat AI → https://github.com/LottieFiles/motion-design-skill
2. **motion** — animasi React/JS (dulu Framer Motion) → https://github.com/motiondivision/motion
3. **remotion-skills** — 13 skill agen resmi Remotion → https://github.com/remotion-dev/skills
4. **hairline** — 33 figur isometrik garis responsif → https://github.com/lucasmarkes/hairline
5. **anatomy** — 1 ide = 1 mesin isometrik interaktif → https://github.com/wheresryan22/anatomy
6. **anatomy-reveal-skill** — bedah objek jadi 6 bagian berlabel → https://github.com/annnguyentt/anatomy-reveal-skill

### 3D
7. **blender** — suite 3D open-source lengkap → https://github.com/blender/blender
8. **three.js** — library 3D WebGL/WebGPU → https://github.com/mrdoob/three.js
9. **react-three-rapier** — fisika Rapier buat R3F → https://github.com/pmndrs/react-three-rapier
10. **react-postprocessing** — Bloom, DoF, Vignette → https://github.com/pmndrs/react-postprocessing

### FX
11. **three.quarks** — particle/VFX engine three.js → https://github.com/Alchemist0823/three.quarks
12. **tweakpane** — panel GUI buat fine-tuning live → https://github.com/cocopon/tweakpane

### Motion
13. **GSAP** — timeline, ScrollTrigger, MorphSVG → https://github.com/greensock/GSAP
14. **remotion** — video programatik pakai React → https://github.com/remotion-dev/remotion
15. **manim** — engine animasi ala 3Blue1Brown → https://github.com/ManimCommunity/manim
16. **lottie-web** — render animasi After Effects (JSON) → https://github.com/airbnb/lottie-web

### Sound & Export
17. **openverse** — cari media CC/public domain → https://github.com/WordPress/openverse
18. **librosa** — analisis audio: tempo, beat, chroma → https://github.com/librosa/librosa
19. **whisperX** — transkrip 70x realtime + diarization → https://github.com/m-bain/whisperX
20. **FFmpeg** — Swiss army knife audio-video → https://github.com/FFmpeg/FFmpeg

## Lisensi

Repo ini hanya berisi definisi submodule dan skrip penarik. Semua kode tetap milik repo aslinya masing-masing dengan lisensinya sendiri.
