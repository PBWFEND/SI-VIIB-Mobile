# Tugas 10 — Integrasi Data dan Proses Bisnis

**Nama:** Paizal Rizki Nugraha  
**NIM:** 230660221012  
**Domain:** APK Catatan

## Endpoint
| Kegunaan | Metode | Endpoint |
|---|---|---|
| Data pengguna | GET | `https://jsonplaceholder.typicode.com/users` |
| Data catatan/post | GET | `https://jsonplaceholder.typicode.com/posts` |

Kedua request tidak saling bergantung sehingga service memakai `Future.wait` agar keduanya berjalan bersamaan.

## Pemetaan JSON
| Model | Field Dart | Key JSON | Tipe | Default |
|---|---|---|---|---|
| UserApi | id | id | int | 0 |
| UserApi | name | name | String | Nama tidak tersedia |
| UserApi | email | email | String | Email tidak tersedia |
| PostApi | id | id | int | 0 |
| PostApi | userId | userId | int | 0 |
| PostApi | title | title | String | (Tanpa judul) |
| PostApi | body | body | String | kosong |

## Penggabungan
Identifier penghubung adalah `posts.userId` dan `users.id`. Service membentuk Map pengguna dengan key `id`, kemudian mencari pemilik setiap post melalui `byId[post.userId]`. Jika tidak ditemukan, aplikasi menampilkan “Pengguna tidak ditemukan”.

## Diagram Alur
```mermaid
flowchart TD
 A[Halaman dibuka] --> B[Service dipanggil]
 B --> C[Future.wait]
 C --> D[GET /users]
 C --> E[GET /posts]
 D --> F[Parse UserApi]
 E --> G[Parse PostApi]
 F --> H[Map berdasarkan users.id]
 G --> I[Cocokkan posts.userId]
 H --> J[Gabungkan]
 I --> J
 J --> K[Tampilkan daftar gabungan]
 D -->|Error| L[Error dan tombol Coba Lagi]
 E -->|Error| L
 L --> B
```

## Kondisi UI
- Loading: indikator proses.
- Sukses: daftar catatan dan nama pemilik.
- Kosong: pesan data kosong dan muat ulang.
- Error: pesan error dan tombol Coba Lagi.
- Pull-to-refresh: request ulang kedua endpoint.

Logika HTTP dan parsing berada pada service, bukan `build`.

## Menjalankan
1. Buka folder proyek.
2. Jalankan `flutter pub get`.
3. Jalankan `flutter run -d chrome`.
4. Pastikan internet aktif.

## Batasan API
JSONPlaceholder adalah API simulasi untuk pembelajaran. Data merupakan data contoh, bukan data pribadi atau backend produksi. Aplikasi hanya mengambil data dari dua endpoint GET dan belum memiliki autentikasi maupun penyimpanan permanen.

## Deklarasi AI
ChatGPT digunakan untuk membantu menyusun model, service integrasi, antarmuka, dan dokumentasi. Penulis tetap perlu memeriksa, menjalankan, dan memahami implementasi sebelum dikumpulkan.
