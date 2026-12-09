# Laporan Project Akhir Individu — UAS Pertemuan 16

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Mata Kuliah** | USA-WP2360241 — Pemrograman Aplikasi Bergerak |
| **Versi Final** | `1.0.0` (Milestone M10 — Final Release) |

---

## 1. Judul

**Kumo Mentai: Aplikasi Pemesanan dan Pemantauan Pesanan Dimsum Mentai**

---

## 2. Pendahuluan

Project ini ditujukan bagi **pelanggan dan admin dapur usaha mikro Dimsum Mentai (Kumo Mentai)** yang mengalami **kesulitan pencatatan pesanan secara manual melalui pesan chat terpisah, kesalahan format data pemesanan, serta ketidaksinkronan status pengerjaan pesanan antara pelanggan dan dapur**. Aplikasi membantu pengguna untuk **mencatat pesanan baru dengan validasi input yang terstruktur, memverifikasi lampiran bukti pembayaran, mencari dan menyaring daftar pesanan berdasarkan status pengerjaan, serta memperbarui progres pesanan secara akurat** melalui fitur **Daftar Pesanan Terintegrasi, Pencarian & Filter Status, Detail Pesanan, dan Formulir Pemesanan Tervalidasi**.

---

## 3. Metodologi

### 3.1 Kebutuhan

Kebutuhan sistem dirumuskan berdasarkan analisis proses bisnis pemesanan dan operasional dapur Kumo Mentai pada dokumen kebutuhan (Tugas 4–6) dan disempurnakan melalui hasil pengujian Pertemuan 12–15:

| ID Kebutuhan | Rumusan Kebutuhan | Prioritas | Sumber Kebutuhan |
| :--- | :--- | :---: | :--- |
| `F-01` | Sistem menampilkan seluruh daftar pesanan dimsum mentai lengkap dengan kode pesanan, menu, porsi, total tagihan, dan status pengerjaan. | Tinggi | Analisis proses bisnis admin dapur (Tugas 4 & 10) |
| `F-02` | Admin dapat mencari pesanan berdasarkan nama pemesan, kode `KM-xxx`, atau menu serta menyaring daftar berdasarkan status (`Menunggu`, `Diproses`, `Diantar`, `Selesai`). | Tinggi | Operasional pemantauan antrean dapur & tindak lanjut Tugas 15 |
| `F-03` | Pelanggan dapat membuat pesanan baru dengan validasi kolom wajib, batas panjang teks, format nomor WhatsApp, rentang porsi (`1–50`), serta pencegahan klik ganda. | Tinggi | Validasi & keamanan praktis (Tugas 12 & 13) |
| `F-04` | Sistem memvalidasi format berkas gambar (`.jpg`, `.png`, `.webp`) dan ukuran maksimal `5 MB` untuk lampiran bukti pembayaran. | Sedang | Integrasi fitur perangkat kamera/galeri (Tugas 11 & 12) |
| `F-05` | Admin dapat membuka detail pesanan berdasarkan `id` unik, memperbarui status pengerjaan hingga langsung tercermin di daftar, serta menerima dialog konfirmasi sebelum menandai `Selesai`. | Tinggi | Sinkronisasi lintas halaman & tindak lanjut Tugas 15 |
| `F-06` | Antarmuka menyesuaikan tata letak secara responsif pada layar sempit (`400 px`) maupun layar lebar (`>= 720 px`) tanpa overflow. | Sedang | Penyempurnaan UI/UX & aksesibilitas (Tugas 14) |
| `F-07` | Aplikasi membedakan keadaan memuat (*loading*), daftar kosong (*empty*), dan gangguan koneksi (*error*) disertai tombol pemulihan. | Sedang | Keandalan pengalaman pengguna (Tugas 9 & 14) |

### 3.2 Rancangan dan Keputusan Teknis

```mermaid
flowchart TB
    subgraph UI["Lapisan Antarmuka (final-app/lib/main.dart)"]
        LIST["HalamanDaftarPesananPage<br>(Daftar, Search Bar, FilterChip, LayoutBuilder)"]
        DETAIL["HalamanDetailPesananPage<br>(Detail via ID & Konfirmasi Status Selesai)"]
        FORM["HalamanFormPesananPage<br>(Form Pemesanan & Pilihan Bukti Bayar)"]
    end

    subgraph VALIDATOR["Lapisan Validasi (final-app/lib/validators/)"]
        VAL["PesananValidator<br>(Nama, WhatsApp, Porsi, Alamat, File)"]
    end

    subgraph SERVICE["Lapisan Single Source of Truth (final-app/lib/services/)"]
        REPO["PesananRepository (ChangeNotifier)<br>(daftarTersaring, tambahPesanan, ubahStatusPesanan)"]
    end

    subgraph MODEL["Lapisan Kontrak Data (final-app/lib/models/)"]
        MOD["PesananKumo & enum StatusPesanan"]
    end

    LIST <-->|"AnimatedBuilder & notifyListeners()"| REPO
    DETAIL <-->|"cariById(id) & ubahStatusPesanan()"| REPO
    FORM -->|"Validasi input"| VAL
    FORM -->|"tambahPesanan()"| REPO
    REPO --> MOD
```

Keputusan teknis utama pada pengembangan aplikasi ini adalah sebagai berikut:

1. **Penyatuan Model Data dan Sumber Data Tunggal:** Untuk memenuhi kebutuhan konsistensi status antarhalaman (`F-01`, `F-05`), saya memilih menyatukan seluruh atribut transaksi dalam satu kelas `PesananKumo` dengan `enum StatusPesanan` dan mengelola data melalui satu `PesananRepository` berbasis `ChangeNotifier` karena perubahan status pada halaman Detail maupun penambahan pesanan dari Form harus langsung tercermin di halaman Daftar tanpa perbedaan tipe data. Konsekuensinya, setiap pembaruan status wajib dilakukan melalui metode `copyWith()` agar objek lama tidak termutasi secara tidak sengaja.
2. **Tata Letak Responsif Berbasis `LayoutBuilder`:** Untuk memenuhi kebutuhan tampilan bebas *overflow* pada layar ponsel maupun desktop (`F-06`), saya memilih membungkus konten utama setiap halaman dengan `LayoutBuilder` dengan titik henti `constraints.maxWidth >= 720` karena pengukuran lebar ruang induk lebih akurat dibandingkan mendeteksi jenis perangkat saja. Konsekuensinya, setiap halaman perlu menyediakan susunan vertikal 1 kolom untuk layar sempit dan susunan horizontal 2 kolom (`Row` + `Expanded`) untuk layar lebar.
3. **Validasi Berlapis dan Guard Anti Double-Tap:** Untuk memenuhi integritas data pemesanan (`F-03`, `F-04`), saya memilih memisahkan aturan pemeriksaan ke kelas `PesananValidator` dan menambahkan penjaga state `_sedangMenyimpan` pada tombol simpan karena validasi yang terisolasi mudah diuji lewat unit test sekaligus mencegah pesanan ganda akibat ketukan cepat. Konsekuensinya, validasi sisi client ini tetap perlu dipasangkan dengan validasi sisi server apabila dihubungkan ke API produksi.
4. **Pembedaan Keadaan Antarmuka dan Dialog Konfirmasi:** Untuk memenuhi kejelasan umpan balik pengguna (`F-05`, `F-07`), saya memilih memisahkan tampilan `sedangMemuat`, `pesanError`, dan `daftar.isEmpty` serta menambahkan `AlertDialog` sebelum mengubah status ke `Selesai` karena kesalahan sentuh pada status akhir transaksi maupun salah tafsir antara daftar kosong dan gangguan koneksi dapat menghambat operasional dapur. Konsekuensinya, pengelola state perlu mengatur ulang flag error setiap kali pengguna menekan tombol pemulihan.

### 3.3 Implementasi

Seluruh komponen final diimplementasikan di dalam direktori `UAS-16/final-app/`:
* `lib/models/pesanan_kumo.dart` — Mendefinisikan `enum StatusPesanan` (`menunggu`, `diproses`, `diantar`, `selesai`) dan kelas `PesananKumo` beserta perhitungan otomatis `totalHargaFormatted`.
* `lib/validators/pesanan_validator.dart` — Mengimplementasikan 5 fungsi validator (`validasiNamaPemesan`, `validasiNomorWhatsApp`, `validasiJumlahPorsi`, `validasiAlamatAntar`, dan `validasiLampiranFoto`).
* `lib/services/pesanan_repository.dart` — Menyediakan satu sumber data bersama (`PesananRepository`) dengan kemampuan pencarian teks real-time, penyaringan status, penambahan pesanan baru (`KM-104`, dst.), dan pembaruan status pesanan.
* `lib/main.dart` — Menghubungkan ketiga halaman utama (`HalamanDaftarPesananPage`, `HalamanDetailPesananPage`, dan `HalamanFormPesananPage`) dalam tema Material 3 (`ColorScheme.fromSeed(seedColor: Colors.deepOrange)`) dengan ukuran target sentuh tombol minimal `48 x 48` piksel.
* `test/final_app_test.dart` — Menguji logika validator, fitur pencarian, alur end-to-end pembuatan pesanan hingga konfirmasi status selesai, keadaan kosong/gagal, dan tata letak responsif `400 px` serta `900 px`.

---

## 4. Hasil

### Pemetaan Kebutuhan ke Implementasi

| ID Kebutuhan | Kebutuhan | Fitur atau Halaman | Status | Bukti |
| :--- | :--- | :--- | :---: | :--- |
| `F-01` | Menampilkan daftar seluruh pesanan aktif lengkap dengan rincian dan total tagihan. | `HalamanDaftarPesananPage` (`final-app/lib/main.dart`) | **Selesai** | `TC-01`, `bukti-pengujian/tc01-daftar-dan-pencarian.png` |
| `F-02` | Pencarian real-time berdasarkan nama/kode `KM` dan filter berdasarkan status pengerjaan. | Panel Pencarian & `FilterChip` pada `HalamanDaftarPesananPage` & `PesananRepository` | **Selesai** | `TC-02` (`IT-01`), `bukti-pengujian/tc01-daftar-dan-pencarian.png` |
| `F-03` | Pembuatan pesanan baru dengan validasi kolom wajib, format WhatsApp, rentang porsi `1–50`, dan anti double-tap. | `HalamanFormPesananPage` & `PesananValidator` (`final-app/lib/validators/`) | **Selesai** | `TC-03`, `TC-04` (`UT-01`, `IT-02`), `bukti-pengujian/tc02-form-validasi-dan-bukti.png` |
| `F-04` | Validasi format gambar (`.jpg`, `.png`, `.webp`) dan ukuran maksimal `5 MB` untuk bukti pembayaran. | Pemilih bukti bayar pada `HalamanFormPesananPage` & `PesananValidator.validasiLampiranFoto` | **Selesai** | `TC-03` (`UT-01`), `bukti-pengujian/tc02-form-validasi-dan-bukti.png` |
| `F-05` | Halaman detail pesanan via `id`, sinkronisasi pembaruan status ke daftar, dan dialog konfirmasi status `Selesai`. | `HalamanDetailPesananPage` (`final-app/lib/main.dart`) | **Selesai** | `TC-05` (`IT-02`), `bukti-pengujian/tc03-detail-konfirmasi-status.png` |
| `F-06` | Tata letak responsif tanpa overflow pada layar sempit (`400 px`) maupun lebar (`>= 720 px`). | `LayoutBuilder` pada seluruh halaman (`final-app/lib/main.dart`) | **Selesai** | `TC-07` (`IT-04`), `bukti-pengujian/tc05-responsif-400px-900px.png` |
| `F-07` | Pembedaan tampilan keadaan memuat, daftar kosong, dan gagal koneksi beserta tombol pemulihan. | State handler pada `HalamanDaftarPesananPage` | **Selesai** | `TC-06` (`IT-03`), `bukti-pengujian/tc04-keadaan-kosong-gagal.png` |

### Implementasi Fitur

Seluruh fitur utama telah terhubung dalam satu alur kerja utuh dari awal hingga akhir:
* **Alur Pemantauan & Pencarian (`F-01`, `F-02`):** Ketika aplikasi dibuka, admin dapur langsung melihat ringkasan jumlah transaksi aktif, kolom pencarian cepat (`TextField`), deretan `FilterChip` untuk setiap status, serta kartu daftar pesanan. Mengetik kata kunci pada kolom pencarian atau memilih status filter langsung menyaring daftar secara reaktif tanpa mengubah data sumber di `PesananRepository`.
* **Alur Pemesanan & Validasi (`F-03`, `F-04`):** Menekan tombol **Buat Pesanan** membuka `HalamanFormPesananPage` yang memeriksa seluruh aturan bisnis sebelum menyimpan. Ketika seluruh masukan valid, pesanan baru langsung disisipkan ke urutan teratas `PesananRepository` dan muncul di `HalamanDaftarPesananPage` disertai `SnackBar` konfirmasi.
* **Alur Detail & Konfirmasi Status (`F-05`):** Memilih salah satu kartu pesanan mengirimkan `pesanan.id` ke `HalamanDetailPesananPage` untuk menampilkan rincian lengkap termasuk lampiran bukti pembayaran. Ketika admin menekan tombol **Ubah ke Selesai**, dialog konfirmasi muncul terlebih dahulu sebelum status diperbarui dan disinkronkan ke daftar utama.

### Hasil Pengujian

| ID Test | Skenario | Hasil yang Diharapkan | Hasil Aktual | Status | Bukti |
| :--- | :--- | :--- | :--- | :---: | :--- |
| `TC-01` | Membuka aplikasi dan memeriksa daftar 3 pesanan awal (`KM-101`, `KM-102`, `KM-103`). | Halaman utama tampil tanpa error dengan ringkasan `3 transaksi` dan kartu pesanan lengkap. | Ketiga pesanan awal tampil rapi dengan total harga terformat dan lencana status. | **Lulus** | `bukti-pengujian/tc01-daftar-dan-pencarian.png` |
| `TC-02` | Mencari pesanan dengan kata kunci `Rizky` pada kolom pencarian lalu menghapus pencarian. | Hanya kartu `KM-102 • Rizky Pratama` yang tampil; setelah dihapus, semua pesanan kembali tampil. | Penyaringan pencarian berjalan real-time dan tombol hapus mengembalikan daftar penuh (`IT-01`). | **Lulus** | `bukti-pengujian/tc01-daftar-dan-pencarian.png` |
| `TC-03` | Mengirim form kosong, nomor WA salah (`12345`), dan lampiran `.pdf` pada halaman Form. | Pesan kesalahan spesifik tampil di bawah kolom terkait dan penyimpanan dibatalkan. | Seluruh input tidak valid ditolak dengan pesan panduan yang jelas (`UT-01`). | **Lulus** | `bukti-pengujian/tc02-form-validasi-dan-bukti.png` |
| `TC-04` | Mengisi form dengan data valid (`Aisyah Triwulandari`, `081234567890`, `3` porsi) dan menyimpan. | Pesanan baru `KM-104` tersimpan dan langsung muncul pada halaman Daftar dengan status `Menunggu`. | Pesanan `KM-104` langsung muncul di daftar paling atas disertai `SnackBar` konfirmasi (`IT-02`). | **Lulus** | `bukti-pengujian/tc02-form-validasi-dan-bukti.png` |
| `TC-05` | Membuka detail `KM-104`, menekan **Ubah ke Selesai**, menyetujui dialog konfirmasi, lalu kembali ke Daftar. | Dialog konfirmasi muncul; setelah dikonfirmasi, status pada Detail dan Daftar berubah menjadi `Selesai`. | Dialog konfirmasi tampil dan status `KM-104` tersinkronisasi otomatis ke halaman Daftar (`IT-02`). | **Lulus** | `bukti-pengujian/tc03-detail-konfirmasi-status.png` |
| `TC-06` | Memilih filter status `Diantar` (0 item) dan menguji tombol simulasi gagal koneksi di AppBar. | Keadaan kosong menampilkan tombol pemulihan filter; keadaan gagal menampilkan kartu error dan tombol **Coba Lagi**. | Kedua keadaan tampil terpisah dan tombol pemulihan mengembalikan daftar normal (`IT-03`). | **Lulus** | `bukti-pengujian/tc04-keadaan-kosong-gagal.png` |
| `TC-07` | Mengubah lebar jendela peramban pada `400 px` dan `900 px` menggunakan Chrome DevTools. | Tidak terjadi overflow; lebar `400 px` tersusun 1 kolom dan lebar `900 px` tersusun 2 kolom. | Tidak ditemukan exception overflow dan peralihan 1 kolom ke 2 kolom berjalan mulus (`IT-04`). | **Lulus** | `bukti-pengujian/tc05-responsif-400px-900px.png` |
| `TC-08` | Memasang berkas `app-release.apk` dan menguji alur utama pada emulator / perangkat Android fisik. | Aplikasi terpasang di Android dan berjalan identik dengan versi Web. | Android SDK belum terpasang pada lingkungan pengembangan saat ini sehingga belum dapat dieksekusi. | **Belum diuji** | `bukti-pengujian/log-verifikasi-final.md` |

---

## 5. Pembahasan

* Pada `TC-01` hingga `TC-07`, hasil aktual **sesuai** dengan harapan karena penerapan satu sumber data (`PesananRepository`), validator input terpisah (`PesananValidator`), `LayoutBuilder`, serta pengujian otomatis `flutter test` (`5/5` lulus tanpa isu pada `flutter analyze`) memastikan alur utama berjalan konsisten dan bebas error antarmuka. Tindak lanjutnya adalah mempertahankan test suite tersebut sebagai pemeriksaan regresi setiap kali ada penambahan fitur baru.
* Pada `TC-08`, hasil aktual **belum diuji** karena lingkungan komputer pengembangan saat ini belum dilengkapi Android SDK dan emulator Android (`flutter doctor` difokuskan pada target Web Chrome). Tindak lanjutnya adalah melengkapi instalasi Android SDK sebelum distribusi APK ke perangkat seluler admin dapur.

---

## 6. Kesimpulan

* **Ketercapaian CPMK-5:** Seluruh capaian pembelajaran CPMK-5 tercapai melalui aplikasi final `Kumo Mentai v1.0.0` pada `final-app/` yang memenuhi kebutuhan fungsional pemesanan dimsum mentai (`F-01` s.d. `F-07`), lolos pemeriksaan statis `flutter analyze` (`No issues found!`), lulus 5 skenario pengujian otomatis `flutter test`, serta dilengkapi dokumentasi penggunaan dan bukti pengujian yang dapat diverifikasi langsung dari repositori.
* **Batasan:** Penyimpanan data pada versi `1.0.0` masih bersifat *in-memory* pada sesi berjalan (kembali ke data awal saat tab browser di-refresh), pemilihan bukti pembayaran menggunakan simulasi berkas tervalidasi agar kompatibel di web desktop, dan pengujian APK pada emulator/perangkat Android fisik belum dijalankan karena keterbatasan Android SDK lokal.
* **Refleksi dan Kontribusi Individu:** Kontribusi saya mencakup perancangan model data `PesananKumo`, pembangunan sumber data tunggal `PesananRepository`, implementasi validator berlapis `PesananValidator`, penyempurnaan antarmuka responsif dan aksesibilitas pada ketiga halaman utama, penulisan 5 pengujian otomatis pada `final_app_test.dart`, serta pelaksanaan pengujian dan penyusunan dokumentasi akhir. Dari hasil pengujian, saya mengetahui bahwa menyatukan model data dan sumber state sejak awal mencegah ketidaksinkronan status lintas halaman sekaligus mempermudah pengujian otomatis. Pengembangan berikutnya yang perlu diprioritaskan adalah menghubungkan `PesananRepository` ke layanan REST API backend persisten dengan autentikasi `flutter_secure_storage` serta menjalankan pengujian berkas APK pada perangkat Android fisik karena kedua hal tersebut dibutuhkan agar riwayat transaksi dapur tersimpan permanen dalam operasional harian.

---

Deklarasi penggunaan AI: Gemini — membantu menyusun kerangka laporan akhir sesuai template Pertemuan 16 dan mereview kelengkapan pengujian widget test; seluruh implementasi kode aplikasi final, eksekusi flutter analyze dan flutter test, pengambilan tangkapan layar bukti pengujian, serta analisis evaluasi dilakukan dan diverifikasi oleh penulis.