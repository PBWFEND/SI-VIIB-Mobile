# Ringkasan Integrasi Project — Tugas 14

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Domain Sistem Informasi** | Usaha Mikro Dimsum Mentai (**Kumo Mentai**) |

---

## 1. Ringkasan Alur Terintegrasi

| Bagian | Penjelasan Detail |
| :--- | :--- |
| **Nama Alur** | Siklus Manajemen Pesanan Dimsum Mentai Terpadu (Daftar Pesanan $\rightarrow$ Buat Pesanan Baru $\rightarrow$ Detail Pesanan $\rightarrow$ Pembaruan Status Dapur $\rightarrow$ Filter Status) |
| **Halaman yang Terlibat** | 1. `HalamanDaftarPesananPage` (Halaman utama daftar pesanan, ringkasan, dan filter status)<br>2. `HalamanDetailPesananPage` (Halaman rincian pesanan berdasarkan `id` dan panel pembaruan status)<br>3. `HalamanFormPesananPage` (Halaman tambah pesanan pelanggan tervalidasi) |
| **Model Data yang Dipakai** | `PesananKumo` (`lib/models/pesanan_kumo.dart`) berisi kunci unik `id` (`String`), `namaPemesan`, `nomorWhatsApp`, `varianMenu`, `jumlahPorsi`, `hargaSatuan`, `alamatAntar`, `catatan`, `status`, `waktuPesan`, serta metode `copyWith()`. |
| **Status yang Dipakai** | `enum StatusPesanan` (`menunggu`, `diproses`, `diantar`, `selesai`) yang memiliki properti `label` dan `deskripsi` seragam di seluruh halaman. |
| **Fitur yang Terintegrasi** | 1. **Katalog & Pemesanan Baru** (Pertemuan 8 & 12)<br>2. **Daftar & Filter Status Pesanan** (Pertemuan 9 & 10)<br>3. **Detail Pesanan & Sinkronisasi Perubahan Status** (Pertemuan 10 & 13)<br>4. **Keterangan Lampiran Bukti Pembayaran** (Pertemuan 11) |
| **Batasan yang Masih Ada** | Sumber data tunggal (`PesananRepository`) masih menyimpan data di memori runtime (*in-memory state*) untuk kebutuhan demonstrasi candidate release, sehingga data kembali ke keadaan awal ketika halaman web di-refresh penuh. |

---

## 2. Diagram Alur Integrasi & Perpindahan Data (`id`)

```mermaid
flowchart LR
    REPO[("PesananRepository<br>(Single Source of Truth)")]
    LIST["HalamanDaftarPesananPage<br>(Daftar + Filter Status)"]
    FORM["HalamanFormPesananPage<br>(Tambah Pesanan Baru)"]
    DETAIL["HalamanDetailPesananPage<br>(Buka berdasarkan pesanan.id)"]

    REPO -->|"daftarTersaring"| LIST
    LIST -->|"Tap Buat Pesanan"| FORM
    FORM -->|"tambahPesanan() -> PesananKumo baru"| REPO
    FORM -.->|"Navigator.pop(pesananBaru) + SnackBar"| LIST
    LIST -->|"Kirim pesanan.id (misal KM-104)"| DETAIL
    DETAIL -->|"ubahStatusPesanan(id, statusBaru)"| REPO
    REPO -.->|"notifyListeners() sinkron otomatis"| LIST
```