# Catatan Integrasi API — Tugas 9

## 1. Endpoint yang Digunakan

API latihan: JSONPlaceholder (`https://jsonplaceholder.typicode.com`). Layanan ini bersifat simulasi; POST memberi respons tetapi tidak menyimpan data permanen.

| Operasi | Metode HTTP | URL Endpoint | Payload Request |
|---|---|---|---|
| Ambil daftar | GET | `https://jsonplaceholder.typicode.com/posts?_limit=10` | — |
| Kirim data baru | POST | `https://jsonplaceholder.typicode.com/posts` | `{"userId":1,"title":"Judul","body":"Isi catatan"}` |

Header POST: `Content-Type: application/json; charset=UTF-8` dan `Accept: application/json`.

## 2. Struktur Model Data

| Field Dart | Tipe Dart | Key JSON | Sumber Nilai |
|---|---|---|---|
| id | int | `id` | Server |
| userId | int | `userId` | Server; POST mengirim nilai 1 |
| judul | String | `title` | Form pengguna atau server |
| isi | String | `body` | Form pengguna atau server |

Factory `CatatanApi.fromJson` menggunakan `??` untuk menangani nilai JSON null atau field yang tidak tersedia.

## 3. Penanganan Error

Method GET dan POST menggunakan `try-catch` serta timeout 15 detik. Status HTTP diperiksa sebelum respons diproses. Timeout ditangani sebagai permintaan terlalu lama, `ClientException` sebagai masalah koneksi, dan `FormatException` sebagai respons JSON tidak valid. Kesalahan lain ditangkap dan ditampilkan kepada pengguna. Saat GET gagal, halaman menampilkan pesan error dan tombol **Coba Lagi**. Tombol kirim dan field form dinonaktifkan selama POST berlangsung.

## 4. Pemisahan Lapisan

Seluruh HTTP GET dan POST berada di class `CatatanApiService` pada `service-api.dart`. Widget halaman hanya memanggil service dan mengelola kondisi tampilan; tidak ada pemanggilan HTTP di dalam `build`.
