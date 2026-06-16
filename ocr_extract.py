#!/usr/bin/env python3
import subprocess
import sys
import os
from pathlib import Path

def preprocess_image(input_path, output_path):
    """Preprocessing gambar menggunakan ImageMagick untuk akurasi maksimal"""
    processed = []
    
    # Original (untuk gambar yang sudah bagus)
    processed.append(input_path)
    
    # Enhanced contrast & sharpness
    cmd1 = f"convert '{input_path}' -colorspace gray -normalize -sharpen 0x1 -enhance '{output_path}.enhanced.png'"
    try:
        subprocess.run(cmd1, shell=True, check=True, capture_output=True)
        processed.append(f"{output_path}.enhanced.png")
    except: pass
    
    # Adaptive threshold (untuk background kompleks)
    cmd2 = f"convert '{input_path}' -colorspace gray -lat 20x20+5% '{output_path}.thresh.png'"
    try:
        subprocess.run(cmd2, shell=True, check=True, capture_output=True)
        processed.append(f"{output_path}.thresh.png")
    except: pass
    
    # High contrast black & white
    cmd3 = f"convert '{input_path}' -colorspace gray -normalize -threshold 50% '{output_path}.bw.png'"
    try:
        subprocess.run(cmd3, shell=True, check=True, capture_output=True)
        processed.append(f"{output_path}.bw.png")
    except: pass
    
    return processed

def ocr_with_tesseract(image_path, lang='eng+ind'):
    """Ekstrak teks menggunakan Tesseract dengan konfigurasi optimal"""
    configs = [
        '--psm 3 --oem 3',   # Fully automatic page segmentation (LSTM)
        '--psm 1 --oem 3',   # Automatic page segmentation with OSD
        '--psm 4 --oem 3',   # Single column text
        '--psm 6 --oem 3',   # Uniform block of text
        '--psm 11 --oem 3',  # Sparse text
    ]
    
    results = []
    for config in configs:
        try:
            cmd = f"tesseract '{image_path}' stdout -l {lang} {config}"
            result = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=10)
            text = result.stdout.strip()
            if text and len(text) > 10:  # Hanya ambil hasil yang substansial
                results.append(text)
        except:
            continue
    
    return results

def merge_results(results):
    """Gabungkan hasil dari multiple OCR attempts, ambil yang paling lengkap"""
    if not results:
        return ""
    
    # Pilih hasil terpanjang (biasanya paling akurat)
    return max(results, key=len)

def extract_text(image_path):
    """Main function untuk ekstraksi teks"""
    if not os.path.exists(image_path):
        return f"Error: File {image_path} tidak ditemukan"
    
    # Preprocessing
    temp_dir = "/tmp/ocr_temp"
    os.makedirs(temp_dir, exist_ok=True)
    temp_base = os.path.join(temp_dir, "processed.png")
    
    print(f"[1/3] Preprocessing gambar...", file=sys.stderr)
    processed_images = preprocess_image(image_path, temp_base)
    
    print(f"[2/3] Melakukan OCR dengan Tesseract...", file=sys.stderr)
    all_results = []
    for img in processed_images:
        if os.path.exists(img):
            results = ocr_with_tesseract(img)
            all_results.extend(results)
    
    print(f"[3/3] Menggabungkan hasil...", file=sys.stderr)
    final_text = merge_results(all_results)
    
    # Cleanup
    for img in processed_images:
        if os.path.exists(img) and img != image_path:
            os.remove(img)
    
    return final_text

if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Usage: python3 ocr_extract.py <image_path>")
        print("Example: python3 ocr_extract.py document.jpg")
        sys.exit(1)
    
    image_path = sys.argv[1]
    text = extract_text(image_path)
    print("\n" + "="*50)
    print("HASIL EKSTRAKSI TEKS:")
    print("="*50)
    print(text)
