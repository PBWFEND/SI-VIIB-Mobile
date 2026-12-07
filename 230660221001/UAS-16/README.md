# UAS-16 — Sistem Penjualan Beras BSM

## Identitas
- **Nama:** Ghatan Zalfaa Kautsar
- **NIM:** 230660221001
- **Mata Kuliah:** Pemrograman Aplikasi Bergerak (PAB)

## Deskripsi Project
Aplikasi **Sistem Penjualan Beras BSM** adalah aplikasi Flutter untuk membantu **Karyawan Pabrik BSM** dalam memantau daftar pesanan beras, menyaring pesanan berdasarkan status, dan memperbarui status pesanan secara terpusat. Aplikasi menerapkan tata letak responsif menggunakan `LayoutBuilder` (1 kolom di HP, 2 kolom di Desktop/Web) serta struktur kode modular (`models/`, `pages/`, dan `widgets/`).

## Struktur Direktori
```text
UAS-16/
├── bukti-pengujian/
├── final-app/
│   ├── lib/
│   │   ├── main.dart
│   │   ├── models/
│   │   │   └── pesanan_model.dart
│   │   ├── pages/
│   │   │   ├── daftar_pesanan_page.dart
│   │   │   └── detail_pesanan_page.dart
│   │   └── widgets/
│   │       └── label_status_widget.dart
│   ├── test/
│   │   └── widget_test.dart
│   ├── .gitignore
│   ├── analysis_options.yaml
│   └── pubspec.yaml
├── laporan-project.md
└── README.md
```

## Fitur Utama
1. **Daftar Pesanan Beras:** Menampilkan daftar pesanan (`ID`, nama pemesan, berat dalam `kg`, dan status) dengan data mock awal.
2. **Filter Status Pesanan:** Menyaring pesanan berdasarkan status (`Semua`, `Diproses`, `Dikirim`, `Selesai`) menggunakan `FilterChip`.
3. **Tata Letak Responsif:** Otomatis menyesuaikan 1 kolom untuk layar `< 720px` (Mobile) dan 2 kolom untuk layar `>= 720px` (Desktop/Web) dengan `LayoutBuilder`.
4. **Detail & Pembaruan Status:** Menampilkan detail pesanan dan tombol `Tandai Selesai` yang menyinkronkan perubahan status kembali ke halaman daftar via `Navigator.pop`.

## Cara Menjalankan
1. Masuk ke direktori proyek Flutter:
   ```bash
   cd 230660221001/UAS-16/final-app
   ```
2. Unduh dependensi:
   ```bash
   flutter pub get
   ```
3. Jalankan analisis statis (hasil yang diharapkan: `No issues found!`):
   ```bash
   flutter analyze
   ```
4. Jalankan pengujian otomatis (hasil yang diharapkan: `All tests passed!` / 1 tes lulus):
   ```bash
   flutter test
   ```
5. Jalankan aplikasi (misalnya pada target Web Chrome atau perangkat yang tersedia):
   ```bash
   flutter run -d chrome
   ```
   *(Atau gunakan `flutter run` jika menjalankan pada perangkat/emulator yang terhubung).*

## Versi
`1.0.0+1` (`1.0.0` — Final Release)

## Batasan
- **Data Masih Statis (Mock Data):** Data pesanan masih didefinisikan di dalam kode (`_daftarPesanan`), belum terhubung ke REST API atau database persisten.
- **Build APK Android Belum Tersedia:** Perintah `flutter build apk` gagal dijalankan karena Android SDK belum terinstal pada environment pengembang, sehingga aplikasi difokuskan pada target Web (Chrome) dan `flutter test`.

## Deklarasi Penggunaan AI
Deklarasi penggunaan AI: AI Assistant digunakan sebagai pendamping dalam merapikan struktur modular (`models/`, `pages/`, `widgets/`), memverifikasi skenario pengujian, serta menyusun draf laporan dan README; seluruh kode, hasil pengujian (`flutter analyze` & `flutter test`), dan isi dokumentasi telah diperiksa dan diverifikasi oleh penulis.
