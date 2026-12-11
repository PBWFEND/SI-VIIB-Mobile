# Tugas 13 — Testing dan Debugging PustakaKu

**Nama:** Syifa Nur Insani  
**NIM:** 230660221030  
**Nama Aplikasi:** PustakaKu (Aplikasi Perpustakaan Kampus)

## 1. Deskripsi

Tugas ini berfokus pada pengujian fungsional, widget testing, debugging, dan perbaikan bug pada aplikasi PustakaKu. Pengujian dilakukan untuk memastikan fitur aplikasi berjalan sesuai kebutuhan dan menghasilkan keluaran yang diharapkan.

## 2. Pengujian

Pengujian dilakukan menggunakan pengujian manual melalui Chrome dan widget testing menggunakan Flutter Test.

| Jenis Pengujian | Hasil |
|---|---|
| Pengujian manual | 8 test case berhasil |
| Widget testing | 1 test berhasil |
| Regression test | Berhasil |
| Flutter Analyze | Belum dicantumkan hasil terbaru |

## 3. Perintah Pengujian

```bash
flutter pub get
flutter analyze
flutter test
flutter run -d chrome
```

## 4. Keterbatasan Pengujian

- Pengujian dilakukan pada lingkungan Flutter Web melalui Chrome.
- Widget testing berfokus pada pemeriksaan tampilan halaman katalog.
- Data buku, foto, dan dokumen pendukung disimpan secara lokal menggunakan IndexedDB.
- Pengujian belum mencakup integrasi API secara mendalam, pengujian performa, maupun pengujian pada berbagai perangkat fisik.

## 5. Hasil

Pengujian manual terhadap delapan skenario berhasil dilakukan dengan seluruh hasil dinyatakan lulus. Widget testing juga berhasil dijalankan dengan satu test yang lulus. Bug yang ditemukan pada proses penghapusan buku berhasil diperbaiki, kemudian dilakukan pengujian ulang untuk memastikan fitur berjalan dengan benar.