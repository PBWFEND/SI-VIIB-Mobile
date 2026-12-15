# Tugas 9 – Implementasi Konsumsi REST API

**Nama:** Paizal Rizki Nugraha  
**NIM:** 230660221012  
**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Nama Aplikasi:** APK Catatan

## Deskripsi
Aplikasi mengonsumsi REST API untuk mengambil daftar catatan melalui GET dan mengirim catatan baru melalui POST. Interaksi HTTP dipisahkan dalam class service, sedangkan antarmuka menangani loading, sukses, error, retry, validasi form, dan status pengiriman.

## Daftar File
- `service-api.dart`: model data dan service GET/POST.
- `halaman-api.dart`: antarmuka aplikasi REST API.
- `catatan-integrasi-api.md`: dokumentasi endpoint, model, dan error.
- `screenshot-loading.png`, `screenshot-sukses.png`, `screenshot-error.png`: placeholder yang wajib diganti dengan screenshot asli setelah aplikasi dijalankan.

## Cara Menjalankan
1. Tambahkan dependency pada `pubspec.yaml`:
   ```yaml
   dependencies:
     flutter:
       sdk: flutter
     http: ^1.2.2
   ```
2. Jalankan `flutter pub get`.
3. Letakkan kedua file Dart di folder `lib`.
4. Jalankan `flutter run -d chrome`.

## Refleksi
Bagian yang paling sulit dipahami adalah asynchronous programming karena proses pengambilan dan pengiriman data tidak langsung selesai sehingga antarmuka harus mengelola status proses. Parsing JSON membutuhkan ketelitian agar key dan tipe data dari server sesuai dengan model Dart serta nilai null dapat ditangani. Penanganan error perlu dirancang dengan baik karena kegagalan koneksi, timeout, dan status HTTP yang tidak berhasil harus menghasilkan pesan yang jelas bagi pengguna.

## Deklarasi Penggunaan AI
ChatGPT digunakan sebagai coding assistant untuk membantu menyusun model data, service REST API, antarmuka Flutter, dan dokumentasi integrasi. Penulis bertanggung jawab memeriksa, menjalankan, menguji, dan menyesuaikan hasil implementasi sebelum dikumpulkan.

## Catatan Screenshot
Placeholder dalam paket ini bukan bukti eksekusi. Ganti dengan screenshot asli:
- Loading: tangkap saat aplikasi baru dibuka dan GET sedang berlangsung.
- Sukses: tangkap setelah daftar dari server tampil.
- Error: ubah sementara URL GET menjadi salah, jalankan ulang, tangkap pesan error dan tombol Coba Lagi, lalu kembalikan URL yang benar.
