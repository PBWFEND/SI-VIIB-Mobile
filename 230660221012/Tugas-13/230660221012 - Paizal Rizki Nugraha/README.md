# Tugas 13 — Test Case dan Bug Fixes

**Nama:** Paizal Rizki Nugraha  
**NIM:** 230660221012  
**Domain SI:** APK Catatan

## Ringkasan
Proyek ini berisi implementasi sederhana APK Catatan, sembilan test widget, dokumentasi test case, dan laporan bug. Cakupan meliputi penyimpanan valid, validasi input, kondisi kosong, error penyimpanan, dan penghapusan.

## Struktur
```text
tugas-13/
├── test-case.md
├── bug-report.md
├── test/
│   └── widget_test.dart
├── lib/
│   └── main.dart
├── pubspec.yaml
├── analysis_options.yaml
├── README.md
├── refleksi.md
└── deklarasi-ai.md
```

## Cara menjalankan
Dari direktori proyek, jalankan:
```bash
flutter pub get
flutter analyze
flutter test
flutter run
```
Perbarui kolom Actual result dan Status di `test-case.md` sesuai hasil eksekusi aktual.

## Bug yang diperbaiki
BUG-13-01: judul yang hanya berisi spasi dapat lolos validasi. Perbaikan menggunakan `trim()` sebelum pemeriksaan. Test regresi terdapat pada TC-04.

## Catatan
- Data disimpan sementara di memori dan hilang ketika aplikasi dimulai ulang.
- Judul `GAGAL SIMPAN` memicu simulasi error untuk menguji penanganan kegagalan, bukan error layanan eksternal.
- Pengujian belum dinyatakan lulus sebelum `flutter test` dijalankan.
- Sebelum Pull Request, gunakan branch dengan NIM, folder `tugas-13/`, dan ajukan PR ke `main` sesuai panduan tugas.
