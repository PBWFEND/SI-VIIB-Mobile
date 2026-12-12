# Generasi Coffee Mobile — Project Akhir Individu (UAS Pertemuan 16)

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Gilang Nugraha Priyadi |
| **NPM** | 240160222059 |
| **Kelas** | SI-VIIB |
| **Mata Kuliah** | Pemrograman Aplikasi Bergerak (USA-WP2360241) |
| **Milestone** | M10 — UAS: Final Release (`v1.0.0`) |
| **Domain Pilihan** | Usaha Mikro — Generasi Coffee |

---

## 1. Deskripsi Aplikasi

**Generasi Coffee Mobile (`v1.0.0`)** adalah aplikasi pengelolaan antrean pesanan, pembaruan status racikan barista, dan verifikasi pembayaran QRIS untuk kedai kopi skala mikro (*Generasi Coffee*). Aplikasi ini menyatukan seluruh tahapan pengembangan dari analisis kebutuhan, perancangan antarmuka responsif Material 3, pengelolaan satu sumber data terpusat (`PesananRepository`), validasi formulir, hingga penanganan keadaan memuat, kosong, dan gagal koneksi ke dalam satu aplikasi terintegrasi yang bebas *overflow*.

---

## 2. Prasyarat & Cara Menjalankan

### Prasyarat Lingkungan
* **Flutter SDK:** `3.24.0` atau lebih baru (`flutter --version`)
* **Dart SDK:** `3.5.0` atau lebih baru (`dart --version`)
* **Target Pengujian:** Google Chrome (`flutter devices`) atau Emulator/Perangkat Android

### Langkah Instalasi & Eksekusi
```bash
git clone [https://github.com/PBWFEND/SI-VIIB-Mobile.git](https://github.com/PBWFEND/SI-VIIB-Mobile.git)
cd SI-VIIB-Mobile
git checkout 240160222059
cd UAS-16/final-app
flutter pub get
flutter analyze
flutter test
flutter run -d chrome
```

---

## 3. Fitur Utama (`v1.0.0`)

1. **Ringkasan Operasional & Daftar Antrean Real-Time:** Menampilkan jumlah total antrean, jumlah pesanan menunggu diracik, dan status pelunasan QRIS secara langsung dari `PesananRepository`.
2. **Penyaringan Status Pesanan:** Filter cepat berdasarkan kategori *Semua*, *Menunggu*, *Sedang Diracik*, dan *Siap Diambil* tanpa mengubah data sumber.
3. **Form Tambah Pesanan Bervalidasi:** Menolak nama kosong (< 3 karakter), nomor meja kosong, dan jumlah cup di luar rentang `1–20`, disertai sakelar verifikasi bukti pembayaran QRIS.
4. **Detail Pesanan, Sinkronisasi Status, & Konfirmasi Hapus:** Perubahan status racikan atau verifikasi bukti bayar pada halaman detail langsung memperbarui daftar utama, serta dilengkapi dialog konfirmasi (`AlertDialog`) sebelum menghapus pesanan.
5. **Tata Letak Responsif (`LayoutBuilder`) & Penanganan Keadaan Antarmuka:** Beralih otomatis antara tata letak 1 kolom (`< 720 px`) dan 2 kolom (`>= 720 px`), serta menyediakan tampilan terpisah untuk keadaan memuat, kosong, dan gagal koneksi.

---

## 4. Batasan Project

1. Penyimpanan data pesanan berjalan pada `PesananRepository` berbasis memori lokal dengan metode ekspor serialisasi JSON (`eksporJsonLokal()`); integrasi sinkronisasi multi-perangkat dengan server REST API produksi berada di luar cakupan rilis `v1.0.0`.
2. Pengujian dilakukan pada target Web Chrome dan pengujian otomatis `flutter_test` pada ukuran layar sempit (`400 px`) dan lebar (`900 px`); pengujian langsung pada perangkat fisik Android/iOS dengan rasio layar ekstrem belum dilakukan.

---

## 5. Deklarasi Penggunaan AI

Deklarasi penggunaan AI: Gemini — membantu merapikan struktur kode modular `final-app/` dan kerangka dokumen laporan akhir; seluruh kode sumber telah diperiksa menggunakan `flutter analyze` (`No issues found!`) dan `flutter test` (`All tests passed!`) oleh penulis.