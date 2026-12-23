# Bug Report — SIPUSKAM

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Pertemuan:** 13 — Testing, Debugging, dan Perbaikan  
**Nama Aplikasi:** SIPUSKAM (Sistem Informasi Perpustakaan Kampus)  
**Tanggal:** 2 Desember 2026

## 1. Identitas Bug

| Atribut | Keterangan |
|---|---|
| Bug ID | BUG-01 |
| Nama Bug | Penggunaan API `withOpacity()` yang Deprecated |
| Lokasi | `lib/halaman-api.dart` |
| Jenis Bug | Code Quality / Deprecated API |
| Tingkat Prioritas | Rendah |
| Status | Fixed |

## 2. Deskripsi Bug

Saat menjalankan perintah `flutter analyze`, ditemukan penggunaan method `withOpacity()` pada beberapa bagian file `halaman-api.dart`.

Method tersebut sudah deprecated pada versi Flutter yang digunakan. Penggunaan API deprecated dapat menimbulkan peringatan kompatibilitas dan sebaiknya diperbarui menggunakan API pengganti.

## 3. Kondisi yang Diharapkan

Kode menggunakan API warna yang direkomendasikan oleh Flutter sehingga tidak menghasilkan temuan deprecated member pada proses analisis kode.

## 4. Kondisi Aktual

Flutter Analyzer mendeteksi empat penggunaan `withOpacity()` pada file `halaman-api.dart`, yaitu pada baris 316, 318, 319, dan 609.

Temuan tersebut ditampilkan sebagai informasi deprecated member.

## 5. Dugaan Penyebab

Kode masih menggunakan method `withOpacity()` dari implementasi sebelumnya, sedangkan versi Flutter yang digunakan sudah merekomendasikan penggunaan `withValues(alpha: ...)`.

## 6. Perbaikan yang Dilakukan

Mengganti penggunaan:

- `withOpacity(0.12)` menjadi `withValues(alpha: 0.12)`.
- `withOpacity(0.10)` menjadi `withValues(alpha: 0.10)`.

Perubahan dilakukan pada file `lib/halaman-api.dart` tanpa mengubah fungsi utama aplikasi.

## 7. Regression Testing

Setelah perbaikan dilakukan, pengujian ulang dilakukan menggunakan perintah berikut:

| Pengujian | Hasil |
|---|---|
| `flutter analyze` | Tidak ditemukan lagi temuan deprecated member. Tersisa 11 informasi terkait penamaan file. |
| `flutter test` | 6 automated tests berhasil dijalankan. |
| Pengujian manual aplikasi | Fitur yang diuji tetap berjalan dengan baik. |

## 8. Kesimpulan

Bug berupa penggunaan API deprecated berhasil diperbaiki dengan mengganti `withOpacity()` menjadi `withValues(alpha: ...)`. Setelah perbaikan, Flutter Analyzer tidak lagi mendeteksi penggunaan method deprecated tersebut dan seluruh 6 automated tests berhasil dijalankan.