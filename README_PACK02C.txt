PACK02C – ENGINE F0 (REAL PDF EXPORT)

Mục tiêu: sửa dứt điểm lỗi OUT/RIP 1KB.

Bạn làm:
1) Giải nén đè pack này vào D:\CHAY_V4_5\ (đúng path CHAY_V4_5\engine\...)
2) Chạy lại UI: D:\CHAY_V4_5\ui_worker\run_ui.bat (hoặc run.bat / FOUNDER_TEST.cmd tuỳ bản)
3) Bấm:
   - Preflight -> OK
   - Tính bình -> thấy SVG overlay (sheet/bleed/trim) trên PDF
   - Xuất PDF -> OUT/RIP phải ra file MB thật

Ghi chú kỹ thuật:
- pdf_export_engine_F0.js dùng pdf-lib. Nó tự tìm ở:
  (a) node resolve bình thường hoặc
  (b) D:\CHAY_V4_5\ui_worker\node_modules\pdf-lib
- Nếu bạn đổi cấu trúc, set env FB_PDFLIB_PATH trỏ thẳng tới thư mục pdf-lib.
