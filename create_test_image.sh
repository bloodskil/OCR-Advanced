#!/bin/bash
# Buat gambar test dengan teks untuk demo OCR

convert -size 800x400 xc:white \
  -font DejaVu-Sans -pointsize 24 -fill black \
  -annotate +50+80 "Fitur OCR Canggih" \
  -annotate +50+120 "Ekstraksi Teks dari Gambar" \
  -annotate +50+160 "dengan Akurasi Maksimal" \
  -annotate +50+200 "" \
  -font DejaVu-Sans-Mono -pointsize 18 \
  -annotate +50+240 "✓ Preprocessing otomatis" \
  -annotate +50+270 "✓ Multi-konfigurasi Tesseract" \
  -annotate +50+300 "✓ Hasil terbaik dari multiple attempts" \
  -annotate +50+330 "✓ Support bahasa Indonesia & English" \
  test_image.png

echo "Test image created: test_image.png"
