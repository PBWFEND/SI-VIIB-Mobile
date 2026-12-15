# Tugas 11 — Integrasi Fitur Perangkat

**Nama:** Paizal Rizki Nugraha  
**NIM:** 230660221012  
**Aplikasi:** APK Catatan  
**Fitur:** Kamera dan galeri untuk melampirkan foto  
**Target verifikasi utama:** Android (perangkat fisik atau emulator dengan dukungan kamera)

## 1. Analisis Kebutuhan

- **Aktor:** pengguna APK Catatan.
- **Tujuan proses bisnis:** menambahkan foto dokumentasi atau bukti pada catatan, seperti foto tugas, pengumuman, dan kegiatan.
- **Data keluaran:** `XFile`, berisi referensi file foto dan nama file.
- **Permission:** kamera memerlukan izin kamera pada Android. Pemilihan gambar memakai pemilih media sistem dan perilaku izin mengikuti versi Android.
- **Platform:** Android sebagai target verifikasi utama. `image_picker` juga mendukung platform lain dengan konfigurasi yang dapat berbeda.
- **Permission ditolak:** aplikasi menampilkan pesan untuk memeriksa pengaturan izin; foto sebelumnya tidak dihapus.
- **Aksi dibatalkan:** plugin mengembalikan `null`; state foto sebelumnya dipertahankan dan pesan pembatalan ditampilkan.

## 2. Dependency

`pubspec.yaml` mencantumkan `image_picker: ^1.1.2`.

## 3. Pemisahan Service dan Widget

`lib/services/foto_service.dart` menyediakan method asynchronous `ambilDariKamera()` dan `pilihDariGaleri()`. Keduanya mengembalikan `Future<XFile?>`; nilai `null` berarti pembatalan. Service tidak menampilkan widget. `lib/main.dart` menangani loading, pratinjau, sukses, pembatalan, error, dan coba lagi.

## 4. Konfigurasi Permission

### Android

Tambahkan baris berikut di `android/app/src/main/AndroidManifest.xml`, di dalam `<manifest>` dan di luar `<application>`:

```xml
<uses-permission android:name="android.permission.CAMERA" />
```

Pastikan emulator/perangkat memiliki dukungan kamera. Pemilih galeri memakai mekanisme pemilih media sistem.

### iOS jika proyek diperluas

Tambahkan ke `ios/Runner/Info.plist`:

```xml
<key>NSCameraUsageDescription</key>
<string>Kamera digunakan untuk mengambil foto lampiran catatan.</string>
<key>NSPhotoLibraryUsageDescription</key>
<string>Galeri digunakan untuk memilih foto lampiran catatan.</string>
```

## 5. Langkah Menjalankan

1. Buka folder proyek di VS Code.
2. Jalankan `flutter pub get`.
3. Tambahkan permission kamera Android seperti di atas.
4. Hubungkan perangkat Android atau buka emulator yang mendukung kamera.
5. Jalankan `flutter run`.
6. Uji tombol Kamera, Galeri, pembatalan, penolakan izin, dan error.

## 6. Target Verifikasi dan Batasan

Target verifikasi utama adalah Android. Kamera emulator mungkin memerlukan konfigurasi kamera virtual. Perilaku izin galeri dapat berbeda menurut versi Android. Pada web, akses kamera/file dikelola browser, bukan `AndroidManifest.xml`. Contoh ini hanya menampilkan pratinjau dan menyimpan referensi foto selama halaman aktif; belum ada upload atau penyimpanan permanen.

## 7. Struktur

```text
tugas-11/<nim>-<nama>/
├── lib/
│   ├── main.dart
│   └── services/
│       └── foto_service.dart
├── pubspec.yaml
├── README.md
└── refleksi.md
```
