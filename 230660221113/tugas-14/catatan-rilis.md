# Catatan Rilis FasKampus

## 1. Informasi Rilis

| Informasi | Keterangan |
|---|---|
| Nama Aplikasi | FasKampus |
| Versi | 1.0.0-rc.1 |
| Jenis Rilis | Candidate Release |
| Platform | Android |
| Framework | Flutter |
| Backend | REST API restful-api.dev |
| Status | Berhasil dibuat dan diuji |

## 2. Fitur yang Tersedia

Fitur yang telah diintegrasikan pada versi Candidate Release:

1. Halaman utama FasKampus.
2. Pengajuan peminjaman fasilitas kampus.
3. Pengisian informasi tanggal dan waktu peminjaman.
4. Penyimpanan data pengajuan melalui REST API.
5. Pengambilan daftar pengajuan dari server.
6. Perubahan status pengajuan.
7. Penghapusan data pengajuan.

## 3. Teknologi yang Digunakan

- Flutter sebagai framework pengembangan aplikasi.
- Dart sebagai bahasa pemrograman.
- Package `http` untuk komunikasi dengan REST API.
- JSON untuk pertukaran data.
- restful-api.dev sebagai layanan penyimpanan data.

## 4. Hasil Pengujian

Pengujian aplikasi telah dilakukan dan seluruh pengujian yang dikerjakan berhasil.

Beberapa bagian yang telah diuji:

- Fitur utama aplikasi.
- Pengajuan fasilitas.
- Pengambilan data dari server.
- Penyimpanan data pengajuan.
- Perubahan dan penghapusan data.
- Tampilan aplikasi pada perangkat Android.
- Instalasi dan penggunaan APK Release.

## 5. Cara Menjalankan Aplikasi

Untuk menjalankan project melalui Flutter:

```bash
flutter pub get
flutter run --dart-define=RESTFUL_API_KEY="API_KEY_KAMU"
```

Untuk membuat APK Release:

```bash
flutter build apk --release --dart-define=RESTFUL_API_KEY="API_KEY_KAMU"
```

Ganti `API_KEY_KAMU` dengan API Key aktif.

Hasil build berada di:

```text
build/app/outputs/flutter-apk/app-release.apk
```

## 6. Catatan Keamanan

API Key tidak ditulis secara langsung pada kode sumber dan diberikan melalui konfigurasi `--dart-define`.

Namun, API Key yang dimasukkan ke aplikasi client tetap dapat diekstrak dari APK. Penggunaan untuk produksi sebaiknya menggunakan backend perantara agar API Key tidak disimpan di dalam aplikasi.

## 7. Keterbatasan

Beberapa hal yang masih dapat dikembangkan pada versi berikutnya:

1. Menggunakan sistem autentikasi pengguna.
2. Meningkatkan keamanan komunikasi dan pengelolaan API Key.
3. Mengembangkan notifikasi perubahan status pengajuan.
4. Menggunakan backend khusus untuk kebutuhan aplikasi yang lebih besar.

## 8. Kesimpulan Rilis

FasKampus versi 1.0.0-rc.1 telah berhasil mencapai tahap Candidate Release. Aplikasi sudah dapat dibangun menjadi APK Release, dipasang pada perangkat Android, dan digunakan untuk menjalankan fitur-fitur utama yang telah dikembangkan.