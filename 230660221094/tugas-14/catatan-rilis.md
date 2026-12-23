# Catatan Rilis SIPUSKAM

## 1. Informasi Versi

| Bagian | Isi |
|---|---|
| Nama Aplikasi | SIPUSKAM (Sistem Informasi Perpustakaan Kampus) |
| Versi | 1.0.0-rc.1 |
| Tanggal Build | 9 Desember 2026 |
| Framework | Flutter |
| Bahasa Pemrograman | Dart |
| Target Platform | Web dan Android |
| Versi Flutter | 3.47.5 |
| Versi Dart | Sesuaikan dengan hasil `flutter --version` |

## 2. Fitur Utama

Fitur utama yang tersedia pada aplikasi SIPUSKAM:

1. Menampilkan daftar buku pada halaman utama.
2. Melakukan pencarian buku berdasarkan judul, penulis, dan kategori.
3. Menambahkan buku melalui formulir.
4. Menampilkan detail buku yang dipilih.
5. Mengambil dan mengirim data menggunakan REST API.
6. Mengintegrasikan data buku dan pengguna menggunakan JSONPlaceholder.
7. Memilih dan menampilkan foto sampul dari galeri perangkat.
8. Menampilkan statistik jumlah buku, tersedia, dan dipinjam.

## 3. Perbaikan pada Versi Ini

Perbaikan dan penyempurnaan yang dilakukan pada versi 1.0.0-rc.1:

- Menerapkan tema Material Design 3.
- Menyeragamkan warna utama aplikasi.
- Memperbaiki tata letak halaman agar lebih responsif.
- Menyesuaikan tampilan halaman utama, detail buku, dan tambah buku.
- Menambahkan penanganan loading dan error pada halaman API dan integrasi.
- Menggabungkan beberapa fitur dari pertemuan sebelumnya ke dalam satu aplikasi.
- Menghasilkan build release untuk Web dan Android.

## 4. Hasil Pemeriksaan dan Build

| Pemeriksaan | Hasil |
|---|---|
| `flutter pub get` | Berhasil |
| `flutter analyze` | Selesai, terdapat informasi lint terkait penamaan file |
| `flutter test` | Berhasil, 6 pengujian lulus |
| `flutter build web --release` | Berhasil |
| `flutter build apk --release` | Berhasil |
| Instalasi APK pada emulator | Berhasil |
| Menjalankan aplikasi pada emulator | Berhasil |
| Pengujian REST API | Berhasil |
| Pengujian integrasi buku dan pengguna | Berhasil |
| Pengujian foto sampul | Berhasil |
| Pengujian tambah dan detail buku | Berhasil |

## 5. Hasil Build Android

Perintah build:

```bash
flutter build apk --release
```

Lokasi hasil build:

```text
build/app/outputs/flutter-apk/app-release.apk
```

Ukuran APK: 48,7 MB.

APK berhasil dipasang dan dijalankan pada emulator Pixel 6 dengan Android 15 (API 35).

## 6. Cara Menjalankan Aplikasi

### Persiapan

Pastikan Flutter SDK dan Android SDK sudah terpasang.

Jalankan perintah berikut dari direktori project:

```bash
flutter pub get
```

### Menjalankan pada Web

```bash
flutter run -d chrome
```

### Menjalankan pada Android

Pastikan emulator atau perangkat Android sudah terhubung.

```bash
flutter devices
```

Kemudian jalankan:

```bash
flutter run
```

### Membuat APK Release

```bash
flutter build apk --release
```

File APK dapat ditemukan pada:

```text
build/app/outputs/flutter-apk/app-release.apk
```

## 7. Batasan Pengujian

Beberapa batasan yang masih terdapat pada aplikasi:

1. Data REST API menggunakan JSONPlaceholder sebagai layanan simulasi.
2. Data buku lokal belum menggunakan database permanen.
3. Model data buku lokal dan model API belum sepenuhnya disatukan.
4. Foto sampul belum disimpan secara permanen bersama data buku.
5. Pengujian aksesibilitas seperti ukuran target sentuh dan kontras teks belum diverifikasi secara menyeluruh.
6. Pengujian responsive pada lebar 900 piksel untuk halaman detail dan tambah buku belum dikonfirmasi.

## 8. Status Rilis

Versi 1.0.0-rc.1 merupakan kandidat rilis aplikasi SIPUSKAM untuk memenuhi tugas perkuliahan Pemrograman Aplikasi Bergerak. Aplikasi telah berhasil dibangun untuk Web dan Android serta diuji pada emulator Android 15.

Rilis ini belum merupakan aplikasi produksi karena masih menggunakan layanan API simulasi dan belum menggunakan database perpustakaan permanen.