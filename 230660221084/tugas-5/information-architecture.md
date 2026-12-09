# Information Architecture — Kumo Mentai

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Domain Sistem Informasi** | Usaha Mikro Dimsum Mentai (**Kumo Mentai**) |

---

## 1. Inventaris Layar (Berdasarkan Tabel Pemetaan Tugas 4)

Seluruh layar pada aplikasi **Kumo Mentai** diturunkan langsung dari kebutuhan fungsional pada Tugas 4 agar tidak terdapat layar tanpa tujuan bisnis:

| Nama Layar | Peran Pengguna | ID Kebutuhan | Prioritas | Fungsi Utama Layar |
| :--- | :--- | :--- | :--- | :--- |
| **Halaman Utama (Katalog Menu)** | Pelanggan (Persona 1) | `F-01`, `F-06` | Must, Should | Menampilkan katalog dimsum mentai, harga, sisa stok porsi harian, serta bilah pencarian menu. |
| **Halaman Detail Menu** | Pelanggan (Persona 1) | `F-02` | Must | Memilih varian saus mentai, level pedas, dan jumlah porsi sebelum dimasukkan ke keranjang. |
| **Halaman Keranjang & Checkout** | Pelanggan (Persona 1) | `F-03` | Must | Menampilkan ringkasan item pesanan, total harga, serta form nama pemesan, metode ambil/antar, dan alamat. |
| **Halaman Riwayat & Status Pesanan** | Pelanggan (Persona 1) | `F-04` | Must | Menampilkan daftar pesanan pelanggan beserta status progres produksi dapur secara berurutan. |
| **Halaman Kelola Pesanan (Admin)** | Admin Dapur (Persona 2) | `F-05` | Must | Menampilkan antrean pesanan masuk dan tombol untuk memperbarui status pengerjaan pesanan. |
| **Halaman Kelola Stok Menu (Admin)** | Admin Dapur (Persona 2) | `F-07` | Should | Mengatur dan memperbarui kuota sisa stok porsi harian setiap item menu. |

---

## 2. Diagram Information Architecture

```mermaid
flowchart TD
    APP["Aplikasi Mobile Kumo Mentai"] --> P1["Alur Pelanggan (Persona 1)"]
    APP --> P2["Alur Admin Dapur (Persona 2)"]

    P1 --> L1["Halaman Utama (Katalog Menu)<br>[Layar Utama — F-01, F-06]"]
    L1 --> L2["Halaman Detail Menu<br>[F-02]"]
    L2 --> L3["Halaman Keranjang & Checkout<br>[F-03]"]
    L1 --> L4["Halaman Riwayat & Status Pesanan<br>[F-04]"]
    L3 --> L4

    P2 --> A1["Halaman Kelola Pesanan (Admin)<br>[F-05]"]
    A1 --> A2["Halaman Kelola Stok Menu (Admin)<br>[F-07]"]
```

---

## 3. Alasan Pemilihan Layar Utama

**Halaman Utama (Katalog Menu)** ditetapkan sebagai layar utama sekaligus titik masuk bagi pelanggan karena memenuhi kebutuhan *Must have* paling awal (`F-01`), yaitu menampilkan daftar menu dimsum mentai beserta sisa stok porsi harian secara langsung saat aplikasi dibuka. Pemilihan ini menjawab kendala utama Persona 1 (Nabila) yang membutuhkan akses cepat dalam sesi singkat (2–5 menit) untuk mengetahui varian yang masih tersedia dan langsung memulai alur pemesanan (`F-02` dan `F-03`) tanpa berpindah-pindah menu terlebih dahulu.