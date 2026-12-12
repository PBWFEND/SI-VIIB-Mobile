# Tugas 1 — Identifikasi Kebutuhan Aplikasi Bergerak

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | Gilang Nugraha Priyadi |
| **NPM** | 240160222059 |
| **Kelas** | SI-VIIB |
| **Mata Kuliah** | Pemrograman Aplikasi Bergerak (USA-WP2360241) |
| **Domain Pilihan** | Usaha Mikro — Generasi Coffee |

---

## 1. Deskripsi Sistem

Sistem Informasi Pemesanan dan Operasional **Generasi Coffee** digunakan oleh **pelanggan** untuk memesan minuman secara mandiri (*self-order* / *pick-up*), **barista** untuk memproses antrean pesanan di gerai, serta **pemilik usaha (owner)** untuk mengelola data menu dan laporan penjualan. Saat ini, pencatatan pesanan di Generasi Coffee masih dilakukan secara manual di meja kasir sehingga sering memicu antrean panjang pada jam sibuk serta kesalahan pencatatan varian rasa maupun tingkat gula. Solusi dirancang dalam bentuk **aplikasi mobile** karena berkaitan erat dengan karakteristik **sesi penggunaan singkat** dan **interaksi sentuh**, di mana pelanggan membutuhkan proses pemilihan menu, kustomisasi varian, hingga pemesanan yang selesai hanya dalam hitungan menit melalui layar ponsel. Selain itu, karakteristik **konteks bergerak** dan **konektivitas terbatas** pada area gerai maupun saat pelanggan memesan dalam perjalanan menuju kedai menuntut aplikasi tetap mampu menyimpan katalog menu dan riwayat pesanan terakhir secara lokal ketika sinyal internet tidak stabil.

---

## 2. Diagram Arsitektur

*(File gambar `diagram.png` dan file sumber `diagram.mmd` terlampir pada direktori yang sama)*

```mermaid
flowchart LR
    A["Aplikasi Mobile Flutter<br>(Pelanggan & Barista Generasi Coffee)"] -->|"1. HTTP Request (JSON)<br>Order Menu, Foto Bukti & Update Status"| B["Backend SI Generasi Coffee<br>(REST API)"]
    B -->|"2. Query & Simpan Data<br>Menu, Pesanan & Stok Bahan"| C[("Database<br>Generasi Coffee")]
    C -->|"3. Hasil Query Data"| B
    B -->|"4. HTTP Response (JSON)<br>Katalog Menu, Antrean & Notifikasi"| A
```

---

## 3. Tabel Kebutuhan

| No. | Permintaan | Pengguna | Karakteristik Mobile yang Terkait | Fitur Aplikasi | Materi Pemenuh |
| :---: | :--- | :--- | :--- | :--- | :--- |
| 1 | Melihat daftar katalog menu kopi dan non-kopi beserta harga, deskripsi, dan ketersediaan stok. | Pelanggan | **Layar kecil dan variatif** & **sesi penggunaan singkat** (tampilan menu harus ringkas dan mudah dipindai dalam waktu singkat). | Halaman katalog menu menggunakan `ListView` / `GridView` dan halaman detail menu. | Minggu 3 & Minggu 5 (Widget & UI/UX) |
| 2 | Melakukan pemesanan menu dengan pilihan varian (Hot/Ice, tingkat gula) serta mengunggah bukti pembayaran QRIS. | Pelanggan | **Interaksi sentuh** & **pemanfaatan kapabilitas perangkat** (pemilihan opsi cepat via sentuhan dan akses galeri/kamera untuk bukti bayar). | Form kustomisasi pesanan dengan kontrol pilihan cepat serta fitur unggah foto bukti pembayaran via **Kamera/File**. | Minggu 6 (Form & Navigasi) & Minggu 11 (Fitur Perangkat) |
| 3 | Tetap dapat melihat katalog menu dan riwayat pesanan terakhir meskipun jaringan internet sedang tidak stabil. | Pelanggan & Barista | **Konektivitas terbatas** (koneksi data seluler pelanggan atau Wi-Fi gerai dapat terputus sewaktu-waktu). | Penyimpanan cache katalog menu dan riwayat transaksi secara lokal di perangkat. | Minggu 7 (Pengelolaan Data Lokal) |
| 4 | Mengirim data pesanan baru ke kasir/barista dan memperbarui status antrean pesanan secara real-time. | Pelanggan & Barista | **Daya dan data terbatas** (pertukaran data harus ringan agar hemat kuota pelanggan dan baterai ponsel operasional). | Integrasi **REST API** (HTTP `GET`, `POST`, `PUT`) dengan payload JSON yang efisien. | Minggu 9–10 (REST API & Integrasi SI) |
| 5 | Menerima pemberitahuan seketika ketika pesanan kopi telah selesai diracik dan siap diambil di konter. | Pelanggan | **Interaksi seketika** (pelanggan dapat menunggu di meja tanpa harus bolak-balik mengecek ke meja bar). | Layanan **Local / Push Notification** saat barista mengubah status pesanan menjadi "Siap Diambil". | Minggu 11 (Notification) |
| 6 | Melihat daftar pesanan masuk secara berurutan dan menandai pesanan yang sedang dibuat maupun sudah selesai. | Barista | **Interaksi sentuh** & **konteks bergerak** (barista bekerja sambil berdiri di area bar dan membutuhkan tombol aksi besar yang responsif). | Halaman antrean pesanan aktif dengan tombol pembaruan status cepat. | Minggu 5, Minggu 6, & Minggu 9–10 |
| 7 | Mengelola data master produk, harga pokok, stok bahan baku harian, dan rekapitulasi laporan keuangan bulanan. | Pemilik Usaha (Owner) | **Di luar lingkup aplikasi mobile** (pengolahan laporan keuangan dan manajemen stok massal lebih efektif pada layar komputer). | **Di luar lingkup (Backend SI / Web Admin)** — dikelola melalui panel administrasi berbasis web pada sisi server. | Di luar lingkup PAB (Backend SI) |

---

## 4. Bukti Environment Siap

1. **Hasil `flutter doctor -v` sebelum perbaikan:**
   ![Flutter Doctor Sebelum](flutter-doctor/sebelum.png)
2. **Hasil `flutter doctor -v` sesudah perbaikan:**
   ![Flutter Doctor Sesudah](flutter-doctor/sesudah.png)
3. **Tangkapan layar project Flutter pertama berjalan:**
   ![Aplikasi Berjalan](aplikasi.png)

---

## 5. Refleksi

Fitur perangkat yang paling relevan untuk domain **Usaha Mikro Generasi Coffee** adalah **Notifikasi**, **Kamera/File**, dan **Lokasi (GPS)**. Fitur notifikasi sangat membantu operasional kedai karena dapat memberi tahu pelanggan secara otomatis ketika minuman selesai diracik sehingga mengurangi penumpukan antrean di meja pengambilan. Selain itu, fitur kamera/file mempermudah pelanggan mengunggah bukti transfer QRIS secara langsung saat memesan, sementara fitur lokasi dapat dimanfaatkan untuk memvalidasi jarak pelanggan yang melakukan pemesanan *pick-up* agar minuman dibuat tepat waktu sebelum pelanggan tiba di gerai.