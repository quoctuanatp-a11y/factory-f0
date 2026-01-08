PACK03C – UI (SVG overlay + quy cách in)

1) Giải nén đè vào D:\CHAY_V4_5\
2) UI sẽ có thêm nhóm "QUY CÁCH IN" (1 mặt / Tự trở Y / Trở nhíp X)
3) Tính bình (Impose) phải hiện SVG overlay (sheet/bleed/trim) nằm TRÊN PDF.
   - theme.css set z-index: svgLayer > pdfLayer.

Lưu ý: QUY CÁCH IN hiện mới là payload + log, chưa đổi thuật toán imposition (F0 chưa implement).
