# Tugas 13: Test Case dan Bug Fixes — LabKit Mobile

- **Nama:** Intan Nurdewi Sekarnasih
- **NIM:** 230660221089
- **Kelas:** SI-VIIB
- **Aplikasi:** LabKit Mobile (Sistem Peminjaman Alat Laboratorium Komputer)

---

## 1. Perintah Verifikasi

Jalankan dari direktori root proyek Flutter tempat berkas `lib/main.dart` (Tugas 12) dan `test/labkit_widget_test.dart` berada:

```bash
flutter pub get
flutter analyze
flutter test
flutter run -d chrome
```

## 2. Daftar Berkas

* `test-case.md` — 8 test case (berhasil, validasi gagal, tombol ditekan dua kali, empty state, permission ditolak, dan error API).
* `bug-report.md` — Catatan reproduksi, penyebab, perbaikan, dan test regresi untuk **BUG-01** dan **BUG-02**.
* `test/labkit_widget_test.dart` — 4 widget test otomatis menggunakan `flutter_test`.
* `quiz-pertemuan-13.md` — Jawaban lengkap 6 soal Quiz Pertemuan 13.
* `refleksi.md` — Refleksi 3 kalimat dan deklarasi penggunaan AI.

## 3. Batasan Pengujian

* Pengujian fitur kamera langsung (`TC-07`) dan dialog permission OS memerlukan **perangkat fisik atau emulator Android**; pada target web (`chrome`), pengujian difokuskan pada pemilihan file galeri dan validasi form.
* Endpoint backend masih menggunakan API simulasi publik sehingga pengujian otorisasi peran (mahasiswa vs laboran) dilakukan pada tahap perencanaan backend SI.