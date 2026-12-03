# Skenario Uji Penerima SIPORA

## 1. Tujuan Pengujian

Pengujian penerima dilakukan untuk mengetahui apakah fitur-fitur aplikasi SIPORA dapat digunakan sesuai dengan fungsi yang direncanakan.

Pengujian dilakukan melalui pemeriksaan navigasi, pengelolaan data pengajuan, dan tampilan aplikasi.

## 2. Skenario Pengujian

| No. | Skenario | Langkah Pengujian | Hasil yang Diharapkan | Status |
|---|---|---|---|---|
| 1 | Membuka Beranda | Menjalankan aplikasi SIPORA. | Halaman Beranda tampil. | Perlu uji manual |
| 2 | Navigasi Pengajuan | Memilih menu Pengajuan. | Halaman Pengajuan terbuka. | Lulus pengujian widget |
| 3 | Navigasi Akun | Memilih menu Akun. | Halaman Akun terbuka. | Lulus pengujian widget |
| 4 | Kembali ke Beranda | Memilih menu Beranda. | Halaman Beranda kembali tampil. | Lulus pengujian widget |
| 5 | Melihat daftar pengajuan | Membuka halaman Pengajuan. | Daftar data pengajuan ditampilkan. | Perlu uji manual |
| 6 | Menambah pengajuan | Mengisi formulir dan mengirim data. | Data pengajuan tersimpan melalui API. | Sudah diimplementasikan, perlu dokumentasi bukti |
| 7 | Melihat detail | Memilih salah satu data pengajuan. | Detail pengajuan ditampilkan. | Sudah diimplementasikan, perlu dokumentasi bukti |
| 8 | Mengubah pengajuan | Memilih edit dan menyimpan perubahan. | Data pengajuan diperbarui. | Sudah diimplementasikan, perlu dokumentasi bukti |
| 9 | Menghapus pengajuan | Memilih hapus dan menyetujui konfirmasi. | Data pengajuan dihapus. | Sudah diimplementasikan, perlu dokumentasi bukti |
| 10 | Responsivitas mobile | Membuka aplikasi pada lebar 400 px. | Tampilan menyesuaikan layar mobile. | Perlu uji manual |
| 11 | Responsivitas desktop | Membuka aplikasi pada lebar 900 px. | Tampilan menyesuaikan layar desktop. | Perlu uji manual |

## 3. Pengujian Teknis

Pengujian teknis dilakukan menggunakan perintah Flutter berikut:

| No. | Perintah | Hasil |
|---|---|---|
| 1 | `flutter pub get` | Berhasil |
| 2 | `flutter analyze` | No issues found |
| 3 | `flutter test` | All tests passed (4 pengujian) |

## 4. Kesimpulan Pengujian

Berdasarkan pengujian teknis, aplikasi SIPORA berhasil melewati pemeriksaan analisis kode dan empat pengujian widget. Pengujian manual terhadap responsivitas dan seluruh alur penggunaan perlu dilengkapi untuk memastikan aplikasi berjalan sesuai kebutuhan pengguna.