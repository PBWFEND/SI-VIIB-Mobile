# Ringkasan Integrasi PustakaKu

## 1. Deskripsi Aplikasi

PustakaKu merupakan aplikasi pengelolaan perpustakaan berbasis Flutter yang dikembangkan untuk membantu proses pengelolaan data buku dan peminjaman secara digital.

Aplikasi ini dirancang untuk mempermudah pengelolaan koleksi buku, pencatatan peminjaman, pemantauan stok, serta pengelolaan informasi pendukung buku melalui antarmuka yang sederhana dan responsif.

## 2. Fitur yang Diintegrasikan

Beberapa fitur utama yang telah dikembangkan dalam aplikasi PustakaKu adalah:

| No. | Fitur | Deskripsi |
|---|---|---|
| 1 | Beranda | Menampilkan informasi utama, ringkasan data buku, peminjaman, dan navigasi aplikasi. |
| 2 | Katalog Buku | Menampilkan daftar koleksi buku yang tersedia. |
| 3 | Tambah Buku | Memungkinkan pengguna menambahkan data buku baru. |
| 4 | Detail Buku | Menampilkan informasi lengkap dari buku yang dipilih. |
| 5 | Edit Buku | Memungkinkan pengguna memperbarui informasi buku. |
| 6 | Hapus Buku | Memungkinkan pengguna menghapus data buku dengan memperhatikan keterkaitan data peminjaman. |
| 7 | Peminjaman | Menampilkan daftar data peminjaman buku. |
| 8 | Tambah Peminjaman | Memungkinkan pengguna mencatat data peminjaman baru. |
| 9 | Pengelolaan Status Peminjaman | Memungkinkan pengguna mengubah status peminjaman, seperti Diproses, Disetujui, dan Ditolak. |
| 10 | Foto Buku | Mendukung penambahan dan pengelolaan foto sampul buku. |
| 11 | Dokumen Buku | Mendukung pengelolaan dokumen yang berkaitan dengan buku. |

## 3. Integrasi Data dan Penyimpanan

Aplikasi menggunakan model data `Buku` dan `Peminjaman` sebagai struktur utama dalam pengelolaan informasi buku dan peminjaman.

Pengelolaan penyimpanan data dipisahkan melalui beberapa service, yaitu:

- `PenyimpananDataBuku` untuk mengelola data buku.
- `PenyimpananDataPeminjaman` untuk mengelola data peminjaman.
- `PenyimpananFotoBuku` untuk mengelola foto sampul buku.
- `PenyimpananDokumenBuku` untuk mendukung penyimpanan dokumen buku.

Penyimpanan data menggunakan Sembast dengan implementasi yang disesuaikan berdasarkan platform. Pada platform web, penyimpanan menggunakan Sembast Web, sedangkan pada platform berbasis IO menggunakan Sembast IO.

Operasi pengelolaan data meliputi:

- Menambahkan data buku dan peminjaman.
- Mengambil data buku dan peminjaman.
- Memperbarui informasi buku dan status peminjaman.
- Menghapus data buku dan peminjaman.
- Menyimpan serta mengambil data foto dan dokumen sesuai layanan yang tersedia.

## 4. Alur Integrasi Fitur

Alur penggunaan aplikasi PustakaKu secara umum adalah sebagai berikut:

1. Pengguna membuka aplikasi PustakaKu.
2. Pengguna melihat informasi pada halaman Beranda.
3. Pengguna membuka katalog buku untuk melihat koleksi yang tersedia.
4. Pengguna dapat menambahkan atau mengelola data buku.
5. Pengguna melakukan pencatatan peminjaman dengan mengisi informasi peminjam dan buku.
6. Data peminjaman diproses menggunakan model `Peminjaman`.
7. Data disimpan melalui `PenyimpananDataPeminjaman`.
8. Pengguna dapat mengubah status peminjaman.
9. Sistem menyesuaikan stok buku berdasarkan perubahan status peminjaman.
10. Data buku dan peminjaman ditampilkan kembali pada halaman aplikasi.

## 5. Konsistensi Data dan Pengelolaan Stok

Aplikasi menggunakan model `Buku` dan `Peminjaman` agar struktur data tetap konsisten dalam proses pengelolaan koleksi dan peminjaman.

Hubungan antara data buku dan peminjaman digunakan untuk memastikan perubahan status peminjaman dapat memengaruhi stok buku yang sesuai.

Aturan pengelolaan stok yang diterapkan adalah:

| Kondisi Peminjaman | Perubahan Stok |
|---|---|
| Peminjaman ditambahkan dengan status Diproses | Stok tidak berubah. |
| Status berubah menjadi Disetujui | Stok berkurang satu. |
| Status Disetujui berubah menjadi Ditolak | Stok bertambah satu. |
| Status Ditolak berubah menjadi Disetujui | Stok berkurang satu. |
| Peminjaman Disetujui dihapus | Stok bertambah satu. |
| Peminjaman Diproses dihapus | Stok tidak berubah. |

Sistem juga melakukan pemeriksaan ketersediaan stok sebelum peminjaman disetujui agar jumlah stok tidak menjadi negatif.

## 6. Integrasi Antarmuka

Integrasi antarmuka dilakukan dengan menghubungkan halaman Beranda, Katalog Buku, Detail Buku, dan Peminjaman melalui navigasi aplikasi.

Setiap halaman memiliki fungsi yang saling berkaitan sehingga pengguna dapat melakukan pengelolaan data buku dan peminjaman dalam satu aplikasi.

Antarmuka juga dilengkapi dengan formulir untuk menambahkan dan memperbarui data, serta pemberitahuan untuk memberikan informasi terhadap tindakan yang dilakukan pengguna.

## 7. Batasan Implementasi

Beberapa bagian aplikasi masih memiliki keterbatasan dan dapat dikembangkan lebih lanjut, antara lain:

1. Pengelolaan data masih menggunakan penyimpanan lokal dan belum menggunakan database server terpusat.
2. Sinkronisasi data antarperangkat belum diterapkan.
3. Pengelolaan foto dan dokumen masih bergantung pada implementasi layanan penyimpanan masing-masing platform.
4. Fitur integrasi API masih dapat dikembangkan lebih lanjut sesuai kebutuhan pertukaran data.
5. Pengelolaan akun dan hak akses pengguna dapat dikembangkan lebih lanjut apabila aplikasi digunakan oleh beberapa jenis pengguna.

## 8. Kesimpulan

Integrasi aplikasi PustakaKu telah menghubungkan fitur pengelolaan buku, katalog, peminjaman, foto, dokumen, serta penyimpanan data lokal dalam satu aplikasi. Penggunaan model data dan service penyimpanan membantu memisahkan proses pengelolaan data dari tampilan antarmuka.

Selain itu, integrasi antara data peminjaman dan stok buku memungkinkan sistem melakukan penyesuaian jumlah stok berdasarkan status peminjaman. Hasil pengujian menunjukkan bahwa alur perubahan status dan pengelolaan stok telah berjalan sesuai aturan yang ditentukan.