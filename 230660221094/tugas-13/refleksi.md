# Refleksi — Pertemuan 13

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Pertemuan:** 13 — Testing, Debugging, dan Perbaikan  
**Nama Aplikasi:** SIPUSKAM (Sistem Informasi Perpustakaan Kampus)

## Refleksi Pembelajaran

1. Pada pertemuan ini, saya mempelajari pentingnya pengujian aplikasi untuk memastikan setiap fitur berjalan sesuai dengan kebutuhan. Saya melakukan pengujian terhadap validasi form, penambahan buku, pencarian, pemuatan data dari API, serta penanganan kondisi ketika koneksi internet terputus.

2. Saya juga mempelajari proses debugging menggunakan `flutter analyze` dan `flutter test`. Dari hasil analisis, saya menemukan penggunaan method `withOpacity()` yang sudah deprecated dan memperbaikinya menggunakan `withValues(alpha: ...)`. Setelah perbaikan, seluruh 6 automated tests berhasil dijalankan.

3. Melalui kegiatan ini, saya memahami bahwa pengujian tidak hanya dilakukan untuk menemukan kesalahan, tetapi juga untuk memastikan perbaikan tidak merusak fitur yang sudah berjalan. Pengujian manual dan otomatis membantu meningkatkan kualitas serta keandalan aplikasi SIPUSKAM.

## Penggunaan AI

Dalam pengerjaan tugas ini, saya menggunakan ChatGPT sebagai alat bantu untuk memahami instruksi, mendapatkan arahan pengujian, menganalisis hasil Flutter Analyzer, serta membantu memahami proses perbaikan kode. Seluruh proses pengujian dan verifikasi dilakukan pada proyek SIPUSKAM yang saya jalankan sendiri.