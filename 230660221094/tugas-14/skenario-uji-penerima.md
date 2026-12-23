# Skenario Uji Penerima SIPUSKAM

## 1. Tujuan Pengujian

Pengujian penerima dilakukan untuk memastikan fitur-fitur utama aplikasi SIPUSKAM dapat digunakan sesuai kebutuhan pengguna. Pengujian dilakukan pada emulator Android 15 menggunakan aplikasi yang telah dibangun dalam mode release.

## 2. Lingkungan Pengujian

| Bagian | Keterangan |
|---|---|
| Nama Aplikasi | SIPUSKAM |
| Platform | Android |
| Perangkat | Emulator Pixel 6 |
| Sistem Operasi | Android 15 (API 35) |
| Versi Aplikasi | 1.0.0-rc.1 |
| Mode Build | Release |

## 3. Skenario Pengujian

| Langkah | Tindakan | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|:---:|
| 1 | Buka aplikasi SIPUSKAM melalui emulator Android. | Halaman utama aplikasi tampil tanpa error. | Halaman utama berhasil ditampilkan. | Berhasil |
| 2 | Tekan menu REST API. | Aplikasi mengambil dan menampilkan data buku dari API. | Data buku berhasil muncul. | Berhasil |
| 3 | Kembali ke halaman utama, kemudian tekan menu Integrasi. | Aplikasi menampilkan data buku beserta informasi pengguna. | Data buku dan informasi pengguna berhasil muncul. | Berhasil |
| 4 | Buka menu Foto Sampul dan pilih gambar dari galeri. | Gambar yang dipilih ditampilkan pada halaman aplikasi. | Gambar berhasil dipilih dan ditampilkan. | Berhasil |
| 5 | Buka formulir Tambah Buku, kemudian masukkan judul, penulis, kategori, dan status buku. Tekan tombol Simpan. | Data buku baru berhasil ditambahkan. | Buku Pemrograman Flutter berhasil ditambahkan. | Berhasil |
| 6 | Kembali ke halaman utama dan periksa daftar buku. | Buku yang baru ditambahkan muncul pada daftar buku. | Buku Pemrograman Flutter muncul pada daftar. | Berhasil |
| 7 | Pilih buku Pemrograman Flutter dari daftar. | Halaman detail menampilkan informasi buku yang dipilih. | Halaman detail buku berhasil dibuka. | Berhasil |
| 8 | Masukkan kata Flutter pada kolom pencarian. | Aplikasi menampilkan buku yang sesuai dengan kata pencarian. | Buku Pemrograman Flutter berhasil ditemukan. | Berhasil |

## 4. Kesimpulan Pengujian

Berdasarkan hasil pengujian pada emulator Android 15, fitur utama aplikasi SIPUSKAM berhasil dijalankan sesuai skenario yang telah ditentukan.

Pengujian meliputi pembukaan aplikasi, pengambilan data REST API, integrasi data buku dan pengguna, pemilihan foto sampul, penambahan buku, penampilan detail buku, serta pencarian buku.

Dengan demikian, fitur-fitur yang diuji telah berjalan sesuai hasil yang diharapkan pada lingkungan pengujian tersebut.