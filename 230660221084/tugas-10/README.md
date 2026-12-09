# Tugas 10 — Integrasi Data dan Proses Bisnis Sistem Informasi

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Mata Kuliah** | USA-WP2360241 — Pemrograman Aplikasi Bergerak |
| **Domain Sistem Informasi** | Usaha Mikro Dimsum Mentai (**Kumo Mentai**) |

---

## 1. Endpoint dan Metode HTTP yang Digunakan

Integrasi proses bisnis pengelolaan pesanan **Kumo Mentai** menghubungkan **tiga endpoint REST API** simulasi JSONPlaceholder (`https://jsonplaceholder.typicode.com`) untuk menyatukan data pelanggan, katalog menu, dan transaksi pesanan:

| Sumber Data Domain | Metode HTTP | URL Endpoint | Peran dalam Proses Bisnis |
| :--- | :---: | :--- | :--- |
| Data Pelanggan (`DataPelanggan`) | `GET` | `https://jsonplaceholder.typicode.com/users` | Mengambil identitas nama pemesan, nomor telepon, dan alamat pengantaran |
| Katalog Menu Mentai (`DataMenuMentai`) | `GET` | `https://jsonplaceholder.typicode.com/albums?_limit=5` | Mengambil daftar paket menu dimsum mentai dan harga satuan per porsi |
| Transaksi Pesanan (`DataPesananMentai`) | `GET` | `https://jsonplaceholder.typicode.com/posts?_limit=10` | Mengambil catatan pesanan pelanggan, jumlah porsi, dan status produksi dapur |

---

## 2. Tabel Pemetaan Field JSON ke Model Dart

### A. Model `DataPelanggan` (`GET /users`)

| Field Dart | Tipe Dart | Key JSON Asli | Nilai Default (`??`) | Keterangan |
| :--- | :--- | :--- | :--- | :--- |
| `id` | `int` | `"id"` | `0` | Primary key pelanggan |
| `nama` | `String` | `"name"` | `'Pelanggan Tanpa Nama'` | Nama lengkap pemesan |
| `telepon` | `String` | `"phone"` | `'-'` | Nomor kontak pelanggan |
| `alamat` | `String` | `"address.street"`, `"address.city"` | `'Jl. Kartini, Sumedang'` | Alamat tujuan pengantaran |

### B. Model `DataMenuMentai` (`GET /albums?_limit=5`)

| Field Dart | Tipe Dart | Key JSON Asli | Nilai Default (`??`) | Keterangan |
| :--- | :--- | :--- | :--- | :--- |
| `id` | `int` | `"id"` | `1` | Primary key item menu (`1..5`) |
| `namaMenu` | `String` | `"id"` (dipetakan ke katalog Kumo Mentai) | `'Dimsum Ayam Mentai Original (6 pcs)'` | Nama paket menu dimsum mentai |
| `hargaSatuan` | `int` | `"id"` (dipetakan ke daftar harga) | `25000` | Harga per porsi dalam Rupiah |

### C. Model `DataPesananMentai` (`GET /posts?_limit=10`)

| Field Dart | Tipe Dart | Key JSON Asli | Nilai Default (`??`) | Keterangan |
| :--- | :--- | :--- | :--- | :--- |
| `id` | `int` | `"id"` | `1` | Primary key transaksi pesanan |
| `userId` | `int` | `"userId"` | `1` | Foreign key ke `DataPelanggan.id` |
| `menuId` | `int` | `"id"` (simulasi relasi `1..5`) | `1` | Foreign key ke `DataMenuMentai.id` |
| `jumlahPorsi` | `int` | `"id"` (simulasi `1..3`) | `1` | Banyaknya porsi yang dipesan |
| `catatanPedas` | `String` | `"id"` (simulasi level pedas) | `'Mentai Creamy, Pedas Level 1'` | Varian saus & tingkat pedas |
| `status` | `StatusPesanan` | `"id"` (simulasi tahap dapur) | `StatusPesanan.menunggu` | Enum status proses bisnis dapur |

---

## 3. Identifier Penghubung dan Alasan Penggunaan `Future.wait`

* **Identifier Penghubung Data:**
  1. **`userId`** pada `DataPesananMentai` dicocokkan dengan **`id`** pada `DataPelanggan` untuk menampilkan nama dan alamat pelanggan di setiap kartu pesanan.
  2. **`menuId`** pada `DataPesananMentai` dicocokkan dengan **`id`** pada `DataMenuMentai` untuk memperoleh nama paket dimsum mentai dan menghitung total tagihan (`jumlahPorsi * hargaSatuan`).
* **Alasan Penggunaan `Future.wait`:**
  Ketiga endpoint (`/users`, `/albums`, dan `/posts`) tidak saling bergantung satu sama lain saat dipanggil. Dengan menggunakan `Future.wait([...])`, ketiganya dikirim secara paralel dalam satu waktu sehingga total waktu tunggu menjadi lebih singkat (setara waktu respons endpoint paling lambat, bukan penjumlahan waktu ketiga request).

---

## 4. Diagram Alur Request dan Response

Diagram lengkap relasi kelas dan alur integrasi tersedia pada berkas [`diagram-integrasi.md`](./diagram-integrasi.md).

```mermaid
flowchart LR
    UI["HalamanIntegrasiPesanan"] --> SVC["IntegrasiKumoMentaiService"]
    SVC --> API1["GET /users"]
    SVC --> API2["GET /albums?_limit=5"]
    SVC --> API3["GET /posts?_limit=10"]
    API1 --> MAP["Join via userId & menuId + Aturan Harga"]
    API2 --> MAP
    API3 --> MAP
    MAP --> VM["List<PesananTerintegrasi>"]
    VM --> UI
```

---

## 5. Cara Menjalankan Aplikasi

1. Pastikan Flutter SDK telah terpasang dan salin folder `lib/` serta `pubspec.yaml` ke direktori project Flutter Anda.
2. Unduh dependensi package `http`:
   ```bash
   flutter pub get
   ```
3. Jalankan pemeriksaan analisis statis untuk memastikan tidak ada error:
   ```bash
   flutter analyze
   ```
4. Jalankan aplikasi pada target web (Chrome):
   ```bash
   flutter run -d chrome
   ```

---

## 6. Batasan API Simulasi

Layanan backend yang digunakan pada tahap ini adalah REST API publik **JSONPlaceholder** sehingga struktur payload JSON mentah (`/users`, `/albums`, `/posts`) belum memiliki kolom spesifik kuliner seperti `namaMenu`, `hargaSatuan`, `varianSausPedas`, dan `statusPesanan`. Oleh karena itu, factory constructor `fromJson` pada lapisan model melakukan pemetaan deterministik dari atribut simulasi (`id` dan `userId`) ke domain bisnis **Kumo Mentai**, serta pembaruan status proses dapur (`Proses Tahap Berikutnya`) dijalankan pada state aplikasi setelah data berhasil digabungkan.