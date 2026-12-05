# TitipBeli — Aplikasi Sistem Informasi Jastip dan Rekap Pre-Order

| Komponen | Keterangan |
|:---------|:-----------|
| **Nama Aplikasi** | **TitipBeli** (Sistem Informasi Jastip & Rekap Pre-Order) |
| **Versi Final** | `1.0.0` (UAS — Final Release) |
| **Nama Mahasiswa** | Nazwa Umaira Nanindia Ramdhani |
| **NIM** | `230660221008` |
| **Kelas** | SI-VIIB |
| **Mata Kuliah** | Pemrograman Aplikasi Bergerak (USA-WP2360241) |
| **Repository** | `https://github.com/PBWFEND/SI-VIIB-Mobile` (Branch: `230660221008`, Folder: `UAS-16/`) |

---

## Catatan Perubahan Domain Project (Persetujuan Dosen Pengampu)

Pada tahap finalisasi project akhir (`UAS-16/`), domain aplikasi diubah dari purwarupa sebelumnya (*RuangAdu* — Pengaduan Fasilitas Kampus) menjadi **TitipBeli — Sistem Informasi Jastip dan Rekap Pre-Order**. Perubahan domain ini telah dikonsultasikan dan disetujui oleh dosen pengampu mata kuliah karena adanya kesamaan domain (*RuangAdu* / pengaduan fasilitas kampus) dengan mahasiswa lain, serta untuk memfokuskan fungsionalitas aplikasi pada pengelolaan transaksi dan rekapitulasi data secara optimal tanpa ketergantungan perangkat keras kamera.

---

## 1. Deskripsi Singkat Project

**TitipBeli** adalah aplikasi bergerak berbasis Flutter untuk membantu pelaku usaha jasa titip (*jastip*) dan pengelola *pre-order* mahasiswa dalam mencatat pesanan pelanggan, menghitung total modal belanja serta estimasi laba bersih secara otomatis, menyaring daftar belanja berdasarkan status pembelian barang, serta memantau status pembayaran pelanggan.

---

## 2. Prasyarat dan Dependency

* **Flutter SDK:** `>= 3.10.0` (channel `stable`)
* **Dart SDK:** `>= 3.0.0 < 4.0.0`
* **Target Perangkat / Peramban:** Google Chrome (Web) atau Emulator/Perangkat Android
* **Dependency (`final-app/pubspec.yaml`):**
  * `flutter` (SDK)
  * `flutter_test` (SDK — untuk pengujian unit/widget/integrasi)
  * `flutter_lints: ^3.0.0`

---

## 3. Cara Menjalankan dan Verifikasi

Jalankan perintah berikut secara berurutan dari root repository:

```bash
git clone [https://github.com/PBWFEND/SI-VIIB-Mobile.git](https://github.com/PBWFEND/SI-VIIB-Mobile.git)
cd SI-VIIB-Mobile
git checkout 230660221008
cd UAS-16/final-app
flutter pub get
flutter analyze
flutter test
flutter run -d chrome

Hasil Verifikasi Kode:

flutter analyze → No issues found!

flutter test → All tests passed! (6 skenario pengujian otomatis lulus)

## 4. Fitur Utama
Dashboard Rekap Finansial & Operasional: Menampilkan total pesanan aktif, total modal belanja yang harus disiapkan, estimasi laba bersih keseluruhan, serta jumlah pesanan berdasarkan status barang (Belum Dibeli, Sudah Dibeli, Diserahkan).

Pencarian & Penyaringan Pesanan: Mencari pesanan berdasarkan nama pemesan, nama barang, atau kode pesanan (JST-...), serta menyaring daftar menggunakan ChoiceChip status barang.

Formulir Pencatatan Pesanan dengan Kalkulasi Otomatis: Memvalidasi nama pemesan, kontak WhatsApp/username, nama barang, jumlah (1–100), harga modal, serta memastikan harga jual tidak lebih rendah dari harga modal sambil menampilkan pratinjau total modal, tagihan, dan laba secara real-time.

Tata Letak Responsif (LayoutBuilder): Beralih otomatis antara tampilan 1 kolom pada layar sempit (< 720 px) dan tampilan 2 kolom berdampingan pada layar lebar (>= 720 px).

Pembaruan Status & Penghapusan Terkonfirmasi: Memperbarui status pembayaran (Belum Bayar, DP 50%, Lunas) dan status barang (Belum Dibeli, Sudah Dibeli, Diserahkan), serta menghapus pesanan melalui dialog konfirmasi AlertDialog.

## 5. Batasan Project
Penyimpanan data pada JastipRepository masih berjalan di memori sesi runtime (in-memory), sehingga data kembali ke 4 pesanan awal saat aplikasi ditutup atau di-refresh penuh.

Integrasi ke layanan REST API backend eksternal dan penyimpanan persisten lintas sesi menjadi arah pengembangan lanjutan berikutnya.

Pengujian antarmuka dijalankan pada target Web (Google Chrome) dan flutter test (VM headless); pengujian langsung pada perangkat fisik Android belum dijalankan.

## 6. Refleksi dan Deklarasi Penggunaan AI
Refleksi: Pengembangan project akhir TitipBeli melatih kemampuan menerjemahkan kebutuhan bisnis jastip dan pre-order ke dalam model data terstruktur (PesananJastip), validasi masukan berlapis, serta tata letak responsif yang terverifikasi melalui pengujian otomatis.

Deklarasi Penggunaan AI:

Plaintext
Deklarasi penggunaan AI: Gemini — membantu merancang struktur kode Flutter untuk domain TitipBeli, menyusun skenario widget test, dan merapikan format laporan akhir; seluruh kode dijalankan, diuji, dan diverifikasi secara mandiri oleh penulis.