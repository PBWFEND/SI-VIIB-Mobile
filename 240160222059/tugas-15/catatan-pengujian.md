# Catatan Pengujian Project — Generasi Coffee Mobile

## 1. Informasi Pengujian

| Bagian | Isi |
| :--- | :--- |
| **Nama Aplikasi** | Generasi Coffee Mobile |
| **Versi / Commit yang Diuji** | `1.0.0-rc.1` (Branch `240160222059`) |
| **Tanggal Pengujian** | 23 Desember 2026 |
| **Target Pengujian** | Flutter Widget Test (`flutter_test`) dan Target Web Google Chrome (`flutter run -d chrome`) |
| **Versi Flutter dan Dart** | Flutter SDK `3.24+` / Dart SDK `3.5+` |

---

## 2. Tabel Test Case Fungsional & Otomatis (8 Skenario)

| ID | Kebutuhan atau Fitur | Prasyarat & Data Uji | Langkah Pengujian | Hasil yang Diharapkan | Hasil Aktual | Status |
| :---: | :--- | :--- | :--- | :--- | :--- | :---: |
| **TC-01** | Menampilkan daftar antrean awal | Aplikasi baru dijalankan; data awal `ORD-101` dan `ORD-102` tersedia. | Buka aplikasi pada target Chrome dan amati halaman utama. | Halaman menampilkan ringkasan operasional (`Total antrean: 2`) dan 2 kartu pesanan awal tanpa error. | Halaman utama tampil lengkap dengan ringkasan operasional dan 2 kartu pesanan (`ORD-101`, `ORD-102`). | **Lulus** |
| **TC-02** | Menambah pesanan baru (jalur berhasil) | Halaman utama terbuka. Data uji: Nama `Gilang Nugraha`, Meja `Meja 08`, Jumlah `3`. | Tekan **+ Pesanan Baru**, isi seluruh field valid, lalu tekan **Simpan ke Antrean**. | Form tertutup, `SnackBar` konfirmasi tampil, dan `ORD-103 • Gilang Nugraha` langsung muncul di daftar utama. | `ORD-103 • Gilang Nugraha` langsung tampil di posisi teratas daftar dan `IT-01` lulus. | **Lulus** |
| **TC-03** | Validasi input form (kondisi masukan tidak valid) | Halaman `HalamanFormPesanan` terbuka. Data uji: Nama kosong `""`, Meja kosong `""`, Jumlah `25`. | Kosongkan nama dan meja, isi jumlah `25`, lalu tekan **Simpan ke Antrean**. | Pengiriman ditolak; pesan error validasi tampil di bawah tiap kolom yang salah dan data tidak masuk daftar. | Pesan *"Nama pelanggan wajib diisi."*, *"Nomor meja wajib diisi."*, dan *"Jumlah harus antara 1 hingga 20 cup."* tampil. | **Lulus** |
| **TC-04** | Pembaruan status pesanan dan sinkronisasi daftar | Pesanan `ORD-101` berstatus awal *Menunggu*. | Klik `ORD-101`, tekan tombol **Tandai Siap Diambil**, lalu tekan tombol kembali (`Back`). | Status `ORD-101` pada halaman detail berubah menjadi *Siap Diambil* dan daftar utama ikut terbarui. | Status pada detail dan daftar utama langsung sinkron menjadi *Siap Diambil* (`IT-02` lulus). | **Lulus** |
| **TC-05** | Filter status pesanan & keadaan kosong | Daftar memiliki pesanan berstatus *Menunggu* dan *Sedang Diracik*. | Pilih chip filter **Sedang Diracik**, lalu pilih filter yang tidak memiliki item (atau hapus item hingga kosong). | Filter menampilkan item sesuai status; saat hasil filter kosong, muncul kartu penjelasan dan tombol **Reset Filter**. | Filter menyaring daftar dengan tepat dan menampilkan kartu keadaan kosong beserta tombol **Reset Filter**. | **Lulus** |
| **TC-06** | Penanganan keadaan gagal koneksi (*Error State*) | Halaman utama terbuka. | Tekan ikon gangguan koneksi (`wifi_off`) pada `AppBar`, amati pesan error, lalu tekan **Coba Lagi**. | Muncul kartu error dengan pesan aman tanpa stack trace dan tombol **Coba Lagi** memulihkan daftar. | Kartu error tampil jelas dan penekanan tombol **Coba Lagi** memulihkan data antrean normal. | **Lulus** |
| **TC-07** | Tata letak responsif layar sempit (`400 px`) & lebar (`900 px`) | Aplikasi dijalankan pada jendela Chrome / `WidgetTester`. | Atur ukuran tampilan ke `400x800 px`, lalu ubah ke `900x800 px`. | Pada `400 px` tampil 1 kolom vertikal; pada `900 px` tampil 2 kolom berdampingan tanpa `RenderFlex overflowed`. | Pergantian 1 kolom ke 2 kolom berjalan mulus dan `IT-03` lulus tanpa exception overflow. | **Lulus** |
| **TC-08** | Instalasi dan pengujian APK pada perangkat fisik Android beragam ukuran | Android SDK & perangkat fisik Android tersedia. | Jalankan `flutter build apk --release` dan pasang pada perangkat fisik Android multi-ukuran. | Aplikasi terpasang dan berjalan lancar di perangkat fisik. | Belum dijalankan pada perangkat fisik (pengujian baru dilakukan pada Web Chrome dan simulasi ukuran layar). | **Belum diuji** |

---

## 3. Bukti Pengujian

| ID Test Case | Nama Berkas Bukti | Informasi yang Dibuktikan |
| :---: | :--- | :--- |
| `TC-01` s.d. `TC-07` | `bukti-pengujian/log-verifikasi-dan-test.md` | Rekaman keluaran `flutter analyze` (`No issues found!`), keluaran `flutter test` (`All tests passed!`), serta verifikasi alur fungsional setiap skenario uji. |

---

## 4. Pemeriksaan Project

| Perintah atau Pemeriksaan | Hasil Aktual | Catatan |
| :--- | :--- | :--- |
| `flutter pub get` | `Got dependencies!` (exit code 0) | Seluruh dependency terpasang tanpa konflik versi. |
| `flutter analyze` | `No issues found!` (ran in 1.8s) | Tidak ditemukan error sintaks, warning lint, maupun dead code. |
| `flutter test` | `00:02 +3: All tests passed!` | Ketiga pengujian otomatis (`IT-01`, `IT-02`, `IT-03`) lulus 100%. |
| Menjalankan alur utama (`flutter run -d chrome`) | Berhasil dijalankan dan seluruh skenario `TC-01` s.d. `TC-07` berfungsi sesuai harapan. | Tidak ada exception di konsol peramban maupun terminal. |

---

## 5. Batasan Pengujian

* **Target Perangkat Fisik (`TC-08`):** Pengujian langsung pada perangkat fisik smartphone Android/iOS dengan variasi rasio aspek belum dilakukan karena keterbatasan perangkat uji; pengujian responsivitas telah divalidasi melalui pengaturan viewport `400 px` dan `900 px` pada `WidgetTester` dan Chrome DevTools.
* **Integrasi Backend REST API Produksi:** Penyimpanan data saat ini diuji pada `PesananRepository` lokal di memori; pengujian beban jaringan nyata ke server produksi belum dilakukan.

---

## 6. Catatan

Seluruh hasil pada tabel di atas dicatat berdasarkan eksekusi aktual pada kode `v1.0.0-rc.1`. Skenario `TC-08` ditandai secara jujur sebagai **Belum diuji** dan dimasukkan ke dalam daftar `tindak-lanjut.md` untuk ditindaklanjuti sebelum pengumpulan akhir UAS.