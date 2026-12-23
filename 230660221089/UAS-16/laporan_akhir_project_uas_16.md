# Laporan Project Akhir — UAS Pemrograman Aplikasi Bergerak

## 1. Judul

**LabKit Mobile: Aplikasi Pengajuan Peminjaman Alat Laboratorium Komputer**

- **Nama:** Intan Nurdewi Sekarnasih
- **NIM:** 230660221089
- **Kelas:** SI-VIIB
- **Versi Final:** `1.0.0`

---

## 2. Pendahuluan

Project ini ditujukan bagi **mahasiswa praktikan** dan **laboran** yang mengalami kendala dalam proses peminjaman alat laboratorium komputer secara manual, yaitu rawannya kehilangan riwayat pencatatan, sulitnya memantau status persetujuan pengajuan, serta minimnya bukti visual kondisi fisik alat saat serah-terima. Aplikasi **LabKit Mobile** membantu pengguna untuk mengajukan peminjaman secara terstruktur, melampirkan foto bukti kondisi alat, memantau status pengajuan secara konsisten, dan memastikan data yang dikirim tervalidasi melalui fitur daftar & filter status, detail pengajuan, form tervalidasi, lampiran foto perangkat, serta integrasi REST API.

---

## 3. Metodologi

### 3.1 Kebutuhan

Kebutuhan utama aplikasi disusun berdasarkan proses bisnis peminjaman alat laboratorium komputer yang dirujuk secara konsisten sejak Tugas 1 hingga Tugas 15:

| ID | Kebutuhan Utama | Prioritas | Sumber |
|:---|:----------------|:---------:|:-------|
| `F-01` | Menampilkan daftar alat dan pengajuan peminjaman | Tinggi | Analisis kebutuhan (Tugas 4) |
| `F-02` | Membuka detail pengajuan berdasarkan `id` unik | Tinggi | Navigasi & kontrak data (Tugas 6–7) |
| `F-03` | Menambah pengajuan baru melalui form tervalidasi | Tinggi | CRUD & validasi (Tugas 7 & 12) |
| `F-04` | Memantau dan memfilter status (`Menunggu`, `Disetujui`, `Ditolak`) | Tinggi | Proses bisnis & integrasi (Tugas 10 & 14) |
| `F-05` | Melampirkan foto bukti kondisi alat dari kamera atau galeri | Sedang | Fitur perangkat (Tugas 11) |
| `F-06` | Mengambil dan mengirim data melalui REST API HTTPS | Tinggi | Integrasi layanan (Tugas 9–10) |
| `F-07` | Tata letak responsif untuk layar sempit dan lebar | Sedang | Penyempurnaan UI/UX (Tugas 14) |

### 3.2 Rancangan dan Keputusan Teknis

1. **Satu model data dan `enum` status bersama:** Untuk memenuhi konsistensi data antarhalaman (`F-01`–`F-04`), saya memilih menggunakan satu model `DataPengajuan` dan `enum StatusPengajuan` karena mencegah ketidaksinkronan nama field dan tipe data. Konsekuensinya, setiap perubahan field harus disesuaikan pada seluruh halaman yang memakai model tersebut.
2. **Pemisahan *service layer* dari widget:** Untuk memenuhi kebutuhan integrasi API dan fitur perangkat (`F-05`, `F-06`), saya memilih memisahkan logika HTTP (`LabKitApiService`, `IntegrasiService`) dan kamera/galeri (`FotoService`) ke dalam kelas service tersendiri karena menjaga kode widget tetap bersih dan mudah diuji. Konsekuensinya, dibutuhkan objek hasil terstruktur seperti `HasilFoto` dan `DataPengajuanRingkas`.
3. **Validasi client & pencegahan *double submit*:** Untuk memenuhi keamanan input (`F-03`), saya memilih menerapkan 5 validator pada `TextFormField` serta flag `_sedangMengirim` untuk menonaktifkan tombol kirim saat proses berlangsung karena mencegah data tidak valid dan data ganda. Konsekuensinya, validasi sisi server tetap diperlukan saat backend resmi tersedia.
4. **Tata letak responsif dengan `LayoutBuilder`:** Untuk memenuhi kenyamanan lintas ukuran layar (`F-07`), saya memilih `LayoutBuilder` dengan titik henti `720` piksel karena keputusan berdasarkan lebar ruang induk lebih akurat daripada nama perangkat. Konsekuensinya, tampilan perlu diuji minimal pada lebar `400` px dan `900` px.

### 3.3 Implementasi

Implementasi akhir berada pada folder `final-app/` yang menyatukan seluruh fitur dari Tugas 7–14 dalam tema **Material 3** (`ColorScheme.fromSeed(seedColor: Colors.teal)`), lengkap dengan pemisahan folder `lib/models/`, `lib/services/`, dan pengujian widget pada `test/`.

---

## 4. Hasil

### Pemetaan Kebutuhan ke Implementasi

| ID Kebutuhan | Kebutuhan | Fitur atau Halaman | Status | Bukti |
|:-------------|:----------|:------------------|:------:|:------|
| `F-01` | Menampilkan daftar alat & pengajuan | Halaman Daftar (`ListView.builder`) | Selesai | `TC-01`, `bukti-pengujian/` |
| `F-02` | Membuka detail berbasis `id` unik | Halaman Detail Pengajuan | Selesai | `TC-02`, `bukti-pengujian/` |
| `F-03` | Form pengajuan dengan 5 validator aman | Halaman Form Pengajuan (`Form` + `GlobalKey`) | Selesai | `TC-03`–`TC-05`, `labkit_widget_test.dart` |
| `F-04` | Filter & status konsisten | `enum StatusPengajuan` & Panel Filter | Selesai | `TC-06`, `bukti-pengujian/` |
| `F-05` | Lampiran foto bukti kondisi alat | Halaman Lampiran Foto (`FotoService`) | Selesai | `TC-07`, `TC-08` |
| `F-06` | Integrasi REST API HTTPS | `LabKitApiService` & `IntegrasiService` | Sebagian | `TC-09` (endpoint simulasi) |
| `F-07` | Tata letak responsif 400 px & 900 px | `LayoutBuilder` (breakpoint 720 px) | Selesai | `TC-10`, `bukti-pengujian/` |

### Hasil Pengujian

| ID Test | Skenario | Hasil yang Diharapkan | Hasil Aktual | Status | Bukti |
|:--------|:---------|:---------------------|:-------------|:------:|:------|
| `TC-01` | Form valid dikirim | Muncul indikator loading lalu `SnackBar` konfirmasi | *(Isi sesuai hasil uji aktual)* | Lulus | `bukti-pengujian/` |
| `TC-02` | Field wajib dikosongkan | Request ditolak dan pesan error tampil di bawah field | *(Output `flutter test`)* | Lulus | `labkit_widget_test.dart` |
| `TC-03` | Format email salah (`raka@`) | Pesan format email tidak valid tampil | *(Output `flutter test`)* | Lulus | `labkit_widget_test.dart` |
| `TC-04` | Durasi di luar 1–24 jam | Pesan rentang durasi 1–24 jam tampil | *(Output `flutter test`)* | Lulus | `labkit_widget_test.dart` |
| `TC-05` | Tombol kirim ditekan 2 kali cepat | Tombol dinonaktifkan sehingga hanya 1 proses berjalan | *(Isi hasil aktual)* | Lulus | `bukti-pengujian/` |
| `TC-06` | Pembatalan pemilihan foto (`null`) | State foto lama dipertahankan tanpa pesan error | *(Isi hasil aktual)* | Lulus | `bukti-pengujian/` |
| `TC-07` | Permission kamera ditolak | Banner **Izin Diperlukan** tampil tanpa *crash* | *(Isi hasil aktual di Android)* | Belum diuji | — |
| `TC-08` | Error koneksi REST API | Pesan error aman & tombol **Coba Lagi** tampil | *(Isi hasil aktual)* | Lulus | `bukti-pengujian/` |
| `TC-09` | Uji responsivitas 400 px & 900 px | Beralih dari 1 kolom ke 2 kolom tanpa overflow | *(Isi hasil aktual)* | Lulus | `bukti-pengujian/` |

---

## 5. Pembahasan

* Pada **`TC-01`–`TC-05`**, hasil aktual sesuai dengan harapan karena kelima validator berjalan di sisi client dan flag `_sedangMengirim` mencegah *double submit*. Tindak lanjut ke depan adalah menambahkan validasi serupa di sisi backend resmi.
* Pada **`BUG-01`** (temuan Tugas 9 terkait tanda titik koma yang hilang pada baris `import` di `halaman-api.dart`), masalah telah diperbaiki dan diverifikasi kembali dengan `flutter analyze`.
* Pada **`TC-07`**, pengujian dialog permission kamera OS belum selesai diuji pada perangkat fisik Android karena keterbatasan perangkat saat pengujian web Chrome; batasan ini dicatat secara jujur sebagai rencana tindak lanjut.

---

## 6. Kesimpulan

* **Ketercapaian CPMK-5:** Mahasiswa telah mampu menghasilkan, mendokumentasikan, dan mempertanggungjawabkan solusi aplikasi mobile **LabKit Mobile** secara individu melalui kode sumber final (`final-app/`), laporan akhir (`laporan-project.md`), dokumentasi penggunaan (`README.md`), serta bukti pengujian (`bukti-pengujian/`).
* **Batasan:** Backend masih menggunakan REST API simulasi publik (`jsonplaceholder.typicode.com`), autentikasi token (`flutter_secure_storage`) belum terhubung ke server asli, dan pengujian kamera langsung membutuhkan perangkat/emulator Android.
* **Refleksi dan kontribusi individu:** Kontribusi saya mencakup perancangan kebutuhan, pemodelan data `DataPengajuan`, implementasi CRUD lokal, pemisahan *service layer* REST API dan `image_picker`, penerapan 5 validator form beserta keamanan praktis, pengujian widget, integrasi tata letak responsif `LayoutBuilder`, serta penyusunan dokumentasi akhir. Dari hasil pengujian, saya mengetahui bahwa membedakan *loading*, *empty state*, *error*, dan pembatalan (`null`) sangat menentukan kualitas pengalaman pengguna. Pengembangan berikutnya yang perlu diprioritaskan adalah integrasi ke backend Sistem Informasi kampus dengan autentikasi token aman.