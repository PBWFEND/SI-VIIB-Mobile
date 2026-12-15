# Tugas 12 — Security Checklist dan Validasi Project

**Nama:** Paizal Rizki Nugraha  
**NIM:** 230660221012  
**Project:** APK Catatan

## Deskripsi
Project menambahkan validasi form catatan untuk judul, isi, email kontak opsional, kategori, dan lampiran foto. Lima validator berada pada `lib/main.dart`; validasi ini berjalan di client dan perlu diulang pada server ketika backend tersedia.

## Dependency
- Flutter SDK
- `image_picker: ^1.1.2` untuk memilih lampiran foto dari galeri.

## Cara Menjalankan
1. Buka folder proyek di VS Code.
2. Jalankan `flutter pub get`.
3. Jalankan `flutter run` pada emulator/perangkat atau `flutter run -d chrome` untuk browser.
4. Ikuti skenario uji pada `validasi-input.md`.

## Target Pengujian
Target utama Android emulator/perangkat. Uji input kosong, panjang minimum/maksimum, email salah, kategori kosong, format file salah, dan file lebih dari 5 MB. Catat hasil aktual setelah pengujian.

## Batasan Keamanan
- Validasi hanya pada client; server harus mengulang semua validasi.
- Belum ada autentikasi, token, logout, backend, atau penyimpanan permanen.
- Pemeriksaan ekstensi/ukuran client tidak cukup untuk keamanan upload; server perlu memeriksa MIME/content dan ukuran aktual.
- Tidak ada secret atau kredensial pada source.
- Gunakan HTTPS saat kelak bertukar data dengan backend.
- Permission media mengikuti platform dan konfigurasi proyek native.

## Struktur
```text
tugas-12/
├── security-checklist.md
├── validasi-input.md
├── lib/main.dart
├── pubspec.yaml
├── README.md
└── refleksi.md
```

## Deklarasi AI
ChatGPT digunakan untuk membantu menyusun validator, checklist keamanan, dan dokumentasi. Penulis bertanggung jawab memeriksa, menjalankan, menguji, dan memahami kode sebelum dikumpulkan.
