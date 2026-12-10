```markdown
# Catatan Pengujian Project — Kantin Kampus Digital

* **Nama:** Reina Anatasya Kusumah Putri
* **NIM:** 230660221103
* **Kelas:** SI-VIIB

---

## 1. Informasi Pengujian

| Bagian | Isi |
| :--- | :--- |
| **Nama Aplikasi** | Kantin Kampus Digital |
| **Versi atau Commit yang Diuji** | `1.0.0-rc.1` (Branch `230660221103`) |
| **Tanggal Pengujian** | 23 Desember 2026 |
| **Target Pengujian** | Google Chrome (`flutter run -d chrome` pada macOS) & Simulasi `flutter_test` |
| **Versi Flutter dan Dart** | Flutter `3.x` / Dart `3.x` |

---

## 2. Tabel Test Case

| ID | Kebutuhan atau Fitur | Prasyarat dan Data Uji | Langkah Pengujian | Hasil yang Diharapkan | Hasil Aktual | Status |
| :--- | :--- | :--- | :--- | :--- | :--- | :---: |
| **TC-01** | **KB-01:** Menampilkan daftar pesanan awal | Aplikasi baru dibuka (`flutter run -d chrome`). | Amati halaman utama saat aplikasi selesai dimuat. | Tampil 3 pesanan awal (`KTN-001`, `KTN-002`, `KTN-003`) dengan nomor meja, menu, pemesan, dan status. | Ketiga kartu pesanan awal tampil rapi dengan warna tema Material 3 dan lencana status sesuai data. | **Lulus** |
| **TC-02** | **KB-02:** Menambah pesanan valid melalui form | Halaman utama terbuka; data uji: Nama `Reina`, Menu `Mie Ayam Bakso`, Porsi `2`, Meja `9`. | Tekan **Buat Pesanan**, isi seluruh kolom dengan data uji, lalu tekan **Simpan & Kirim ke Antrean**. | Form tertutup, muncul `SnackBar` konfirmasi, dan pesanan baru `KTN-004` tampil di urutan teratas daftar. | Pesanan `KTN-004` langsung ditambahkan di urutan paling atas daftar dengan status **Menunggu**. | **Lulus** |
| **TC-03** | **KB-03:** Membuka detail dan memperbarui status pesanan | Terdapat item `KTN-004` pada daftar pesanan. | Ketuk kartu `KTN-004`, lalu pada panel/halaman detail pilih chip status **Siap Diambil**. | Detail menampilkan data `KTN-004` yang sama, dan setelah status diubah, lencana pada daftar ikut diperbarui. | Data detail cocok dengan `KTN-004` dan status pada daftar langsung berubah menjadi **Siap Diambil**. | **Lulus** |
| **TC-04** | **KB-04:** Menyaring daftar berdasarkan status & keadaan kosong | Daftar memiliki item dengan berbagai status. | Ketuk chip filter **Menunggu**, lalu ketuk filter status yang belum memiliki item (misal saat kosong). | Daftar hanya menampilkan item berstatus **Menunggu**; jika hasil filter kosong, tampil pesan keadaan kosong dan tombol **Tampilkan Semua**. | Filter menyaring item dengan benar dan menampilkan pesan *"Belum ada pesanan pada kategori ini."* saat nihil. | **Lulus** |
| **TC-05** | **KB-02:** Validasi form kosong & pencegahan *double-submit* | Form pemesanan terbuka dalam keadaan kosong. | Tekan **Simpan & Kirim ke Antrean** tanpa mengisi form; lalu uji klik ganda cepat pada `flutter_test`. | Form menolak penyimpanan kosong dengan pesan error merah; klik ganda hanya menyimpan 1 transaksi. | Pesan wajib isi tampil pada kolom kosong dan unit/widget test mengonfirmasi hanya 1 pesanan tersimpan. | **Lulus** |
| **TC-06** | **KB-05:** Tata letak responsif layar sempit (`400px`) dan lebar (`900px`) | Aplikasi berjalan pada jendela Google Chrome. | Ubah lebar jendela browser menjadi `400px`, lalu lebarkan menjadi `900px`. | Pada `400px` tampil 1 kolom tanpa `RenderFlex overflow`; pada `900px` tampil 2 kolom (daftar + detail). | Tidak terjadi overflow pada `400px` maupun `900px`; tata letak beralih mulus pada titik henti `720px`. | **Lulus** |
| **TC-07** | **KB-05:** Penanganan keadaan gagal koneksi (*Error State*) | Halaman utama terbuka. | Tekan ikon status koneksi di pojok kanan atas `AppBar` untuk menyimulasikan koneksi terputus, lalu tekan **Coba Lagi**. | Muncul tampilan keadaan gagal dengan pesan ramah pengguna dan tombol **Coba Lagi** memulihkan daftar. | Layar menampilkan ikon gangguan jaringan dan pesan aman; tombol **Coba Lagi** mengembalikan daftar normal. | **Lulus** |
| **TC-08** | **KB-06:** Pemasangan & pengujian APK pada perangkat fisik Android | Perangkat fisik Android terhubung atau emulator aktif. | Jalankan `flutter build apk --release` dan pasang APK pada perangkat Android. | APK terpasang dan seluruh alur berjalan pada perangkat Android. | Belum dijalankan pada perangkat Android fisik karena pengujian difokuskan pada target Chrome. | **Belum Diuji** |

---

## 3. Bukti Pengujian

| ID Test Case | Nama Berkas Bukti | Informasi yang Dibuktikan |
| :--- | :--- | :--- |
| `TC-01`, `TC-06` | `bukti-pengujian/screenshot-900px.png` | Tampilan daftar pesanan awal dalam tata letak responsif 2 kolom pada lebar `900px`. |
| `TC-03`, `TC-06` | `bukti-pengujian/screenshot-400px.png` | Tampilan daftar dan detail dalam tata letak 1 kolom pada lebar sempit `400px` tanpa overflow. |
| `TC-02`, `TC-04`, `TC-07` | `bukti-pengujian/log-verifikasi-flutter.txt` | Keluaran terminal perintah `flutter analyze` (`No issues found!`) dan `flutter test` (`All tests passed!`). |

*(Seluruh berkas bukti tersimpan di folder `bukti-pengujian/` tanpa memuat token, kata sandi, maupun data pribadi sensitif.)*

---

## 4. Pemeriksaan Project

| Perintah atau Pemeriksaan | Hasil Aktual | Catatan |
| :--- | :--- | :--- |
| `flutter pub get` | Selesai dengan exit code `0` | Seluruh dependensi paket terpasang tanpa konflik versi. |
| `flutter analyze` | `No issues found!` | Tidak ditemukan error sintaks, warning tipe data, maupun pelanggaran lint. |
| `flutter test` | `00:02 +6: All tests passed!` | Seluruh 2 unit test validator dan 4 widget test alur pemesanan & regresi lulus. |
| Menjalankan alur utama (`flutter run -d chrome`) | Berjalan lancar | Seluruh alur (daftar → tambah → detail → ubah status → filter → error state) berjalan sesuai skenario. |

---

## 5. Batasan Pengujian

* **Target Perangkat Android (`TC-08`):** Pengujian utama dan build rilis dijalankan pada target Google Chrome (`flutter build web --release`). Pemasangan berkas APK pada emulator atau perangkat fisik Android belum dijalankan dan dicatat sebagai **Belum Diuji** pada tabel di atas.
* **Persistensi Data Lintas Sesi:** Pengujian dilakukan menggunakan satu sumber data state lokal di dalam aplikasi sehingga perubahan data belum diuji terhadap database backend persisten setelah halaman browser dimuat ulang.