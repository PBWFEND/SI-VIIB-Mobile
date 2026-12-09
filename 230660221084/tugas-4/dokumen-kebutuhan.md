# Dokumen Kebutuhan dan User Flow — Kumo Mentai

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Mata Kuliah** | USA-WP2360241 — Pemrograman Aplikasi Bergerak |
| **Domain Sistem Informasi** | Usaha Mikro Dimsum Mentai |
| **Nama Aplikasi** | **Kumo Mentai** |

---

## 1. Deskripsi Aplikasi

**Kumo Mentai** adalah aplikasi bergerak berbasis Sistem Informasi untuk mengelola pemesanan dan pemantauan status produksi pada usaha mikro kuliner dimsum mentai yang melayani **pelanggan** serta **admin dapur (pemilik usaha)**. Selama ini, proses pemesanan yang dilakukan secara manual melalui pesan WhatsApp sering menimbulkan antrean balasan saat jam ramai, kesalahan pencatatan varian paket dan level pedas saus mentai, ketidakpastian informasi sisa stok porsi harian yang diproduksi terbatas, serta kebingungan pelanggan mengenai apakah pesanannya sedang dikukus, di-torch, atau sudah siap diambil dan diantar. Solusi berbentuk aplikasi mobile dipilih karena menyesuaikan dengan karakteristik **sesi penggunaan singkat** (pelanggan dapat melihat stok dan menyelesaikan pesanan dalam hitungan menit), **interaksi sentuh** (pemilihan varian dimsum, level pedas, dan jumlah porsi dilakukan melalui ketukan komponen layar tanpa mengetik format pesanan yang panjang), serta **konteks bergerak** (pelanggan dapat memantau status pesanan dan menerima pemberitahuan seketika saat makanan selesai dimasak dari mana saja).

---

## 2. User Persona

### Persona 1 — Nabila — Pelanggan Dimsum Mentai (Peran Utama)

| Komponen | Isi |
| :--- | :--- |
| Nama dan peran | Nabila — Pelanggan Dimsum Mentai (Mahasiswi / Karyawan Muda) |
| Tujuan | Melihat sisa stok varian dimsum mentai hari ini secara langsung, memilih varian dan level pedas dengan cepat, serta memantau progres pembuatan pesanan hingga siap diambil atau diantar. |
| Kendala | Sering kehabisan varian favorit karena informasi stok harian tidak terlihat di chat, balasan admin lambat pada jam makan siang, dan tidak mengetahui apakah pesanan sudah selesai di-torch. |
| Perangkat dan konteks | Ponsel Android pribadi; digunakan di sela jadwal kuliah atau jam istirahat kantor dengan durasi akses singkat (2–5 menit) dan koneksi seluler yang terkadang tidak stabil. |
| Frekuensi penggunaan | 2–3 kali per minggu pada jam operasional Pre-Order (PO) harian. |

### Persona 2 — Raka — Admin Dapur / Pemilik Usaha Kumo Mentai (Peran Pengelola)

| Komponen | Isi |
| :--- | :--- |
| Nama dan peran | Raka — Admin Dapur sekaligus Pemilik Usaha Mikro Kumo Mentai |
| Tujuan | Menerima rincian pesanan pelanggan secara terstruktur tanpa salah varian/level pedas, memperbarui status tahapan pembuatan pesanan, dan menjaga akurasi sisa kuota porsi harian. |
| Kendala | Kewalahan membalas pesan satu per satu sambil mengukus dan me-torch pesanan di dapur, serta sering terjadi selisih stok saat pesanan masuk bersamaan. |
| Perangkat dan konteks | Ponsel Android atau tablet di area dapur produksi selama jam buka usaha (10.00–20.00 WIB) dengan kondisi tangan sibuk sehingga membutuhkan tampilan antarmuka yang ringkas. |
| Frekuensi penggunaan | Setiap hari operasional (6 hari per minggu) secara berkala sepanjang jam buka toko. |

---

## 3. Kebutuhan Fungsional

| ID | Rumusan Kebutuhan | Terkait Persona |
| :--- | :--- | :--- |
| F-01 | Pelanggan dapat melihat daftar katalog menu dimsum mentai beserta harga dan jumlah sisa stok porsi harian sehingga pelanggan mengetahui menu yang masih tersedia sebelum memesan. | Persona 1 |
| F-02 | Pelanggan dapat memilih varian saus mentai, level pedas, dan jumlah porsi pada suatu menu ke dalam keranjang pesanan dengan total harga yang terhitung secara otomatis. | Persona 1 |
| F-03 | Pelanggan dapat mengirimkan pesanan dengan mengisi nama pemesan, metode pengambilan (ambil di tempat atau antar), dan alamat pengantaran hingga pesanan tercatat dengan status menunggu konfirmasi. | Persona 1 |
| F-04 | Pelanggan dapat melihat status progres pesanan secara berurutan (Menunggu Konfirmasi, Dikukus dan Di-torch, Siap Diambil atau Diantar, Selesai) pada halaman riwayat pesanan. | Persona 1 |
| F-05 | Admin Dapur dapat memperbarui status pengerjaan setiap pesanan masuk sehingga perubahan progres produksi langsung terlihat oleh pelanggan terkait. | Persona 2 |
| F-06 | Pelanggan dapat mencari item menu dimsum mentai berdasarkan kata kunci nama menu atau kategori varian untuk menemukan produk yang diinginkan dengan cepat. | Persona 1 |
| F-07 | Admin Dapur dapat mengubah jumlah kuota stok porsi harian pada setiap item menu agar informasi ketersediaan di katalog selalu sesuai dengan kapasitas produksi dapur. | Persona 2 |
| F-08 | Pelanggan dapat menerima notifikasi pada perangkat seluler ketika status pesanan berubah menjadi Siap Diambil atau Sedang Diantar tanpa harus membuka aplikasi terus-menerus. | Persona 1 |
| F-09 | Pelanggan dapat melakukan pembayaran non-tunai otomatis melalui gerbang pembayaran (*payment gateway*) terintegrasi dan melacak posisi kurir pada peta secara waktu nyata. | Persona 1 |

---

## 4. Kebutuhan Nonfungsional

| ID | Kategori | Rumusan | Kriteria Terukur |
| :--- | :--- | :--- | :--- |
| NF-01 | Kegunaan | Alur pemesanan menu utama dari membuka halaman katalog hingga konfirmasi pesanan terkirim harus ringkas dan mudah dipahami pelanggan. | Pelanggan dapat menyelesaikan proses pemesanan utama dalam maksimal **6 langkah interaksi** dari halaman utama. |
| NF-02 | Kinerja | Informasi daftar menu dimsum mentai dan sisa stok porsi harian harus ditampilkan dengan cepat saat aplikasi dibuka. | Halaman katalog menu dan status stok tampil lengkap dalam waktu **kurang dari 3 detik** pada koneksi jaringan seluler 4G. |
| NF-03 | Keamanan | Informasi rincian transaksi dan alamat pengantaran pelanggan hanya dapat diakses oleh pihak yang berhak sesuai perannya. | Setiap akun pelanggan hanya dapat melihat riwayat pesanannya sendiri, sedangkan seluruh daftar antrean pesanan masuk hanya dapat dikelola oleh akun **Admin Dapur**. |
| NF-04 | Kompatibilitas | Tata letak halaman dan komponen interaktif harus tetap rapi dan nyaman disentuh di berbagai ukuran layar ponsel. | Aplikasi berjalan normal pada perangkat Android (minimal versi 8.0) maupun target web dengan ukuran area sentuh tombol minimal **48×48 piksel** tanpa teks terpotong. |

---

## 5. Prioritas Fitur (MoSCoW)

| Prioritas | ID Kebutuhan | Alasan |
| :--- | :--- | :--- |
| Must have | F-01, F-02, F-03, F-04, F-05 | Kelima fitur ini membentuk alur transaksi inti (*Minimum Viable Product*) yang menyelesaikan masalah utama Persona 1 (transparansi stok harian, pemilihan varian/level pedas tanpa salah catat, pengiriman pesanan, dan pemantauan progres produksi) serta Persona 2 (pembaruan status antrean dapur). Jumlahnya dibatasi tepat 5 fitur agar realistis diselesaikan hingga tahap MVP. |
| Should have | F-06, F-07 | Fitur pencarian menu (`F-06`) mempercepat Persona 1 menemukan menu saat variasi paket bertambah, sedangkan pembaruan kuota stok harian oleh Admin Dapur (`F-07`) penting untuk akurasi data tetapi pada tahap awal masih dapat ditangani melalui pengaturan stok sebelum jam buka PO. |
| Could have | F-08 | Pemberitahuan otomatis pada perangkat (`F-08`) memberikan nilai tambah kenyamanan bagi Persona 1 agar langsung mengetahui saat dimsum mentai selesai di-torch, sehingga dapat dikerjakan pada fase penyempurnaan (Minggu 11) setelah fitur inti stabil. |
| Won't have (saat ini) | F-09 | Integrasi *payment gateway* otomatis dan pelacakan kurir berbasis peta waktu nyata ditunda dari pengembangan semester ini karena memiliki kompleksitas integrasi layanan pihak ketiga yang melampaui ruang lingkup waktu proyek 16 minggu; konfirmasi pembayaran dan pengantaran cukup ditangani melalui pembaruan status pesanan. |

---

## 6. Pemetaan Kebutuhan ke Antarmuka

| ID Kebutuhan | Rumusan (ringkas) | Prioritas | Halaman yang Memenuhi | Widget yang Direncanakan (P3) |
| :--- | :--- | :--- | :--- | :--- |
| F-01 | Melihat katalog menu, harga, dan sisa stok harian | Must | Halaman Utama (Katalog Menu) | `Scaffold` + `AppBar` + `Column` + `ListView.builder` + `Card` + `Row` |
| F-02 | Memilih varian saus, level pedas, dan jumlah porsi ke keranjang | Must | Halaman Detail Menu | `Scaffold` + `Padding` + `Column` + `Row` (tombol pilihan varian & jumlah) |
| F-03 | Mengisi form checkout dan mengirim pesanan baru | Must | Halaman Keranjang & Checkout | `Scaffold` + `Padding` + `Column` + `Row` (ringkasan biaya & tombol kirim) |
| F-04 | Melihat status progres pengerjaan pesanan | Must | Halaman Riwayat & Status Pesanan | `Scaffold` + `ListView.builder` + `Card` + `ListTile` + `Text` status berwarna |
| F-05 | Admin Dapur memperbarui status pengerjaan pesanan | Must | Halaman Kelola Pesanan (Admin) | `Scaffold` + `ListView.builder` + `Card` + `Row` (tombol ubah status) |
| F-06 | Mencari menu berdasarkan nama atau kategori varian | Should | Halaman Utama (Bilah Pencarian) | `Padding` + `Row` + `ListView.builder` (dengan filter list) |
| F-07 | Admin Dapur mengubah jumlah kuota stok harian menu | Should | Halaman Kelola Stok Menu (Admin) | `Scaffold` + `ListView.builder` + `ListTile` + `Row` (kontrol stok) |
| F-08 | Menerima notifikasi saat pesanan siap diambil/diantar | Could | Latar Belakang / Banner Status Aplikasi | `Stack` + `Positioned` / layanan notifikasi perangkat (Minggu 11) |
| F-09 | Pembayaran *payment gateway* otomatis & pelacakan peta kurir | Won't | — (Di luar cakupan semester ini) | — |

---

## 7. User Flow — Alur Utama Pemesanan Dimsum Mentai

### 7.1 Identitas Alur

| Aspek | Isi |
| :--- | :--- |
| Nama alur | Melakukan Pemesanan Dimsum Mentai hingga Pesanan Tercatat |
| Aktor | Persona 1 — Nabila (Pelanggan Dimsum Mentai) |
| Tujuan alur | Pelanggan berhasil mengirimkan pesanan dimsum mentai dengan varian yang valid dan menerima konfirmasi status "Menunggu Konfirmasi". |

### 7.2 Diagram User Flow

Diagram berikut menggambarkan 9 langkah proses/halaman dan 2 titik keputusan yang masing-masing memiliki cabang kondisi gagal (file sumber tersedia pada `user-flow.mmd` dan hasil ekspor pada `user-flow.png`):

![Diagram User Flow Kumo Mentai](user-flow.png)

```mermaid
flowchart TD
    S(["Mulai: Pelanggan membuka aplikasi Kumo Mentai"]) --> L1["L1. Halaman Utama: Menampilkan katalog menu dan sisa stok harian"]
    L1 --> L2["L2. Pelanggan memilih salah satu item menu dimsum mentai"]
    L2 --> L3["L3. Halaman Detail Menu: Memilih varian saus, level pedas, dan jumlah porsi"]
    L3 --> K1{"K1. Apakah sisa stok<br>porsi mencukupi?"}
    K1 -- "Tidak" --> L4["L4. Tampilkan pesan peringatan:<br>'Stok porsi tidak mencukupi'"]
    L4 --> L3
    K1 -- "Ya" --> L5["L5. Tambahkan item ke keranjang dan buka Halaman Keranjang & Checkout"]
    L5 --> L6["L6. Pelanggan mengisi nama pemesan, metode ambil/antar, dan alamat"]
    L6 --> K2{"K2. Apakah data form<br>checkout sudah valid?"}
    K2 -- "Tidak" --> L7["L7. Tampilkan pesan kesalahan pada kolom yang kosong atau tidak valid"]
    L7 --> L6
    K2 -- "Ya" --> L8["L8. Kirim data pesanan dan perbarui pengurangan stok menu"]
    L8 --> L9["L9. Halaman Riwayat Pesanan menampilkan status 'Menunggu Konfirmasi'"]
    L9 --> T(["Tujuan tercapai: Pesanan tercatat dan siap diproses dapur"])
```

### 7.3 Daftar Langkah

| No. | Jenis | Langkah / Halaman | Bila Gagal |
| :-: | :--- | :--- | :--- |
| — | Mulai | Pelanggan membuka aplikasi Kumo Mentai | — |
| 1 | Halaman | Halaman Utama menampilkan daftar katalog menu dimsum mentai dan sisa stok harian | — |
| 2 | Proses | Pelanggan memilih salah satu item menu yang diinginkan | — |
| 3 | Halaman | Halaman Detail Menu: pelanggan memilih varian saus mentai, level pedas, dan jumlah porsi | — |
| 4 | Keputusan | **K1: Apakah sisa stok porsi mencukupi?** | Jika **Tidak**, lanjut ke Langkah 5 |
| 5 | Proses | Sistem menampilkan pesan peringatan *"Stok porsi tidak mencukupi"* | Kembali ke Langkah 3 (Halaman Detail Menu) untuk menyesuaikan porsi/menu |
| 6 | Halaman | Pelanggan menekan tombol tambah dan membuka Halaman Keranjang & Checkout | — |
| 7 | Proses | Pelanggan mengisi nama pemesan, memilih metode (ambil di tempat / antar), dan mengisi alamat | — |
| 8 | Keputusan | **K2: Apakah data form checkout sudah valid?** | Jika **Tidak**, lanjut ke Langkah 9 |
| 9 | Proses | Sistem menampilkan pesan kesalahan validasi pada kolom yang belum terisi/tidak sesuai | Kembali ke Langkah 7 untuk memperbaiki isian form |
| 10 | Proses | Sistem mengirimkan data pesanan dan memperbarui sisa stok harian menu | — |
| 11 | Halaman | Halaman Riwayat Pesanan menampilkan rincian pesanan dengan status *"Menunggu Konfirmasi"* | — |
| — | Tujuan | Pesanan dimsum mentai tercatat dan siap diproses oleh Admin Dapur | — |

---

## Daftar Pemeriksaan Sebelum Mengumpulkan

- [x] Seluruh teks petunjuk `[...]` telah diganti.
- [x] Setiap persona memuat kelima komponen.
- [x] Setiap kebutuhan fungsional mengikuti pola aktor–aksi–hasil dan satu fungsi per pernyataan.
- [x] Kebutuhan nonfungsional memiliki kriteria terukur.
- [x] Seluruh kebutuhan fungsional berprioritas; Must have ≤ 5.
- [x] Setiap kebutuhan fungsional muncul pada tabel pemetaan.