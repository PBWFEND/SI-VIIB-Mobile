# Ringkasan Integrasi Project — LabKit Mobile

- **Nama**: Cecilia Erisca
- **NIM**: 230660221092
- **Kelas**: SI-VIIB
- **Aplikasi**: LabKit Mobile (Layanan Peminjaman Alat Laboratorium Komputer)

---

## 1. Ringkasan Alur Utama Terintegrasi

| Bagian | Isi |
|:-------|:----|
| **Nama alur** | Pengajuan, Pemantauan Status, dan Lampiran Bukti Kondisi Alat Laboratorium |
| **Halaman yang terlibat** | 1. `HalamanDaftarPengajuan` (daftar + filter status + tampilan responsif)<br>2. `HalamanDetailPengajuan` (detail alat berdasarkan `id` + ubah status + lampiran foto)<br>3. `HalamanFormPengajuan` (tambah pengajuan baru dengan validator input) |
| **Model data yang dipakai** | Satu model terpusat `PengajuanAlat` (`id`, `namaPemohon`, `email`, `namaAlat`, `tanggalPinjam`, `durasiJam`, `status`, `lampiranFoto`) dengan method `copyWith()` untuk pembaruan state yang aman. |
| **Status yang dipakai** | `enum StatusPengajuan { menunggu('Menunggu'), disetujui('Disetujui'), ditolak('Ditolak') }` — dipakai seragam pada filter, daftar, dan halaman detail. |
| **Fitur yang terintegrasi** | 1. Formulir pengajuan tervalidasi (Tugas 12)<br>2. Daftar, detail, dan filter status dengan satu sumber data (`PengajuanRepository`) (Tugas 9–10)<br>3. Lampiran bukti foto kondisi fisik alat menggunakan `LampiranFotoService` (Tugas 11)<br>4. Pencegahan pengiriman ganda dan pengujian regresi (Tugas 13) |
| **Batasan yang masih ada** | Data pengajuan menggunakan simulasi `PengajuanRepository` in-memory dengan penundaan asinkron; integrasi ke backend REST API kampus dengan HTTPS production belum dihubungkan pada versi kandidat ini. |

---
## 2. Diagram Alur Integrasi dan Perpindahan Data

```mermaid
flowchart LR
    A[HalamanDaftarPengajuan] -->|Kirim id pengajuan| B[HalamanDetailPengajuan]
    A -->|Buka form tambah| C[HalamanFormPengajuan]
    C -->|Validasi & simpan objek PengajuanAlat| D[PengajuanRepository]
    B -->|Ubah status via id + copyWith| D
    B -->|Ambil foto via LampiranFotoService| D
    D -->|Perbarui state daftar secara langsung| A
    A -->|Filter StatusPengajuan| A