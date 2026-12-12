# Dokumen Kebutuhan dan User Flow — Generasi Coffee

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | Gilang Nugraha Priyadi |
| **NPM** | 240160222059 |
| **Kelas** | SI-VIIB |
| **Mata Kuliah** | Pemrograman Aplikasi Bergerak (USA-WP2360241) |
| **Domain Pilihan** | Usaha Mikro — Generasi Coffee |

---

## 1. Deskripsi Aplikasi

**Generasi Coffee Mobile** adalah aplikasi pemesanan minuman dan manajemen antrean berbasis perangkat bergerak yang dirancang untuk mengatasi antrean panjang di meja kasir serta risiko kesalahan pencatatan varian pesanan manual pada usaha mikro Generasi Coffee. Aplikasi ini memungkinkan pelanggan melakukan pemesanan mandiri (*self-order* / *pick-up*) dari meja maupun dalam perjalanan, sekaligus membantu barista memantau serta memperbarui status racikan pesanan secara terstruktur. Solusi dirancang dalam bentuk aplikasi mobile karena proses pemesanan kopi membutuhkan sesi penggunaan singkat di layar ponsel melalui interaksi sentuh yang cepat, dukungan notifikasi langsung saat minuman siap diambil, serta kemampuan menyimpan katalog menu secara lokal ketika koneksi internet di area kedai sedang tidak stabil.

---

## 2. User Persona

### Persona 1 — Dimas — Pelanggan Reguler

| Komponen | Isi |
| :--- | :--- |
| Nama dan peran | Dimas (21 tahun) — Pelanggan Reguler Generasi Coffee |
| Tujuan | Memesan kopi favorit dengan kustomisasi es dan tingkat gula tanpa harus mengantre lama di depan meja kasir. |
| Kendala | Waktu istirahat kuliah atau jam kerja sangat terbatas (10–15 menit), dan sering kali tidak tahu apakah pesanannya sudah selesai diracik jika menunggu di meja sudut. |
| Perangkat dan konteks | Ponsel Android/iOS dengan jaringan data seluler atau Wi-Fi kedai, digunakan di sela jam kuliah atau saat dalam perjalanan menuju gerai. |
| Frekuensi penggunaan | 3–4 kali per minggu pada jam istirahat siang dan sore hari. |

### Persona 2 — Nisa — Barista & Kasir Operasional

| Komponen | Isi |
| :--- | :--- |
| Nama dan peran | Nisa (23 tahun) — Barista & Kasir Generasi Coffee |
| Tujuan | Menerima rincian pesanan masuk secara jelas dan memperbarui status antrean minuman dengan cepat saat jam ramai. |
| Kendala | Bekerja sambil berdiri di area bar dengan tangan yang sibuk meracik minuman sehingga sulit membaca catatan pesanan manual yang bertumpuk. |
| Perangkat dan konteks | Tablet/ponsel operasional di meja bar menggunakan Wi-Fi kedai sepanjang jam operasional. |
| Frekuensi penggunaan | Setiap hari kerja selama shift operasional kedai berlangsung (8 jam/hari). |

---

## 3. Kebutuhan Fungsional

| ID | Rumusan Kebutuhan | Terkait Persona |
| :--- | :--- | :--- |
| F-01 | Pelanggan dapat melihat daftar katalog menu minuman dan pastry beserta harga dan status ketersediaan stok pada halaman utama aplikasi. | Persona 1 (Dimas) |
| F-02 | Pelanggan dapat memilih varian suhu (Hot/Ice), tingkat gula (Normal/Less Sugar), dan jumlah item sebelum menambahkan menu ke keranjang pesanan. | Persona 1 (Dimas) |
| F-03 | Pelanggan dapat mengirimkan pesanan baru beserta metode pembayaran (QRIS/Tunai di Kasir) hingga tercatat dalam daftar antrean aktif. | Persona 1 (Dimas) |
| F-04 | Pelanggan dapat memantau status terkini dari pesanan yang sedang diproses (Menunggu Konfirmasi, Sedang Diracik, Siap Diambil). | Persona 1 (Dimas) |
| F-05 | Barista dapat melihat daftar antrean pesanan masuk secara berurutan lengkap dengan detail varian rasa dan catatan pelanggan. | Persona 2 (Nisa) |
| F-06 | Barista dapat memperbarui status pesanan dari "Sedang Diracik" menjadi "Siap Diambil" sehingga sistem mengirimkan notifikasi ke pelanggan. | Persona 2 (Nisa) |
| F-07 | Pelanggan dapat menyimpan riwayat pesanan terakhir secara lokal di perangkat sehingga tetap dapat diakses saat jaringan internet terputus. | Persona 1 (Dimas) |
| F-08 | Pemilik usaha dapat mengelola data master bahan baku dan mencetak laporan laba rugi bulanan melalui sistem administrasi terpisah. | Di luar lingkup mobile |

---

## 4. Kebutuhan Nonfungsional

| ID | Kategori | Rumusan | Kriteria Terukur |
| :--- | :--- | :--- | :--- |
| NF-01 | Kegunaan (Usability) | Alur pemesanan menu utama dari halaman katalog hingga konfirmasi pesanan harus ringkas. | Pengguna dapat menyelesaikan pemesanan dalam maksimal 5 langkah interaksi layar. |
| NF-02 | Kinerja (Performance) | Pemuatan daftar katalog menu dan pembaruan status antrean harus berjalan responsif. | Daftar katalog menu tampil dalam waktu kurang dari 2 detik pada jaringan 4G/Wi-Fi standar. |
| NF-03 | Keamanan & Validasi | Sistem mencegah pengiriman pesanan kosong atau bukti pembayaran yang tidak valid. | Form pesanan menolak pengiriman apabila jumlah item bernilai 0 atau stok menu habis. |

---

## 5. Prioritas Fitur (MoSCoW)

| Prioritas | ID Kebutuhan | Alasan |
| :--- | :--- | :--- |
| **Must have** | F-01, F-02, F-03, F-04, F-05 | Kelima fitur ini membentuk alur inti transaksi *self-order* dari pelanggan hingga diterima barista; tanpa kelimanya tujuan utama mengurangi antrean kasir tidak tercapai (dibatasi 5 fitur untuk target MVP Minggu 7). |
| **Should have** | F-06, F-07 | Pembaruan status dengan notifikasi otomatis (F-06) dan penyimpanan riwayat lokal saat offline (F-07) sangat meningkatkan kenyamanan pengguna, namun pada tahap awal status masih dapat dicek manual pada halaman riwayat. |
| **Could have** | — (Pencarian & filter kategori menu) | Membantu pelanggan menemukan menu lebih cepat bila variasi produk bertambah banyak di akhir semester (Minggu 14). |
| **Won't have (saat ini)** | F-08 | Pengelolaan stok bahan baku harian dan rekapitulasi laporan keuangan bulanan membutuhkan layar lebar dan di luar lingkup aplikasi pelanggan/barista (dikerjakan pada sisi Backend/Web Admin). |

---

## 6. Pemetaan Kebutuhan ke Antarmuka

| ID Kebutuhan | Rumusan (Ringkas) | Prioritas | Halaman yang Memenuhi | Widget yang Direncanakan (P3) |
| :--- | :--- | :--- | :--- | :--- |
| F-01 | Melihat katalog menu & status stok | Must | Halaman Utama (Katalog Menu) | `Scaffold` + `AppBar` + `ListView.builder` + `Card` + `Row` |
| F-02 | Memilih varian suhu, gula, dan jumlah | Must | Halaman Detail & Kustomisasi Menu | `Scaffold` + `Column` + `Padding` + `Row` |
| F-03 | Mengirim pesanan & metode bayar | Must | Halaman Keranjang & Checkout | `Scaffold` + `Column` + `ListView` + `ElevatedButton` |
| F-04 | Memantau status pesanan aktif | Must | Halaman Status & Riwayat Pesanan | `Scaffold` + `ListView.builder` + `ListTile` + `Text` |
| F-05 | Melihat antrean pesanan masuk | Must | Halaman Antrean Barista | `Scaffold` + `ListView.builder` + `Card` + `Column` |
| F-06 | Memperbarui status pesanan ke Siap Diambil | Should | Halaman Detail Antrean Barista | `Row` + `ElevatedButton` + `SnackBar` / Notifikasi |
| F-07 | Menyimpan riwayat pesanan lokal (offline) | Should | Halaman Status & Riwayat Pesanan | `ListView.builder` + `ListTile` (data lokal Minggu 7) |

---

## 7. User Flow — Alur Utama Pemesanan Mandiri Pelanggan

### 7.1 Identitas Alur

| Aspek | Isi |
| :--- | :--- |
| **Nama alur** | Melakukan pemesanan menu kopi hingga pesanan masuk antrean |
| **Aktor** | Persona 1 — Dimas (Pelanggan Reguler Generasi Coffee) |
| **Tujuan alur** | Pesanan pelanggan berhasil tervalidasi, terkirim ke sistem barista, dan menampilkan status antrean aktif. |

### 7.2 Diagram User Flow

```mermaid
flowchart TD
    S(["Mulai: Pelanggan membuka aplikasi Generasi Coffee"]) --> L1["1. Halaman Utama: Melihat daftar katalog menu"]
    L1 --> L2["2. Memilih salah satu item menu kopi"]
    L2 --> D1{"3. Apakah stok menu tersedia?"}
    D1 -- "Tidak" --> F1["4a. Tampilkan peringatan 'Stok Habis' & nonaktifkan tombol pesan"]
    F1 --> L1
    D1 -- "Ya" --> L3["4b. Halaman Detail Menu: Pilih varian (Hot/Ice), tingkat gula & jumlah"]
    L3 --> L4["5. Menekan tombol 'Tambah ke Keranjang' & buka Halaman Checkout"]
    L4 --> L5["6. Memilih metode pembayaran (QRIS / Tunai di Kasir)"]
    L5 --> D2{"7. Apakah data pesanan & pembayaran valid?"}
    D2 -- "Tidak" --> F2["8a. Tampilkan pesan kesalahan validasi pada kolom yang kosong"]
    F2 --> L5
    D2 -- "Ya" --> L6["8b. Sistem mengirim data pesanan ke antrean barista"]
    L6 --> L7["9. Halaman Status Pesanan: Menampilkan nomor antrean & status 'Menunggu Konfirmasi'"]
    L7 --> T(["Tujuan tercapai: Pesanan tercatat dan siap diracik barista"])
```

### 7.3 Daftar Langkah Pemeriksaan Alur

| No. | Jenis | Langkah / Halaman | Bila Gagal |
| :---: | :--- | :--- | :--- |
| 1 | Mulai | Pelanggan membuka aplikasi Generasi Coffee | — |
| 2 | Halaman | Halaman Utama menampilkan daftar katalog menu | — |
| 3 | Proses | Pelanggan memilih salah satu item menu | — |
| 4 | Keputusan 1 | Cek ketersediaan stok menu (`tersedia == true`?) | Menampilkan pesan "Stok Habis" dan mengarahkan kembali ke Halaman Utama |
| 5 | Halaman | Halaman Detail Menu: memilih varian suhu, gula, dan jumlah | — |
| 6 | Proses | Menambah item ke keranjang dan membuka Halaman Checkout | — |
| 7 | Halaman | Memilih metode pembayaran (QRIS / Tunai di Kasir) | — |
| 8 | Keputusan 2 | Validasi kelengkapan data pesanan dan metode bayar | Menampilkan pesan kesalahan validasi dan kembali ke Halaman Checkout |
| 9 | Proses | Mengirim pesanan ke sistem antrean barista | — |
| 10 | Halaman | Halaman Status Pesanan menampilkan nomor antrean aktif | — |
| 11 | Tujuan | Pesanan tercatat dan masuk daftar antrean barista | — |