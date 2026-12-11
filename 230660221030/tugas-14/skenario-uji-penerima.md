# Skenario Uji Penerimaan PustakaKu

## 1. Tujuan Pengujian

Pengujian penerimaan dilakukan untuk mengetahui apakah fitur-fitur aplikasi PustakaKu dapat digunakan sesuai dengan fungsi yang direncanakan.

Pengujian dilakukan melalui pemeriksaan halaman beranda, pengelolaan data buku, proses peminjaman, dan pengelolaan stok buku.

## 2. Skenario Pengujian

| No. | Skenario | Langkah Pengujian | Hasil yang Diharapkan | Status |
|---|---|---|---|---|
| 1 | Membuka Beranda | Menjalankan aplikasi PustakaKu. | Halaman Beranda tampil. | Sudah diuji |
| 2 | Membuka Katalog Buku | Memilih menu Katalog Buku. | Daftar buku ditampilkan. | Sudah diuji |
| 3 | Menambah Data Buku | Mengisi formulir buku dan menyimpan data. | Data buku tersimpan dan tampil pada katalog. | Sudah diuji |
| 4 | Melihat Detail Buku | Memilih salah satu buku pada katalog. | Detail informasi buku ditampilkan. | Sudah diuji |
| 5 | Mengubah Data Buku | Memilih fitur edit, mengubah informasi, lalu menyimpan. | Data buku berhasil diperbarui. | Sudah diuji |
| 6 | Menghapus Data Buku | Memilih fitur hapus pada buku. | Data buku berhasil dihapus dari katalog. | Sudah diuji |
| 7 | Menambah Peminjaman | Mengisi data peminjam dan memilih buku. | Data peminjaman tersimpan dengan status Diproses dan stok tidak berubah. | Berhasil |
| 8 | Menyetujui Peminjaman | Mengubah status Diproses menjadi Disetujui. | Status berubah dan stok buku berkurang satu. | Berhasil |
| 9 | Menolak Peminjaman | Mengubah status Disetujui menjadi Ditolak. | Status berubah dan stok buku bertambah satu. | Berhasil |
| 10 | Menyetujui Kembali Peminjaman | Mengubah status Ditolak menjadi Disetujui. | Status berubah dan stok buku berkurang satu. | Berhasil |
| 11 | Menghapus Peminjaman Disetujui | Menghapus data peminjaman dengan status Disetujui. | Data terhapus dan stok buku bertambah satu. | Berhasil |
| 12 | Menghapus Peminjaman Diproses | Menghapus data peminjaman dengan status Diproses. | Data terhapus dan stok buku tidak berubah. | Berhasil |
| 13 | Menyetujui Peminjaman Saat Stok Kosong | Mencoba mengubah status peminjaman menjadi Disetujui ketika stok buku kosong. | Sistem menolak persetujuan peminjaman. | Perlu uji manual |
| 14 | Memeriksa Penyimpanan Data | Menutup dan membuka kembali aplikasi setelah data disimpan. | Data buku dan peminjaman tetap tersedia. | Perlu uji manual |

## 3. Pengujian Teknis

Pengujian teknis dilakukan menggunakan perintah Flutter berikut:

| No. | Perintah | Hasil |
|---|---|---|
| 1 | `flutter pub get` | Perlu dokumentasi hasil |
| 2 | `flutter analyze` | Tidak terdapat error; terdapat 30 info berupa saran atau peringatan kode. |
| 3 | `flutter test` | Perlu dijalankan dan didokumentasikan. |

## 4. Kesimpulan Pengujian

Berdasarkan pengujian yang telah dilakukan, fitur utama aplikasi PustakaKu telah diperiksa, meliputi halaman beranda, katalog buku, pengelolaan data buku, serta proses peminjaman dan perubahan stok.

Pengujian teknis menggunakan `flutter analyze` menunjukkan bahwa tidak terdapat error pada kode, meskipun masih terdapat beberapa informasi berupa saran atau peringatan. Pengujian manual terhadap kondisi stok kosong dan penyimpanan data setelah aplikasi dibuka kembali perlu dilengkapi untuk memastikan seluruh skenario berjalan sesuai kebutuhan pengguna.