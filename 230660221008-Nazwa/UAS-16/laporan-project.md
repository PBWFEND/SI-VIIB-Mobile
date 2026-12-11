# Laporan Project Akhir Individu — UAS

## 1. Judul

**TitipBeli: Aplikasi Sistem Informasi Jastip dan Rekap Pre-Order**

---

## 2. Pendahuluan

Project ini ditujukan bagi pelaku usaha jasa titip (*jastip*) dan pengelola *pre-order* di lingkungan mahasiswa yang mengalami kesulitan dalam merekap pesanan pelanggan, menghitung total modal belanja yang harus disiapkan, memantau selisih keuntungan bersih, serta melacak status pembayaran dan status pembelian barang yang sebelumnya hanya dicatat melalui pesan obrolan terpisah. Aplikasi **TitipBeli** membantu pengguna untuk mengelola seluruh siklus pencatatan pre-order secara terstruktur melalui fitur ringkasan rekap modal dan laba otomatis, pencarian serta penyaringan status barang, formulir pencatatan pesanan dengan validasi harga, pembaruan status pembayaran dan barang, serta tata letak adaptif untuk layar ponsel maupun desktop.

> **Keterangan Perubahan Domain Project:** Atas persetujuan dosen pengampu mata kuliah, domain aplikasi pada pengumpulan project akhir (`UAS-16/`) diubah dari purwarupa sebelumnya (*RuangAdu* — Pengaduan Fasilitas Kampus) menjadi **TitipBeli (Sistem Informasi Jastip & Rekap Pre-Order)**. Perubahan ini dilakukan karena terdapat kesamaan domain dengan mahasiswa lain serta untuk menyederhanakan alur interaksi tanpa ketergantungan perangkat keras kamera sehingga seluruh fitur dapat diuji secara penuh dan deterministik.

---

## 3. Metodologi

### 3.1 Kebutuhan

Kebutuhan aplikasi dirumuskan berdasarkan alur operasional bisnis jasa titip dan pre-order harian:

| ID | Rumusan Kebutuhan | Jenis | Prioritas | Sumber Kebutuhan |
|:---|:------------------|:------|:---------:|:-----------------|
| `F-01` | Pengguna dapat melihat ringkasan rekapitulasi pesanan meliputi jumlah pesanan, total modal belanja, estimasi laba bersih, dan distribusi status barang. | Fungsional | Tinggi | Alur rekapitulasi operasional jastip |
| `F-02` | Pengguna dapat melihat daftar seluruh pesanan jastip dan menyaringnya berdasarkan status barang maupun kata kunci pencarian. | Fungsional | Tinggi | Alur pengecekan daftar belanja |
| `F-03` | Pengguna dapat mencatat pesanan jastip baru dengan validasi masukan serta kalkulasi otomatis modal, tagihan, dan laba. | Fungsional | Tinggi | Alur penerimaan order pelanggan |
| `F-04` | Pengguna dapat melihat rincian lengkap satu pesanan berdasarkan kode pesanan unik (`JST-...`). | Fungsional | Tinggi | Alur verifikasi detail order |
| `F-05` | Pengguna dapat memperbarui status pembayaran (`Belum Bayar`, `DP 50%`, `Lunas`) dan status barang (`Belum Dibeli`, `Sudah Dibeli`, `Diserahkan`). | Fungsional | Tinggi | Alur tindak lanjut pembelian & serah terima |
| `F-06` | Pengguna dapat menghapus pesanan yang dibatalkan melalui konfirmasi dialog agar tidak terhapus secara tidak sengaja. | Fungsional | Sedang | Pengendalian integritas data |
| `NF-01` | Antarmuka menyesuaikan ukuran layar secara otomatis (1 kolom pada layar sempit dan 2 kolom pada layar lebar) tanpa overflow. | Non-Fungsional | Tinggi | Standar UI/UX responsif Pertemuan 14 |
| `NF-02` | Aplikasi menampilkan keadaan memuat, keadaan kosong, dan keadaan gagal memuat data beserta tombol pemulihan. | Non-Fungsional | Sedang | Standar keandalan antarmuka |

### 3.2 Rancangan dan Keputusan Teknis

1. **Pemisahan Lapisan Model, Validator, Repository, dan Antarmuka**
   - Untuk memenuhi kebutuhan pemeliharaan kode dan pengujian otomatis (`F-01`–`F-06`), saya memilih memisahkan kode ke dalam empat modul utama (`pesanan_jastip.dart`, `jastip_validator.dart`, `jastip_repository.dart`, dan `main.dart`) karena pemisahan tanggung jawab mencegah penumpukan logika perhitungan di dalam widget UI. Konsekuensinya, struktur folder menjadi lebih rapi dan `JastipRepository` dapat diinjeksikan langsung pada saat menjalankan `flutter test`.
2. **Perhitungan Finansial Berbasis Properti Terhitung (*Computed Getters*) pada Model**
   - Untuk memenuhi kebutuhan akurasi total modal, tagihan, dan estimasi laba (`F-01`, `F-03`), saya memilih menempatkan rumus `totalModal`, `totalJual`, dan `estimasiLaba` langsung pada kelas `PesananJastip` karena nilai tersebut selalu diturunkan dari `jumlah`, `hargaModalSatuan`, dan `hargaJualSatuan`. Konsekuensinya, tidak terjadi ketidaksinkronan angka antara pratinjau formulir, kartu daftar, detail pesanan, dan ringkasan rekap atas.
3. **Tata Letak Adaptif dengan `LayoutBuilder` pada Breakpoint `720 px`**
   - Untuk memenuhi kebutuhan tampilan bebas *overflow* di layar ponsel maupun peramban desktop (`NF-01`), saya memilih menggunakan `LayoutBuilder` dengan titik henti `constraints.maxWidth >= 720` karena keputusan tata letak didasarkan pada ruang lebar aktual yang tersedia. Konsekuensinya, komponen `PanelDetailPesanan` dapat dipakai ulang baik sebagai halaman penuh di layar sempit maupun panel kanan berdampingan di layar lebar.
4. **Penyimpanan Data Sesi di Memori Lokal (`JastipRepository`)**
   - Untuk memenuhi kebutuhan kelancaran demonstrasi dan pengujian lintas lingkungan tanpa ketergantungan server eksternal, saya memilih mengimplementasikan penyimpanan data di memori dengan 4 data sampel awal. Konsekuensinya, aplikasi dapat langsung dijalankan secara mandiri tanpa konfigurasi backend, namun data perubahan akan kembali ke kondisi awal ketika aplikasi ditutup atau dimuat ulang penuh.

### 3.3 Implementasi

Aplikasi diimplementasikan menggunakan Flutter dan Material 3 (`ColorScheme.fromSeed(seedColor: Colors.indigo)`) dengan susunan berkas pada `final-app/`:
* `lib/models/pesanan_jastip.dart`: Mendefinisikan `enum StatusBarang`, `enum StatusBayar`, serta kelas model `PesananJastip` lengkap dengan metode `copyWith()` dan perhitungan finansial.
* `lib/validators/jastip_validator.dart`: Menyediakan fungsi validasi statis untuk nama pemesan, kontak, nama barang, rentang jumlah (`1–100`), harga modal minimal, dan pemeriksaan agar harga jual tidak lebih rendah dari harga modal.
* `lib/services/jastip_repository.dart`: Mengelola daftar pesanan terpusat, penambahan kode otomatis (`JST-105` dst.), pembaruan status, penghapusan item, serta simulasi keadaan gagal memuat (`simulasiGagalMuat`).
* `lib/main.dart`: Mengimplementasikan `HalamanUtamaTitipBeli`, `PanelDetailPesanan`, `HalamanDetailPesanan`, dan `HalamanFormPesanan` dengan target sentuh tombol minimal `48 px` serta label aksesibilitas `tooltip`.

---

## 4. Hasil

### Pemetaan Kebutuhan ke Implementasi

| ID kebutuhan | Kebutuhan | Fitur atau halaman | Status | Bukti |
|:-------------|:----------|:------------------|:-------|:------|
| `F-01` | Menampilkan ringkasan rekap modal belanja, estimasi laba bersih, dan jumlah status barang | Kartu ringkasan rekap pada `HalamanUtamaTitipBeli` (`lib/main.dart`) | Selesai | `TC-01` (`bukti-pengujian/01-halaman-utama.png`) |
| `F-02` | Menampilkan daftar pesanan dan menyaring berdasarkan status barang atau kata kunci pencarian | Kolom pencarian `TextField` dan `ChoiceChip` filter status pada `HalamanUtamaTitipBeli` | Selesai | `TC-02` (`bukti-pengujian/02-filter-pencarian.png`) |
| `F-03` | Mencatat pesanan jastip baru dengan validasi form dan pratinjau kalkulasi harga otomatis | `HalamanFormPesanan` (`lib/main.dart`) & `JastipValidator` | Selesai | `TC-03`, `TC-04` (`bukti-pengujian/03-form-validasi.png`) |
| `F-04` | Menampilkan rincian lengkap satu pesanan berdasarkan `id` unik | `HalamanDetailPesanan` & `PanelDetailPesanan` (`lib/main.dart`) | Selesai | `TC-05`, `TC-06` (`bukti-pengujian/04-detail-status.png`) |
| `F-05` | Memperbarui status pembayaran dan status pembelian barang secara langsung | Tombol pembaruan `StatusBayar` dan `StatusBarang` pada `PanelDetailPesanan` | Selesai | `TC-05` (`bukti-pengujian/04-detail-status.png`) |
| `F-06` | Menghapus pesanan dengan dialog konfirmasi `AlertDialog` | Tombol ikon hapus dan `AlertDialog` pada `HalamanUtamaTitipBeli._hapusPesanan` | Selesai | `TC-05` (`bukti-pengujian/04-detail-status.png`) |
| `NF-01` | Tata letak adaptif 1 kolom (`< 720 px`) dan 2 kolom (`>= 720 px`) tanpa overflow | `LayoutBuilder` pada `HalamanUtamaTitipBeli` (`lib/main.dart`) | Selesai | `TC-06` (`bukti-pengujian/05-responsif-dua-kolom.png`) |
| `NF-02` | Menangani keadaan memuat, kosong, dan gagal memuat dengan tombol pemulihan | `_bangunKeadaanMemuat`, `_bangunKeadaanGagal`, dan kartu kosong pada `lib/main.dart` | Selesai | `TC-05` pada `test/titip_beli_test.dart` |

### Implementasi Fitur

Seluruh kebutuhan fungsional (`F-01` hingga `F-06`) telah terintegrasi ke dalam satu alur kerja:
1. Ketika pengguna membuka **TitipBeli**, `HalamanUtamaTitipBeli` memuat data dari `JastipRepository` dan menampilkan ringkasan total modal serta estimasi laba bersih (`F-01`).
2. Pengguna dapat memfilter daftar pesanan menggunakan `ChoiceChip` (`Semua`, `Belum Dibeli`, `Sudah Dibeli`, `Diserahkan`) maupun mencari nama pemesan/barang (`F-02`).
3. Melalui tombol **Catat Pesanan Jastip Baru**, pengguna mengisi formulir di `HalamanFormPesanan` yang langsung menghitung pratinjau total modal, tagihan, dan laba saat angka diketik, serta memvalidasi masukan lewat `JastipValidator` sebelum menyimpannya ke `JastipRepository` (`F-03`).
4. Rincian pesanan dapat dibuka melalui `id` unik (`F-04`) untuk memperbarui status pembayaran atau status barang (`F-05`), maupun dihapus setelah konfirmasi dialog (`F-06`), dengan perubahan yang langsung tercermin pada rekapitulasi utama.

### Hasil Pengujian

| ID test | Skenario | Hasil yang diharapkan | Hasil aktual | Status | Bukti |
|:--------|:---------|:---------------------|:-------------|:------:|:------|
| `TC-01` | Membuka aplikasi dan memeriksa ringkasan rekap modal, estimasi laba, serta 4 pesanan awal | Aplikasi tampil tanpa error dengan ringkasan 4 pesanan, perhitungan modal/laba benar, dan daftar kartu rapi | Ringkasan `4 Pesanan`, modal, estimasi laba, dan 4 kartu pesanan tampil sesuai perhitungan | Lulus | `bukti-pengujian/01-halaman-utama.png` |
| `TC-02` | Menyaring daftar menggunakan chip status `Diserahkan` lalu mencari kata kunci `Nadia` | Daftar hanya menampilkan item sesuai status/kata kunci terpilih; tombol reset muncul jika kosong | Penyaringan chip dan pencarian kata kunci menampilkan hasil yang sesuai secara instan | Lulus | `bukti-pengujian/02-filter-pencarian.png` |
| `TC-03` | Menambah pesanan baru valid (`Aulia Rahma`, `Brownies Panggang Almond`, qty `2`, modal `50000`, jual `60000`) | Pesanan tersimpan sebagai `JST-105`, jumlah menjadi `5 Pesanan`, dan rekap modal/laba bertambah | Pesanan `JST-105` muncul di daftar, ringkasan menjadi `5 Pesanan`, dan `SnackBar` konfirmasi tampil | Lulus | `bukti-pengujian/03-form-validasi.png` |
| `TC-04` | Mengirim form dengan kolom wajib kosong dan harga jual (`40000`) lebih rendah dari modal (`50000`) | Pengiriman ditahan dan pesan error validasi tampil di bawah kolom terkait | Muncul pesan `Nama pemesan wajib diisi.` dan `Harga jual tidak boleh lebih rendah dari harga modal.` | Lulus | `bukti-pengujian/03-form-validasi.png` |
| `TC-05` | Mengubah status barang menjadi `Sudah Dibeli`, menguji keadaan kosong/gagal, dan menghapus pesanan via dialog | Status berubah dan tercermin di daftar; keadaan kosong/gagal menampilkan tombol pemulihan; dialog hapus menghapus item | Seluruh perubahan status, keadaan kosong/gagal (`Coba Lagi`), dan penghapusan terkonfirmasi berjalan lancar | Lulus | `bukti-pengujian/04-detail-status.png` |
| `TC-06` | Menguji responsivitas jendela pada lebar sempit `400 px` dan lebar desktop `900 px` | Lebar `400 px` menampilkan 1 kolom vertikal; lebar `900 px` menampilkan 2 kolom (daftar + detail) tanpa overflow | Tata letak berpindah mulus pada titik `720 px` tanpa peringatan `RenderFlex overflowed` | Lulus | `bukti-pengujian/05-responsif-dua-kolom.png` |
| `TC-07` | Menjalankan aplikasi dan pengujian kamera/notifikasi pada perangkat fisik Android | Aplikasi berjalan pada emulator/perangkat fisik Android | Belum dijalankan karena lingkungan pengujian menggunakan target Web Chrome dan `flutter test` | Belum diuji | Dicatat pada Bagian Batasan |

---

## 5. Pembahasan

* Pada `TC-01` hingga `TC-06`, hasil aktual **sesuai** dengan hasil yang diharapkan karena pemisahan logika perhitungan pada model `PesananJastip`, validasi terpusat pada `JastipValidator`, dan penggunaan `LayoutBuilder` menjaga konsistensi data serta tata letak pada berbagai ukuran layar. Pemeriksaan statis menggunakan `flutter analyze` juga menghasilkan `No issues found!` dan seluruh 6 skenario otomatis pada `test/titip_beli_test.dart` lulus (`All tests passed!`).
* Pada `TC-07`, pengujian pada perangkat fisik atau emulator Android **belum dijalankan** karena lingkungan pengujian difokuskan pada target Web (Google Chrome) dan pengujian widget/integrasi otomatis. Tindak lanjutnya adalah menambahkan pengujian pada emulator/perangkat Android serta menghubungkan `JastipRepository` ke penyimpanan lokal persisten atau REST API pada pengembangan tahap berikutnya.

---

## 6. Kesimpulan

* **Ketercapaian CPMK-5:** Project akhir **TitipBeli** memenuhi CPMK-5 dengan menghasilkan aplikasi mobile yang fungsional untuk kebutuhan pengelolaan jastip dan rekap pre-order, dilengkapi arsitektur kode modular (`models`, `validators`, `services`), pengujian otomatis (`flutter test`), analisis statis bersih (`flutter analyze`), serta dokumentasi pemetaan kebutuhan yang dapat dipertanggungjawabkan melalui repository kelas.
* **Batasan:** Penyimpanan data masih bersifat sementara di memori aplikasi (*in-memory*), belum terhubung ke server REST API produksi, dan pengujian langsung pada perangkat fisik Android belum dijalankan.
* **Refleksi dan Kontribusi Individu:**
  Kontribusi saya mencakup perancangan ulang domain aplikasi **TitipBeli**, penyusunan model data dan logika kalkulasi modal-laba, implementasi validasi formulir dan tata letak responsif `LayoutBuilder`, penulisan pengujian otomatis `flutter test`, serta penyusunan laporan akhir dan dokumentasi pengujian. Dari hasil pengujian, saya mengetahui bahwa memusatkan aturan validasi harga dan perhitungan finansial pada lapisan model dan validator mencegah ketidakkonsistenan data antarhalaman. Pengembangan berikutnya yang perlu diprioritaskan adalah integrasi penyimpanan lokal persisten (`shared_preferences` atau SQLite) dan REST API agar rekap pesanan pelanggan tetap tersimpan permanen lintas sesi.

---

### Deklarasi Penggunaan AI

```text
Deklarasi penggunaan AI: Gemini — membantu merancang struktur kode Flutter untuk domain TitipBeli, menyusun skenario widget test, dan merapikan format laporan akhir; seluruh kode dijalankan, diuji, dan diverifikasi secara mandiri oleh penulis.