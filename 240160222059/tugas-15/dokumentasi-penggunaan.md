# Dokumentasi Penggunaan — Generasi Coffee Mobile

## 1. Ringkasan Aplikasi

| Bagian | Isi |
| :--- | :--- |
| **Nama Aplikasi** | Generasi Coffee Mobile |
| **Masalah yang Diselesaikan** | Pencatatan antrean pesanan kedai kopi mikro (*Generasi Coffee*) yang sebelumnya mengandalkan catatan kertas manual sehingga rawan antrean menumpuk, salah baca catatan racikan barista, dan keterlambatan pembaruan status pesanan siap ambil. |
| **Pengguna Utama** | Kasir / Barista kedai Generasi Coffee dan Pelanggan pemesan mandiri (*self-order*). |
| **Fungsi Utama** | Menampilkan daftar antrean pesanan secara terpusat, menyaring pesanan berdasarkan status racikan, menambah pesanan baru dengan validasi input, melihat rincian pesanan, memperbarui status racikan (*Menunggu*, *Sedang Diracik*, *Siap Diambil*), serta melampirkan bukti pembayaran. |
| **Versi yang Didokumentasikan** | `1.0.0-rc.1` |

---

## 2. Prasyarat

| Kebutuhan | Versi atau Ketentuan | Cara Memeriksa |
| :--- | :--- | :--- |
| **Flutter SDK** | Versi `3.24.0` atau lebih baru (mendukung Material 3) | `flutter --version` |
| **Dart SDK** | Versi `3.5.0` atau lebih baru (`sdk: ^3.5.0`) | `dart --version` |
| **Peramban Web (Target Utama)** | Google Chrome versi terbaru | `flutter devices` (pastikan `chrome` terdaftar) |
| **Android SDK / Emulator (Opsional)** | Android API 33+ untuk pengujian build APK | `flutter doctor` |
| **Akses API** | Tidak memerlukan kunci API eksternal untuk mode demo lokal (`PesananRepository` berjalan lokal di memori) | Tidak perlu koneksi internet untuk data awal |
| **Akun Uji** | Tidak memerlukan akun login khusus pada alur utama antrean | Data awal otomatis dimuat saat aplikasi dibuka |

---

## 3. Cara Menjalankan

Jalankan perintah berikut dari terminal pada direktori project Flutter terintegrasi (`tugas-14/240160222059-Gilang-Nugraha-Priyadi` atau root project lokal):

```bash
git clone [https://github.com/PBWFEND/SI-VIIB-Mobile.git](https://github.com/PBWFEND/SI-VIIB-Mobile.git)
cd SI-VIIB-Mobile
git checkout 240160222059
cd tugas-14/240160222059-Gilang-Nugraha-Priyadi
flutter pub get
flutter analyze
flutter test
flutter run -d chrome
```

Untuk membangun berkas rilis Web atau Android APK:

```bash
flutter build web --release
flutter build apk --release
```

**Catatan Hasil Setiap Perintah:**
* `flutter pub get`: Mengunduh dependency `flutter` dan `flutter_lints` tanpa konflik versi (`Got dependencies!`).
* `flutter analyze`: Menghasilkan `No issues found!` (0 error dan 0 warning).
* `flutter test`: Menjalankan seluruh widget test (`IT-01`, `IT-02`, `IT-03`) dengan hasil `All tests passed!`.
* `flutter run -d chrome`: Membuka aplikasi Generasi Coffee Mobile pada peramban Chrome dalam mode debug/profil.

---

## 4. Akun dan Data Uji

| Jenis | Nilai | Keterangan |
| :--- | :--- | :--- |
| **Akun Uji** | Tidak menggunakan kredensial akun tetap | Sesi pemesanan langsung aktif saat aplikasi dijalankan. |
| **Kredensial Uji** | *Tidak ada secret/token nyata di repository* | Seluruh kredensial rahasia dikecualikan dari dokumentasi dan kode sumber. |
| **Data Awal** | 2 pesanan bawaan di `PesananRepository`:<br>1. `ORD-101` — Raka Pratama (`Meja 02`, 2x Kopi Susu Gula Aren Generasi, status *Menunggu*)<br>2. `ORD-102` — Nadia Putri (`Meja 05`, 1x Americano Arabica Gayo, status *Sedang Diracik*) | Data awal otomatis dimuat saat aplikasi dibuka; untuk mengatur ulang ke kondisi awal, muat ulang halaman peramban (*Refresh* / `Ctrl+R`) atau tekan tombol `R` pada terminal `flutter run`. |

---

## 5. Alur Penggunaan

| Langkah | Tindakan | Hasil yang Terlihat | Bukti / Rujukan Visual |
| :---: | :--- | :--- | :--- |
| **1** | Jalankan aplikasi (`flutter run -d chrome`). | Halaman utama **Generasi Coffee • Antrean** terbuka menampilkan kartu *Ringkasan Operasional* (Total antrean: 2, Menunggu racik: 1) dan daftar pesanan `ORD-101` serta `ORD-102`. | `bukti-pengujian/log-verifikasi-dan-test.md` (`TC-01`) |
| **2** | Tekan tombol melayang **+ Pesanan Baru** di sudut kanan bawah. | Halaman **Tambah Pesanan Baru** terbuka dengan kolom Nama Pelanggan, Nomor Meja, Dropdown Menu Pilihan, Jumlah Cup, dan Catatan Barista. | `bukti-pengujian/log-verifikasi-dan-test.md` (`TC-02`) |
| **3** | Isi Nama Pelanggan (min. 3 karakter), Nomor Meja, pilih Menu, isi Jumlah Cup (`1–20`), lalu tekan **Simpan ke Antrean**. | Form memvalidasi masukan, menutup halaman form, menampilkan `SnackBar` konfirmasi, dan menambahkan pesanan baru (`ORD-103`) di urutan teratas daftar. | `bukti-pengujian/log-verifikasi-dan-test.md` (`TC-02`, `IT-01`) |
| **4** | Klik salah satu kartu pesanan pada daftar (misalnya `ORD-101 • Raka Pratama`). | Halaman **Detail Pesanan ORD-101** terbuka menampilkan seluruh rincian pesanan dan tiga tombol perubahan status racikan. | `bukti-pengujian/log-verifikasi-dan-test.md` (`TC-04`) |
| **5** | Tekan tombol **Tandai Siap Diambil**, lalu tekan tombol kembali (`Back`). | Chip status pada halaman detail berubah menjadi *Siap Diambil*, dan daftar utama langsung menampilkan status terbaru tanpa muat ulang manual. | `bukti-pengujian/log-verifikasi-dan-test.md` (`TC-04`, `IT-02`) |

---

## 6. Konfigurasi

| Konfigurasi | Lokasi | Nilai Contoh | Keterangan |
| :--- | :--- | :--- | :--- |
| **Versi Aplikasi** | `pubspec.yaml` | `version: 1.0.0-rc.1+1` | Menandai versi *Candidate Release* ke-1. |
| **Endpoint API** | `KeamananSesiService.baseUrlApi` (Tugas 12) | `https://api.generasicoffee.local/v1` | Wajib menggunakan skema `https://` untuk komunikasi backend. |
| **Titik Henti Responsif** | `HalamanUtamaAntrean` & `HalamanDetailPesanan` (`lib/main.dart`) | `constraints.maxWidth >= 720` | Layar `< 720 px` menggunakan 1 kolom vertikal; layar `>= 720 px` menggunakan 2 kolom berdampingan. |
| **Permission Perangkat** | `AndroidManifest.xml` / `Info.plist` (Tugas 11) | `android.permission.CAMERA` | Diminta secara kontekstual (*least privilege*) hanya saat pengguna melampirkan foto bukti pembayaran. |

---

## 7. Batasan

| Batasan | Penjelasan | Target yang Sudah Diuji | Target yang Belum Diuji |
| :--- | :--- | :--- | :--- |
| **Penyimpanan Data Lokal Sementara** | Data antrean disimpan pada `PesananRepository` di memori RAM aplikasi selama sesi berjalan; data akan kembali ke kondisi awal apabila aplikasi ditutup penuh atau halaman di-refresh. | Web Chrome (`flutter run -d chrome`) dan Widget Test (`flutter test`). | Persistensi jangka panjang ke REST API backend produksi / database cloud. |
| **Cakupan Pengujian Perangkat Fisik** | Pengujian antarmuka dan build telah diverifikasi pada Web Chrome dan emulator; pengujian langsung pada perangkat fisik Android/iOS dengan rasio layar ekstrem belum dilakukan. | Google Chrome desktop (lebar `400 px` dan `900 px`) & build APK. | Perangkat fisik iOS (iPhone) dan tablet Android fisik. |

---

## 8. Pemecahan Masalah

| Gejala | Kemungkinan Penyebab | Tindakan |
| :--- | :--- | :--- |
| Perintah `flutter pub get` gagal karena perbedaan versi SDK | Versi Dart SDK pada komputer lokal lebih lama dari `3.5.0`. | Jalankan `flutter upgrade` atau sesuaikan rentang `environment: sdk:` pada `pubspec.yaml` dengan versi SDK lokal (`flutter --version`). |
| Muncul pesan error merah *"Nama pelanggan wajib diisi"* atau *"Jumlah harus antara 1 hingga 20 cup"* saat menyimpan | Masukan pada form kosong, terlalu pendek (< 3 huruf), atau angka di luar rentang `1–20`. | Lengkapi seluruh field wajib sesuai petunjuk label pada kolom form sebelum menekan tombol **Simpan ke Antrean**. |
| Muncul kartu pesan error *"Gagal terhubung ke layanan antrean kedai"* | Tombol simulasi gangguan jaringan (`wifi_off`) di `AppBar` ditekan saat pengujian. | Tekan tombol **Coba Lagi** pada kartu error atau ikon **Refresh** di `AppBar` untuk memulihkan daftar antrean. |
| Halaman menampilkan pesan *"Tidak ada pesanan dengan status..."* | Chip filter status yang dipilih sedang tidak memiliki item pesanan. | Tekan tombol **Reset Filter** atau pilih chip filter **Semua** pada panel *Ringkasan Operasional*. |

---

## 9. Versi

| Komponen | Versi |
| :--- | :--- |
| **Aplikasi** | `1.0.0-rc.1` |
| **Flutter** | `3.24+` |
| **Dart** | `3.5+` |
| **Tanggal Dokumentasi** | 23 Desember 2026 |

---

## 10. Daftar Periksa Dokumentasi

- [x] Perintah dapat dijalankan dari awal tanpa langkah tersembunyi.
- [x] Nama berkas dan folder sesuai repository (`tugas-15/`).
- [x] Data uji dijelaskan tanpa mengungkap kredensial asli.
- [x] Rujukan bukti pengujian sesuai versi aplikasi yang diuji (`1.0.0-rc.1`).
- [x] Batasan pengujian ditulis apa adanya.
- [x] Tidak ada token, kata sandi asli, atau data pribadi.