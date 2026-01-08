F0 PATCH (UI canvas + engine root/file-truth) — Apply 1:1

COPY/REPLACE these files into your CHAY_V4_5 folder:

1) D:\CHAY_V4_5\ui_worker\ui\ui.html
2) D:\CHAY_V4_5\ui_worker\ui\ui.js
3) D:\CHAY_V4_5\ui_worker\ui\theme.css
4) D:\CHAY_V4_5\ui_worker\modules\engine_bridge.js

Then restart the Electron app.

Expected behavior:
- Add PDF => PDF preview in center (iframe)
- "Tính bình" => SVG overlay appears + rulers show mm ticks
- "Xuất PDF" => PASS enforced only here; engine_bridge verifies OUT/RIP/LOG files exist; if missing => FAIL with missing paths shown.

If output still missing, set env before running:
  set CHAY_V4_5_ROOT=D:\CHAY_V4_5

and run again.
