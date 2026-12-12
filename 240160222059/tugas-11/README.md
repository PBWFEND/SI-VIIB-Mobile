# Tugas 11 — Integrasi Fitur Perangkat (Generasi Coffee Mobile)

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | Gilang Nugraha Priyadi |
| **NPM** | 240160222059 |
| **Kelas** | SI-VIIB |
| **Mata Kuliah** | Pemrograman Aplikasi Bergerak (USA-WP2360241) |
| **Domain Pilihan** | Usaha Mikro — Generasi Coffee |

---

## 1. Deskripsi Fitur Perangkat & Dependency

Aplikasi **Generasi Coffee Mobile** mengintegrasikan fitur **Kamera dan Galeri** menggunakan package resmi Flutter **`image_picker: ^1.1.2`** yang tercatat pada `pubspec.yaml`. Fitur ini digunakan oleh pelanggan untuk melampirkan foto bukti pembayaran QRIS atau transfer pada halaman konfirmasi pesanan sebelum diproses oleh barista.

---

## 2. Konfigurasi Permission Platform

* **Target Web (`chrome`):** Menggunakan Web File Input API standar peramban untuk pemilihan galeri dan izin akses webcam peramban untuk tangkapan kamera tanpa konfigurasi tambahan.
* **Target Android (`android/app/src/main/AndroidManifest.xml`):**
  ```xml
  <uses-permission android:name="android.permission.CAMERA" />
  ```
* **Target iOS (`ios/Runner/Info.plist`):**
  ```xml
  <key>NSCameraUsageDescription</key>
  <string>Generasi Coffee memerlukan akses kamera untuk mengambil foto bukti pembayaran pesanan.</string>
  <key>NSPhotoLibraryUsageDescription</key>
  <string>Generasi Coffee memerlukan akses galeri untuk memilih bukti pembayaran QRIS.</string>
  ```

---

## 3. Target Verifikasi & Batasan Pengujian Web

* **Target Verifikasi:** Flutter SDK Target Web (`flutter run -d chrome`).
* **Batasan Target Web:** Pada peramban desktop (Chrome), pemanggilan `ImageSource.camera` oleh `image_picker_for_web` secara bawaan membuka dialog pemilihan berkas sistem operasi atau antarmuka webcam sesuai dukungan peramban, dan dialog izin sistem Android/iOS tidak muncul secara native. Oleh karena itu, kode menggunakan pembacaan byte memori (`XFile.readAsBytes()` + `Image.memory`) agar pratinjau gambar berjalan mulus di Web maupun mobile, serta menyediakan tombol simulasi untuk menguji skenario *Permission Ditolak* dan *Error Perangkat*.

---

## 4. Cara Menjalankan Aplikasi

```bash
flutter pub get
flutter analyze
flutter run -d chrome
```