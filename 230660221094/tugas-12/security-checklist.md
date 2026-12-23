# Security Checklist — SIPUSKAM

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Proyek:** SIPUSKAM (Sistem Informasi Perpustakaan Kampus)  
**Pertemuan:** 12 — Validasi dan Keamanan Praktis  
**Kelas:** SI-VIIB

## Daftar Pemeriksaan Keamanan

| No. | Pemeriksaan | Status | Bukti / Keterangan |
|---|---|---|---|
| 1 | Validasi input judul buku | Selesai | `lib/form-interaksi.dart` — judul wajib diisi dan minimal 2 karakter. |
| 2 | Validasi input nama penulis | Selesai | `lib/form-interaksi.dart` — nama penulis wajib diisi dan minimal 2 karakter. |
| 3 | Validasi input kategori | Selesai | `lib/form-interaksi.dart` — kategori wajib diisi dan minimal 2 karakter. |
| 4 | Validasi input pada CRUD lokal | Selesai | `lib/crud-lokal.dart` — judul, penulis, dan kategori tidak boleh kosong. |
| 5 | Pemeriksaan validasi sebelum penyimpanan | Selesai | Form menggunakan `FormState.validate()` sebelum data disimpan. |
| 6 | Menghapus spasi berlebih pada input | Selesai | Penggunaan `.trim()` sebelum data disimpan. |
| 7 | Penggunaan HTTPS untuk komunikasi API | Selesai | `lib/service-api.dart` dan `lib/services/service-integrasi.dart` menggunakan endpoint HTTPS JSONPlaceholder. |
| 8 | Penggunaan format JSON saat mengirim data | Selesai | `lib/service-api.dart` menggunakan header `application/json` dan `jsonEncode()`. |
| 9 | Penanganan timeout komunikasi API | Selesai | Permintaan API memiliki batas waktu 10 detik dan penanganan `TimeoutException`. |
| 10 | Pemeriksaan status respons API | Selesai | `lib/service-api.dart` memeriksa status HTTP 201 untuk proses POST. |
| 11 | Penanganan kesalahan respons API | Selesai | Terdapat penanganan `FormatException` dan `http.ClientException`. |
| 12 | Pemeriksaan penyimpanan token atau kredensial | Selesai | Pemeriksaan teks pada folder `lib` tidak menemukan pola password, secret, API key, access token, atau Bearer. |
| 13 | Pemeriksaan izin akses internet Android | Selesai | `android/app/src/main/AndroidManifest.xml` memiliki izin `android.permission.INTERNET`. |
| 14 | Pengujian otomatis validasi input | Selesai | `flutter test` berhasil dengan total 6 pengujian. |
| 15 | Analisis kode aplikasi | Selesai | `flutter analyze` tidak menemukan error, tetapi masih terdapat 15 informasi (info). |

## Catatan Keamanan

1. Aplikasi belum menerapkan autentikasi pengguna dan pengelolaan token karena belum menggunakan sistem login dengan backend autentikasi.
2. API JSONPlaceholder digunakan sebagai layanan simulasi, sehingga validasi dan penyimpanan di sisi server belum merepresentasikan backend produksi SIPUSKAM.
3. Data CRUD lokal masih disimpan dalam memori aplikasi dan belum menggunakan database permanen.
4. Pemeriksaan pola kredensial dilakukan pada folder `lib`, sehingga belum mencakup seluruh kemungkinan lokasi penyimpanan rahasia di proyek.
5. Validasi input CRUD lokal belum menerapkan batas minimal 2 karakter seperti validasi pada halaman tambah buku utama.

## Kesimpulan

Berdasarkan pemeriksaan yang dilakukan, SIPUSKAM telah menerapkan validasi input dasar, komunikasi API melalui HTTPS, penanganan kesalahan permintaan, serta izin akses internet Android. Pengujian otomatis juga berhasil dijalankan dengan 6 pengujian. Namun, pengembangan keamanan masih diperlukan, terutama pada autentikasi pengguna, validasi sisi server, dan penyimpanan data secara permanen.