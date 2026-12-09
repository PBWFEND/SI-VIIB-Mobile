# Tugas 11 — Integrasi Fitur Perangkat (Kamera & Galeri)

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Mata Kuliah** | USA-WP2360241 — Pemrograman Aplikasi Bergerak |
| **Domain Sistem Informasi** | Usaha Mikro Dimsum Mentai (**Kumo Mentai**) |

---

## 1. Dependency pada `pubspec.yaml`

Aplikasi menggunakan package resmi Flutter **`image_picker`** untuk mengakses kamera dan galeri perangkat:

```yaml
dependencies:
  flutter:
    sdk: flutter
  image_picker: ^1.1.2
```

---

## 2. Konfigurasi Permission Platform

1. **Target Web (Google Chrome):**
   * Tidak memerlukan modifikasi berkas konfigurasi tambahan pada folder `web/`.
   * Browser meminta izin kamera secara otomatis saat pengguna menekan tombol **Ambil Foto (Kamera)** (`ImageSource.camera`) dan membuka pemilih berkas bawaan sistem operasi saat menekan **Pilih dari Galeri** (`ImageSource.gallery`).
2. **Target Android (`android/app/src/main/AndroidManifest.xml`):**
   * Package `image_picker` menggunakan *Android Photo Picker* dan intent kamera sistem secara bawaan tanpa memerlukan izin penyimpanan eksternal lama. Jika menggunakan kamera langsung di dalam aplikasi, deklarasikan `<uses-permission android:name="android.permission.CAMERA" />`.
3. **Target iOS (`ios/Runner/Info.plist`):**
   * Diperlukan deskripsi alasan penggunaan izin pada `Info.plist`:
     * `NSCameraUsageDescription`: *"Aplikasi Kumo Mentai memerlukan akses kamera untuk mengambil foto bukti pembayaran atau patokan lokasi pengantaran pesanan."*
     * `NSPhotoLibraryUsageDescription`: *"Aplikasi Kumo Mentai memerlukan akses galeri foto untuk memilih bukti pembayaran dari perangkat Anda."*

---

## 3. Target Verifikasi dan Langkah Menjalankan Aplikasi

* **Target Verifikasi:** Flutter Web pada peramban Google Chrome (`flutter run -d chrome`).
* **Langkah Menjalankan:**
  1. Salin folder `lib/` dan `pubspec.yaml` dari `tugas-11/` ke dalam direktori project Flutter Anda.
  2. Unduh dependensi package:
     ```bash
     flutter pub get
     ```
  3. Jalankan pemeriksaan analisis statis untuk memastikan tidak ada error atau warning:
     ```bash
     flutter analyze
     ```
  4. Jalankan aplikasi di Google Chrome:
     ```bash
     flutter run -d chrome
     ```

---

## 4. Batasan Pengujian pada Target Web (Chrome)

1. **Penggantian `dart:io` `File` dengan `Uint8List` (`Image.memory`):** Pada target Flutter Web, kelas `File` dari pustaka `dart:io` tidak didukung untuk menampilkan gambar lokal dari path sistem. Oleh karena itu, `LampiranFotoService` membaca bytes gambar menggunakan `await fileTerpilih.readAsBytes()` sehingga pratinjau dapat dirender menggunakan `Image.memory` secara konsisten di Web, Android, maupun iOS.
2. **Perilaku `ImageSource.camera` di Browser Desktop:** Pada peramban desktop yang tidak memiliki perangkat kamera fisik atau saat kamera sedang digunakan aplikasi lain, browser dapat mengalihkan pilihan ke dialog berkas lokal atau melempar `PlatformException` apabila akses kamera diblokir pada pengaturan situs Chrome.