# Tugas 14 — Integrasi Project dan Candidate Release SIPUSKAM

## 1. Identitas Project

- **Nama Aplikasi:** SIPUSKAM (Sistem Informasi Perpustakaan Kampus)
- **Mata Kuliah:** Pemrograman Aplikasi Bergerak
- **Pertemuan:** 14
- **Topik:** Integrasi Project dan Penyempurnaan UI/UX
- **Framework:** Flutter
- **Bahasa Pemrograman:** Dart
- **Target Platform:** Android dan Web
- **Versi:** 1.0.0-rc.1

## 2. Deskripsi Aplikasi

SIPUSKAM merupakan aplikasi sistem informasi perpustakaan kampus yang dikembangkan menggunakan Flutter. Aplikasi ini membantu pengguna melihat daftar buku, mencari buku, menambahkan data buku, melihat detail buku, mengakses REST API, mengintegrasikan data buku dan pengguna, serta memilih foto sampul.

Pada Tugas 14, project disempurnakan melalui integrasi fitur dari pertemuan sebelumnya, perbaikan tampilan UI/UX, penerapan responsive layout, dan pembuatan build release.

## 3. Fitur Aplikasi

Fitur yang tersedia pada aplikasi SIPUSKAM meliputi:

1. **Daftar Buku:** Menampilkan koleksi buku pada halaman utama.
2. **Pencarian Buku:** Mencari buku berdasarkan judul, penulis, atau kategori.
3. **Tambah Buku:** Menambahkan data buku melalui formulir.
4. **Detail Buku:** Menampilkan informasi buku yang dipilih.
5. **REST API:** Mengambil dan mengirim data menggunakan HTTP.
6. **Integrasi Data:** Menggabungkan data buku dan pengguna menggunakan JSONPlaceholder.
7. **Foto Sampul:** Memilih gambar dari galeri perangkat.
8. **Statistik Buku:** Menampilkan jumlah total buku, buku tersedia, dan buku dipinjam.

## 4. Teknologi yang Digunakan

| Teknologi | Kegunaan |
|---|---|
| Flutter | Framework pengembangan aplikasi |
| Dart | Bahasa pemrograman |
| Material Design 3 | Desain antarmuka |
| HTTP | Komunikasi dengan REST API |
| JSONPlaceholder | Layanan API simulasi |
| Image Picker | Pemilihan gambar dari galeri |
| Android Emulator | Pengujian aplikasi Android |

## 5. Struktur Folder Project

```text
sipuskam/
├── lib/
│   ├── main.dart
│   ├── form-interaksi.dart
│   ├── crud-lokal.dart
│   ├── halaman-api.dart
│   ├── halaman-gambar.dart
│   ├── halaman-integrasi.dart
│   ├── halaman-utama.dart
│   ├── halaman_aplikasi.dart
│   ├── service-api.dart
│   ├── models/
│   │   ├── data-buku.dart
│   │   └── data-pengguna.dart
│   └── services/
│       ├── layanan-gambar.dart
│       └── service-integrasi.dart
│
└── tugas-14/
    ├── ringkasan-integrasi.md
    ├── checklist-uiux.md
    ├── catatan-rilis.md
    ├── skenario-uji-penerima.md
    ├── bukti-build/
    ├── README.md
    └── refleksi.md
```

## 6. Persiapan Menjalankan Project

Pastikan perangkat telah memiliki:

- Flutter SDK.
- Dart SDK.
- Android Studio atau Visual Studio Code.
- Android SDK untuk menjalankan aplikasi Android.
- Emulator Android atau perangkat fisik.

## 7. Cara Menjalankan Aplikasi

Buka terminal pada direktori utama project SIPUSKAM.

### Mengambil Dependency

```bash
flutter pub get
```

### Menjalankan pada Web

```bash
flutter run -d chrome
```

### Menjalankan pada Android

Periksa perangkat yang terhubung:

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

Hasil APK berada pada:

```text
build/app/outputs/flutter-apk/app-release.apk
```

## 8. Pengujian Project

Pemeriksaan yang telah dilakukan:

```bash
flutter analyze
flutter test
flutter build web --release
flutter build apk --release
```

Hasil pengujian:

- `flutter analyze`: selesai tanpa error atau warning, tetapi masih terdapat informasi lint terkait penamaan file.
- `flutter test`: 6 pengujian berhasil.
- Web release: berhasil dibangun.
- Android release: berhasil dibangun.
- APK: berhasil dipasang dan dijalankan pada emulator Android 15 (Pixel 6).
- REST API, integrasi data, foto sampul, tambah buku, detail buku, dan pencarian: berhasil diuji.

## 9. Dokumentasi Tugas 14

Dokumen pendukung dalam folder ini:

| Nama File | Keterangan |
|---|---|
| `ringkasan-integrasi.md` | Penjelasan integrasi fitur aplikasi |
| `checklist-uiux.md` | Pemeriksaan dan penyempurnaan UI/UX |
| `catatan-rilis.md` | Informasi versi dan hasil build |
| `skenario-uji-penerima.md` | Skenario dan hasil pengujian penerima |
| `bukti-build/` | Screenshot dan bukti pemeriksaan aplikasi |
| `refleksi.md` | Refleksi pengerjaan tugas |

## 10. Batasan Aplikasi

Beberapa batasan yang masih terdapat pada aplikasi:

1. Data REST API menggunakan JSONPlaceholder sebagai layanan simulasi.
2. Data buku lokal belum tersimpan dalam database permanen.
3. Model data buku lokal dan API belum sepenuhnya disatukan.
4. Foto sampul belum terhubung dengan penyimpanan database buku.

## 11. Kesimpulan

Tugas 14 merupakan tahap integrasi dan penyempurnaan aplikasi SIPUSKAM. Beberapa fitur utama berhasil digabungkan dan diuji pada emulator Android. Aplikasi juga berhasil dibangun dalam mode release untuk Android dan Web sebagai kandidat rilis versi 1.0.0-rc.1.