#!/usr/bin/env bash
# Mendaftarkan 20 repo bundle ini sebagai git submodule lalu mengunduh isinya.
# Aman dijalankan berulang: submodule yang sudah terdaftar akan dilewati.
set -e
cd "$(dirname "$0")"

add() {
  path="$1"; url="$2"
  if git config --file .gitmodules --get "submodule.$path.path" >/dev/null 2>&1 && [ -e "$path/.git" ]; then
    echo "lewati (sudah ada): $path"
  else
    echo "menambah: $path <- $url"
    git submodule add -f "$url" "$path"
  fi
}

# Skills
add skills/motion-design-skill https://github.com/LottieFiles/motion-design-skill
add skills/motion https://github.com/motiondivision/motion
add skills/remotion-skills https://github.com/remotion-dev/skills
add skills/hairline https://github.com/lucasmarkes/hairline
add skills/anatomy https://github.com/wheresryan22/anatomy
add skills/anatomy-reveal-skill https://github.com/annnguyentt/anatomy-reveal-skill
# 3D
add 3d/blender https://github.com/blender/blender
add 3d/three.js https://github.com/mrdoob/three.js
add 3d/react-three-rapier https://github.com/pmndrs/react-three-rapier
add 3d/react-postprocessing https://github.com/pmndrs/react-postprocessing
# FX
add fx/three.quarks https://github.com/Alchemist0823/three.quarks
add fx/tweakpane https://github.com/cocopon/tweakpane
# Motion
add motion/gsap https://github.com/greensock/GSAP
add motion/remotion https://github.com/remotion-dev/remotion
add motion/manim https://github.com/ManimCommunity/manim
add motion/lottie-web https://github.com/airbnb/lottie-web
# Sound & Export
add sound-export/openverse https://github.com/WordPress/openverse
add sound-export/librosa https://github.com/librosa/librosa
add sound-export/whisperx https://github.com/m-bain/whisperX
add sound-export/ffmpeg https://github.com/FFmpeg/FFmpeg

echo
echo "Selesai. Ke-20 repo kini terdaftar sebagai submodule."
echo "Kunci versinya dengan: git add -A && git commit -m \"Add 20 submodules\""
