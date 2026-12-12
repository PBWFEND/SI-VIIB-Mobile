# Tugas 10 — Integrasi Data dan Proses Bisnis SI (Generasi Coffee Mobile)

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | Gilang Nugraha Priyadi |
| **NPM** | 240160222059 |
| **Kelas** | SI-VIIB |
| **Mata Kuliah** | Pemrograman Aplikasi Bergerak (USA-WP2360241) |
| **Domain Pilihan** | Usaha Mikro — Generasi Coffee |

---

## 1. Deskripsi Aplikasi & Alasan Penggunaan `Future.wait`

Aplikasi ini mengintegrasikan tiga sumber data REST API untuk menyajikan informasi antrean pesanan kopi secara utuh pada operasional **Generasi Coffee** (nama pelanggan, nomor meja, menu minuman, harga, serta status racikan). Ketiga endpoint (`GET /users`, `GET /comments`, dan `GET /posts`) bersifat independen satu sama lain (tidak saling menunggu *identifier* untuk membentuk URL pemanggilan), sehingga dijalankan secara paralel menggunakan **`Future.wait`** di dalam `IntegrasiCoffeeService` agar waktu tunggu pengguna jauh lebih singkat dibandingkan pemanggilan berurutan.

---

## 2. Daftar Endpoint dan Metode HTTP

| No. | Sumber Data Domain | Metode HTTP | URL Endpoint Simulasi | Tujuan |
| :---: | :--- | :---: | :--- | :--- |
| 1 | Data Pelanggan & Meja | `GET` | `https://jsonplaceholder.typicode.com/users` | Mengambil `id` dan `name` pelanggan untuk dipetakan menjadi identitas pemesan dan nomor meja. |
| 2 | Katalog Menu Kopi | `GET` | `https://jsonplaceholder.typicode.com/comments` | Mengambil `id` menu untuk dipetakan ke katalog minuman dan harga Generasi Coffee. |
| 3 | Transaksi Pesanan | `GET` | `https://jsonplaceholder.typicode.com/posts` | Mengambil `id`, `userId`, catatan pesanan (`body`), dan status progres racikan. |

---

## 3. Tabel Pemetaan Field JSON ke Model Dart & Identifier Penghubung

| Model Dart | Field Dart | Tipe Data | Key JSON API | Peran & Identifier Penghubung |
| :--- | :--- | :---: | :---: | :--- |
| `DataPelanggan` | `id` | `int` | `"id"` | **Primary Identifier** yang dicocokkan dengan `DataPesananApi.userId`. |
| `DataPelanggan` | `nama`, `nomorMeja` | `String` | `"name"` | Atribut pelanggan yang ditampilkan setelah proses penggabungan. |
| `DataMenuApi` | `id` | `int` | `"id"` | **Primary Identifier** yang dicocokkan dengan `DataPesananApi.menuId`. |
| `DataMenuApi` | `namaMenu`, `harga` | `String` | `"id"` (dipetakan) | Nama produk minuman dan harga katalog Generasi Coffee. |
| `DataPesananApi` | `id`, `userId`, `menuId` | `int` | `"id"`, `"userId"` | **Foreign Identifier** penghubung transaksi ke pelanggan (`userId`) dan menu (`menuId`). |
| `DataPesananApi` | `status` | `StatusPesanan` | `"id"` (aturan proses) | Enum status proses bisnis (`menunggu`, `diracik`, `siapDiambil`). |

---

## 4. Batasan API Simulasi

Karena menggunakan endpoint simulasi publik (`jsonplaceholder.typicode.com`), payload JSON bawaan tidak memiliki field khusus domain kedai kopi seperti `nama_menu`, `harga`, dan `status_racikan`. Oleh sebab itu, factory constructor `fromJson` melakukan pemetaan deterministik dari `id` dan `userId` ke katalog menu dan status proses bisnis Generasi Coffee; pada integrasi backend produksi nantinya, seluruh atribut tersebut akan langsung dibaca dari kolom tabel database kedai kopi.

---

## 5. Cara Menjalankan Aplikasi

1. Pastikan Flutter SDK telah terpasang dan masuk ke direktori project:
   ```bash
   flutter pub get
   flutter analyze
   flutter run -d chrome
   ```
2. Untuk menguji skenario *error handling*, ubah sementara konstanta `_baseUrl` pada `lib/services/integrasi_coffee_service.dart` menjadi URL tidak valid, lalu tekan **Hot Restart (`R`)** dan klik tombol **Coba Lagi**.