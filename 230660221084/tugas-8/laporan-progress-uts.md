# Laporan Progress Project UTS (Milestone M4)

| | |
| :--- | :--- |
| **Nama** | Aisyah Triwulandari |
| **NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Domain SI** | Usaha Mikro Dimsum Mentai |
| **Judul Aplikasi** | Kumo Mentai |
| **Tautan Repository** | https://github.com/PBWFEND/SI-VIIB-Mobile/tree/230660221084/tugas-8 |

---

## 1. Ringkasan Eksekutif Project

**Kumo Mentai** adalah aplikasi bergerak berbasis Sistem Informasi untuk mengelola pemesanan dimsum mentai dan pemantauan status produksi pada usaha mikro kuliner yang melayani dua peran pengguna, yaitu **Pelanggan** dan **Admin Dapur (pemilik usaha)**. Aplikasi ini menyelesaikan permasalahan pemesanan manual melalui pesan WhatsApp yang selama ini menimbulkan antrean balasan saat jam sibuk, kesalahan pencatatan varian saus mentai dan level pedas, ketidakpastian sisa stok porsi harian, serta kurangnya transparansi progres pengerjaan pesanan (dikukus, di-torch, hingga siap diambil atau diantar).

Solusi berbentuk aplikasi mobile dipilih karena selaras dengan perilaku pelanggan yang melakukan pemesanan dalam sesi singkat (2–5 menit) di sela aktivitas kuliah atau kerja, membutuhkan interaksi sentuh yang praktis untuk memilih varian dan jumlah porsi tanpa mengetik format pesanan yang panjang, serta memerlukan pemantauan status pesanan dari mana saja secara bergerak.

---

## 2. Ketercapaian Milestone (M1 s.d. M3)

| Milestone | Deliverable | Status (Selesai / Sebagian) | Catatan / Bukti |
| :--- | :--- | :--- | :--- |
| M1: Kebutuhan | Dokumen kebutuhan + User Flow | Selesai | File `dokumen-kebutuhan.md` di Tugas 4 (salinan tersedia di folder `tugas-8/`) |
| M2: UI/UX | Wireframe + Navigasi | Selesai | File `wireframe.png` di Tugas 5 dan `navigation-flow.md` di Tugas 6 (salinan tersedia di `tugas-8/`) |
| M3: MVP Awal | Model data + CRUD lokal | Selesai | File `crud-lokal.dart` di Tugas 7 (salinan siap demo tersedia di `tugas-8/`) |

---

## 3. Matriks Kebutuhan ke Implementasi

| ID Kebutuhan | Deskripsi Kebutuhan | Prioritas MoSCoW | Halaman Pemenuh | Operasi Data Terkait |
| :--- | :--- | :---: | :--- | :--- |
| F-01 | Pelanggan melihat daftar katalog menu dimsum mentai beserta harga dan sisa stok porsi harian | Must | Halaman Utama (Katalog Menu) | Read |
| F-02 | Pelanggan memilih varian saus mentai, level pedas, dan jumlah porsi dengan perhitungan total harga otomatis | Must | Halaman Detail Menu & Form Tambah Pesanan | Create |
| F-03 | Pelanggan mengirimkan pesanan dengan mengisi nama pemesan, metode ambil/antar, dan alamat | Must | Halaman Keranjang & Form Tambah Pesanan | Create |
| F-04 | Pelanggan melihat status progres pengerjaan pesanan secara berurutan pada daftar riwayat | Must | Halaman Daftar Pesanan (Utama MVP) | Read |
| F-05 | Admin Dapur memperbarui status pengerjaan pesanan masuk dan menghapus pesanan yang dibatalkan | Must | Halaman Daftar Pesanan (Dialog Ubah Status & Konfirmasi Hapus) | Update, Delete |
| F-06 | Pelanggan mencari item menu dimsum mentai berdasarkan kata kunci nama menu atau kategori varian | Should | Halaman Utama (Bilah Pencarian — tahap lanjutan) | Read (Filter) |
| F-07 | Admin Dapur mengubah jumlah kuota stok porsi harian pada setiap item menu | Should | Halaman Kelola Stok Menu (tahap lanjutan) | Update |
| F-08 | Pelanggan menerima notifikasi pada perangkat saat status pesanan siap diambil atau diantar | Could | Layanan Notifikasi Perangkat (Minggu 11) | — |
| F-09 | Pembayaran non-tunai otomatis via payment gateway dan pelacakan posisi kurir pada peta waktu nyata | Won't | — (Di luar cakupan semester ini) | — |

---

## 4. Tangkapan Layar Aplikasi Berjalan

| No. | File | Mengisi Bukti |
| :-: | :--- | :--- |
| 1 | `screenshot-daftar.png` | Halaman utama / daftar pesanan (bukti operasi Create & Read berjalan) |
| 2 | `screenshot-form.png` | Halaman form pengisian pesanan dengan pesan validasi input |
| 3 | `screenshot-hapus.png` | Dialog konfirmasi penghapusan data (`AlertDialog` — bukti operasi Delete) |

1. **Halaman Utama / Daftar Pesanan:**
   ![Halaman Utama Daftar Pesanan](screenshot-daftar.png)

2. **Halaman Form Pengisian Data dengan Validasi:**
   ![Halaman Form Pesanan dengan Validasi](screenshot-form.png)

3. **Dialog Konfirmasi Penghapusan Data (`AlertDialog`):**
   ![Dialog Konfirmasi Hapus Pesanan](screenshot-hapus.png)

---

## 5. Kendala dan Solusi Teknis

| No. | Kendala | Cara Mengatasinya |
| :-: | :--- | :--- |
| 1 | Terjadi error kompilasi `Constant expression expected` saat mendeklarasikan daftar menu statis di dalam konstruktor `const`, serta tampilan daftar tidak otomatis diperbarui saat pesanan baru ditambahkan ke `List`. | Memisahkan deklarasi koleksi konstanta dengan tipe eksplisit yang valid di luar konstruktor serta membungkus seluruh perubahan koleksi (`_daftarPesanan.add`, penggantian objek pada Update, dan `removeWhere` pada Delete) ke dalam `setState(() { ... })` agar tampilan merender ulang secara sinkron. |
| 2 | Risiko salah sasaran saat memperbarui status atau menghapus data pesanan apabila menggunakan indeks posisi array (`index`), karena posisi indeks bergeser ketika salah satu pesanan dihapus dari daftar. | Menambahkan field `id` unik berbasis *timestamp* milidetik (`DateTime.now().millisecondsSinceEpoch.toString()`) pada model `DataPesananMentai`, lalu menggunakan `indexWhere((p) => p.id == id)` untuk operasi Update dan `removeWhere((p) => p.id == id)` disertai dialog konfirmasi `AlertDialog` untuk operasi Delete. |

---

## 6. Rencana Pengembangan Milestone M5 (REST API)

Pada **Milestone M5 (Minggu 9–10)**, pengelolaan data lokal *in-memory* akan diintegrasikan dengan layanan backend melalui **REST API** menggunakan package `http` dan pemrograman asinkron (`Future`, `async`/`await`, serta penguraian JSON `jsonDecode`/`jsonEncode`). Data yang akan diambil dan disinkronkan melalui REST API meliputi:

1. **Data Katalog Menu & Sisa Stok Harian (`GET /menus` dan `PATCH /menus/{id}/stok`):** Mengambil daftar menu dimsum mentai dan kuota porsi harian secara waktu nyata dari backend Sistem Informasi agar seluruh pelanggan melihat stok yang akurat.
2. **Data Transaksi & Status Pesanan (`GET /orders`, `POST /orders`, `PATCH /orders/{id}/status`, dan `DELETE /orders/{id}`):** Mengirimkan pesanan baru pelanggan ke basis data terpusat agar langsung masuk ke antrean Admin Dapur, sekaligus menyinkronkan perubahan status produksi dapur ke perangkat pelanggan.

---

## 7. Refleksi Pembelajaran Tengah Semester

Melalui rangkaian pembelajaran dari Minggu 1 hingga Minggu 7, saya memahami bahwa arsitektur widget Flutter (`MaterialApp`, `Scaffold`, hingga komponen layout) harus selalu diturunkan secara konsisten dari dokumen analisis kebutuhan dan wireframe agar aplikasi tetap fokus menyelesaikan masalah pengguna. Pengelolaan state menggunakan `StatefulWidget` dan `setState` mengajarkan pentingnya menjaga satu sumber kebenaran data (*single source of truth*) melalui model data imutabel dan kunci `id` unik pada operasi CRUD. Tantangan utama dalam membangun aplikasi mobile adalah mempertahankan konsistensi antara rancangan antarmuka, validasi input form, dan sinkronisasi state, yang kini menjadi fondasi kuat sebelum memasuki tahap integrasi REST API.

---

Deklarasi penggunaan AI: Gemini — membantu memeriksa kesesuaian struktur laporan progress UTS dengan template panduan dan menelaah pesan error kompilasi pada saat pengujian kode; perbaikan kode, pengujian layar, dan penjelasan laporan dilakukan serta diverifikasi oleh penulis.