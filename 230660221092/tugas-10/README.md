# Tugas 10: Integrasi Data dan Proses Bisnis — LabKit Mobile

- **Nama**: Cecilia Erisca
- **NIM**: 230660221092
- **Kelas**: SI-VIIB
- **Aplikasi**: LabKit Mobile (Layanan Peminjaman Alat Laboratorium Komputer)

---

## 1. Endpoint dan Metode HTTP yang Digunakan

| No. | Sumber Data | Metode HTTP | URL Endpoint | Keterangan |
|:---:|:------------|:-----------:|:-------------|:-----------|
| 1 | Data Pemohon (Mahasiswa) | `GET` | `https://jsonplaceholder.typicode.com/users` | Mengambil identitas pemohon (`id`, `name`, `email`). |
| 2 | Data Alat Laboratorium | `GET` | `https://jsonplaceholder.typicode.com/comments` | Simulasi katalog inventaris alat laboratorium (`id`, `name`, `email`). |
| 3 | Data Pengajuan Peminjaman | `GET` | `https://jsonplaceholder.typicode.com/posts` | Mengambil transaksi pengajuan beserta relasi `userId` dan `alatId`. |

---

## 2. Tabel Pemetaan Field JSON ke Model Dart

| Model Dart | Field Dart | Tipe Data | Key JSON API | Nilai Default Jika Null |
|:-----------|:-----------|:----------|:-------------|:------------------------|
| `DataPengguna` | `id` | `int` | `id` | `0` |
| `DataPengguna` | `nama` | `String` | `name` | `'Pemohon Tidak Diketahui'` |
| `DataPengguna` | `email` | `String` | `email` | `'-'` |
| `DataAlat` | `id` | `int` | `id` | `0` |
| `DataAlat` | `namaAlat` | `String` | `name` | `'Alat Laboratorium'` |
| `DataAlat` | `kategori` | `String` | `email` | `'Umum'` |
| `DataPengajuan` | `id` | `int` | `id` | `0` |
| `DataPengajuan` | `userId` | `int` | `userId` | `0` |
| `DataPengajuan` | `alatId` | `int` | `alatId` / `id` | `idPengajuan` |
| `DataPengajuan` | `keperluan` | `String` | `title` | `'Keperluan praktikum laboratorium'` |
| `DataPengajuan` | `status` | `StatusPengajuan` | `status` | `StatusPengajuan.menunggu` |

---

## 3. Identifier Penghubung dan Penggunaan `Future.wait`

- **Identifier Penghubung**: Penggabungan data dilakukan di dalam `IntegrasiService` menggunakan `userId` pada `DataPengajuan` untuk mencocokkan `id` pada `DataPengguna`, serta `alatId` untuk mencocokkan `id` pada `DataAlat`.
- **Alasan Penggunaan `Future.wait`**: Ketiga endpoint (`/users`, `/comments`, dan `/posts`) tidak saling bergantung saat dipanggil, sehingga dijalankan secara paralel menggunakan `Future.wait` agar total waktu tunggu pemuatan jaringan lebih singkat dibandingkan pemanggilan berurutan.

---

## 4. Diagram Alur Request dan Response

```mermaid
flowchart LR
    UI["HalamanIntegrasiPengajuan<br>(State UI)"] -->|"1. Panggil service"| SVC["IntegrasiService<br>(Future.wait)"]
    SVC -->|"GET /users"| API1["Endpoint Pengguna"]
    SVC -->|"GET /comments"| API2["Endpoint Alat"]
    SVC -->|"GET /posts"| API3["Endpoint Pengajuan"]
    API1 -->|"JSON List"| M1["List<DataPengguna>"]
    API2 -->|"JSON List"| M2["List<DataAlat>"]
    API3 -->|"JSON List"| M3["List<DataPengajuan>"]
    M1 & M2 & M3 -->|"2. Join via userId & alatId<br>+ Aturan Status Bisnis"| VM["List<DataPengajuanRingkas>"]
    VM -->|"3. Render ListView.builder"| UI