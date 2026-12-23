# Test Case — SIPUSKAM

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Pertemuan:** 13 — Testing, Debugging, dan Perbaikan  
**Nama Aplikasi:** SIPUSKAM (Sistem Informasi Perpustakaan Kampus)  
**Tanggal Pengujian:** 2 Desember 2026  
**Platform Pengujian:** Chrome (Flutter Web)

## Daftar Test Case

| ID | Skenario Pengujian | Kondisi Awal | Langkah Pengujian | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|---|---|
| TC-01 | Validasi form kosong | Halaman tambah buku terbuka dan seluruh kolom kosong. | Klik tombol Tambah Buku tanpa mengisi kolom. | Sistem menampilkan pesan validasi bahwa kolom wajib diisi. | Pesan validasi muncul pada kolom yang belum diisi. | Lulus |
| TC-02 | Validasi input kurang dari 2 karakter | Form tambah buku terbuka. | Masukkan satu karakter pada kolom judul dan penulis, kemudian lakukan penyimpanan. | Sistem menampilkan pesan bahwa input minimal harus 2 karakter. | Pesan validasi minimal 2 karakter muncul. | Lulus |
| TC-03 | Menambahkan buku dengan data valid | Form tambah buku terbuka. | Masukkan judul buku dan nama penulis yang valid, kemudian klik tombol simpan. | Buku berhasil ditambahkan dan ditampilkan pada daftar buku. | Notifikasi keberhasilan muncul dan buku ditampilkan pada daftar. | Lulus |
| TC-04 | Memuat ulang data buku | Aplikasi terbuka dan koneksi internet tersedia. | Klik tombol Refresh pada halaman utama. | Sistem menampilkan indikator loading kemudian memuat data buku. | Indikator loading muncul dan data berhasil dimuat kembali. | Lulus |
| TC-05 | Menguji kondisi koneksi offline | Aplikasi terbuka dan data sebelumnya sudah dimuat. | Aktifkan kondisi Offline melalui Chrome DevTools pada tab Network, kemudian klik Refresh. | Sistem menampilkan pesan kesalahan ketika data tidak dapat diambil dari API. | Pesan gagal mengambil data ditampilkan. | Lulus |
| TC-06 | Menguji tombol Coba Lagi | Aplikasi sedang menampilkan kondisi error akibat koneksi offline. | Kembalikan pengaturan Network ke No throttling, kemudian klik tombol Coba Lagi. | Sistem mencoba mengambil data kembali dan menampilkan data jika koneksi sudah pulih. | Data buku berhasil dimuat kembali setelah tombol Coba Lagi diklik. | Lulus |
| TC-07 | Pencarian buku tanpa hasil | Halaman utama menampilkan daftar buku. | Masukkan kata kunci yang tidak terdapat dalam daftar, misalnya `zzzzbukutidakada123`. | Sistem menampilkan Empty State dengan pesan bahwa buku tidak ditemukan. | Pesan Belum ada buku yang ditemukan ditampilkan. | Lulus |
| TC-08 | Pencarian buku dengan hasil | Halaman utama menampilkan daftar buku yang tersedia. | Masukkan kata kunci yang sesuai dengan salah satu judul buku, misalnya `Flutter`. | Sistem menampilkan buku yang sesuai dengan kata kunci pencarian. | Buku yang sesuai dengan kata kunci berhasil ditampilkan. | Lulus |

## Ringkasan Pengujian

- Total test case: 8
- Test case berhasil: 8
- Test case gagal: 0

**Kesimpulan:**

Berdasarkan pengujian manual yang dilakukan, fitur validasi input, penambahan buku, pemuatan data, penanganan kondisi error, pemulihan koneksi, dan pencarian buku pada aplikasi SIPUSKAM berjalan sesuai dengan hasil yang diharapkan.

Pengujian dilakukan pada aplikasi Flutter Web menggunakan browser Chrome.