# Tugas 14: Integrasi Project dan Candidate Release — LabKit Mobile

- **Nama:** Intan Nurdewi Sekarnasih
- **NIM:** 230660221089
- **Kelas:** SI-VIIB
- **Versi:** `1.0.0-rc.1`

---

## 1. Perintah Verifikasi & Build

```bash
# 1. Unduh dependency dan periksa kode
flutter pub get
flutter analyze
flutter test

# 2. Jalankan dan build untuk Web
flutter run -d chrome
flutter build web --release

# 3. Build dan pasang APK pada Emulator Android
flutter emulators
flutter build apk --release
flutter install -d <id_perangkat>
```

> **Catatan:** Jika Android SDK atau emulator belum tersedia di komputer lokal, catat output dari `flutter doctor` pada folder `bukti-build/` dan jangan mengklaim pengujian Android berhasil sebelum benar-benar dijalankan.

## 2. Daftar Berkas

* `ringkasan-integrasi.md` — Alur utama, model data bersama, `enum` status, dan diagram integrasi.
* `checklist-uiux.md` — 7 pemeriksaan konsistensi UI/UX dan aksesibilitas.
* `catatan-rilis.md` — Catatan rilis `1.0.0-rc.1`.
* `skenario-uji-penerima.md` — 7 langkah skenario pengujian untuk pihak lain.
* `quiz-pertemuan-14.md` — Jawaban lengkap 6 soal Quiz Pertemuan 14.
* `refleksi.md` — Refleksi 3 kalimat dan deklarasi penggunaan AI.