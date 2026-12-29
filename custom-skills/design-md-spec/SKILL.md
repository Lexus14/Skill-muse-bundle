---
name: design-md-spec
description: Use when creating or reading a DESIGN.md design-system file (YAML design tokens plus markdown rationale) so brand color, typography, spacing, rounded, motion and component tokens stay consistent across generated UI.
license: Apache-2.0
metadata:
  author: google-labs-code
  source: https://github.com/google-labs-code/design.md/blob/main/docs/spec.md
---

# DESIGN.md Spec

Spesifikasi lengkap ada di `references/spec.md` — baca itu sebelum menulis/mengubah DESIGN.md.

Ringkasnya: satu file berisi token mesin (YAML: colors, typography, spacing, rounded, motion, components, dengan referensi `{path.to.token}`) plus prosa manusia yang menjelaskan alasan desain. Token adalah nilai normatif; prosa memberi konteks pemakaian. Kunci warna merek, tipografi, dan jarak di token supaya UI yang digenerate konsisten.
