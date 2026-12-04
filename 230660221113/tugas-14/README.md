# Tugas 14 — Integrasi Project dan Candidate Release

**Nama:** Muhammad Andre Nugraha  
**Project:** FasKampus  
**Program Studi:** Sistem Informasi  
**Universitas:** Universitas Sebelas April

## 1. Deskripsi

Tugas 14 merupakan tahap integrasi dan penyempurnaan project FasKampus. Pada tahap ini, fitur-fitur yang telah dikembangkan sebelumnya digabungkan menjadi satu aplikasi yang dapat digunakan melalui perangkat Android.

FasKampus merupakan aplikasi pengajuan peminjaman fasilitas kampus yang menggunakan Flutter dan REST API sebagai media pengelolaan data.

## 2. Fitur Aplikasi

Fitur utama yang tersedia:

- Halaman utama aplikasi.
- Pengajuan peminjaman fasilitas kampus.
- Pengisian informasi tanggal dan waktu.
- Pengambilan data pengajuan dari REST API.
- Penyimpanan pengajuan.
- Perubahan status pengajuan.
- Penghapusan pengajuan.

## 3. Teknologi

| Teknologi | Kegunaan |
|---|---|
| Flutter | Framework aplikasi |
| Dart | Bahasa pemrograman |
| HTTP | Komunikasi dengan server |
| JSON | Format pertukaran data |
| restful-api.dev | Layanan REST API |
| Android | Platform aplikasi |

## 4. Struktur Folder

```text
tugas-14/
├── ringkasan-integrasi.md
├── checklist-uiux.md
├── catatan-rilis.md
├── skenario-uji-penerima.md
├── bukti-build/
├── README.md
└── refleksi.md
```

## 5. Cara Menjalankan Project

Pastikan Flutter dan Android SDK sudah terpasang.

Jalankan perintah:

```bash
flutter pub get
```

Kemudian jalankan aplikasi dengan API Key aktif:

```bash
flutter run --dart-define=RESTFUL_API_KEY="API_KEY_KAMU"
```

## 6. Cara Build APK Release

Untuk menghasilkan aplikasi Android dalam bentuk APK, gunakan perintah:

```bash
flutter build apk --release --dart-define=RESTFUL_API_KEY="API_KEY_KAMU"
```

Hasil APK berada di:

```text
build/app/outputs/flutter-apk/app-release.apk
```

File APK tersebut dapat dipindahkan ke perangkat Android untuk dipasang dan diuji.

**Catatan:** Jangan menyimpan API Key asli di repository GitHub atau dokumentasi. API Key yang dimasukkan ke APK tetap dapat diekstrak sehingga penggunaan produksi membutuhkan pengamanan melalui backend.

## 7. Hasil Pengujian

Pengujian aplikasi telah dilakukan dan seluruh skenario yang dikerjakan berhasil.

Pengujian mencakup:
- Fungsionalitas fitur utama.
- Pengajuan dan pengelolaan data.
- Integrasi REST API.
- Tampilan dan navigasi aplikasi.
- Build APK Release.
- Instalasi dan penggunaan aplikasi pada Android.

## 8. Bukti Pengerjaan

Folder `bukti-build/` digunakan untuk menyimpan bukti hasil pengerjaan, seperti:

- Screenshot hasil analisis Flutter.
- Screenshot hasil pengujian.
- Screenshot aplikasi pada emulator atau perangkat Android.
- Screenshot proses build APK.
- Screenshot APK yang berhasil dipasang.

## 9. Kesimpulan

Tugas 14 telah diselesaikan dengan mengintegrasikan fitur-fitur utama FasKampus menjadi satu aplikasi. Penyempurnaan UI/UX, pengujian, dan proses pembuatan APK Release juga telah dilakukan.

Dengan demikian, project FasKampus telah mencapai tahap Candidate Release dan siap digunakan sebagai hasil pengembangan aplikasi pada mata kuliah Pemrograman Aplikasi Bergerak.