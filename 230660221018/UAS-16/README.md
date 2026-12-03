# SIPORA — Sistem Informasi Pengajuan Surat Observasi dan Riset Akademik

## 1. Identitas Project

| Keterangan | Informasi |
|---|---|
| Nama | **Intan Kartika** |
| NIM | **230660221018** |
| Kelas | SI-VIIB |
| Mata Kuliah | Pemrograman Web Frontend / Pengembangan Aplikasi Mobile |
| Nama Aplikasi | SIPORA |
| Kepanjangan | Sistem Informasi Pengajuan Surat Observasi dan Riset Akademik |
| Framework | Flutter |
| Bahasa Pemrograman | Dart |
| Versi Aplikasi | `1.0.0+1` |

## 2. Deskripsi Project

SIPORA merupakan aplikasi berbasis mobile yang dikembangkan untuk membantu mahasiswa dalam mengelola pengajuan surat observasi dan riset akademik.

Aplikasi ini menyediakan fasilitas pengelolaan data pengajuan yang mencakup proses menampilkan daftar, menambahkan data, melihat detail, memperbarui, dan menghapus pengajuan. Pengelolaan data tersebut didukung oleh integrasi REST API.

SIPORA dikembangkan menggunakan Flutter dan Dart dengan tiga halaman utama, yaitu Beranda, Pengajuan, dan Akun.

## 3. Tujuan Pengembangan

Tujuan pengembangan aplikasi SIPORA adalah:

1. Menyediakan sarana pengelolaan data pengajuan surat observasi dan riset akademik.
2. Memudahkan pengguna dalam melihat dan mengelola informasi pengajuan.
3. Menerapkan komunikasi REST API dalam proses pengelolaan data.
4. Mengembangkan aplikasi dengan antarmuka yang menyesuaikan ukuran layar perangkat.

## 4. Teknologi yang Digunakan

| Teknologi atau Package | Kegunaan |
|---|---|
| Flutter | Framework untuk pengembangan antarmuka aplikasi. |
| Dart | Bahasa pemrograman yang digunakan dalam project. |
| `http` | Melakukan komunikasi HTTP dengan REST API. |
| `file_picker` | Memilih dokumen dari perangkat. |
| `file_saver` | Mendukung proses penyimpanan berkas. |
| `screenshot` | Mendukung pengambilan tangkapan layar. |
| `web` | Mendukung kebutuhan terkait platform Web. |
| `cupertino_icons` | Menyediakan ikon bergaya Cupertino. |
| `flutter_test` | Menjalankan pengujian otomatis aplikasi. |
| `flutter_lints` | Membantu pemeriksaan kualitas kode. |

**Layanan API:** RESTful API Dev.

## 5. Fitur Utama

### A. Beranda
- Menampilkan halaman utama aplikasi.
- Menyediakan informasi ringkas mengenai pengajuan.
- Menampilkan statistik menggunakan data lokal atau contoh.

### B. Pengajuan
- Menampilkan daftar data pengajuan.
- Menambahkan data pengajuan.
- Melihat detail pengajuan.
- Memperbarui data pengajuan.
- Menghapus data pengajuan.
- Melakukan validasi formulir.
- Memilih dokumen pendukung.

### C. Akun
- Menampilkan halaman informasi akun pengguna.

### D. Navigasi Responsif

Aplikasi menggunakan:
- `NavigationBar` untuk lebar layar kurang dari 720 piksel.
- `NavigationRail` untuk lebar layar 720 piksel atau lebih.

## 6. Struktur Project

Folder utama pengumpulan UAS-16 disusun sebagai berikut:

```text
UAS-16/
├── README.md
├── final-app/
│   ├── android/
│   ├── ios/
│   ├── lib/
│   ├── web/
│   ├── test/
│   ├── pubspec.yaml
│   ├── pubspec.lock
│   └── ...
├── laporan-project.md
└── bukti-pengujian/
    ├── README.md
    ├── TC-01-daftar-pengajuan.jpeg
    ├── TC-02-tambah-pengajuan.jpeg
    ├── TC-03-validasi-form.jpeg
    ├── TC-04-detail-pengajuan.jpeg
    ├── TC-05-edit-pengajuan.jpeg
    ├── TC-06-hapus-pengajuan.jpeg
    ├── beranda.jpeg
    └── akun.jpeg
```

Keterangan:
- `final-app/` berisi source code dan konfigurasi project Flutter.
- `laporan-project.md` berisi laporan akhir pengembangan SIPORA.
- `bukti-pengujian/` berisi tangkapan layar sebagai bukti pengujian aplikasi.
- Folder hasil generate seperti `build/` dan `.dart_tool/` tidak disertakan dalam pengumpulan.

## 7. Persyaratan dan Cara Menjalankan Aplikasi

### A. Persyaratan

Sebelum menjalankan aplikasi, pastikan perangkat pengembangan telah memiliki:

- Flutter SDK.
- Dart SDK yang sesuai dengan ketentuan pada `pubspec.yaml`.
- Visual Studio Code atau IDE lain yang mendukung Flutter.
- Koneksi internet untuk mengakses layanan REST API.
- Browser atau perangkat yang telah dikonfigurasi sebagai target Flutter.

### B. Mengambil Dependency

Buka terminal pada direktori `final-app/`, kemudian jalankan:

```bash
flutter pub get
```

Perintah tersebut digunakan untuk mengambil dependency yang dibutuhkan oleh project.

### C. Konfigurasi API Key

Aplikasi menggunakan konfigurasi API key melalui:

```dart
String.fromEnvironment('SIPORA_API_KEY')
```

API key disediakan melalui parameter `--dart-define` ketika aplikasi dijalankan.

Contoh:

```bash
flutter run --dart-define=SIPORA_API_KEY=API_KEY_KAMU
```

Ganti `API_KEY_KAMU` dengan API key yang valid. Jangan menuliskan API key asli secara langsung pada README, source code, atau repositori publik.

### D. Menjalankan Aplikasi

Setelah dependency dan konfigurasi API disiapkan, jalankan:

```bash
flutter run --dart-define=SIPORA_API_KEY=API_KEY_KAMU
```

Perintah tersebut menjalankan aplikasi pada perangkat atau target yang dipilih dan tersedia dalam konfigurasi Flutter.

## 8. Hasil Pengujian

Pengujian SIPORA dilakukan melalui pengujian fungsional manual, pemeriksaan kode, dan pengujian otomatis.

### A. Pengujian Fungsional Manual

Enam skenario pengujian manual telah dilakukan dengan hasil sebagai berikut:

| ID | Skenario Pengujian | Hasil |
|---|---|---|
| TC-01 | Menampilkan daftar pengajuan | Lulus |
| TC-02 | Menambahkan data pengajuan | Lulus |
| TC-03 | Validasi formulir pengajuan | Lulus |
| TC-04 | Melihat detail pengajuan | Lulus |
| TC-05 | Mengubah data pengajuan | Lulus |
| TC-06 | Menghapus data pengajuan | Lulus |

### B. Pemeriksaan Project

| Perintah | Hasil |
|---|---|
| `flutter pub get` | Berhasil |
| `flutter analyze` | Berhasil — No issues found! |
| `flutter test` | Berhasil — 4 pengujian otomatis lulus. |

Bukti pengujian lebih lengkap dapat dilihat pada folder `bukti-pengujian/` dan dokumen `laporan-project.md`.

## 9. Batasan Aplikasi

Beberapa bagian aplikasi masih memiliki keterbatasan yang menjadi bahan evaluasi untuk pengembangan berikutnya.

1. Statistik pada halaman Beranda masih menggunakan data lokal atau contoh dan belum sepenuhnya terintegrasi dengan REST API.
2. Pemilihan dokumen pendukung baru menyimpan nama file dan belum mendukung proses unggah berkas secara aktual ke server.
3. Pengelolaan data masih menggunakan RESTful API Dev, sehingga belum menggunakan backend produksi khusus.
4. Pengujian kompatibilitas pada berbagai perangkat dan ukuran layar belum terdokumentasi secara menyeluruh.

## 10. Pengembangan Selanjutnya

Beberapa pengembangan yang dapat dilakukan untuk meningkatkan kemampuan aplikasi SIPORA antara lain:

- Mengintegrasikan statistik Beranda dengan data dari REST API.
- Mengimplementasikan proses unggah dokumen ke server.
- Mengevaluasi penggunaan backend produksi.
- Meningkatkan keamanan pengelolaan API key.
- Melakukan pengujian pada lebih banyak perangkat dan ukuran layar.

## 11. Versi Aplikasi

Versi aplikasi yang tercantum pada `pubspec.yaml`:

```yaml
version: 1.0.0+1
```

Versi tersebut merupakan versi yang dideklarasikan dalam konfigurasi project.

## 12. Pernyataan Penggunaan AI

Dalam proses pengerjaan project ini, ChatGPT digunakan sebagai alat bantu untuk berdiskusi, memeriksa kelengkapan dokumentasi, dan membantu penyusunan laporan serta petunjuk penggunaan aplikasi.

Pengembangan, pemahaman implementasi, pemeriksaan hasil, dan tanggung jawab terhadap project tetap dilakukan oleh penulis.

---

**SIPORA — Sistem Informasi Pengajuan Surat Observasi dan Riset Akademik**
