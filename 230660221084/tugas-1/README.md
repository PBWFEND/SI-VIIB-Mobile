# Tugas 1 — Identifikasi Kebutuhan Aplikasi Bergerak

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Mata Kuliah** | USA-WP2360241 — Pemrograman Aplikasi Bergerak |
| **Domain Sistem Informasi** | Usaha Mikro Dimsum Mentai |
| **Nama Aplikasi** | **Kumo Mentai** |

---

## 1. Deskripsi Sistem

**Kumo Mentai** merupakan sistem informasi pemesanan dan pemantauan produksi pada usaha mikro kuliner dimsum mentai yang melibatkan **pelanggan** sebagai pengguna utama aplikasi bergerak serta **pemilik usaha (admin dapur)** sebagai pengelola operasional di sisi server. Selama ini, proses pemesanan yang dilakukan secara manual melalui pesan WhatsApp sering menimbulkan antrean balasan yang lambat saat jam ramai, kesalahan pencatatan varian paket maupun level pedas, ketidakpastian informasi sisa stok porsi harian yang diproduksi terbatas, serta kesulitan pelanggan dalam mengetahui status pesanan apakah sedang dikukus, dipanggang (*torch*), atau siap diambil/diantar. Solusi berbentuk aplikasi mobile dipilih karena selaras dengan karakteristik **sesi penggunaan singkat** (pelanggan dapat memilih menu dan menyelesaikan pesanan dalam 1–2 menit di sela aktivitas), **interaksi sentuh** (pemilihan varian dimsum, level pedas, dan topping dilakukan melalui ketukan tombol tanpa mengetik format pesan panjang yang rawan salah), serta **konektivitas terbatas** (katalog menu dan riwayat pesanan terakhir tetap tersimpan secara lokal di perangkat sehingga dapat diakses pelanggan meskipun jaringan internet sedang tidak stabil).

---

## 2. Diagram Arsitektur

Alur komunikasi dua arah antara aplikasi bergerak **Kumo Mentai** dengan backend sistem informasi dan database digambarkan pada diagram berikut (file sumber tersedia pada `diagram.mmd` dan hasil ekspor pada `diagram.png`):

![Diagram Arsitektur Kumo Mentai](diagram.png)

**Penjelasan Alur Sistem:**
1. **HTTP Request (JSON):** Aplikasi mobile Flutter mengirimkan permintaan data katalog menu, pengecekan stok porsi harian, atau pengiriman data pesanan baru ke REST API Backend SI Kumo Mentai.
2. **Pemrosesan Backend & Database:** Backend memvalidasi ketersediaan porsi pada Database Kumo Mentai, mencatat transaksi, serta memperbarui status antrean dapur.
3. **HTTP Response (JSON):** Backend mengembalikan respons terstruktur dalam format JSON berisi daftar menu terbaru atau pembaruan status pesanan ke aplikasi mobile.
4. **Penyimpanan Lokal:** Aplikasi menyimpan salinan data menu dan riwayat transaksi terakhir pada penyimpanan lokal perangkat agar tetap dapat ditampilkan saat koneksi terputus.

---

## 3. Tabel Kebutuhan

| No. | Permintaan | Pengguna | Karakteristik Mobile yang Terkait | Fitur Aplikasi | Materi Pemenuh |
| :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | Melihat daftar paket dimsum mentai beserta detail varian, harga, dan sisa porsi harian tanpa harus bertanya lewat chat | Pelanggan | **Layar kecil dan variatif** serta **sesi penggunaan singkat** (informasi menu harus ringkas, mudah dipindai, dan responsif di berbagai ukuran layar ponsel) | Halaman Katalog Menu (ListView/Grid) dan Halaman Detail Menu dengan indikator sisa stok | Minggu 3, 5 |
| 2 | Memilih varian dimsum, level pedas saus mentai, jumlah porsi, dan memasukkannya ke keranjang pesanan dengan cepat | Pelanggan | **Interaksi sentuh** (meminimalkan pengetikan teks panjang melalui pemilihan opsi berbasis tombol/chip yang ramah sentuhan jari) | Form pemesanan interaktif (pemilih varian, tombol tambah/kurang jumlah, dan halaman Keranjang) | Minggu 5, 6 |
| 3 | Tetap dapat melihat daftar menu favorit dan riwayat pesanan terakhir meskipun sinyal internet di lokasi sedang lemah | Pelanggan | **Konektivitas terbatas** (aplikasi tetap fungsional dan tidak menampilkan layar kosong saat jaringan terputus sementara) | Penyimpanan lokal (*local storage/cache*) untuk katalog terakhir, daftar favorit, dan riwayat pesanan | Minggu 7 |
| 4 | Mengirimkan pesanan dan memantau progres pembuatan pesanan secara *real-time* (*Menunggu Konfirmasi → Dikukus → Proses Torch → Siap Diambil/Diantar*) | Pelanggan | **Konteks bergerak** dan **daya serta data terbatas** (pertukaran data ringan berbasis JSON agar hemat kuota dan cepat diperbarui saat pengguna dalam perjalanan) | Integrasi REST API untuk kirim pesanan (*POST*) dan pembaruan status pesanan (*GET*) | Minggu 9–10 |
| 5 | Menerima pemberitahuan otomatis ketika status pesanan berubah menjadi *Siap Diambil* atau *Sedang Diantar* | Pelanggan | **Sesi penggunaan singkat** (pelanggan tidak perlu terus-menerus membuka aplikasi untuk mengecek apakah pesanan sudah matang) | *Local/Push Notification* status pesanan selesai dimasak dan pengingat jadwal *open pre-order* harian | Minggu 11 |
| 6 | Menentukan titik lokasi pengantaran pesanan di sekitar area usaha mikro dan mengunggah bukti pembayaran QRIS/transfer | Pelanggan | **Konteks bergerak** (memanfaatkan sensor GPS dan kamera bawaan ponsel langsung di lokasi pengguna) | Integrasi fitur Lokasi/GPS untuk alamat pengantaran dan Kamera/Galeri untuk unggah bukti bayar dengan validasi input | Minggu 11, 12 |
| 7 | Mengelola master data menu, mengubah harga, dan memperbarui kuota stok porsi produksi harian | Pemilik Usaha (Admin) | — | **Di luar lingkup (backend SI)** — dikelola melalui panel admin web dan REST API server | Di luar lingkup (backend SI) |
| 8 | Memverifikasi mutasi pembayaran masuk dan mencetak rekap laporan penjualan harian/bulanan usaha mikro | Pemilik Usaha (Admin) | — | **Di luar lingkup (backend SI)** — diproses pada sisi server dan database sistem informasi | Di luar lingkup (backend SI) |

---

## 4. Bukti Environment Siap

Berikut dokumentasi kesiapan lingkungan pengembangan Flutter dan Dart pada perangkat yang digunakan:

1. **`flutter doctor -v` Sebelum Perbaikan:**
   ![Flutter Doctor Sebelum Perbaikan](flutter-doctor/sebelum.png)

2. **`flutter doctor -v` Sesudah Perbaikan (Bersih):**
   ![Flutter Doctor Sesudah Perbaikan](flutter-doctor/sesudah.png)

3. **Project Flutter Pertama (Aplikasi Counter Berjalan):**
   ![Aplikasi Counter Berjalan](aplikasi.png)

---

## 5. Refleksi

Fitur perangkat yang paling relevan untuk domain usaha mikro dimsum mentai **Kumo Mentai** adalah **notifikasi** yang didukung oleh **lokasi (GPS)** dan **kamera**. Notifikasi sangat krusial karena produk dimsum mentai disajikan dalam kondisi hangat sesaat setelah proses *torch*, sehingga pelanggan perlu segera menerima pemberitahuan otomatis ketika pesanan selesai dimasak dan siap diambil atau diantar agar kualitas rasa tetap terjaga. Selain itu, fitur lokasi mempermudah penentuan titik pengantaran pesanan di sekitar area usaha mikro tanpa alamat yang membingungkan, sementara kamera memungkinkan pelanggan mengunggah bukti pembayaran QRIS atau transfer secara instan langsung dari ponsel.