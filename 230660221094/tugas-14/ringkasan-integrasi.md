ringkasan-integrasi.md
# Ringkasan Integrasi Project SIPUSKAM

## 1. Identitas Project

- **Nama Aplikasi:** SIPUSKAM (Sistem Informasi Perpustakaan Kampus)
- **Mata Kuliah:** Pemrograman Aplikasi Bergerak
- **Pertemuan:** 14
- **Topik:** Integrasi Project dan Penyempurnaan UI/UX
- **Framework:** Flutter
- **Bahasa Pemrograman:** Dart
- **Target Platform:** Android dan Web

## 2. Ringkasan Integrasi

Pada Tugas 14, aplikasi SIPUSKAM dikembangkan dengan menggabungkan beberapa fitur yang telah dibuat pada pertemuan sebelumnya ke dalam satu aplikasi. Integrasi dilakukan agar pengguna dapat mengakses fitur pengelolaan buku, REST API, integrasi data buku dan pengguna, serta pemilihan foto sampul melalui navigasi aplikasi.

Aplikasi menggunakan tema Material Design 3 dengan warna utama biru dan navy. Selain itu, tata letak aplikasi disempurnakan menggunakan pendekatan responsive layout agar dapat menyesuaikan ukuran layar.

## 3. Alur Integrasi

| Bagian | Isi |
|---|---|
| Nama alur | Pengelolaan dan Informasi Buku SIPUSKAM |
| Halaman yang terlibat | Halaman Utama, Tambah Buku, Detail Buku, REST API, Integrasi, dan Foto Sampul |
| Model data yang dipakai | `DataBuku`, `DataPengguna`, dan data buku lokal berbentuk `Map<String, String>` |
| Status yang dipakai | Tersedia dan Dipinjam |
| Fitur yang terintegrasi | Pengelolaan buku lokal, REST API, integrasi data buku dengan pengguna, dan pemilihan foto sampul |
| Batasan yang masih ada | Data REST API menggunakan JSONPlaceholder sebagai layanan simulasi dan belum menggunakan database perpustakaan sungguhan. Data buku lokal dan model API masih dikelola secara terpisah. |

## 4. Halaman dan Fitur yang Terintegrasi

### A. Halaman Utama
Halaman utama merupakan pusat navigasi aplikasi SIPUSKAM. Halaman ini menampilkan daftar buku, fitur pencarian, statistik jumlah buku, serta tombol untuk mengakses fitur lainnya.

### B. Tambah Buku
Fitur ini digunakan untuk menambahkan data buku melalui formulir yang tersedia. Data buku yang dimasukkan dapat ditampilkan kembali pada daftar buku di halaman utama.

### C. Detail Buku
Halaman detail digunakan untuk menampilkan informasi buku yang dipilih oleh pengguna dari daftar buku.

### D. REST API
Fitur REST API menggunakan layanan JSONPlaceholder untuk mengambil dan mengirim data melalui HTTP. Data yang diperoleh ditampilkan pada halaman API.

### E. Integrasi Data
Halaman integrasi menggabungkan data buku dan data pengguna dari JSONPlaceholder. Pengambilan data dilakukan menggunakan `Future.wait`, kemudian data dihubungkan berdasarkan `userId`.

### F. Foto Sampul
Fitur foto sampul menggunakan image picker agar pengguna dapat memilih gambar dari galeri perangkat dan menampilkannya pada aplikasi.

## 5. Diagram Alur Integrasi

```text
                    MULAI
                      |
                      v
               HALAMAN UTAMA
                      |
          +-----------+-----------+
          |           |           |
          v           v           v
      Tambah Buku  REST API   Integrasi Data
          |           |           |
          v           v           v
      Form Buku   Data Buku   Data Buku + Pengguna
          |           |           |
          v           v           v
      Simpan Data  Tampilkan   Hubungkan berdasarkan
          |         Data API       userId
          |           |           |
          v           v           v
      Daftar Buku  Halaman API  Halaman Integrasi
          |
          v
      Detail Buku
          |
          v
      Foto Sampul
          |
          v
        SELESAI
```

## 6. Perpindahan Data Antarhalaman

| Asal Halaman | Tujuan Halaman | Data yang Dipindahkan |
|---|---|---|
| Halaman Utama | Tambah Buku | Navigasi menuju formulir penambahan buku |
| Tambah Buku | Halaman Utama | Data buku berupa judul, penulis, kategori, dan status |
| Halaman Utama | Detail Buku | Data buku yang dipilih |
| Halaman Utama | REST API | Permintaan untuk mengambil data dari API |
| Halaman Utama | Integrasi | Permintaan untuk mengambil data buku dan pengguna |
| Halaman Utama | Foto Sampul | Navigasi menuju fitur pemilihan gambar |

**Penggunaan ID:**

Pada fitur integrasi API, atribut `userId` digunakan untuk menghubungkan data buku dengan data pengguna. Data buku dan pengguna dicocokkan berdasarkan nilai `userId` dan `id` pengguna.

Pada halaman utama, pemilihan buku dilakukan berdasarkan data buku yang dipilih dari daftar. Data tersebut diteruskan ke halaman detail.

## 7. Hasil Pengujian Integrasi

Pengujian dilakukan menggunakan emulator Android 15 (Pixel 6) setelah aplikasi berhasil dibangun dalam mode release dan dipasang pada emulator.

| No. | Fitur yang Diuji | Hasil |
|---|---|---|
| 1 | Membuka aplikasi SIPUSKAM | Berhasil |
| 2 | Mengakses halaman REST API | Berhasil |
| 3 | Menampilkan data integrasi buku dan pengguna | Berhasil |
| 4 | Memilih dan menampilkan foto sampul | Berhasil |
| 5 | Menambahkan buku baru | Berhasil |
| 6 | Menampilkan detail buku | Berhasil |
| 7 | Melakukan pencarian buku | Berhasil |

## 8. Hasil Build

Aplikasi berhasil dibangun menggunakan perintah:

```bash
flutter build apk --release
```

Hasil build tersimpan pada:

```text
build/app/outputs/flutter-apk/app-release.apk
```

Ukuran APK yang dihasilkan adalah sekitar 48,7 MB. APK berhasil dipasang dan dijalankan pada emulator Android 15.

## 9. Batasan dan Pengembangan Selanjutnya

Beberapa batasan aplikasi yang masih perlu diperhatikan adalah:

1. REST API menggunakan JSONPlaceholder sebagai layanan simulasi, bukan backend perpustakaan sebenarnya.
2. Data buku pada halaman utama masih menggunakan penyimpanan sementara di memori aplikasi.
3. Model data buku lokal dan model data API belum sepenuhnya disatukan.
4. Fitur pemilihan foto sampul belum terhubung dengan penyimpanan database buku.
5. Aplikasi masih dapat dikembangkan dengan backend dan database agar pengelolaan data menjadi lebih terpusat.

## 10. Kesimpulan

Integrasi project SIPUSKAM pada Tugas 14 berhasil menggabungkan beberapa fitur dari pertemuan sebelumnya ke dalam satu aplikasi Flutter. Fitur REST API, integrasi data buku dan pengguna, pemilihan foto sampul, penambahan buku, pencarian, serta detail buku telah berhasil diuji pada emulator Android. Aplikasi juga berhasil dibangun dalam mode release sehingga menghasilkan APK yang dapat dipasang dan dijalankan pada perangkat Android.