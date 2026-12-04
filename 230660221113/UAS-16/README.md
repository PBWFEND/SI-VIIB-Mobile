# FasKampus — Aplikasi Pengajuan Peminjaman Fasilitas Kampus

## 1. Identitas Project

| Keterangan | Informasi |
|---|---|
| Nama Aplikasi | FasKampus |
| Deskripsi | Aplikasi Pengajuan Peminjaman Fasilitas Kampus |
| Nama Mahasiswa | Muhammad Andre Nugraha |
| NIM | 230660221113 |
| Program Studi | Sistem Informasi |
| Fakultas | Teknologi Informasi |
| Universitas | Universitas Sebelas April |
| Mata Kuliah | Pemrograman Aplikasi Bergerak |
| Kelas | SI-VIIB |
| Pertemuan | 16 — UAS |
| Milestone | M10 — Final Release |
| Versi Aplikasi | 1.0.0 |

## 2. Deskripsi Project

FasKampus merupakan aplikasi mobile yang dikembangkan menggunakan Flutter dan Dart untuk membantu mahasiswa serta organisasi kampus dalam mengajukan peminjaman fasilitas kampus.

Aplikasi ini dibuat untuk mempermudah proses pengajuan peminjaman fasilitas yang digunakan dalam kegiatan seperti seminar, rapat, workshop, dan kegiatan kampus lainnya.

Melalui FasKampus, pengguna dapat melihat informasi fasilitas, mengisi formulir pengajuan, mengirimkan data pengajuan, serta melihat daftar dan status pengajuan.

## 3. Fitur Utama

Fitur utama yang dikembangkan pada aplikasi FasKampus meliputi:

1. **Informasi fasilitas kampus** — menampilkan daftar fasilitas yang dapat diajukan untuk peminjaman.
2. **Formulir pengajuan** — menyediakan formulir untuk mengisi informasi peminjaman fasilitas.
3. **Pengiriman data pengajuan** — mengirimkan data pengajuan melalui REST API.
4. **Daftar pengajuan** — menampilkan informasi pengajuan yang telah dibuat.
5. **Status pengajuan** — menampilkan status pengajuan.
6. **Feedback aplikasi** — memberikan informasi ketika proses berhasil atau mengalami kegagalan.

## 4. Teknologi yang Digunakan

| Teknologi | Kegunaan |
|---|---|
| Flutter | Framework pengembangan aplikasi mobile |
| Dart | Bahasa pemrograman |
| Material Design | Komponen dan tampilan antarmuka |
| HTTP | Komunikasi aplikasi dengan REST API |
| JSON | Format pertukaran data |
| REST API | Pengambilan dan pengiriman data |
| Git dan GitHub | Pengelolaan kode sumber dan pengumpulan project |

## 5. Struktur Folder Pengumpulan

Struktur folder UAS-16 disusun sebagai berikut:

```text
UAS-16/
├── README.md
├── final-app/
│   ├── lib/
│   ├── android/
│   ├── assets/
│   ├── pubspec.yaml
│   └── file project Flutter lainnya
│
├── laporan-project.md
│
└── bukti-pengujian/
    ├── 01-halaman-utama.jpeg
    ├── 02-form-pengajuan.jpeg
    ├── 03-daftar-pengajuan.jpeg
    ├── 04-status-pengajuan.jpeg
    └── 05-error-api.jpeg
```

## 6. Prasyarat

Sebelum menjalankan aplikasi, pastikan perangkat pengembangan telah memiliki:

- Flutter SDK.
- Dart SDK.
- Android Studio atau Visual Studio Code.
- Android SDK.
- Emulator Android atau perangkat Android.
- Koneksi internet untuk mengakses REST API.

Periksa instalasi Flutter dan Dart melalui terminal:

```bash
flutter --version
dart --version
flutter doctor
```

Versi Flutter dan Dart yang digunakan untuk pengujian akhir dicatat sesuai hasil pemeriksaan pada perangkat pengembangan.

## 7. Cara Menjalankan Aplikasi

Ikuti langkah berikut untuk menjalankan FasKampus.

### 7.1 Masuk ke Folder Project

Buka terminal, kemudian masuk ke folder aplikasi:

```bash
cd UAS-16/final-app
```

### 7.2 Memasang Dependency

Jalankan perintah:

```bash
flutter pub get
```

Perintah tersebut digunakan untuk mengunduh dan memasang package yang dibutuhkan oleh project berdasarkan konfigurasi `pubspec.yaml`.

### 7.3 Memeriksa Perangkat

Periksa perangkat yang tersedia:

```bash
flutter devices
```

Pastikan emulator atau perangkat Android sudah terhubung.

### 7.4 Menjalankan Aplikasi

Untuk menjalankan aplikasi pada perangkat yang tersedia:

```bash
flutter run
```

Jika project dijalankan melalui Google Chrome dan konfigurasi project mendukung target web:

```bash
flutter run -d chrome
```

### 7.5 Pemeriksaan Kode

Untuk memeriksa kode sumber:

```bash
flutter analyze
```

Jika project memiliki file pengujian:

```bash
flutter test
```

Catat hasil pemeriksaan berdasarkan perintah yang benar-benar dijalankan.

## 8. Konfigurasi REST API

FasKampus menggunakan REST API untuk mendukung proses pengambilan dan pengiriman data pengajuan.

Endpoint yang digunakan dalam pengembangan:

```text
https://api.restful-api.dev/collections/faskampus/objects
```

Komunikasi data dilakukan menggunakan package `http` dengan format JSON.

Apabila konfigurasi service menggunakan API key melalui environment variable `RESTFUL_API_KEY`, jalankan aplikasi dengan API key yang valid:

```bash
flutter run --dart-define=RESTFUL_API_KEY="API_KEY_BARU"
```

Ganti `API_KEY_BARU` dengan API key yang valid pada lingkungan pengembangan.

**Perhatian keamanan:**
- Jangan menuliskan API key asli di README.
- Jangan mengunggah token atau informasi rahasia ke GitHub.
- Jangan menyimpan API key pribadi di dalam dokumentasi atau screenshot.
- Untuk penggunaan produksi, pengelolaan kredensial sebaiknya dilakukan melalui backend yang aman.

## 9. Alur Penggunaan Aplikasi

Secara umum, alur penggunaan FasKampus adalah:

1. Pengguna membuka aplikasi FasKampus.
2. Pengguna melihat halaman utama dan informasi fasilitas kampus.
3. Pengguna memilih fasilitas yang ingin diajukan.
4. Pengguna mengisi formulir pengajuan sesuai kebutuhan.
5. Pengguna mengirimkan data pengajuan.
6. Pengguna membuka daftar pengajuan untuk melihat data yang telah dikirim.
7. Pengguna melihat informasi status pengajuan.

Aplikasi juga menyediakan feedback ketika proses komunikasi dengan REST API mengalami kegagalan.

## 10. Bukti Pengujian

Pengujian dilakukan untuk memastikan fitur utama aplikasi berjalan sesuai kebutuhan.

| ID | Skenario Pengujian | Hasil |
|---|---|---|
| TC-01 | Membuka halaman utama dan melihat fasilitas | Lulus |
| TC-02 | Membuka dan mengisi formulir pengajuan | Lulus |
| TC-03 | Mengirimkan data pengajuan | Lulus |
| TC-04 | Melihat daftar dan status pengajuan | Lulus |
| TC-05 | Menguji penanganan kegagalan API | Lulus |

Bukti pengujian disimpan pada folder `bukti-pengujian/` dengan nama file:

- `01-halaman-utama.jpeg`
- `02-form-pengajuan.jpeg`
- `03-daftar-pengajuan.jpeg`
- `04-status-pengajuan.jpeg`
- `05-error-api.jpeg`

Seluruh bukti harus berasal dari hasil pengujian aplikasi yang sebenarnya.

## 11. Batasan Project

Beberapa batasan aplikasi FasKampus yang masih dapat dikembangkan lebih lanjut adalah:

1. Aplikasi membutuhkan koneksi internet untuk berkomunikasi dengan REST API.
2. Ketersediaan data bergantung pada layanan REST API yang digunakan.
3. Keamanan pengelolaan API key masih perlu ditingkatkan untuk penggunaan produksi.
4. Pengembangan proses persetujuan pengajuan oleh pihak pengelola kampus masih dapat disempurnakan.
5. Validasi formulir dan penanganan kondisi jaringan masih dapat ditingkatkan.

Batasan tersebut menjadi bahan evaluasi dan pengembangan aplikasi selanjutnya.

## 12. Dokumentasi Project

Dokumen pendukung pengumpulan UAS:

| Nama Berkas | Keterangan |
|---|---|
| `README.md` | Identitas dan petunjuk penggunaan project |
| `laporan-project.md` | Laporan akhir pengembangan FasKampus |
| `bukti-pengujian/` | Bukti hasil pengujian fitur utama |
| `final-app/` | Kode sumber lengkap aplikasi Flutter |

## 13. Deklarasi Penggunaan AI

Dalam proses pengerjaan project dan penyusunan dokumentasi, saya menggunakan ChatGPT sebagai alat bantu untuk memahami materi perkuliahan, menyusun kerangka dokumentasi, membuat rancangan skenario pengujian, serta memeriksa kelengkapan laporan.

Penggunaan AI dilakukan sebagai pendamping pembelajaran. Saya tetap bertanggung jawab atas kode sumber, implementasi aplikasi, hasil pengujian, dan seluruh berkas yang dikumpulkan.

---
