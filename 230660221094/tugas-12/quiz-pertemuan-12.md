# Quiz Pertemuan 12 — Validasi dan Keamanan Praktis

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Pertemuan:** 12 | **CPMK:** CPMK-4  
**Proyek:** SIPUSKAM (Sistem Informasi Perpustakaan Kampus)  
**Kelas:** SI-VIIB

## Soal 1 — Validasi Client dan Server

Validasi client merupakan pemeriksaan data yang dilakukan pada sisi aplikasi sebelum data dikirim atau disimpan, misalnya memeriksa apakah judul buku, nama penulis, dan kategori sudah diisi melalui `TextFormField` dan `Form` pada Flutter. Sementara itu, validasi server dilakukan pada backend untuk memastikan data yang diterima benar-benar sesuai dengan aturan bisnis yang ditetapkan.

Validasi pada form Flutter tidak cukup untuk melindungi aturan bisnis karena pemeriksaan di sisi client dapat dilewati atau dimanipulasi oleh pengguna melalui aplikasi atau permintaan HTTP secara langsung. Oleh karena itu, server tetap harus melakukan validasi ulang sebelum memproses dan menyimpan data agar keamanan serta konsistensi data tetap terjaga.

## Soal 2 — HTTPS dan Token

Pengiriman token melalui endpoint HTTP memiliki risiko karena data dikirim tanpa enkripsi sehingga dapat disadap oleh pihak lain ketika komunikasi berlangsung. Token yang berhasil dicuri dapat digunakan untuk mengakses akun atau layanan pengguna tanpa izin.

Perbaikannya adalah mengganti endpoint HTTP menjadi HTTPS agar komunikasi dienkripsi menggunakan TLS. Selain itu, token harus disimpan menggunakan penyimpanan aman, tidak ditulis langsung pada source code, dan tidak dicetak ke dalam log aplikasi. Masa berlaku token juga perlu dibatasi agar risiko penyalahgunaan dapat dikurangi.

## Soal 3 — Secure Storage

Token sebaiknya disimpan menggunakan penyimpanan aman platform seperti Android Keystore atau iOS Keychain melalui library secure storage karena mekanisme tersebut memberikan perlindungan lebih baik dibandingkan menyimpan token langsung di source code atau penyimpanan biasa. Jika token ditulis pada source code, token berisiko diketahui ketika kode dibagikan atau aplikasi dianalisis, sedangkan pencatatan token pada log dapat menyebabkan informasi autentikasi terekspos.

Ketika pengguna melakukan logout, aplikasi harus menghapus token dan informasi autentikasi yang tersimpan, mengakhiri sesi pengguna, serta mengarahkan pengguna kembali ke halaman login. Jika backend mendukungnya, token juga perlu dicabut atau diinaktifkan pada sisi server.

Pada SIPUSKAM saat ini, secure storage belum diterapkan karena aplikasi belum menggunakan sistem autentikasi dan token pengguna.

## Soal 4 — Permission

Meminta permission kamera saat pertama kali aplikasi dibuka merupakan praktik yang kurang tepat karena pengguna belum tentu langsung membutuhkan fitur kamera. Permintaan izin yang terlalu awal dapat mengganggu pengalaman pengguna dan membuat pengguna menolak permission karena belum memahami kegunaannya.

Alur yang lebih tepat adalah meminta permission ketika pengguna membuka fitur foto atau menekan tombol untuk mengambil gambar. Aplikasi terlebih dahulu menjelaskan tujuan penggunaan kamera, kemudian meminta izin melalui sistem operasi. Jika izin ditolak, aplikasi perlu menampilkan informasi yang jelas dan menyediakan alternatif, seperti memilih gambar dari galeri apabila fitur tersebut tersedia.

## Soal 5 — Security Checklist

Berikut lima pemeriksaan keamanan yang dapat diterapkan pada proyek SIPUSKAM beserta bukti pemeriksaannya.

| No. | Pemeriksaan Keamanan | Bukti Pemeriksaan |
|---|---|---|
| 1 | Memastikan seluruh input penting telah divalidasi sebelum disimpan. | Kode validator pada `lib/form-interaksi.dart` dan hasil pengujian pada `test/validasi_input_test.dart`. |
| 2 | Memastikan komunikasi API menggunakan HTTPS. | Pemeriksaan endpoint pada `lib/service-api.dart` dan `lib/services/service-integrasi.dart`. |
| 3 | Memastikan tidak ada token, password, atau API key yang ditulis langsung pada source code. | Hasil pemeriksaan pola kredensial pada folder `lib` menggunakan PowerShell. |
| 4 | Memastikan aplikasi memiliki izin internet yang sesuai untuk komunikasi API. | Deklarasi `android.permission.INTERNET` pada `AndroidManifest.xml`. |
| 5 | Memastikan kesalahan komunikasi API ditangani dengan baik. | Kode `try-catch`, `TimeoutException`, pemeriksaan `statusCode`, serta hasil pengujian aplikasi. |

**Kesimpulan:** Keamanan aplikasi mobile perlu diterapkan melalui validasi input, komunikasi terenkripsi, pengelolaan autentikasi yang aman, penggunaan permission sesuai kebutuhan, dan pengujian secara berkala. Pada SIPUSKAM, beberapa pemeriksaan keamanan dasar telah diterapkan, sedangkan autentikasi, secure storage, dan validasi server-side masih menjadi bagian pengembangan selanjutnya.