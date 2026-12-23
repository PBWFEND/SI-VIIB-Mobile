# PEMETAAN KEBUTUHAN SIPUSKAM

## 1. Informasi Project

| Keterangan | Informasi |
|---|---|
| Nama Aplikasi | SIPUSKAM (Sistem Informasi Perpustakaan Kampus) |
| Platform | Flutter |
| Jenis Aplikasi | Aplikasi Informasi Perpustakaan Kampus |
| Pengguna Utama | Mahasiswa dan Petugas Perpustakaan |
| Tahap Pengembangan | Candidate Release |

## 2. Pemetaan Kebutuhan dan Fitur

Pemetaan kebutuhan dilakukan untuk mengetahui kesesuaian antara kebutuhan pengguna dengan fitur yang telah dikembangkan pada aplikasi SIPUSKAM.

| No. | Kebutuhan | Fitur/Halaman | Status | Keterangan |
|---|---|---|---|---|
| 1 | Pengguna dapat melihat daftar buku perpustakaan. | Halaman utama | Terpenuhi | Menampilkan daftar buku yang tersedia pada aplikasi. |
| 2 | Pengguna dapat mencari buku berdasarkan judul. | Fitur pencarian | Terpenuhi | Pencarian berdasarkan judul buku berhasil dilakukan. |
| 3 | Pengguna dapat mencari buku berdasarkan nama penulis. | Fitur pencarian | Terpenuhi | Pencarian berdasarkan nama penulis berhasil dilakukan. |
| 4 | Pengguna dapat melihat informasi buku secara terperinci. | Halaman detail buku | Terpenuhi | Menampilkan judul, penulis, kategori, dan status ketersediaan buku. |
| 5 | Petugas dapat menambahkan data buku. | Form tambah buku | Terpenuhi | Data buku baru dapat ditambahkan melalui formulir. |
| 6 | Sistem dapat memvalidasi input buku. | Form tambah buku | Terpenuhi | Sistem menolak pengiriman formulir ketika judul buku kosong. |
| 7 | Petugas dapat menghapus data buku. | Fitur hapus buku | Terpenuhi | Data buku dapat dihapus dari daftar. |
| 8 | Aplikasi dapat mengambil data dari layanan API. | Halaman API dan integrasi | Terpenuhi | Data dari API berhasil dimuat dan ditampilkan. |
| 9 | Pengguna dapat memilih foto untuk sampul buku. | Halaman foto sampul | Terpenuhi | Pengguna dapat memilih gambar melalui fitur pemilihan foto. |
| 10 | Aplikasi dapat dijalankan pada platform Android. | APK release | Terpenuhi | APK berhasil diinstal dan dijalankan pada Android Emulator. |
| 11 | Petugas dapat mengubah data buku. | Fitur edit buku | Belum terpenuhi | Fitur pengubahan data buku belum tersedia. |
| 12 | Pengguna dapat melakukan autentikasi akun. | Fitur akun/login | Belum diterapkan | Fitur login dan pengelolaan akun tidak termasuk implementasi saat ini. |

## 3. Pemetaan Halaman dan Komponen

| Halaman/Komponen | Fungsi | Kebutuhan yang Dipenuhi |
|---|---|---|
| Halaman Utama | Menampilkan daftar buku dan fitur pencarian. | Melihat dan mencari data buku. |
| Halaman Detail Buku | Menampilkan informasi lengkap buku. | Melihat detail buku. |
| Form Interaksi | Menangani interaksi dan pengelolaan data buku. | Menambah dan menghapus data buku serta validasi input. |
| Halaman API | Menampilkan data yang diperoleh dari layanan API. | Integrasi layanan eksternal. |
| Halaman Integrasi | Menggabungkan dan menampilkan data hasil integrasi. | Pengolahan data API. |
| Halaman Foto Sampul | Memungkinkan pemilihan gambar. | Pemilihan foto sampul buku. |
| Service API | Menangani komunikasi dengan layanan API. | Pengambilan dan pengiriman data API. |
| Service Integrasi | Menangani proses penggabungan data. | Integrasi data. |
| Layanan Gambar | Menangani proses pemilihan gambar. | Pengelolaan foto sampul. |
| Model Data Buku | Mendefinisikan struktur data buku. | Pengelolaan informasi buku. |
| Model Data Pengguna | Mendefinisikan struktur data pengguna. | Representasi data pengguna. |

## 4. Gambaran Arsitektur Aplikasi

Secara umum, aplikasi SIPUSKAM menggunakan pemisahan antara tampilan, pengelolaan data, layanan, dan model data.

```text
             PENGGUNA
                 |
                 v
          HALAMAN UTAMA
                 |
       +---------+---------+
       |         |         |
       v         v         v
    DETAIL    FORM DATA   HALAMAN API
     BUKU       BUKU          |
       |         |            v
       |         |       SERVICE API
       |         |            |
       |         |            v
       |         |       DATA EKSTERNAL
       |         |
       |         v
       |     MODEL DATA BUKU
       |
       +----------------------+
                              |
                              v
                       TAMPILAN APLIKASI
```

Komponen foto sampul menggunakan layanan gambar tersendiri, sedangkan halaman integrasi menggunakan service integrasi untuk mengolah data yang diperlukan.

## 5. Keputusan Teknis

### 5.1 Menggunakan Flutter

- **Kebutuhan:** Aplikasi perlu memiliki antarmuka yang dapat digunakan pada perangkat mobile.
- **Keputusan:** Menggunakan Flutter sebagai framework pengembangan aplikasi.
- **Alasan:** Flutter mendukung pengembangan aplikasi dengan satu basis kode dan menyediakan berbagai widget untuk membangun antarmuka.
- **Konsekuensi:** Pengembangan antarmuka dan proses pengujian dapat dilakukan dalam satu project Flutter.

### 5.2 Memisahkan Model dan Service

- **Kebutuhan:** Data buku, data pengguna, dan komunikasi API perlu dikelola secara terstruktur.
- **Keputusan:** Menggunakan file model dan service yang terpisah dari halaman tampilan.
- **Alasan:** Pemisahan tersebut membantu menjaga struktur kode agar lebih terorganisasi dan memudahkan pemeliharaan.
- **Konsekuensi:** Pengelolaan data dan komunikasi API tidak seluruhnya dicampur dengan kode tampilan.

### 5.3 Menggunakan REST API

- **Kebutuhan:** Aplikasi perlu mengakses data dari layanan eksternal.
- **Keputusan:** Menggunakan REST API untuk mengambil dan mengirim data.
- **Alasan:** REST API memungkinkan aplikasi berkomunikasi dengan layanan melalui HTTP.
- **Konsekuensi:** Aplikasi memerlukan koneksi internet ketika menjalankan fitur yang menggunakan layanan API.

### 5.4 Menggunakan Image Picker

- **Kebutuhan:** Pengguna perlu memilih gambar untuk kebutuhan foto sampul.
- **Keputusan:** Menggunakan package `image_picker`.
- **Alasan:** Package tersebut menyediakan fasilitas pemilihan gambar dari perangkat.
- **Konsekuensi:** Aplikasi memerlukan izin atau akses yang sesuai terhadap fitur pemilihan gambar pada perangkat.

## 6. Kesimpulan

Berdasarkan pemetaan kebutuhan, sebagian besar kebutuhan utama aplikasi SIPUSKAM telah terpenuhi, meliputi penampilan daftar buku, pencarian, detail buku, penambahan dan penghapusan data, validasi formulir, integrasi API, serta pemilihan foto sampul. Beberapa fitur seperti pengubahan data buku dan autentikasi akun belum diterapkan sehingga dapat menjadi bahan evaluasi dan pengembangan selanjutnya.