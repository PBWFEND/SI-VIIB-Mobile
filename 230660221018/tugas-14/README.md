**Nama:** Intan Kartika  
**NIM:** 230660221018  

# SIPORA
**Sistem Informasi Pengajuan Surat Observasi dan Riset Akademik**

## Deskripsi

SIPORA merupakan aplikasi berbasis Flutter yang digunakan untuk membantu mahasiswa melakukan pengajuan surat observasi dan riset akademik secara digital.

Aplikasi menyediakan halaman Beranda, Pengajuan, dan Akun serta fitur pengelolaan data pengajuan yang terintegrasi dengan REST API.

## Teknologi

- Flutter
- Dart
- REST API
- Material Design

## Fitur

1. Beranda.
2. Pengajuan surat observasi dan riset akademik.
3. Tambah pengajuan.
4. Detail pengajuan.
5. Edit pengajuan.
6. Hapus pengajuan.
7. Halaman Akun.
8. Navigasi responsif.

## Dokumentasi Screenshot

### Tampilan Mobile

**1. Halaman Beranda**

<img src="bukti-build/screenshot/01-beranda-mobile.jpeg" alt="Halaman Beranda SIPORA" width="250">  
  

**2. Halaman Pengajuan**

<img src="bukti-build/screenshot/02-pengajuan-mobile.jpeg" alt="Halaman Pengajuan SIPORA" width="250">
  

**3. Formulir Pengajuan**

<img src="bukti-build/screenshot/03-form-pengajuan.jpeg" alt="Formulir Pengajuan SIPORA" width="250">
  

**4. Detail Pengajuan**

<img src="bukti-build/screenshot/04-detail-pengajuan.jpeg" alt="Detail Pengajuan SIPORA" width="250">

### Tampilan Desktop

**5. Halaman Desktop**

<img src="bukti-build/screenshot/05-halaman-desktop.png" alt="Tampilan Desktop SIPORA" width="700">

### Hasil Pemeriksaan dan Pengujian
  

**6. Hasil Flutter Analyze**

![Hasil Flutter Analyze](bukti-build/screenshot/06-hasil-analyze.png)
  

**7. Hasil Flutter Test**

![Hasil Flutter Test](bukti-build/screenshot/07-hasil-test.png)
  
  
**8. Hasil Build APK**

![Hasil Build APK](bukti-build/screenshot/08-hasil-build-apk.png)

## Struktur Folder Tugas 14

```text
tugas-14/
├── ringkasan-integrasi.md
├── checklist-uiux.md
├── catatan-rilis.md
├── skenario-uji-penerima.md
├── README.md
├── refleksi.md
└── bukti-build/
    ├── app-release.apk
    └── screenshot/
        ├── 01-beranda-mobile.jpeg
        ├── 02-pengajuan-mobile.jpeg
        ├── 03-form-pengajuan.jpeg
        ├── 04-detail-pengajuan.jpeg
        ├── 05-halaman-desktop.png
        ├── 06-hasil-analyze.png
        ├── 07-hasil-test.png
        └── 08-hasil-build-apk.png
```

## Persiapan

Pastikan Flutter sudah terpasang dan perangkat telah dikonfigurasi untuk menjalankan aplikasi.

Unduh dependensi:

```bash
flutter pub get
```

## Menjalankan Aplikasi Web

Aplikasi menggunakan konfigurasi `SIPORA_API_KEY` melalui Dart define.

Jalankan dengan:

```bash
flutter run -d chrome --dart-define=SIPORA_API_KEY=ISI_API_KEY
```

## Pemeriksaan Kode

```bash
flutter analyze
```

## Pengujian

```bash
flutter test
```

## Build Android

```bash
flutter build apk --release --dart-define=SIPORA_API_KEY=ISI_API_KEY
```

Hasil build berada di:

```text
build/app/outputs/flutter-apk/app-release.apk
```

APK hasil build disimpan di folder `tugas-14/bukti-build/`.