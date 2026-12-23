# SIPUSKAM – Sistem Informasi Perpustakaan Kampus

## 1. Ringkasan Project

SIPUSKAM (Sistem Informasi Perpustakaan Kampus) merupakan aplikasi mobile berbasis Flutter yang dikembangkan untuk membantu petugas perpustakaan kampus dalam mengelola informasi koleksi buku.

Aplikasi ini menyediakan fitur untuk melihat daftar buku, mencari koleksi berdasarkan judul, penulis, atau kategori, melihat detail buku, menambahkan data buku, mengakses REST API, mengintegrasikan data buku dan pengguna, serta memilih foto melalui kamera atau galeri.

Pengguna utama aplikasi adalah petugas perpustakaan, sedangkan mahasiswa merupakan pihak yang menerima manfaat dari pengelolaan informasi koleksi buku.

## 2. Teknologi yang Digunakan

- Framework: Flutter
- Bahasa pemrograman: Dart
- UI: Material Design 3
- API: JSONPlaceholder
- HTTP Client: package http
- Pemilihan gambar: image_picker
- Pengujian: Flutter Test

## 3. Fitur Utama

1. **Daftar Buku**  
   Menampilkan koleksi buku beserta judul, penulis, kategori, dan status ketersediaannya.

2. **Pencarian Buku**  
   Memungkinkan petugas mencari buku berdasarkan judul, penulis, atau kategori.

3. **Detail Buku**  
   Menampilkan informasi detail dari buku yang dipilih.

4. **Tambah Buku**  
   Menyediakan formulir untuk menambahkan informasi buku, termasuk judul, penulis, kategori, dan status.

5. **REST API**  
   Mengambil dan mengirim data menggunakan layanan JSONPlaceholder.

6. **Integrasi Data**  
   Mengambil data buku dan pengguna dari dua endpoint API, kemudian menghubungkannya berdasarkan ID pengguna.

7. **Pemilihan Foto**  
   Memungkinkan pengguna memilih gambar melalui kamera atau galeri perangkat.

8. **Ringkasan Perpustakaan**  
   Menampilkan jumlah total buku, buku tersedia, dan buku dipinjam.

## 4. Persyaratan Sistem

- Flutter SDK.
- Dart SDK.
- Android Studio atau Visual Studio Code.
- Android SDK.
- Emulator Android atau perangkat Android.
- Koneksi internet untuk fitur REST API dan integrasi data.

## 5. Cara Menjalankan Aplikasi

1. Buka folder project `final-app` melalui Visual Studio Code.
2. Buka terminal pada folder project.
3. Jalankan perintah berikut untuk memasang dependency:

   ```bash
   flutter pub get
   ```

4. Jalankan aplikasi dengan perintah:

   ```bash
   flutter run
   ```

5. Pilih emulator atau perangkat Android yang tersedia.

## 6. Pengujian

Pengujian aplikasi dilakukan melalui pengujian unit dan pengujian fitur secara manual.

- Pengujian validasi input.
- Pengujian model data buku dan pengguna dari JSON.
- Pengujian tampilan daftar buku.
- Pengujian pencarian dan detail buku.
- Pengujian penambahan buku.
- Pengujian REST API.
- Pengujian integrasi data buku dan pengguna.
- Pengujian pemilihan foto.

Pengujian otomatis sebelumnya mencakup 6 skenario dan dinyatakan berhasil. Hasil pengujian akhir UAS perlu merujuk pada hasil eksekusi terbaru yang disimpan dalam folder `bukti-pengujian`.

## 7. Versi Aplikasi

- Nama: SIPUSKAM
- Versi: 1.0.0-rc.1
- Framework: Flutter
- Target platform: Android dan Web

## 8. Batasan Aplikasi

1. Data buku pada fitur lokal disimpan sementara di memori aplikasi sehingga belum menggunakan database permanen.
2. REST API menggunakan JSONPlaceholder sebagai layanan simulasi, bukan backend perpustakaan kampus.
3. Data yang dikirim melalui POST pada JSONPlaceholder tidak menjadi penyimpanan permanen.
4. Integrasi data buku dan pengguna menggunakan data simulasi dari JSONPlaceholder.
5. Foto yang dipilih melalui kamera atau galeri hanya ditampilkan sebagai pratinjau dan belum disimpan permanen ke data buku.
6. Pemeriksaan aksesibilitas dan responsivitas pada seluruh ukuran layar belum sepenuhnya dilakukan.
7. Pengelolaan akun dan hak akses pengguna belum diterapkan.

## 9. Pernyataan Penggunaan AI

Dalam proses pengembangan project ini, ChatGPT digunakan sebagai alat bantu untuk memahami instruksi tugas, memperoleh panduan pemrograman Flutter, meninjau kode, menyusun dokumentasi, dan memahami proses pengujian.

Implementasi, penyesuaian kode, pelaksanaan perintah, serta pemeriksaan aplikasi dilakukan oleh pengembang.

## 10. Penutup

SIPUSKAM merupakan hasil pengembangan aplikasi mobile menggunakan Flutter yang mengintegrasikan pengelolaan informasi buku, REST API, integrasi data, dan pemilihan gambar. Aplikasi ini menjadi implementasi pembelajaran pengembangan aplikasi bergerak dengan memperhatikan kebutuhan pengguna, fungsionalitas, dan pengujian perangkat lunak.