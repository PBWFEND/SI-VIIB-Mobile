# Ringkasan Integrasi SIPORA

## 1. Deskripsi Aplikasi

SIPORA (Sistem Informasi Pengajuan Surat Observasi dan Riset Akademik) merupakan aplikasi berbasis Flutter yang dikembangkan untuk membantu mahasiswa melakukan pengajuan surat observasi dan riset akademik secara digital.

Aplikasi ini dirancang untuk mempermudah proses pengajuan, pengelolaan data pengajuan, serta pemantauan informasi pengajuan melalui antarmuka yang sederhana dan responsif.

## 2. Fitur yang Diintegrasikan

Beberapa fitur utama yang telah diintegrasikan dalam aplikasi SIPORA adalah:

| No. | Fitur | Deskripsi |
|---|---|---|
| 1 | Beranda | Menampilkan informasi utama, ringkasan, dan navigasi aplikasi. |
| 2 | Pengajuan | Menampilkan daftar data pengajuan mahasiswa. |
| 3 | Tambah Pengajuan | Memungkinkan pengguna mengisi formulir pengajuan baru. |
| 4 | Detail Pengajuan | Menampilkan informasi lengkap dari pengajuan yang dipilih. |
| 5 | Edit Pengajuan | Memungkinkan pengguna memperbarui data pengajuan. |
| 6 | Hapus Pengajuan | Memungkinkan pengguna menghapus data setelah konfirmasi. |
| 7 | Akun | Menampilkan halaman informasi akun pengguna. |

## 3. Integrasi Data dan API

Aplikasi menggunakan model data `Pengajuan` sebagai struktur utama untuk mengelola informasi pengajuan.

Pengelolaan komunikasi dengan API dilakukan melalui `PengajuanApiService`, sehingga proses pengambilan, penambahan, perubahan, dan penghapusan data dipisahkan dari tampilan antarmuka.

Operasi API yang digunakan meliputi:

- GET untuk mengambil daftar pengajuan.
- POST untuk mengirim data pengajuan baru.
- PUT untuk memperbarui data pengajuan.
- DELETE untuk menghapus data pengajuan.

Data yang diterima dari formulir diproses menggunakan model `Pengajuan` sebelum dikirimkan melalui service API.

## 4. Alur Integrasi Fitur

Alur penggunaan aplikasi adalah sebagai berikut:

1. Pengguna membuka aplikasi SIPORA.
2. Pengguna melihat informasi pada halaman Beranda.
3. Pengguna berpindah ke halaman Pengajuan.
4. Pengguna mengisi formulir pengajuan.
5. Data formulir diteruskan ke halaman Pengajuan.
6. Data diproses menggunakan model `Pengajuan`.
7. Data dikirim ke API melalui `PengajuanApiService`.
8. Pengguna dapat melihat detail, mengubah, atau menghapus data pengajuan.

## 5. Konsistensi Data

Aplikasi menggunakan model `Pengajuan` dan enum `StatusPengajuan` agar struktur data dan status pengajuan tetap konsisten.

Model tersebut digunakan dalam proses pengelolaan data sehingga informasi pengajuan tidak perlu didefinisikan ulang pada setiap bagian aplikasi.

## 6. Integrasi Antarmuka

Integrasi antarmuka dilakukan dengan menghubungkan halaman Beranda, Pengajuan, dan Akun melalui navigasi utama.

Navigasi menyesuaikan ukuran layar:
- Layar dengan lebar di bawah 720 px menggunakan NavigationBar.
- Layar dengan lebar 720 px atau lebih menggunakan NavigationRail.

## 7. Batasan Implementasi

Beberapa bagian aplikasi masih memiliki keterbatasan:

1. Data ringkasan pada halaman Beranda masih menggunakan data lokal/contoh dan belum sepenuhnya terhubung dengan API.
2. Dokumen pendukung pada formulir masih menyimpan nama file, belum melakukan unggah berkas ke server.
3. Fitur pengelolaan status pengajuan secara terpisah masih dapat dikembangkan lebih lanjut.

## 8. Kesimpulan

Integrasi aplikasi SIPORA telah menghubungkan beberapa fitur utama dalam satu alur penggunaan, mulai dari navigasi, pengisian formulir, hingga pengelolaan data pengajuan melalui API. Penggunaan model data dan service API membantu menjaga konsistensi serta memisahkan proses pengolahan data dari tampilan aplikasi.