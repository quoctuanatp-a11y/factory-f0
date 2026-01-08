# Factory Brain – Commercial v1 (F0 Verified) – Founder Test

## PASS (Export Gate Only)
- Leader: `123456`
- Admin : `tuan`

## UI test (Electron)
1. Open a terminal in this folder.
2. Run:
   - Windows: `ui_worker\run_ui.bat`
3. In UI:
   - Add PDF
   - Preflight → Tính bình (layout) → RUN ENGINE
   - Export button only runs Export stage.

## CLI test (Node)
Windows:
- `TEST_F0_CLI.cmd`

Outputs (file truth):
- `output/files/<jobId>.json`
- `output/files/<jobId>.pdf`
- `rip/<jobId>.layout.svg`
- `rip/<jobId>.pdf`
- `rip/<jobId>.rip.txt`
- `output/logs/audit.log`
