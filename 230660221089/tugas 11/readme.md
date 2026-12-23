# Tugas 11: Integrasi Fitur Perangkat — LabKit Mobile

- **Nama:** Intan Nurdewi Sekarnasih
- **NIM:** 230660221089
- **Kelas:** SI-VIIB
- **Aplikasi:** LabKit Mobile (Sistem Peminjaman Alat Laboratorium Komputer)

---

## 1. Dependency

Tambahkan pada `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  image_picker: ^1.1.2
```

## 2. Konfigurasi Permission Platform

* **Android (`android/app/src/main/AndroidManifest.xml`):**
  Tambahkan jika menggunakan kamera langsung pada perangkat Android:
  ```xml
  <uses-permission android:name="android.permission.CAMERA" />
  ```
* **iOS (`ios/Runner/Info.plist`):**
  Tambahkan deskripsi izin:
  ```xml
  <key>NSCameraUsageDescription</key>
  <string>LabKit Mobile memerlukan kamera untuk mengambil foto bukti kondisi alat.</string>
  <key>NSPhotoLibraryUsageDescription</key>
  <string>LabKit Mobile memerlukan akses galeri untuk memilih foto bukti kondisi alat.</string>
  ```

## 3. Target Verifikasi & Batasan

* **Target Web (`flutter run -d chrome`):** Mendukung pemilihan gambar dari galeri/file explorer komputer menggunakan `Image.memory` (bytes). Fitur kamera langsung terbatas pada browser/perangkat yang memiliki webcam dan izin browser.
* **Target Android (Perangkat Fisik / Emulator):** Direkomendasikan untuk menguji dialog *permission runtime* kamera secara penuh.

## 4. Langkah Menjalankan Aplikasi

1. Masuk ke folder `tugas-11/` (atau salin `lib/` dan `pubspec.yaml` ke proyek Flutter Anda).
2. Jalankan perintah:
   ```bash
   flutter pub get
   flutter analyze
   flutter run -d chrome
   ```
   *(Untuk perangkat Android terhubung, ganti `-d chrome` dengan `flutter run`.)*

## 5. Daftar Berkas

* `lib/services/foto_service.dart` — Service layer `FotoService` (`image_picker` + penanganan error/batal/permission).
* `lib/main.dart` — Antarmuka `HalamanLampiranFoto` dengan 5 state.
* `pubspec.yaml` — Konfigurasi dependency.
* `dokumen-fitur-perangkat.md` — Analisis kebutuhan fitur dan diagram state.
* `skenario-pengujian.md` — Tabel skenario pengujian.
* `quiz-pertemuan-11.md` — Jawaban 5 soal Quiz Pertemuan 11.
* `refleksi.md` — Refleksi teknis dan deklarasi penggunaan AI.