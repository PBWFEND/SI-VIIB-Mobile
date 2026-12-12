# Laporan Project Akhir Individu — Pemrograman Aplikasi Bergerak

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Gilang Nugraha Priyadi |
| **NPM** | 240160222059 |
| **Kelas** | SI-VIIB |
| **Mata Kuliah** | Pemrograman Aplikasi Bergerak (USA-WP2360241) |
| **Versi Aplikasi Final** | `1.0.0` (Milestone M10 — Final Release) |

---

## 1. Judul

**Generasi Coffee Mobile: Aplikasi Pengelolaan Antrean Pesanan, Status Racikan Barista, dan Verifikasi Pembayaran Kedai Kopi Mikro**

---

## 2. Pendahuluan

Project ini ditujukan bagi **kasir, barista, dan pelanggan kedai kopi skala mikro (Generasi Coffee)** yang mengalami **kesulitan dalam mencatat antrean pesanan manual di kertas, memantau status pengerjaan minuman (*menunggu*, *sedang diracik*, *siap diambil*), serta memastikan status verifikasi pembayaran QRIS secara cepat dan akurat**. Aplikasi membantu pengguna untuk **mencatat pesanan baru dengan validasi input, menyaring antrean berdasarkan status racikan, memverifikasi bukti pembayaran, dan memperbarui status pesanan secara real-time antarlayar** melalui fitur **Daftar Antrean Terpusat, Filter Status, Detail Pesanan Responsif, dan Form Pemesanan Bervalidasi**.

---

## 3. Metodologi

### 3.1 Kebutuhan

Berdasarkan observasi proses bisnis operasional kedai kopi mikro (*Generasi Coffee*) pada tahap analisis kebutuhan (Pertemuan 4–5), ditetapkan enam kebutuhan utama berikut:

| ID Kebutuhan | Rumusan Kebutuhan | Prioritas | Sumber Kebutuhan |
| :---: | :--- | :---: | :--- |
| `F-01` | Sistem menampilkan daftar antrean pesanan aktif beserta ringkasan jumlah antrean yang menunggu diracik dan sudah lunas QRIS. | Tinggi | Kasir & Barista |
| `F-02` | Sistem menyediakan penyaringan daftar pesanan berdasarkan status pengerjaan (*Menunggu*, *Sedang Diracik*, *Siap Diambil*). | Tinggi | Barista |
| `F-03` | Sistem memungkinkan pencatatan pesanan baru lengkap dengan validasi nama pelanggan, nomor meja, menu, jumlah cup, dan status bukti bayar. | Tinggi | Kasir / Pelanggan |
| `F-04` | Sistem memungkinkan pembaruan status racikan dan verifikasi pembayaran pada halaman detail yang langsung sinkron ke daftar utama. | Tinggi | Barista |
| `F-05` | Sistem menyediakan konfirmasi penghapusan pesanan agar data tidak terhapus akibat sentuhan tidak sengaja. | Sedang | Kasir & Barista |
| `F-06` | Antarmuka menyesuaikan ukuran layar sempit (`400 px`) maupun lebar (`900 px`) tanpa *overflow* serta menangani keadaan kosong dan gagal koneksi. | Tinggi | Seluruh Pengguna |

### 3.2 Rancangan dan Keputusan Teknis

1. **Satu Sumber Data Terpusat (`PesananRepository`):**
   Untuk memenuhi kebutuhan sinkronisasi antarhalaman (`F-01`, `F-04`), saya memilih memusatkan koleksi `List<PesananCoffee>` pada kelas `PesananRepository` yang mewarisi `ChangeNotifier` dan terhubung ke antarmuka melalui `AnimatedBuilder` karena mencegah duplikasi data dan menjamin setiap perubahan pada halaman detail langsung tercermin di halaman utama tanpa muat ulang manual. Konsekuensinya, seluruh operasi mutasi data harus melalui method resmi repository agar `notifyListeners()` selalu terpanggil.
2. **Model Domain Terketik Kuat (`PesananCoffee` & `enum StatusPesananCoffee`):**
   Untuk memenuhi konsistensi data antarlayar (`F-02`, `F-04`), saya memilih mendefinisikan satu kelas model imutabel `PesananCoffee` (dengan method `copyWith`) dan `enum StatusPesananCoffee` karena menghilangkan kesalahan pengetikan string status (*typo*) dan menyatukan label teks serta ikon status di seluruh halaman. Konsekuensinya, setiap pembuatan pesanan baru memerlukan pengenal unik `id` (`ORD-xxx`) yang dikelola otomatis oleh repository.
3. **Tata Letak Responsif Berbasis `LayoutBuilder` (`maxWidth >= 720`):**
   Untuk memenuhi kenyamanan penggunaan di ponsel maupun layar kasir lebar (`F-06`), saya memilih `LayoutBuilder` dengan titik henti `720 px` karena membaca lebar ruang aktual induk widget secara dinamis dibandingkan bergantung pada jenis perangkat. Konsekuensinya, komponen kolom harus menggunakan `Expanded` dan `SizedBox` terukur agar bebas dari `RenderFlex overflowed`.

### 3.3 Implementasi

Aplikasi diimplementasikan dalam struktur modular pada `final-app/lib/`:
* `models/pesanan_coffee.dart`: Mendefinisikan `enum StatusPesananCoffee` dan kelas model `PesananCoffee`.
* `services/pesanan_repository.dart`: Mengelola koleksi data, generator nomor antrean, operasi CRUD berbasis `id`, simulasi keadaan memuat/gagal, serta ekspor JSON lokal (`eksporJsonLokal()`).
* `main.dart`: Mengimplementasikan tema Material 3 (`ColorScheme.fromSeed(seedColor: Colors.brown)`), `HalamanUtamaAntrean`, `HalamanDetailPesanan` (dengan `AlertDialog` konfirmasi hapus dan tombol verifikasi bukti QRIS), serta `HalamanFormPesanan` dengan validasi `GlobalKey<FormState>`.

---

## 4. Hasil

### 4.1 Pemetaan Kebutuhan ke Implementasi

| ID Kebutuhan | Kebutuhan | Fitur atau Halaman | Status | Bukti |
| :---: | :--- | :--- | :---: | :--- |
| `F-01` | Menampilkan daftar antrean dan ringkasan operasional | `HalamanUtamaAntrean` (`_bangunPanelFilter` & `_bangunAreaDaftar`) | **Selesai** | `TC-01` (`hasil-verifikasi-uas.md`) |
| `F-02` | Filter antrean berdasarkan status pengerjaan | `HalamanUtamaAntrean` (`ChoiceChip` filter status) | **Selesai** | `TC-05` (`hasil-verifikasi-uas.md`) |
| `F-03` | Tambah pesanan baru dengan validasi input dan bukti QRIS | `HalamanFormPesanan` (`_formKey` & `SwitchListTile`) | **Selesai** | `TC-02`, `TC-03` (`hasil-verifikasi-uas.md`) |
| `F-04` | Pembaruan status racikan & verifikasi QRIS real-time | `HalamanDetailPesanan` (`_bangunKartuAksi`) & `PesananRepository` | **Selesai** | `TC-04` (`hasil-verifikasi-uas.md`) |
| `F-05` | Konfirmasi dialog sebelum menghapus pesanan | `HalamanDetailPesanan` (`_konfirmasiHapus` dengan `AlertDialog`) | **Selesai** | `TC-04` (`hasil-verifikasi-uas.md`) |
| `F-06` | Tata letak responsif 1 & 2 kolom serta penanganan keadaan kosong/gagal | `LayoutBuilder` (`maxWidth >= 720`) & `_bangunAreaDaftar()` | **Selesai** | `TC-06` (`hasil-verifikasi-uas.md`) |

### 4.2 Implementasi Fitur

Seluruh fitur utama dari `F-01` hingga `F-06` telah terintegrasi ke dalam satu alur pengguna yang utuh. Kasir dapat memantau ringkasan operasional pada panel filter, menambahkan pesanan baru melalui tombol melayang **+ Pesanan Baru** dengan validasi otomatis, memverifikasi bukti pembayaran QRIS, dan membuka detail pesanan untuk memperbarui status racikan dari *Menunggu* hingga *Siap Diambil* dengan sinkronisasi otomatis ke halaman daftar.

### 4.3 Hasil Pengujian

| ID Test | Skenario | Hasil yang Diharapkan | Hasil Aktual | Status | Bukti |
| :---: | :--- | :--- | :--- | :---: | :--- |
| `TC-01` | Membuka halaman utama dan memuat daftar awal (`ORD-101`, `ORD-102`) | Ringkasan operasional dan 2 kartu pesanan awal tampil tanpa error | Ringkasan operasional (`Total antrean: 2`) dan 2 kartu pesanan tampil sempurna | **Lulus** | `hasil-verifikasi-uas.md` |
| `TC-02` | Menambah pesanan baru (`Gilang Nugraha`, `Meja 08`, `3` cup) | Pesanan baru `ORD-103` langsung muncul di posisi teratas daftar utama | `ORD-103 • Gilang Nugraha` langsung muncul dan `SnackBar` konfirmasi tampil | **Lulus** | `hasil-verifikasi-uas.md` |
| `TC-03` | Mengirim form dengan field wajib kosong | Form menolak pengiriman dan menampilkan pesan error validasi | Pesan *"Nama pelanggan wajib diisi."* dan *"Nomor meja wajib diisi."* tampil | **Lulus** | `hasil-verifikasi-uas.md` |
| `TC-04` | Mengubah status `ORD-101` menjadi *Siap Diambil* di detail lalu kembali | Status pada halaman detail dan daftar utama langsung berubah menjadi *Siap Diambil* | Status pada detail dan daftar utama langsung sinkron tanpa muat ulang | **Lulus** | `hasil-verifikasi-uas.md` |
| `TC-05` | Menyaring daftar dengan chip filter dan menguji keadaan gagal koneksi | Filter menyaring daftar tanpa mengubah data asli; simulasi gagal memunculkan tombol **Coba Lagi** | Penyaringan berjalan akurat dan tombol **Coba Lagi** memulihkan daftar | **Lulus** | `hasil-verifikasi-uas.md` |
| `TC-06` | Menguji tata letak responsif pada lebar layar `400 px` dan `900 px` | `400 px` tampil 1 kolom, `900 px` tampil 2 kolom tanpa `RenderFlex overflowed` | Tidak terjadi exception overflow pada lebar `400 px` maupun `900 px` | **Lulus** | `hasil-verifikasi-uas.md` |
| `TC-07` | Pemasangan dan pengujian build rilis pada perangkat fisik Android multi-rasio | Aplikasi berjalan lancar pada perangkat fisik Android | Belum diuji pada perangkat fisik (pengujian dilakukan pada Web Chrome & `flutter_test`) | **Belum diuji** | `hasil-verifikasi-uas.md` |

---

## 5. Pembahasan

Pada `TC-01` hingga `TC-06`, hasil aktual **sesuai** dengan hasil yang diharapkan karena pemisahan lapisan model (`PesananCoffee`), repository terpusat (`PesananRepository`), dan tata letak responsif `LayoutBuilder` berjalan konsisten serta lulus pemeriksaan statis `flutter analyze` (`No issues found!`) maupun 4 skenario otomatis `flutter test`. Tindak lanjut yang telah diterapkan dari evaluasi Pertemuan 15 pada versi final `1.0.0` meliputi penambahan dialog konfirmasi (`AlertDialog`) sebelum menghapus pesanan, integrasi status verifikasi pembayaran QRIS pada detail dan form pesanan, serta penyediaan fungsi serialisasi JSON lokal (`eksporJsonLokal()`). Adapun pada `TC-07`, pengujian perangkat fisik belum dilakukan karena keterbatasan perangkat uji sehingga dijadwalkan pada tahap pengembangan pasca-perkuliahan.

---

## 6. Kesimpulan

* **Ketercapaian CPMK-5:** Seluruh capaian pembelajaran mata kuliah (`CPMK-5`) telah terpenuhi melalui pengumpulan aplikasi final `Generasi Coffee Mobile v1.0.0` yang terintegrasi penuh, terdokumentasi dalam `README.md` dan `laporan-project.md`, serta terverifikasi bebas error melalui `flutter analyze` dan `flutter test`.
* **Batasan:** Penyimpanan data antrean saat ini masih berada pada memori sesi aplikasi dengan metode ekspor JSON lokal dan belum terhubung ke server basis data cloud multi-cabang, serta pengujian baru mencakup target Web Chrome dan simulasi layar `400 px`–`900 px`.
* **Refleksi dan Kontribusi Individu:** Kontribusi saya mencakup seluruh perancangan alur bisnis Generasi Coffee, implementasi kode sumber modular (`models`, `services`, `main.dart`, dan `widget_test.dart`), serta penyusunan dokumentasi dan bukti pengujian dari Pertemuan 1 hingga Pertemuan 16. Dari hasil pengujian, saya mengetahui bahwa penerapan satu sumber data terpusat (`Single Source of Truth`) dan `LayoutBuilder` sangat krusial untuk mencegah inkonsistensi status dan *overflow* antarmuka. Pengembangan berikutnya yang perlu diprioritaskan adalah integrasi persistensi REST API backend produksi serta pengujian langsung pada perangkat fisik Android dan iOS karena dibutuhkan untuk operasional kedai multi-kasir secara nyata.