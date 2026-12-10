# Laporan Project Akhir Individu (UAS) — Kantin Kampus Digital

* **Nama:** Reina Anatasya Kusumah Putri
* **NIM:** 230660221103
* **Kelas:** SI-VIIB
* **Mata Kuliah:** Pemrograman Aplikasi Bergerak (CPMK-5)
* **Versi Aplikasi Final:** `1.0.0` (Final Release)

---

## 1. Judul

**Kantin Kampus Digital: Aplikasi Manajemen Pemesanan, Pemantauan Antrean, dan Validasi Pesanan Kantin Kampus**

---

## 2. Pendahuluan

Project ini ditujukan bagi mahasiswa dan pengelola stan kantin kampus yang mengalami penumpukan antrean pemesanan saat jam istirahat kuliah serta ketidakkonsistenan pencatatan status pesanan antara pemesan dan penjual. Aplikasi membantu pengguna untuk membuat pesanan secara tervalidasi, memantau antrean berdasarkan nomor meja dan status proses, menyaring pesanan per kategori status, serta memperbarui status pesanan secara terpusat melalui antarmuka mobile dan web yang responsif[cite: 29].

---

## 3. Metodologi

### 3.1 Kebutuhan

Kebutuhan utama aplikasi dirumuskan berdasarkan studi kasus proses bisnis pemesanan kantin kampus dari Pertemuan 4 hingga Pertemuan 15:

| ID | Rumusan Kebutuhan Utama | Prioritas | Sumber Kebutuhan |
| :--- | :--- | :---: | :--- |
| `F-01` | Pengguna dapat melihat daftar seluruh antrean pesanan beserta nomor meja, menu, jumlah porsi, dan statusnya. | Tinggi | Analisis proses bisnis & wireframe (Pertemuan 4–5) |
| `F-02` | Pengguna dapat menambahkan pesanan baru melalui formulir dengan validasi input wajib, rentang angka, dan sanitasi teks. | Tinggi | Manajemen state form & validasi keamanan (Pertemuan 6, 12) |
| `F-03` | Pengguna dapat melihat rincian pesanan berdasarkan ID unik dan memperbarui status proses (`Menunggu`, `Sedang Dimasak`, `Siap Diambil`, `Dibatalkan`). | Tinggi | Integrasi model bersama & tindak lanjut Pertemuan 14–15 |
| `F-04` | Pengguna dapat menyaring daftar pesanan berdasarkan status tanpa mengubah atau menghapus data sumber. | Sedang | Penyaringan informasi & keadaan kosong (Pertemuan 7, 14) |
| `F-05` | Antarmuka menyesuaikan ukuran layar sempit (`400px`) maupun lebar (`900px`) serta menangani keadaan kosong dan gagal koneksi. | Sedang | Tata letak responsif `LayoutBuilder` & aksesibilitas (Pertemuan 14) |

### 3.2 Rancangan dan Keputusan Teknis

1. **Penyatuan Kontrak Data Menggunakan Satu Model `PesananKantin` dan Enum `StatusPesanan`:**
   Untuk memenuhi konsistensi data antarhalaman (`F-01` s.d. `F-04`), saya memilih menggunakan satu model *immutable* `PesananKantin` dengan kunci unik `id` dan `enum StatusPesanan` daripada teks bebas (`String`), karena mencegah kesalahan ketik status serta menjamin perubahan pada halaman detail langsung tercermin pada daftar. Konsekuensinya, setiap perubahan status dibuat melalui salinan objek baru menggunakan method `salinDengan()`[cite: 29].
2. **Tata Letak Responsif Berbasis `LayoutBuilder` (Titik Henti `720px`):**
   Untuk memenuhi kenyamanan akses di perangkat ponsel maupun layar peramban desktop (`F-05`), saya memilih `LayoutBuilder` dengan breakpoint `constraints.maxWidth >= 720` daripada memeriksa jenis perangkat, karena mampu menyesuaikan tata letak secara dinamis antara 1 kolom (navigasi detail terpisah) dan 2 kolom berdampingan (daftar + panel detail). Konsekuensinya, pengelolaan tampilan menyediakan dua jalur pembukaan detail sesuai lebar induk[cite: 29].
3. **Validasi Berlapis & Pencegahan *Double-Submit*:**
   Untuk memenuhi keandalan transaksi (`F-02`), saya memilih menerapkan validasi input (`trim()`, rentang angka `1..50` dan `1..99`, penolakan tag HTML `<` `>`) disertai flag `_sedangMenyimpan` dan dialog konfirmasi saat pembatalan pesanan, karena mencegah data kosong maupun duplikasi transaksi akibat ketukan ganda. Konsekuensinya, aplikasi harus memastikan state `_sedangMenyimpan` selalu direset setelah proses selesai[cite: 29].

### 3.3 Implementasi

Seluruh rancangan diimplementasikan ke dalam struktur proyek Flutter bersih (`UAS-16/final-app/`) yang terdiri atas:
* `lib/models/pesanan_kantin.dart`: Kontrak model `PesananKantin` dan `enum StatusPesanan`.
* `lib/main.dart`: Halaman utama terintegrasi (`HalamanUtamaKantin`), panel detail pesanan dengan konfirmasi pembatalan, baris `FilterChip`, penanganan keadaan kosong dan gagal koneksi, serta halaman formulir `HalamanFormPesanan`.
* `test/widget_test.dart`: Pengujian otomatis berbasis `flutter_test` untuk memverifikasi daftar awal, validasi form kosong, penambahan pesanan baru, penyaringan status, dan keadaan kosong.

---

## 4. Hasil

### Pemetaan Kebutuhan ke Implementasi

| ID Kebutuhan | Kebutuhan | Fitur atau Halaman | Status | Bukti |
| :--- | :--- | :--- | :---: | :--- |
| `F-01` | Menampilkan daftar antrean pesanan kantin secara terstruktur | `HalamanUtamaKantin` (`_bangunDaftarPesanan` pada `lib/main.dart`) | **Selesai** | `TC-01`, `bukti-pengujian/screenshot-900px.png` |
| `F-02` | Menambah pesanan baru dengan validasi input berlapis & anti duplikasi | `HalamanFormPesanan` (`lib/main.dart`) | **Selesai** | `TC-02`, `TC-03`, `test/widget_test.dart` |
| `F-03` | Melihat detail pesanan berbasis `id` dan mengubah status termasuk pembatalan berkonfirmasi | `_bangunPanelDetail` & `_ubahStatusDenganKonfirmasi` (`lib/main.dart`) | **Selesai** | `TC-04`, `TC-05` |
| `F-04` | Menyaring daftar pesanan per kategori status tanpa merusak data asli | `_bangunBarisFilter` & getter `_daftarTersaring` (`lib/main.dart`) | **Selesai** | `TC-06`, `test/widget_test.dart` |
| `F-05` | Tata letak responsif (`400px` & `900px`) serta penanganan keadaan kosong dan gagal koneksi | `LayoutBuilder` & `_bangunKeadaanGagal` (`lib/main.dart`) | **Selesai** | `TC-07`, `TC-08`, `bukti-pengujian/screenshot-400px.png` |

### Implementasi Fitur

Seluruh fitur utama telah terintegrasi dalam satu alur kerja utuh dari awal hingga akhir: pengguna membuka daftar antrean awal (`KTN-001` s.d. `KTN-003`), dapat menyaring pesanan menggunakan `FilterChip`, mengetuk kartu pesanan untuk melihat rincian dan memperbarui status (termasuk fitur baru `Dibatalkan` dengan dialog konfirmasi hasil tindak lanjut Pertemuan 15), serta menekan tombol **Buat Pesanan** untuk menambahkan transaksi tervalidasi yang langsung muncul di daftar utama.

### Hasil Pengujian

| ID Test | Skenario | Hasil yang Diharapkan | Hasil Aktual | Status | Bukti |
| :--- | :--- | :--- | :--- | :---: | :--- |
| `TC-01` | Membuka aplikasi dan memuat daftar pesanan awal | Tampil 3 pesanan awal dengan nomor meja, menu, pemesan, dan status. | Ketiga kartu pesanan awal tampil rapi dengan warna tema Material 3. | **Lulus** | `screenshot-900px.png`, `widget_test.dart` |
| `TC-02` | Mengirim form pesanan dalam keadaan kosong | Form menolak pengiriman dan menampilkan pesan wajib isi di bawah kolom. | Pesan *"Nama pemesan wajib diisi."* tampil dan data tidak ditambahkan. | **Lulus** | `widget_test.dart` |
| `TC-03` | Menambah pesanan valid (`Reina Anatasya`, `Mie Ayam Bakso`, porsi `2`, meja `9`) | Form tertutup dan pesanan `KTN-004` langsung muncul di urutan teratas daftar. | `KTN-004` langsung tampil di daftar utama (`Semua (4)`) dengan status **Menunggu**. | **Lulus** | `widget_test.dart`, `log-verifikasi-final.txt` |
| `TC-04` | Mengubah status pesanan menjadi `Siap Diambil` pada panel detail | Status pada detail dan kartu daftar langsung berubah menjadi **Siap Diambil**. | Kedua tampilan langsung sinkron menampilkan status **Siap Diambil**. | **Lulus** | `screenshot-900px.png` |
| `TC-05` | Memilih status `Dibatalkan` pada panel detail (Tindak lanjut Pertemuan 15) | Muncul dialog konfirmasi pembatalan; setelah dikonfirmasi, status berubah menjadi **Dibatalkan**. | Dialog konfirmasi tampil dan status berubah menjadi **Dibatalkan** setelah konfirmasi. | **Lulus** | `lib/main.dart` |
| `TC-06` | Menyaring daftar dengan chip `Dibatalkan` saat belum ada data | Menampilkan pesan keadaan kosong *"Belum ada pesanan pada kategori ini."* dan tombol reset. | Tampilan keadaan kosong tampil jelas dan tombol **Tampilkan Semua** memulihkan daftar. | **Lulus** | `widget_test.dart` |
| `TC-07` | Menguji tata letak pada lebar `400px` dan `900px` | `400px` tampil 1 kolom tanpa overflow; `900px` tampil 2 kolom berdampingan. | Tidak ditemukan `RenderFlex overflow` pada kedua ukuran jendela. | **Lulus** | `screenshot-400px.png`, `screenshot-900px.png` |
| `TC-08` | Simulasi keadaan gagal koneksi melalui tombol di `AppBar` | Muncul layar error ramah pengguna dan tombol **Coba Lagi** memulihkan aplikasi. | Ikon gangguan jaringan tampil dan tombol **Coba Lagi** mengembalikan daftar normal. | **Lulus** | `lib/main.dart` |
| `TC-09` | Pemasangan & pengujian APK pada perangkat fisik Android | APK terpasang dan berjalan pada perangkat Android. | Belum dijalankan pada perangkat fisik Android karena pengujian difokuskan pada target Web Chrome dan `flutter_test`. | **Belum Diuji** | `log-verifikasi-final.txt` |

---

## 5. Pembahasan

* Pada `TC-01` sampai `TC-08`, hasil aktual **sesuai** dengan hasil yang diharapkan karena penyatuan satu model `PesananKantin`, penggunaan `LayoutBuilder` pada titik henti `720px`, dan pemisahan kondisi kosong vs gagal berjalan konsisten tanpa error analisis (`flutter analyze: No issues found!`) maupun kegagalan test (`flutter test: All tests passed!`). Tindak lanjut dari Pertemuan 15 berupa penambahan status `Dibatalkan` dengan dialog konfirmasi juga telah diterapkan ke dalam kode final `v1.0.0`[cite: 29].
* Pada `TC-09`, pengujian langsung pada perangkat fisik Android **belum dijalankan** karena lingkungan verifikasi utama menggunakan Flutter Web (`Chrome`) dan simulasi `flutter_test`. Tindak lanjutnya pada pengembangan pasca-perkuliahan adalah menyiapkan perangkat fisik/emulator Android untuk pengujian APK serta menghubungkan penyimpanan data ke REST API backend persisten[cite: 29].

---

## 6. Kesimpulan

* **Ketercapaian CPMK-5:** Project **Kantin Kampus Digital v1.0.0** telah berhasil memfinalisasi seluruh kebutuhan fungsional utama (`F-01` s.d. `F-05`) ke dalam satu aplikasi Flutter terintegrasi yang bebas dari error analisis, dilengkapi widget test otomatis (`flutter test`), dokumentasi penggunaan, pemetaan kebutuhan, serta bukti pengujian yang dapat dipertanggungjawabkan[cite: 27, 29].
* **Batasan:** Penyimpanan data transaksi pada rilis `1.0.0` beroperasi pada state memori sesi aplikasi (belum terhubung ke basis data backend multi-pengguna persisten) dan pengujian langsung pada perangkat fisik Android (`TC-09`) belum dijalankan[cite: 29].
* **Refleksi dan Kontribusi Individu:** Kontribusi saya mencakup perancangan analisis kebutuhan proses bisnis kantin kampus, penyatuan model data `PesananKantin` dan `StatusPesanan`, implementasi seluruh halaman antarmuka responsif dan validasi form, penyusunan widget test otomatis, serta pendokumentasian laporan akhir. Dari hasil pengujian, saya mengetahui bahwa konsistensi satu sumber data dan pemisahan keadaan antarmuka sangat menentukan keandalan aplikasi saat diuji pada berbagai ukuran layar. Pengembangan berikutnya yang perlu diprioritaskan adalah integrasi penyimpanan backend persisten dan autentikasi `flutter_secure_storage` agar riwayat pesanan tersimpan lintas perangkat[cite: 29].