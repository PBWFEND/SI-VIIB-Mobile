# Ringkasan Integrasi Project — Generasi Coffee Mobile

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | Gilang Nugraha Priyadi |
| **NPM** | 240160222059 |
| **Kelas** | SI-VIIB |
| **Domain Pilihan** | Usaha Mikro — Generasi Coffee |

---

## 1. Ringkasan Alur Integrasi Fitur

| Bagian | Isi |
| :--- | :--- |
| **Nama Alur** | Alur Pemesanan, Antrean Racikan, Filter Status, dan Pembaruan Status Pesanan Generasi Coffee |
| **Halaman yang Terlibat** | 1. `HalamanUtamaAntrean` (Daftar Antrean + Ringkasan & Filter Status)<br>2. `HalamanDetailPesanan` (Rincian Pesanan & Ubah Status Racikan / Hapus)<br>3. `HalamanFormPesanan` (Form Tambah Pesanan Baru dengan Validasi Input) |
| **Model Data yang Dipakai** | `PesananCoffee` (`lib/models/pesanan_coffee.dart`) dengan atribut `id`, `namaPelanggan`, `nomorMeja`, `menuKopi`, `jumlahCup`, `catatanBarista`, dan `status`. |
| **Status yang Dipakai** | `enum StatusPesananCoffee` (`menunggu`, `diracik`, `selesai`) yang memiliki label teks dan ikon konsisten di seluruh halaman. |
| **Fitur yang Terintegrasi** | Daftar antrean real-time, filter berdasarkan status, detail pesanan berbasis `id`, penambahan pesanan baru bervalidasi, pembaruan status racikan, serta penanganan keadaan memuat, kosong, dan gagal. |
| **Batasan yang Masih Ada** | Penyimpanan data antrean saat ini berjalan pada `PesananRepository` berbasis memori lokal (`ChangeNotifier`) untuk demonstrasi Candidate Release; sinkronisasi multi-perangkat ke backend REST API produksi dijadwalkan pada tahap pengembangan lanjutan. |

---

## 2. Diagram Alur Integrasi & Perpindahan Data

```mermaid
flowchart LR
    A["HalamanUtamaAntrean<br>(Daftar & Filter)"] -->|"Kirim idPesanan (mis. ORD-101)"| B["HalamanDetailPesanan<br>(cariById)"]
    B -->|"ubahStatusPesanan(id, statusBaru)"| C["PesananRepository<br>(Single Source of Truth)"]
    A -->|"Navigasi Tambah"| D["HalamanFormPesanan<br>(Validasi Form)"]
    D -->|"tambahPesanan() -> PesananCoffee"| C
    C -->|"notifyListeners() otomatis perbarui UI"| A
```