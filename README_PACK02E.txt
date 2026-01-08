PACK02E - ENGINE F0 (PAYLOAD FIX + REAL OUT/RIP WITH BOXES)

This pack fixes BOTH problems you saw:
1) UI buttons Preflight / Tính bình / Xuất PDF / RIP were NOT really invoking the correct engine stage
   because ui_worker/modules/engine_bridge.js calls:
       node engine/f0_run.js --payload <tmp.json>
   ...but the old engine/f0_run.js IGNORED --payload and defaulted to --mode preflight.
   Result: only OUT.json was created, OUT.pdf + RIP.pdf were missing.

2) Export now uses the layout boxes (trim boxes) produced by print_layout_svg_engine_F0
   so STEP_REPEAT will place many copies on the sheet.

CHANGES (1:1 overwrite):
- CHAY_V4_5/engine/f0_run.js
    - supports --payload
    - PASS gate applies ONLY on export (leader/admin)
    - writes outJson + audit on every run
- CHAY_V4_5/engine/pdf_export_engine_F0.js
    - writes REAL PDFs (not 1KB)
    - OUT.pdf = sheet size + bleed/trim frames + embedded art placed by boxes
    - RIP.pdf = sheet size + embedded art only (no bleed/trim/marks)

INSTALL:
- Unzip into D:\CHAY_V4_5\ (overwrite files).

FOUNDER TEST:
- Preflight: should create output/files/<job>.json and output/logs/audit.log
- Tính bình: should create rip/<job>.layout.svg and UI should overlay it
- Xuất PDF: should create:
    output/files/<job>.pdf   (MB size)
    rip/<job>.pdf            (MB size)
  If leader/admin wrong -> export FAIL and NO pdf files should be created.
