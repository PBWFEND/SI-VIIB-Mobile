# Kumo Mentai (`v1.0.0`) — Project Akhir Individu UAS

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Mata Kuliah** | USA-WP2360241 — Pemrograman Aplikasi Bergerak |
| **Domain Sistem Informasi** | Usaha Mikro Dimsum Mentai (**Kumo Mentai**) |
| **Versi Aplikasi** | `1.0.0` (Milestone M10 — Final Release) |

---

## 1. Deskripsi Singkat Project

**Kumo Mentai** adalah aplikasi bergerak berbasis Flutter untuk membantu operasional pemesanan dan pemantauan pesanan dimsum mentai pada usaha mikro **Kumo Mentai**. Aplikasi ini menghubungkan pelanggan yang membuat pesanan dengan admin dapur yang memverifikasi lampiran bukti pembayaran, mencari pesanan, menyaring status pengerjaan (`Menunggu`, `Diproses`, `Diantar`, `Selesai`), serta memperbarui progres transaksi secara sinkron.

---

## 2. Prasyarat dan Dependency

* **Flutter SDK:** Versi `3.24.0` atau lebih baru (Material 3 aktif)
* **Dart SDK:** Versi `^3.5.0`
* **Target Terverifikasi:** Google Chrome (Flutter Web) dan Lingkungan Pengujian Otomatis `flutter_test`
* **Dependency (`final-app/pubspec.yaml`):**
  * `flutter` (SDK)
  * `flutter_test` (dev_dependencies)
  * `flutter_lints: ^4.0.0` (dev_dependencies)

---

## 3. Cara Instalasi dan Menjalankan Aplikasi

1. Clone repositori kelas dan pindah ke branch NPM mahasiswa:
   ```bash
   git clone https://github.com/PBWFEND/SI-VIIB-Mobile.git
   cd SI-VIIB-Mobile
   git checkout 230660221084
   ```
2. Masuk ke folder aplikasi final (`UAS-16/final-app/`) dan unduh dependensi:
   ```bash
   cd UAS-16/final-app
   flutter pub get
   ```
3. Jalankan pemeriksaan analisis statis dan seluruh pengujian otomatis:
   ```bash
   flutter analyze
   flutter test
   ```
4. Jalankan aplikasi pada peramban Google Chrome:
   ```bash
   flutter run -d chrome
   ```

---

## 4. Fitur Utama Aplikasi (`v1.0.0`)

1. **Daftar Pesanan & Ringkasan Transaksi (`HalamanDaftarPesananPage`):** Menampilkan seluruh pesanan aktif lengkap dengan kode unik (`KM-101`, dst.), varian menu, jumlah porsi, total harga terformat (`Rp`), dan lencana status.
2. **Pencarian Real-Time & Filter Status (`PesananRepository`):** Memudahkan admin dapur mencari pesanan berdasarkan nama pemesan, kode pesanan `KM-xxx`, atau nama menu, serta menyaring daftar berdasarkan status pengerjaan tanpa mengubah data sumber.
3. **Formulir Pemesanan dengan Validasi Berlapis (`HalamanFormPesananPage` & `PesananValidator`):** Memvalidasi kolom wajib, batas panjang karakter nama (`3–60`), format nomor WhatsApp Indonesia, rentang jumlah porsi (`1–50`), alamat pengantaran, format/ukuran bukti pembayaran (`.jpg/.png/.webp` maks. `5 MB`), serta pencegahan *double-tap* tombol simpan.
4. **Detail Pesanan & Dialog Konfirmasi Status Selesai (`HalamanDetailPesananPage`):** Menampilkan seluruh rincian pesanan berdasarkan `id` unik, memperbarui status pengerjaan secara langsung ke daftar, dan menampilkan dialog konfirmasi sebelum menandai pesanan sebagai `Selesai`.
5. **Tata Letak Responsif (`LayoutBuilder`) & Penanganan Keadaan Antarmuka:** Menyesuaikan tampilan menjadi 1 kolom pada layar sempit (`400 px`) dan 2 kolom pada layar lebar (`>= 720 px`), serta membedakan keadaan *Memuat*, *Kosong*, dan *Gagal*.

---

## 5. Batasan yang Diketahui

1. **Penyimpanan Data Sementara (*In-Memory State*):** Penyimpanan pada versi `1.0.0` menggunakan `PesananRepository` di memori runtime selama sesi berjalan sehingga data kembali ke 3 pesanan awal apabila halaman peramban di-refresh penuh.
2. **Target Pengujian:** Aplikasi telah diverifikasi penuh pada target **Flutter Web (`Google Chrome`)** dan pengujian otomatis **`flutter test`**, sedangkan pengujian berkas APK pada emulator/perangkat Android fisik belum dijalankan karena Android SDK belum terpasang pada komputer pengembangan saat ini.
3. **Pemilihan Bukti Pembayaran pada Versi Final Web:** Komponen lampiran bukti bayar pada `HalamanFormPesananPage` menggunakan simulasi berkas tervalidasi agar alur pemesanan dapat langsung diuji lintas browser tanpa ketergantungan perangkat keras kamera fisik.

---

Deklarasi penggunaan AI: Gemini — membantu merapikan struktur laporan akhir sesuai template Pertemuan 16 dan meninjau kelengkapan pengujian otomatis widget test; seluruh pengkodean final, eksekusi flutter analyze dan flutter test, pengambilan tangkapan layar bukti di Chrome, serta penyusunan evaluasi dilakukan dan diverifikasi oleh penulis.