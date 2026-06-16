# 🚀 QUICK START GUIDE

## Instalasi Cepat (Sudah Selesai ✅)

Semua dependency sudah terinstall dan siap digunakan!

## Cara Penggunaan - Super Simple!

### Metode 1: Menggunakan Wrapper Script (RECOMMENDED)

```bash
cd ocr_advanced
./ocr <nama_file_gambar>
```

**Contoh:**
```bash
./ocr document.jpg
./ocr screenshot.png
./ocr foto_ktp.jpg
```

### Metode 2: Langsung dengan Python

```bash
cd ocr_advanced
python3 ocr_extract.py <nama_file_gambar>
```

## 📝 Contoh Penggunaan Real

### 1. Ekstrak Teks dari KTP/SIM
```bash
./ocr foto_ktp.jpg
```
Hasil: Semua informasi (nama, NIK, alamat, dll) akan terekstrak

### 2. Ekstrak Teks dari Screenshot
```bash
./ocr screenshot_artikel.png
```
Hasil: Seluruh teks dalam screenshot akan terekstrak

### 3. Ekstrak dari Foto Dokumen
```bash
./ocr surat_penting.jpg
```
Hasil: Isi dokumen lengkap terekstrak

### 4. Ekstrak dari Gambar Meme/Text Overlay
```bash
./ocr meme_with_text.jpg
```
Hasil: Teks dalam gambar akan terekstrak

## 🎯 Tips untuk Hasil Terbaik

1. **Kualitas Gambar**
   - Gunakan resolusi minimal 300 DPI
   - Pastikan teks jelas dan tidak terlalu blur
   
2. **Pencahayaan**
   - Hindari bayangan pada dokumen
   - Gunakan pencahayaan merata
   
3. **Orientasi**
   - Foto tegak lurus (tidak miring)
   - Script sudah handle rotasi kecil (< 5 derajat)

4. **Format File**
   - PNG lebih baik dari JPG (lossless)
   - TIFF juga bagus untuk dokumen scan

## 🔥 Fitur Canggih

### Multi-Preprocessing Otomatis
Script otomatis mencoba 4 metode preprocessing:
- Original image
- Enhanced (contrast + sharpen)
- Threshold (adaptive)
- Black & White (high contrast)

### Multi-Configuration OCR
Tesseract dijalankan dengan 5 konfigurasi berbeda:
- Automatic page segmentation
- With orientation detection
- Single column mode
- Uniform block mode
- Sparse text mode

### Intelligent Result Selection
Script memilih hasil terbaik dari semua kombinasi preprocessing + OCR configuration.

## 📊 Output Format

```
==================================================
HASIL EKSTRAKSI TEKS:
==================================================
[Teks hasil ekstraksi di sini]
```

## 🐛 Troubleshooting

**Problem**: `command not found: ./ocr`
```bash
chmod +x ocr
```

**Problem**: Hasil tidak akurat
- Cek kualitas gambar input
- Pastikan resolusi cukup tinggi
- Pastikan teks tidak terlalu kecil

**Problem**: File tidak ditemukan
```bash
# Gunakan absolute path atau relative path yang benar
./ocr /full/path/to/image.jpg
./ocr ../images/document.png
```

## 💡 Advanced Usage

### Redirect Output ke File
```bash
./ocr document.jpg > extracted_text.txt
```

### Batch Processing (Multiple Files)
```bash
for file in *.jpg; do
    echo "Processing $file..."
    ./ocr "$file" > "${file%.jpg}.txt"
done
```

### Get Only Text (No Decorations)
```bash
python3 ocr_extract.py document.jpg 2>/dev/null | grep -A 999 "HASIL EKSTRAKSI"
```

## 🎓 Learning More

Baca `README.md` untuk dokumentasi lengkap dan teknikal details.

## 🆘 Support

Jika menemui masalah:
1. Pastikan gambar valid (bisa dibuka dengan image viewer)
2. Cek format file (PNG, JPG, TIFF, dll)
3. Cek ukuran file tidak terlalu besar (< 50MB)

---

**Happy OCR-ing! 🎉**

Version 1.0.0 - Tingkat Dewa Edition
