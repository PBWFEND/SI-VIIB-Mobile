# CATATAN PENGUJIAN SIPUSKAM

## 1. Informasi Pengujian

| Keterangan | Informasi |
|---|---|
| Nama Aplikasi | SIPUSKAM (Sistem Informasi Perpustakaan Kampus) |
| Versi Pengujian | Candidate Release |
| Tanggal Pengujian | 16 Desember 2026 |
| Platform Pengujian | Web (Google Chrome) dan Android Emulator |
| Framework | Flutter |
| Target Pengujian | Fungsionalitas aplikasi dan pengujian otomatis |

## 2. Daftar Test Case

Pengujian dilakukan untuk memastikan fitur utama aplikasi SIPUSKAM berjalan sesuai dengan hasil yang diharapkan.

| ID | Fitur yang Diuji | Langkah Pengujian | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|---|
| TC-01 | Halaman beranda | Membuka aplikasi SIPUSKAM. | Halaman utama aplikasi ditampilkan dengan baik. | Halaman utama SIPUSKAM berhasil ditampilkan. | Lulus |
| TC-02 | Daftar buku | Memeriksa daftar buku pada halaman utama. | Daftar buku menampilkan informasi buku yang tersedia. | Daftar buku beserta informasi judul, penulis, kategori, dan status berhasil ditampilkan. | Lulus |
| TC-03 | Pencarian buku | Memasukkan kata kunci "Pemrograman Dart" pada kolom pencarian. | Buku yang sesuai dengan kata kunci ditampilkan. | Buku Pemrograman Dart berhasil ditemukan. | Lulus |
| TC-04 | Detail buku | Memilih salah satu buku dari daftar. | Halaman detail menampilkan informasi buku secara lengkap. | Informasi judul, penulis, kategori, dan status ketersediaan berhasil ditampilkan. | Lulus |
| TC-05 | Form tambah buku | Membuka halaman tambah buku. | Formulir penambahan buku ditampilkan dan dapat diisi. | Formulir tambah buku berhasil ditampilkan. | Lulus |
| TC-06 | Hasil tambah buku | Mengisi formulir dengan judul Algoritma Pemrograman, penulis Dedi Kurniawan, kategori Pemrograman, dan status Tersedia. | Buku baru berhasil ditambahkan ke daftar. | Buku Algoritma Pemrograman berhasil ditambahkan dan ditampilkan pada daftar buku. | Lulus |
| TC-07 | Validasi input | Mencoba menambahkan buku dengan kolom judul kosong. | Sistem menolak data yang tidak memenuhi validasi. | Data tidak dapat ditambahkan karena judul belum diisi. | Lulus |
| TC-08 | API | Membuka halaman API untuk mengambil data. | Data dari API berhasil dimuat dan ditampilkan. | Data API berhasil dimuat dan ditampilkan pada halaman API. | Lulus |
| TC-09 | Integrasi data | Membuka halaman integrasi data. | Data dari beberapa endpoint berhasil dimuat dan diintegrasikan. | Data API berhasil dimuat dan ditampilkan pada halaman integrasi. | Lulus |
| TC-10 | Foto sampul | Membuka fitur foto sampul dan memilih gambar melalui galeri atau kamera. | Gambar berhasil dipilih dan ditampilkan sebagai pratinjau. | Foto berhasil dipilih dan ditampilkan pada pratinjau. | Lulus |
| TC-11 | Hapus buku | Menghapus salah satu buku dari daftar. | Buku yang dipilih berhasil dihapus dari daftar. | Buku berhasil dihapus dan tidak lagi muncul pada daftar. | Lulus |
| TC-12 | Unit test | Menjalankan perintah `flutter test` pada terminal. | Seluruh pengujian otomatis berhasil dijalankan. | Sebanyak 6 pengujian otomatis berhasil dijalankan. | Lulus |

## 3. Bukti Pengujian

Bukti pengujian berupa screenshot disimpan pada folder `bukti-pengujian/`. Nama file disesuaikan dengan ID test case agar hasil pengujian mudah diidentifikasi.

| ID Pengujian | Nama File Bukti | Keterangan |
|---|---|---|
| TC-01 | `TC-01-beranda.png` | Bukti tampilan halaman utama SIPUSKAM. |
| TC-02 | `TC-02-daftar-buku.png` | Bukti daftar buku yang ditampilkan pada aplikasi. |
| TC-03 | `TC-03-pencarian-buku.png` | Bukti pencarian buku berdasarkan kata kunci. |
| TC-04 | `TC-04-detail-buku.png` | Bukti halaman detail buku. |
| TC-05 | `TC-05-tambah-buku.png` | Bukti formulir penambahan buku. |
| TC-06 | `TC-06-hasil-tambah-buku.png` | Bukti buku berhasil ditambahkan. |
| TC-07 | `TC-07-validasi-input.png` | Bukti validasi ketika input tidak lengkap. |
| TC-08 | `TC-08-api.png` | Bukti data API berhasil dimuat. |
| TC-09 | `TC-09-integrasi-data.png` | Bukti hasil integrasi data API. |
| TC-10 | `TC-10-foto-sampul.png` | Bukti pemilihan dan pratinjau foto sampul. |
| TC-11 | `TC-11-hapus-buku.png` | Bukti penghapusan buku. |
| TC-12 | `TC-12-unit-test.png` | Bukti hasil pengujian otomatis dengan 6 test berhasil. |

## 4. Pemeriksaan Project

Selain pengujian fungsional, dilakukan pemeriksaan project untuk mengetahui kondisi dependensi, kode program, pengujian otomatis, dan hasil build aplikasi.

| No. | Pemeriksaan | Hasil Aktual | Keterangan |
|---|---|---|---|
| 1 | `flutter pub get` | Berhasil | Dependensi project berhasil diperoleh. |
| 2 | `flutter analyze` | 12 temuan kategori info | Temuan berkaitan dengan penamaan file yang belum mengikuti format `lower_case_with_underscores`. Tidak ada error yang dilaporkan. |
| 3 | `flutter test` | 6 test berhasil | Seluruh pengujian otomatis berhasil dijalankan. |
| 4 | `flutter run -d chrome` | Berhasil | Aplikasi dapat dijalankan melalui Google Chrome. |
| 5 | `flutter build apk --release` | Berhasil | APK release berhasil dibuat. |
| 6 | Instalasi APK pada Android Emulator | Berhasil | APK berhasil diinstal dan aplikasi dapat dibuka. |

**Catatan pemeriksaan:**

- Pengujian otomatis dilakukan menggunakan perintah `flutter test` dan menghasilkan 6 test yang berhasil.
- Pemeriksaan `flutter analyze` menghasilkan 12 temuan kategori info terkait penamaan file. Temuan tersebut bukan error.
- Screenshot pemeriksaan project difokuskan pada hasil pengujian otomatis.
- Hasil `flutter pub get` dan `flutter analyze` dicatat sebagai informasi pemeriksaan, tetapi tidak disertakan screenshot karena pertimbangan privasi.

## 5. Batasan Pengujian

Beberapa batasan selama pengujian aplikasi SIPUSKAM adalah sebagai berikut:

1. Pengujian dilakukan pada Google Chrome dan Android Emulator, belum mencakup seluruh jenis perangkat Android.
2. Pengujian difokuskan pada fitur utama aplikasi, seperti tampilan beranda, daftar buku, pencarian, detail buku, penambahan dan penghapusan buku, integrasi API, serta pemilihan foto sampul.
3. Fitur pengubahan data buku belum tersedia pada aplikasi utama.
4. Pengujian belum mencakup pengujian beban atau performa dalam skala besar.
5. Pengujian belum mencakup proses publikasi aplikasi ke Google Play Store.
6. Pengujian foto sampul terbatas pada pemilihan dan pratinjau gambar, belum mencakup penyimpanan permanen atau pengunggahan foto ke server.

## 6. Kesimpulan Pengujian

Berdasarkan pengujian yang telah dilakukan, sebanyak 12 test case yang mencakup pengujian fungsional dan pengujian otomatis dinyatakan berhasil berdasarkan hasil pengujian yang dicatat.

Fitur utama SIPUSKAM dapat berjalan sesuai dengan hasil yang diharapkan. Selain itu, seluruh 6 pengujian otomatis berhasil dijalankan. Aplikasi juga berhasil dijalankan melalui Google Chrome serta berhasil dibangun dalam bentuk APK release dan diinstal pada Android Emulator.

Meskipun demikian, masih terdapat beberapa keterbatasan, terutama belum tersedianya fitur pengubahan data buku, belum adanya penyimpanan permanen untuk foto sampul, serta belum dilakukannya pengujian pada berbagai perangkat fisik. Hasil pengujian ini menjadi dasar dokumentasi kondisi aplikasi SIPUSKAM pada tahap Candidate Release.