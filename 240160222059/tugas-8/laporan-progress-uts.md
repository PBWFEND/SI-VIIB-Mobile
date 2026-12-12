# Laporan Progress Project UTS (Milestone M4)

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | Gilang Nugraha Priyadi |
| **NIM** | 240160222059 |
| **Kelas** | SI-VIIB |
| **Domain SI** | Usaha Mikro — Generasi Coffee |
| **Judul Aplikasi** | Generasi Coffee Mobile (Self-Order & Antrean Barista) |
| **Tautan Repository** | `https://github.com/PBWFEND/SI-VIIB-Mobile/tree/240160222059/tugas-8` |

---

## 1. Ringkasan Eksekutif Project

**Generasi Coffee Mobile** adalah aplikasi pemesanan minuman mandiri (*self-order*) dan pemantauan antrean racikan berbasis perangkat bergerak yang dikembangkan untuk membantu operasional usaha mikro Generasi Coffee. Aplikasi ini menyelesaikan permasalahan antrean panjang di depan meja kasir pada jam sibuk serta risiko kesalahan pencatatan kustomisasi varian minuman (suhu *Hot/Ice* dan tingkat gula *Normal/Less Sugar*) yang sebelumnya masih dilakukan secara manual.

Pengguna utama aplikasi terdiri atas dua peran: **Pelanggan Reguler** yang memesan minuman secara cepat dari meja maupun dalam perjalanan, serta **Barista/Kasir** yang menerima rincian pesanan masuk dan memperbarui status progres racikan. Solusi berbasis aplikasi mobile dipilih karena proses pemesanan kopi berlangsung dalam sesi singkat di layar ponsel melalui interaksi sentuh yang cepat, membutuhkan umpan balik status pesanan secara langsung, serta memerlukan kemampuan pengelolaan data lokal di perangkat saat konektivitas jaringan di kedai tidak stabil.

---

## 2. Ketercapaian Milestone (M1 s.d. M3)

| Milestone | Deliverable | Status | Catatan / Bukti |
| :--- | :--- | :---: | :--- |
| **M1: Analisis Kebutuhan** | Dokumen kebutuhan + User Flow | **Selesai** | Berkas `dokumen-kebutuhan.md` dan `README.md` pada folder `tugas-4/` (2 persona, 8 kebutuhan fungsional, 3 nonfungsional, prioritas MoSCoW, pemetaan widget, dan diagram user flow Mermaid). |
| **M2: UI/UX Prototype** | Information Architecture + Wireframe + Navigasi | **Selesai** | Berkas `information-architecture.md`, `wireframe.png`, `halaman-utama.dart`, dan `catatan-keputusan-ui.md` pada `tugas-5/`, serta `navigation-flow.md` dan `form-interaksi.dart` pada `tugas-6/`. |
| **M3: MVP Awal** | Model data + State + CRUD lokal | **Selesai** | Berkas `model-data.md`, `crud-lokal.dart`, dan `catatan-keputusan-data.md` pada `tugas-7/` (implementasi penuh Create, Read, Update status racikan, dan Delete dengan konfirmasi `AlertDialog`). |

---

## 3. Matriks Kebutuhan ke Implementasi

| ID Kebutuhan | Deskripsi Kebutuhan | Prioritas MoSCoW | Halaman Pemenuh | Operasi Data Terkait |
| :--- | :--- | :---: | :--- | :--- |
| **F-01** | Pelanggan dapat melihat daftar katalog menu minuman dan pastry beserta harga dan status ketersediaan stok. | **Must** | Halaman Utama Katalog (`/` pada Tugas 5 & 6) | **Read** |
| **F-02** | Pelanggan dapat memilih varian suhu (Hot/Ice), tingkat gula, dan jumlah item pesanan. | **Must** | Halaman Detail Menu (`/detail`) & Form Pemesanan (`/form-pesan` & `LayarFormTambahPesanan`) | **Create** |
| **F-03** | Pelanggan dapat mengirimkan pesanan baru beserta identitas pelanggan/nomor meja hingga tercatat dalam daftar antrean aktif. | **Must** | Layar Form Tambah Pesanan (`crud-lokal.dart`) | **Create** |
| **F-04** | Pelanggan dapat memantau status terkini dari pesanan yang sedang diproses (`Menunggu Konfirmasi`, `Sedang Diracik`, `Siap Diambil`). | **Must** | Layar Antrean & Pesanan (`LayarAntreanPesanan`) | **Read** |
| **F-05** | Barista dapat melihat daftar antrean pesanan masuk secara berurutan lengkap dengan detail varian dan jumlah. | **Must** | Layar Antrean & Pesanan (`LayarAntreanPesanan`) | **Read** |
| **F-06** | Barista dapat memperbarui status pesanan dari *Menunggu Konfirmasi* → *Sedang Diracik* → *Siap Diambil* (serta membatalkan/menghapus pesanan yang tidak valid). | **Should** | Layar Antrean & Pesanan (`LayarAntreanPesanan`) | **Update** & **Delete** |
| **F-07** | Pelanggan dapat menyimpan riwayat pesanan secara lokal di perangkat agar tetap dapat diakses saat offline. | **Should** | Layar Antrean & Pesanan (disiapkan untuk integrasi penyimpanan lokal & API lanjutan) | **Read** / Persistensi |

---

## 4. Tangkapan Layar Aplikasi Berjalan

Seluruh tangkapan layar aplikasi berjalan terdokumentasi pada folder masing-masing tugas di repository:

1. **Halaman Utama Katalog & Daftar Antrean Pesanan (`screenshot-daftar.png` di `tugas-7/`):** Menampilkan daftar pesanan pelanggan dengan `Card`, `Chip` status racikan berwarna dari tema `ColorScheme.fromSeed(seedColor: Colors.brown)`, serta penambahan data baru secara reaktif.
   ![Screenshot Daftar Pesanan](../tugas-7/240160222059-Gilang-Nugraha-Priyadi/screenshot-daftar.png)
2. **Halaman Form Pemesanan dengan Validasi & Feedback (`screenshot-feedback.png` di `tugas-6/`):** Menampilkan `Form` bervalidator pada seluruh `TextFormField` serta `SnackBar` konfirmasi saat pesanan valid dikirimkan.
   ![Screenshot Form dan Feedback](../tugas-6/240160222059-Gilang-Nugraha-Priyadi/screenshot-feedback.png)
3. **Dialog Konfirmasi Penghapusan Data (`screenshot-hapus.png` di `tugas-7/`):** Menampilkan popup `AlertDialog` konfirmasi sebelum entitas pesanan dihapus menggunakan `removeWhere` berbasis `id` unik.
   ![Screenshot Dialog Konfirmasi Hapus](../tugas-7/240160222059-Gilang-Nugraha-Priyadi/screenshot-hapus.png)

---

## 5. Kendala dan Solusi Teknis

| No. | Kendala Teknis yang Dihadapi | Cara Mengatasinya |
| :---: | :--- | :--- |
| 1 | **Pergeseran Indeks (*Index Shift*) saat Operasi Update/Delete:** Pada awal implementasi CRUD di Tugas 7, penggunaan indeks `List` secara langsung saat menghapus item berisiko menghapus pesanan yang keliru apabila ada pesanan baru disisipkan di posisi teratas (`insert(0, ...)`). | Mengganti mekanisme pencarian dari berbasis indeks menjadi berbasis **`id` unik** (`ORD-${DateTime.now().millisecondsSinceEpoch}`) menggunakan `indexWhere((item) => item.id == id)` untuk Update dan `removeWhere((item) => item.id == id)` untuk Delete di dalam `setState()`. |
| 2 | **Keamanan Pembacaan `arguments` Antarlayar & Interpolasi String:** Pada Tugas 6, pembacaan `ModalRoute.of(context)?.settings.arguments` berpotensi memicu error jika rute dibuka tanpa argumen, serta terjadi kesalahan interpolasi `$jumlahx` pada string pesan `SnackBar`. | Menerapkan pemeriksaan tipe eksplisit (`args is DataMenuKopi ? args : null`) dengan tampilan pengganti jika data *null*, serta memperbaiki sintaks interpolasi menjadi `${jumlah}x` sehingga lolos pemeriksaan `flutter analyze` dengan 0 *issues*. |

---

## 6. Rencana Pengembangan Milestone M5 (REST API)

Pada tahap **Milestone M5 (Pertemuan 9–10)**, pengelolaan data yang saat ini masih bersifat lokal (*in-memory* pada masing-masing perangkat) akan ditingkatkan dengan integrasi **REST API** agar perangkat pelanggan dan tablet operasional barista terhubung pada satu sumber data pusat:

1. **Data yang Diambil dari REST API (`GET`):** Daftar katalog menu terkini beserta harga dan status ketersediaan stok harian dari server kedai (`GET /api/menus`), serta daftar antrean pesanan aktif yang diperbarui secara berkala (`GET /api/orders`).
2. **Data yang Dikirim & Diperbarui ke REST API (`POST` & `PATCH`/`PUT`):** Pengiriman transaksi pesanan baru pelanggan dari form checkout (`POST /api/orders`) serta pembaruan status progres racikan oleh barista (`PATCH /api/orders/{id}/status`) dengan menerapkan `Future`, `async`/`await`, penguraian JSON ke model `DataPesananKopi`, serta penanganan *loading indicator* (`CircularProgressIndicator`) dan *error handling* saat jaringan terputus.

---

## 7. Refleksi Pembelajaran Tengah Semester

Selama setengah semester pertama (Pertemuan 1–7), saya memahami bahwa membangun aplikasi bergerak yang baik tidak dimulai dari menulis kode widget secara langsung, melainkan dari analisis kebutuhan pengguna dan perancangan *user flow* yang terukur agar setiap layar memiliki tujuan jelas. Pemahaman terhadap arsitektur deklaratif Flutter—khususnya pemisahan antara `StatelessWidget` dan `StatefulWidget`, pengelolaan siklus hidup `TextEditingController` melalui `dispose()`, serta pembaruan UI yang reaktif menggunakan `setState()`—menjadi fondasi krusial dalam menjaga konsistensi data. Tantangan terbesar yang berhasil saya atasi adalah menjaga keterlacakan antara model data, validasi form, dan operasi CRUD agar bebas error saat dijalankan di berbagai target pengujian.

---

## 8. Deklarasi Penggunaan AI

Deklarasi penggunaan AI: Gemini — membantu memeriksa konsistensi struktur dokumen laporan progress UTS dan meninjau ulang pesan error sintaks pada kode project Minggu 1–7; seluruh pengisian jawaban tes konsep, pengujian kode, dan penjelasan teknis dilakukan serta diverifikasi mandiri oleh penulis.