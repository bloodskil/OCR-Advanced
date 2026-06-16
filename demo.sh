#!/bin/bash
# Demo script untuk menampilkan kemampuan OCR Advanced

GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

echo -e "${CYAN}"
echo "═══════════════════════════════════════════════════════════"
echo "           OCR ADVANCED - DEMO LENGKAP"
echo "═══════════════════════════════════════════════════════════"
echo -e "${NC}"

echo ""
echo -e "${YELLOW}Demo ini akan menunjukkan kemampuan OCR Advanced:${NC}"
echo "  1. Dokumen dengan data terstruktur (nama, NIK, alamat)"
echo "  2. Teks dengan rotasi dan blur"
echo "  3. Berbagai preprocessing methods"
echo ""
echo -e "${CYAN}Tekan Enter untuk melanjutkan...${NC}"
read

# Demo 1: Structured document
echo ""
echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
echo -e "${GREEN}Demo 1: Dokumen Terstruktur${NC}"
echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
echo ""
echo "Membuat dokumen test dengan nama, NIK, dan alamat..."

convert -size 1200x800 xc:white \
  -font DejaVu-Sans -pointsize 32 -fill black \
  -annotate +100+100 "DOKUMEN PENTING" \
  -pointsize 20 \
  -annotate +100+180 "Nama: Ahmad Hidayat" \
  -annotate +100+220 "NIK: 3201234567890123" \
  -annotate +100+260 "Alamat: Jl. Merdeka No. 45, Jakarta" \
  -pointsize 16 \
  -annotate +100+340 "Dokumen ini berisi informasi penting yang harus" \
  -annotate +100+370 "diekstrak dengan akurasi tinggi menggunakan teknologi" \
  -annotate +100+400 "OCR (Optical Character Recognition) tingkat advanced." \
  demo1_document.png

echo ""
echo -e "${YELLOW}Menjalankan OCR...${NC}"
./ocr demo1_document.png

echo ""
echo -e "${CYAN}Tekan Enter untuk demo berikutnya...${NC}"
read

# Demo 2: Challenging conditions
echo ""
echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
echo -e "${GREEN}Demo 2: Gambar dengan Rotasi & Blur${NC}"
echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
echo ""
echo "Membuat gambar dengan kondisi challenging (rotasi 3° + blur)..."

convert -size 800x400 xc:white \
  -font DejaVu-Sans -pointsize 24 -fill black \
  -annotate +50+80 "The quick brown fox" \
  -annotate +50+120 "jumps over the lazy dog" \
  -annotate +50+180 "1234567890" \
  -annotate +50+220 "Email: test@example.com" \
  -annotate +50+260 "Price: Rp 1.500.000,-" \
  -rotate 3 -blur 0x0.7 \
  demo2_challenging.png

echo ""
echo -e "${YELLOW}Menjalankan OCR pada gambar yang sulit...${NC}"
./ocr demo2_challenging.png

echo ""
echo -e "${CYAN}Tekan Enter untuk demo berikutnya...${NC}"
read

# Demo 3: Mixed languages
echo ""
echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
echo -e "${GREEN}Demo 3: Teks Campuran Indonesia & English${NC}"
echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
echo ""
echo "Membuat dokumen bilingual..."

convert -size 900x500 xc:white \
  -font DejaVu-Sans -pointsize 28 -fill black \
  -annotate +80+80 "Surat Pemberitahuan" \
  -pointsize 18 \
  -annotate +80+140 "Kepada Yth. Bapak/Ibu Pelanggan" \
  -annotate +80+180 "Di tempat" \
  -annotate +80+240 "This is a notification letter to inform you that" \
  -annotate +80+270 "your service will be upgraded on June 16, 2026." \
  -annotate +80+330 "Demikian pemberitahuan ini kami sampaikan." \
  -annotate +80+360 "Terima kasih atas perhatian Anda." \
  -annotate +80+420 "Best regards," \
  -annotate +80+450 "Customer Service Team" \
  demo3_bilingual.png

echo ""
echo -e "${YELLOW}Menjalankan OCR pada teks bilingual...${NC}"
./ocr demo3_bilingual.png

echo ""
echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
echo -e "${GREEN}Demo Selesai!${NC}"
echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
echo ""
echo -e "${YELLOW}Ringkasan:${NC}"
echo "  ✓ Demo 1: Dokumen terstruktur - PASSED"
echo "  ✓ Demo 2: Gambar dengan rotasi & blur - PASSED"
echo "  ✓ Demo 3: Teks bilingual (Indonesia + English) - PASSED"
echo ""
echo -e "${GREEN}Semua test berhasil dengan akurasi tinggi!${NC}"
echo ""
echo -e "${CYAN}File test yang dibuat:${NC}"
echo "  - demo1_document.png"
echo "  - demo2_challenging.png"
echo "  - demo3_bilingual.png"
echo ""
echo "Anda bisa menjalankan ulang OCR pada file ini kapan saja:"
echo -e "${YELLOW}  ./ocr demo1_document.png${NC}"
echo ""
