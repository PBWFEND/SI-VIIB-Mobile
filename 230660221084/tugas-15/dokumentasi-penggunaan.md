# Dokumentasi Penggunaan Aplikasi — Kumo Mentai (`1.0.0-rc.1`)

## 1. Ringkasan Aplikasi

| Bagian | Isi |
| :--- | :--- |
| **Nama aplikasi** | Kumo Mentai — Sistem Pemesanan & Pemantauan Pesanan Dimsum Mentai |
| **Masalah yang diselesaikan** | Mengatasi pencatatan pesanan dimsum mentai yang sebelumnya terpisah di pesan WhatsApp, kesalahan format input pesanan, serta kesulitan memantau perubahan status pengerjaan pesanan antara pelanggan dan dapur. |
| **Pengguna utama** | Pelanggan Kumo Mentai (membuat pesanan baru) dan Admin Dapur Kumo Mentai (memantau daftar pesanan, menyaring status, dan memperbarui progres pesanan). |
| **Fungsi utama** | 1. Menampilkan daftar pesanan aktif beserta ringkasan jumlah transaksi.<br>2. Menyaring pesanan berdasarkan status (`Semua`, `Menunggu`, `Diproses`, `Diantar`, `Selesai`).<br>3. Membuat pesanan baru dengan validasi input wajib, format nomor WhatsApp, dan rentang porsi.<br>4. Menampilkan rincian pesanan berdasarkan kode `id` dan memperbarui status pesanan secara langsung. |
| **Versi yang didokumentasikan** | `1.0.0-rc.1` |

---

## 2. Prasyarat

| Kebutuhan | Versi atau Ketentuan | Cara Memeriksa |
| :--- | :--- | :--- |
| **Flutter SDK** | Versi `3.24.0` atau lebih baru (mendukung Material 3) | `flutter --version` |
| **Dart SDK** | Versi `^3.5.0` (terpasang otomatis bersama Flutter SDK) | `dart --version` |
| **Peramban Web** | Google Chrome terbaru (target pengujian utama yang telah diverifikasi) | `flutter devices` |
| **Android SDK** | Opsional untuk build APK Android (belum terpasang pada lingkungan uji saat ini) | `flutter doctor` |
| **Emulator atau perangkat** | Target `chrome` untuk Web; emulator Android apabila Android SDK tersedia | `flutter emulators` |
| **Akses API** | Tidak memerlukan koneksi server eksternal aktif pada versi `1.0.0-rc.1` karena memakai data runtime `PesananRepository` | Jalankan aplikasi secara lokal |
| **Akun uji** | Tidak memerlukan login akun khusus pada kandidat rilis `1.0.0-rc.1` | Langsung membuka halaman utama aplikasi |

---

## 3. Cara Menjalankan

Jalankan langkah berikut secara berurutan pada lingkungan bersih (*clean environment*):

```bash
git clone https://github.com/PBWFEND/SI-VIIB-Mobile.git
cd SI-VIIB-Mobile
git checkout 230660221084
cd tugas-14
flutter pub get
flutter analyze
flutter test
flutter run -d chrome
```

Untuk membuat build rilis Web:

```bash
flutter build web --release
```

Untuk membuat build rilis Android APK (hanya dijalankan apabila `flutter doctor` menunjukkan Android SDK telah siap):

```bash
flutter build apk --release
```

**Catatan Hasil Setiap Perintah:**
* `flutter pub get` — Mengunduh seluruh dependensi (`flutter` dan `flutter_test`) tanpa pesan error.
* `flutter analyze` — Menghasilkan keluaran `No issues found!` tanpa error maupun peringatan lint.
* `flutter test` — Menjalankan 3 pengujian otomatis di `test/integrasi_uiux_test.dart` dan menghasilkan `All tests passed!`.
* `flutter run -d chrome` — Membuka aplikasi pada Google Chrome di `localhost` tanpa error runtime.
* `flutter build web --release` — Menghasilkan artefak siap rilis di direktori `build/web/`.

---

## 4. Akun dan Data Uji

| Jenis | Nilai | Keterangan |
| :--- | :--- | :--- |
| **Akun uji** | Tidak diperlukan (`Guest / Admin Dapur Lokal`) | Versi `1.0.0-rc.1` langsung membuka halaman utama manajemen pesanan tanpa gerbang login. |
| **Kredensial uji** | Tidak ada | Tidak ada password, token, atau API key rahasia yang ditanam di dalam kode maupun dokumentasi. |
| **Data awal** | 3 transaksi bawaan (`KM-101` Nabila Putri, `KM-102` Rizky Pratama, `KM-103` Salsa Maharani) | Dimuat otomatis oleh `PesananRepository`. Untuk mengatur ulang data ke kondisi awal, muat ulang halaman Chrome (`F5` / `Ctrl + R`). |

---

## 5. Alur Penggunaan

| Langkah | Tindakan | Hasil yang Terlihat | Tangkapan Layar |
| :-: | :--- | :--- | :--- |
| **1** | Buka aplikasi di Chrome. Amati halaman utama **Kumo Mentai — Pesanan**. | Tampil kartu **Ringkasan Dapur & Filter Status** beserta 3 kartu pesanan awal (`KM-101`, `KM-102`, `KM-103`) dan tombol **Buat Pesanan**. | `bukti-pengujian/tc01-daftar-pesanan.png` |
| **2** | Tekan tombol **Buat Pesanan**, coba tekan **Simpan & Tampilkan di Daftar** saat kosong, lalu isi seluruh kolom dengan data valid dan tekan simpan kembali. | Saat kosong, pesan validasi merah muncul di bawah setiap kolom wajib. Setelah diisi valid, form tertutup, muncul `SnackBar` konfirmasi, dan pesanan baru (`KM-104`) langsung muncul di daftar paling atas. | `bukti-pengujian/tc02-validasi-form.png` |
| **3** | Ketuk kartu pesanan **`KM-104`** (atau tekan tombol **Lihat Detail**), lalu tekan tombol **Ubah ke Diproses**. | Halaman **Detail Pesanan KM-104** menampilkan seluruh data pesanan dan status berubah menjadi `Aktif: Diproses`; saat kembali ke halaman Daftar, lencana status `KM-104` ikut berubah menjadi `Diproses`. | `bukti-pengujian/tc03-detail-ubah-status.png` |
| **4** | Pada panel filter, pilih chip **`Diantar`**, lalu uji juga ikon **Simulasi keadaan gagal koneksi** (ikon Wi-Fi mati di AppBar kanan atas). | Filter `Diantar` menampilkan tampilan **keadaan kosong** dengan tombol **Tampilkan Semua**, sedangkan ikon Wi-Fi mati menampilkan kartu **keadaan gagal** dengan tombol **Coba Lagi**. | `bukti-pengujian/tc04-keadaan-kosong-gagal.png` |
| **5** | Ubah ukuran lebar jendela browser dari **`400 px`** menjadi **`900 px`**. | Pada lebar `400 px` tampil 1 kolom vertikal tanpa overflow; pada lebar `900 px` tata letak otomatis berubah menjadi 2 kolom berdampingan. | `bukti-pengujian/tc05-responsif-400px-900px.png` |

---

## 6. Konfigurasi

| Konfigurasi | Lokasi | Nilai Contoh | Keterangan |
| :--- | :--- | :--- | :--- |
| **Endpoint API** | `tugas-12/lib/services/keamanan_sesi_service.dart` | `[https://jsonplaceholder.typicode.com/posts](https://jsonplaceholder.typicode.com/posts)` | Wajib menggunakan skema terenkripsi `https://` (`adalahEndpointHttps`). |
| **Breakpoint Responsif** | `tugas-14/lib/main.dart` (`LayoutBuilder`) | `constraints.maxWidth >= 720` | Batas lebar perpindahan tata letak 1 kolom ke 2 kolom pada Daftar, Detail, dan Form. |
| **Batas Validasi Pesanan** | `tugas-13/lib/validators/pesanan_validator.dart` | Nama `3–60` karakter, Porsi `1–50`, File maks. `5 MB` | Mencegah pengiriman data kosong, format nomor WA salah, atau jumlah di luar batas wajar. |
| **Permission Perangkat** | `tugas-11/lib/services/lampiran_foto_service.dart` | `ImageSource.camera` & `ImageSource.gallery` | Diminta hanya saat fitur lampiran foto dipakai (*least privilege*). |

---

## 7. Batasan

| Batasan | Penjelasan | Target yang Sudah Diuji | Target yang Belum Diuji |
| :--- | :--- | :--- | :--- |
| **Penyimpanan Data Sementara (*In-Memory*)** | Data pesanan disimpan pada state memori `PesananRepository` selama aplikasi berjalan dan kembali ke 3 data awal saat browser di-refresh. | Google Chrome (`flutter run -d chrome`) & `flutter test` | Backend API persisten & basis data produksi |
| **Build & Uji Perangkat Android** | Lingkungan pengembangan saat ini belum memiliki Android SDK / emulator terpasang sehingga pengujian APK belum dijalankan. | Flutter Web (`build/web` dan Google Chrome) | Emulator Android & perangkat fisik Android (`app-release.apk`) |
| **Integrasi Kamera Fisik** | Pada target web desktop tanpa kamera aktif, pengujian lampiran foto menggunakan pemilih berkas lokal dan simulasi penolakan izin situs Chrome. | Dialog pemilih berkas & izin situs Google Chrome | Kamera fisik langsung pada ponsel Android/iOS |

---

## 8. Pemecahan Masalah

| Gejala | Kemungkinan Penyebab | Tindakan |
| :--- | :--- | :--- |
| Perintah `flutter analyze` atau `flutter test` gagal dengan pesan *"No pubspec.yaml file found"* | Perintah dijalankan dari root repositori `SI-VIIB-Mobile`, bukan di dalam folder project Flutter (`tugas-14/`). | Pindah direktori menggunakan `cd tugas-14` terlebih dahulu sebelum menjalankan perintah `flutter`. |
| Pesanan baru hilang setelah menekan tombol Refresh pada browser Chrome | Penyimpanan pada kandidat rilis `1.0.0-rc.1` masih menggunakan memori runtime (`PesananRepository`). | Gunakan navigasi kembali bawaan aplikasi (`AppBar` back button) untuk berpindah antarhalaman tanpa me-refresh tab browser. |
| Izin kamera tidak muncul saat menguji fitur foto di Chrome | Izin kamera untuk `localhost` sebelumnya pernah diblokir pada pengaturan situs peramban. | Klik ikon pengaturan situs di sebelah kiri bilah alamat Chrome (`localhost`), ubah **Camera** menjadi **Allow**, lalu muat ulang halaman. |
| Perintah `flutter build apk --release` gagal | Android SDK dan Android Toolchain belum dikonfigurasi pada komputer pengembangan. | Jalankan `flutter doctor` untuk memeriksa komponen yang kurang, lalu ikuti panduan instalasi Android SDK sebelum membuat APK. |

---

## 9. Versi

| Komponen | Versi |
| :--- | :--- |
| **Aplikasi** | `1.0.0-rc.1` |
| **Flutter** | `3.24+` |
| **Dart** | `^3.5.0` |
| **Tanggal dokumentasi** | 23 Desember 2026 |

---

## 10. Daftar Periksa Dokumentasi

- [x] Perintah dapat dijalankan dari awal tanpa langkah tersembunyi.
- [x] Nama berkas dan folder sesuai repository (`tugas-14/` dan `tugas-15/`).
- [x] Data atau akun uji dijelaskan tanpa mengungkap kredensial asli.
- [x] Tangkapan layar sesuai versi aplikasi yang diuji (`1.0.0-rc.1`).
- [x] Batasan pengujian ditulis apa adanya.
- [x] Tidak ada token, kata sandi asli, atau data pribadi.
- [x] Dokumentasi disusun langkah demi langkah agar dapat diikuti penguji lain tanpa penjelasan lisan.