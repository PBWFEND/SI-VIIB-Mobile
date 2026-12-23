# Tugas 13 — Testing, Debugging, dan Perbaikan

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Nama Aplikasi:** SIPUSKAM (Sistem Informasi Perpustakaan Kampus)  
**Pertemuan:** 13  
**Kelas:** SI-VIIB

## Deskripsi

Tugas ini berfokus pada pengujian, debugging, dan perbaikan aplikasi SIPUSKAM. Pengujian dilakukan untuk memastikan fitur aplikasi berjalan sesuai dengan kebutuhan serta mengidentifikasi dan memperbaiki masalah pada kode program.

## Daftar Dokumen

| File | Keterangan |
|---|---|
| `test-case.md` | Dokumentasi 8 skenario pengujian manual aplikasi. |
| `bug-report.md` | Dokumentasi temuan deprecated API dan perbaikan kode. |
| `refleksi.md` | Refleksi pembelajaran dan penggunaan AI. |

## Pengujian Aplikasi

Pengujian manual mencakup:

1. Validasi form kosong.
2. Validasi input minimal 2 karakter.
3. Penambahan buku dengan data valid.
4. Refresh dan pemuatan data buku.
5. Penanganan kondisi koneksi offline.
6. Pemulihan koneksi menggunakan tombol Coba Lagi.
7. Pencarian buku tanpa hasil (Empty State).
8. Pencarian buku dengan hasil.

## Automated Testing

Pengujian otomatis dilakukan menggunakan Flutter Test.

Perintah untuk menjalankan pengujian:

```bash
flutter test
```

Hasil pengujian: **6 automated tests berhasil dijalankan.**

## Code Analysis

Analisis kode dilakukan menggunakan perintah:

```bash
flutter analyze
```

Hasil analisis menunjukkan tidak terdapat error maupun warning. Masih terdapat 11 informasi terkait penamaan file yang belum mengikuti standar `lower_case_with_underscores`.

## Perbaikan Kode

Perbaikan dilakukan pada file `lib/halaman-api.dart`, yaitu mengganti penggunaan method `withOpacity()` yang sudah deprecated menjadi `withValues(alpha: ...)`.

Setelah perbaikan, pengujian ulang dilakukan menggunakan `flutter analyze` dan `flutter test`.

## Cara Menjalankan Aplikasi

Pastikan Flutter SDK sudah terpasang, kemudian jalankan:

```bash
flutter pub get
flutter run -d chrome
```

Untuk menjalankan pengujian otomatis:

```bash
flutter test
```

Untuk melakukan analisis kode:

```bash
flutter analyze
```

## Batasan Pengujian

- Pengujian dilakukan pada Flutter Web menggunakan browser Chrome.
- Pengujian koneksi offline disimulasikan melalui Chrome DevTools pada tab Network.
- Pengujian otomatis yang tersedia terdiri dari 4 unit test validasi input dan 2 unit test parsing model JSON.
- Pengujian belum mencakup performance testing, integration testing menyeluruh, dan pengujian pada seluruh perangkat mobile.