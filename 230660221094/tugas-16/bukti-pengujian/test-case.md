# Test Case SIPUSKAM

## 1. Identitas Pengujian

| Keterangan | Detail |
|---|---|
| Nama Aplikasi | SIPUSKAM (Sistem Informasi Perpustakaan Kampus) |
| Jenis Pengujian | Pengujian Fungsional dan Pengujian Otomatis |
| Platform | Android |
| Perangkat Pengujian | Emulator Android Pixel 6 |
| Sistem Operasi | Android 15 |
| Framework | Flutter |
| Jumlah Test Case | 12 |

## 2. Daftar Test Case

| ID | Fitur yang Diuji | Langkah Pengujian | Hasil yang Diharapkan |
|---|---|---|---|
| TC-01 | Halaman Beranda | Membuka aplikasi SIPUSKAM. | Halaman beranda tampil dengan baik dan seluruh komponen utama dapat dilihat. |
| TC-02 | Daftar Buku | Membuka daftar buku pada halaman utama. | Daftar buku ditampilkan beserta informasi judul, penulis, kategori, dan status ketersediaan. |
| TC-03 | Pencarian Buku | Memasukkan kata kunci judul atau penulis pada kolom pencarian. | Buku yang sesuai dengan kata kunci ditampilkan. Jika tidak ditemukan kecocokan, aplikasi menampilkan pesan "Buku tidak ditemukan". |
| TC-04 | Detail Buku | Memilih salah satu buku dari daftar. | Halaman detail menampilkan informasi buku yang dipilih dengan benar. |
| TC-05 | Form Tambah Buku | Membuka halaman tambah buku. | Form tambah buku ditampilkan dan menyediakan kolom untuk mengisi informasi buku. |
| TC-06 | Hasil Tambah Buku | Mengisi form dengan data buku yang valid, kemudian menyimpan data. | Data buku berhasil ditambahkan dan ditampilkan pada daftar buku. |
| TC-07 | Validasi Input | Mencoba menyimpan form dengan input kosong atau tidak memenuhi ketentuan validasi. | Aplikasi menampilkan validasi dan mencegah penyimpanan data yang tidak valid. |
| TC-08 | REST API | Membuka halaman API untuk mengambil data dari layanan JSONPlaceholder. | Aplikasi berhasil melakukan permintaan API dan menampilkan respons data. |
| TC-09 | Integrasi Data | Membuka halaman integrasi data. | Fitur integrasi dapat dijalankan dan data yang diperoleh ditampilkan dengan baik. |
| TC-10 | Foto Sampul Buku | Membuka fitur foto sampul dan memilih gambar dari perangkat. | Gambar berhasil dipilih dan ditampilkan pada aplikasi. |
| TC-11 | Hapus Buku | Memilih fitur hapus pada salah satu buku. | Buku yang dipilih berhasil dihapus dari daftar. |
| TC-12 | Unit Test | Menjalankan perintah `flutter test` pada project. | Seluruh pengujian otomatis berhasil dijalankan tanpa kegagalan. |

## 3. Kriteria Keberhasilan

Pengujian dinyatakan berhasil apabila hasil aktual sesuai dengan hasil yang diharapkan pada setiap test case.

Status pengujian:
- **Pass:** Hasil aktual sesuai dengan hasil yang diharapkan.
- **Fail:** Hasil aktual tidak sesuai dengan hasil yang diharapkan.

