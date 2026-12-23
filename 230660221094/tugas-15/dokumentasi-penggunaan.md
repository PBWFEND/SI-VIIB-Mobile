# DOKUMENTASI PENGGUNAAN SIPUSKAM

## 1. Ringkasan Aplikasi

### 1.1 Identitas Aplikasi

| Keterangan          | Informasi                            |
| ------------------- | ------------------------------------ |
| Nama Aplikasi       | SIPUSKAM                             |
| Kepanjangan         | Sistem Informasi Perpustakaan Kampus |
| Framework           | Flutter                              |
| Platform            | Web dan Android                      |
| Versi Dokumentasi   | Candidate Release                    |
| Tanggal Dokumentasi | 16 Desember 2026                     |

### 1.2 Deskripsi Aplikasi

SIPUSKAM merupakan aplikasi sistem informasi perpustakaan kampus yang dikembangkan untuk membantu pengelolaan dan penyajian informasi buku perpustakaan. Aplikasi ini menyediakan fitur pencarian buku, melihat detail buku, menambahkan dan menghapus data buku, integrasi API, serta pemilihan foto sampul.

### 1.3 Pengguna Aplikasi

1. **Mahasiswa:** dapat melihat daftar buku, mencari buku, dan melihat informasi detail buku.
2. **Petugas Perpustakaan:** dapat mengelola data buku melalui fitur penambahan dan penghapusan buku.

Catatan: Aplikasi pada versi ini belum menerapkan autentikasi login dan pembagian hak akses secara otomatis.

### 1.4 Fungsi Utama

- Menampilkan daftar buku.
- Mencari buku berdasarkan judul dan penulis.
- Menampilkan detail buku.
- Menambahkan data buku.
- Menghapus data buku.
- Memvalidasi input formulir.
- Mengambil dan menampilkan data melalui API.
- Memilih foto untuk sampul buku.

## 2. Prasyarat

Sebelum menjalankan aplikasi, pastikan perangkat telah memiliki perangkat lunak berikut.

| Kebutuhan          | Versi/Keterangan                            |
| ------------------ | ------------------------------------------- |
| Sistem Operasi     | Windows                                     |
| Flutter SDK        | 3.47.5                                      |
| Dart SDK           | Mengikuti versi yang disertakan Flutter SDK |
| Android SDK        | 36.0.0                                      |
| Visual Studio Code | Direkomendasikan sebagai editor kode        |
| Google Chrome      | Untuk menjalankan aplikasi versi web        |
| Android Emulator   | Untuk menjalankan aplikasi versi Android    |
| Koneksi Internet   | Diperlukan untuk fitur integrasi API        |

Catatan: Versi Dart dan perangkat lunak lain yang tidak dicantumkan perlu disesuaikan dengan lingkungan pengembangan yang digunakan.

## 3. Cara Menjalankan Aplikasi

### 3.1 Membuka Project

Buka folder project SIPUSKAM menggunakan Visual Studio Code.

Apabila menggunakan terminal PowerShell, masuk ke direktori project:

```powershell
cd C:\Users\User\Desktop\sipuskam
```

Sesuaikan lokasi direktori apabila project berada di folder yang berbeda.

### 3.2 Mengambil Dependensi

Jalankan perintah berikut pada terminal:

```powershell
flutter pub get
```

Perintah tersebut digunakan untuk mengambil seluruh dependensi yang diperlukan oleh project.

### 3.3 Memeriksa Project

Jalankan perintah:

```powershell
flutter analyze
```

Perintah digunakan untuk memeriksa kode dan menemukan kemungkinan masalah pada project.

Pada pemeriksaan tanggal 16 Desember 2026, ditemukan 12 informasi terkait penamaan file yang belum mengikuti format `lower_case_with_underscores`. Tidak terdapat error yang dilaporkan.

### 3.4 Menjalankan Pengujian Otomatis

Jalankan:

```powershell
flutter test
```

Hasil pengujian pada 16 Desember 2026 menunjukkan bahwa 6 pengujian berhasil dijalankan.

### 3.5 Menjalankan Aplikasi melalui Web

Pastikan Google Chrome tersedia, kemudian jalankan:

```powershell
flutter run -d chrome
```

Aplikasi akan dibuka melalui browser Google Chrome.

### 3.6 Menjalankan Aplikasi melalui Android

Pastikan Android Emulator atau perangkat Android telah terhubung.

Periksa perangkat yang tersedia:

```powershell
flutter devices
```

Jalankan aplikasi menggunakan ID perangkat yang terdeteksi:

```powershell
flutter run -d emulator-5554
```

ID perangkat dapat berbeda sesuai emulator yang digunakan.

### 3.7 Membuat APK Release

Untuk menghasilkan file APK release, jalankan:

```powershell
flutter build apk --release
```

Apabila proses berhasil, file APK tersedia pada:

```text
build/app/outputs/flutter-apk/app-release.apk
```

APK tersebut dapat dipasang pada perangkat Android yang kompatibel.

## 4. Akun dan Data Uji

### 4.1 Akun Pengguna

Pada versi aplikasi yang diuji, belum tersedia fitur login atau autentikasi akun. Pengguna dapat langsung membuka aplikasi dan menggunakan fitur yang tersedia.

### 4.2 Data Buku

Data berikut digunakan sebagai contoh data pengujian aplikasi.

| Judul Buku               | Penulis      | Kategori         | Status   |
| ------------------------ | ------------ | ---------------- | -------- |
| Pemrograman Dart         | Andi Saputra | Pemrograman      | Tersedia |
| Sistem Informasi         | Budi Raharjo | Sistem Informasi | Tersedia |
| Basis Data               | Siti Aminah  | Basis Data       | Dipinjam |
| Rekayasa Perangkat Lunak | Rina Permata | Perangkat Lunak  | Tersedia |

Data tambahan yang digunakan saat pengujian:

| Judul Buku            | Penulis        | Kategori    | Status   |
| --------------------- | -------------- | ----------- | -------- |
| Algoritma Pemrograman | Dedi Kurniawan | Pemrograman | Tersedia |

Data tambahan tersebut digunakan untuk menguji proses penambahan dan penghapusan buku.

## 5. Alur Penggunaan Aplikasi

### 5.1 Membuka Halaman Utama

Ketika aplikasi dijalankan, pengguna akan diarahkan ke halaman utama yang menampilkan daftar buku perpustakaan.

### 5.2 Mencari Buku

1. Buka halaman utama.
2. Pilih kolom pencarian.
3. Masukkan judul buku atau nama penulis.
4. Aplikasi menampilkan hasil pencarian yang sesuai.
5. Jika data tidak ditemukan, aplikasi menampilkan pesan bahwa buku tidak ditemukan.

### 5.3 Melihat Detail Buku

1. Pilih salah satu buku pada daftar.
2. Aplikasi membuka halaman detail buku.
3. Periksa informasi judul, penulis, kategori, dan status ketersediaan.
4. Gunakan tombol kembali untuk kembali ke halaman sebelumnya.

### 5.4 Menambahkan Buku

1. Buka halaman utama.
2. Pilih tombol tambah buku.
3. Isi formulir data buku.
4. Masukkan judul, penulis, kategori, dan status buku.
5. Kirim atau simpan data.
6. Periksa apakah buku baru telah muncul pada daftar.

### 5.5 Menggunakan Validasi Formulir

1. Buka formulir tambah buku.
2. Kosongkan kolom judul.
3. Coba simpan data.
4. Aplikasi akan menolak input yang belum memenuhi validasi.

### 5.6 Menghapus Buku

1. Pilih buku yang akan dihapus.
2. Gunakan fitur hapus yang tersedia.
3. Periksa daftar buku.
4. Pastikan buku yang dipilih sudah tidak muncul pada daftar.

### 5.7 Mengakses Integrasi API

1. Buka halaman API atau integrasi.
2. Tunggu proses pengambilan data.
3. Periksa data yang berhasil ditampilkan.
4. Pastikan perangkat memiliki koneksi internet.

### 5.8 Memilih Foto Sampul

1. Buka fitur foto sampul.
2. Pilih tombol untuk memilih gambar.
3. Pilih foto dari perangkat.
4. Periksa gambar yang berhasil dipilih.

## 6. Konfigurasi Aplikasi

Beberapa hal yang perlu diperhatikan saat menjalankan aplikasi:

1. Pastikan Flutter SDK telah terpasang dan dapat digunakan melalui terminal.
2. Pastikan seluruh dependensi project telah diperoleh.
3. Pastikan Google Chrome tersedia untuk menjalankan aplikasi versi web.
4. Pastikan Android SDK dan emulator tersedia untuk pengujian Android.
5. Pastikan koneksi internet aktif ketika menggunakan fitur integrasi API.
6. Pastikan izin atau akses pemilihan gambar tersedia ketika menggunakan fitur foto sampul.

Jangan menyimpan token, password, atau informasi rahasia langsung ke dalam dokumentasi.

## 7. Batasan Aplikasi

Berdasarkan hasil pengembangan dan pengujian, terdapat beberapa batasan pada versi aplikasi saat ini:

1. Fitur pengubahan data buku belum tersedia.
2. Fitur login dan autentikasi pengguna belum diterapkan.
3. Pengujian belum mencakup seluruh jenis perangkat Android.
4. Pengujian performa dalam skala besar belum dilakukan.
5. Aplikasi belum dipublikasikan melalui Google Play Store.
6. Fitur yang menggunakan API membutuhkan koneksi internet.

## 8. Pemecahan Masalah

| Permasalahan                      | Kemungkinan Penyebab                                          | Solusi                                                       |
| --------------------------------- | ------------------------------------------------------------- | ------------------------------------------------------------ |
| Dependensi tidak ditemukan        | Dependensi belum diperoleh atau koneksi bermasalah.           | Jalankan `flutter pub get` dan periksa koneksi internet.     |
| Aplikasi tidak berjalan di Chrome | Google Chrome belum tersedia atau tidak terdeteksi.           | Periksa instalasi Chrome dan jalankan kembali perintah.      |
| Emulator tidak terdeteksi         | Emulator belum dijalankan atau belum terhubung.               | Jalankan emulator dan periksa dengan `flutter devices`.      |
| Data API tidak muncul             | Koneksi internet bermasalah atau layanan API tidak merespons. | Periksa koneksi internet dan coba kembali.                   |
| Foto tidak dapat dipilih          | Akses pemilihan gambar atau izin perangkat bermasalah.        | Periksa izin aplikasi dan coba kembali.                      |
| Build APK gagal                   | Terdapat masalah konfigurasi atau dependensi project.         | Periksa pesan error pada terminal dan sesuaikan konfigurasi. |

## 9. Informasi Versi

| Keterangan                   | Informasi         |
| ---------------------------- | ----------------- |
| Nama Project                 | SIPUSKAM          |
| Framework                    | Flutter           |
| Versi Flutter yang Digunakan | 3.47.5            |
| Android SDK                  | 36.0.0            |
| Status Project               | Candidate Release |
| Tanggal Pengujian            | 16 Desember 2026  |

Dokumentasi ini dibuat berdasarkan kondisi aplikasi pada tahap pengujian Tugas Pertemuan 15.

## 10. Checklist Penggunaan

- [x] Flutter SDK telah terpasang.
- [x] Dependensi project telah diperoleh.
- [x] Project berhasil dijalankan melalui Google Chrome.
- [x] Project berhasil dijalankan melalui Android Emulator.
- [x] Fitur pencarian buku dapat digunakan.
- [x] Halaman detail buku dapat dibuka.
- [x] Data buku dapat ditambahkan.
- [x] Validasi formulir berjalan.
- [x] Data buku dapat dihapus.
- [x] Integrasi API dapat diakses.
- [x] Foto sampul dapat dipilih.
- [x] APK release berhasil dibuat dan dipasang.