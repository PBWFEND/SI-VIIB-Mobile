# Tugas 14: Integrasi Project dan Candidate Release — LabKit Mobile

- **Nama**: Cecilia Erisca
- **NIM**: 230660221092
- **Kelas**: SI-VIIB
- **Versi Candidate Release**: `1.0.0-rc.1`
- **Aplikasi**: LabKit Mobile (Layanan Peminjaman Alat Laboratorium Komputer)

---

## 1. Struktur Berkas Pengumpulan

- `ringkasan-integrasi.md` — Peta alur utama, kontrak model data bersama, dan sinkronisasi satu sumber data.
- `checklist-uiux.md` — Perbandingan kondisi sebelum dan sesudah penyempurnaan UI/UX serta aksesibilitas.
- `catatan-rilis.md` — Informasi versi `1.0.0-rc.1`, fitur utama, perbaikan, dan batasan pengujian.
- `skenario-uji-penerima.md` — 6 langkah pengujian yang dapat diulang oleh penguji lain.
- `bukti-build/` — Catatan hasil `flutter analyze`, `flutter test`, dan proses build rilis.
- `refleksi.md` — Refleksi tiga kalimat dan deklarasi penggunaan AI.
- `quiz-pertemuan-14.md` — Jawaban lengkap Quiz Pertemuan 14.

---

## 2. Perintah Verifikasi dan Build

```bash
flutter pub get
flutter analyze
flutter test
flutter run -d chrome
flutter build web --release