# Dokumentasi Proyek PustakaKu

## 1. Deskripsi Proyek

PustakaKu merupakan aplikasi perpustakaan berbasis Flutter yang dikembangkan untuk membantu pengelolaan data buku dan proses peminjaman. Aplikasi ini menyediakan fitur pengelolaan buku serta pencatatan peminjaman dengan status yang dapat diperbarui sesuai proses yang berlangsung.

Aplikasi dikembangkan dengan menggunakan Flutter dan bahasa pemrograman Dart. Penyimpanan data menggunakan Sembast sehingga data aplikasi dapat disimpan secara lokal.

## 2. Fitur Aplikasi

Fitur utama yang tersedia pada PustakaKu meliputi:

1. **Beranda:** menampilkan halaman utama aplikasi.
2. **Katalog buku:** menampilkan daftar buku yang tersedia.
3. **Tambah buku:** menambahkan data buku baru.
4. **Detail buku:** menampilkan informasi buku secara lebih lengkap.
5. **Edit buku:** memperbarui informasi buku.
6. **Hapus buku:** menghapus data buku.
7. **Peminjaman:** mencatat transaksi peminjaman buku.
8. **Pengelolaan status peminjaman:** mengubah status peminjaman menjadi Diproses, Disetujui, atau Ditolak.
9. **Pengelolaan stok:** menyesuaikan jumlah stok berdasarkan perubahan status peminjaman.

## 3. Teknologi yang Digunakan

- Framework: Flutter
- Bahasa pemrograman: Dart
- Penyimpanan lokal: Sembast
- Perangkat pengembangan: Visual Studio Code
- Platform pengujian: Web dan Android

## 4. Menjalankan Aplikasi

Pastikan Flutter telah terpasang dan proyek sudah dibuka pada direktori utama.

Jalankan perintah berikut:

```bash
flutter pub get
```

Untuk menjalankan aplikasi pada perangkat yang tersedia:

```bash
flutter run
```

## 5. Pengujian

Pengujian dilakukan melalui beberapa tahapan:

- Pemeriksaan kode menggunakan `flutter analyze`.
- Pengujian otomatis menggunakan `flutter test`.
- Pemeriksaan fitur utama aplikasi.
- Pengujian hasil build Web dan Android.

Hasil pengujian otomatis menunjukkan `All tests passed!`.

## 6. Build Aplikasi

Build Web:

```bash
flutter build web
```

Build Android:

```bash
flutter build apk --release
```

Hasil build Web berhasil dijalankan melalui Google Chrome. Hasil build Android berhasil dipasang dan dijalankan pada HP Android.

## 7. Status Proyek

Aplikasi PustakaKu telah berhasil dibangun untuk platform Web dan Android. Pemeriksaan kode dan pengujian otomatis juga telah dilakukan. Beberapa skenario pengujian manual tambahan tetap perlu diselesaikan sesuai catatan pada dokumen skenario pengujian.