# Ringkasan Integrasi — LabKit Mobile (Tugas 14)

- **Nama:** Intan Nurdewi Sekarnasih
- **NIM:** 230660221089
- **Kelas:** SI-VIIB
- **Aplikasi:** LabKit Mobile (Sistem Peminjaman Alat Laboratorium Komputer)

---

## 1. Ringkasan Alur Terintegrasi

| Bagian | Isi |
|:-------|:----|
| **Nama alur** | Alur Peminjaman Alat Terintegrasi (Katalog -> Detail -> Form & Validasi -> Lampiran Foto -> Status Daftar) |
| **Halaman yang terlibat** | Halaman Daftar Pengajuan, Halaman Detail Pengajuan, Halaman Form Pengajuan (dengan validasi & lampiran foto), serta Panel Filter Status. |
| **Model data yang dipakai** | `DataPengajuan` (field `final`: `id`, `namaPemohon`, `email`, `namaAlat`, `durasiJam`, `keperluan`, `pathFoto`, dan `status`). |
| **Status yang dipakai** | `enum StatusPengajuan { menunggu, disetujui, ditolak }` (satu sumber kebenaran tipe data di seluruh halaman). |
| **Fitur yang terintegrasi** | (1) CRUD Daftar & Filter Status, (2) Form Validasi Aman (Tugas 12), (3) Integrasi Data API / Service Layer (Tugas 9–10), (4) Lampiran Bukti Foto Kamera/Galeri (Tugas 11). |
| **Batasan yang masih ada** | Penyimpanan masih menggunakan data lokal/API simulasi publik; autentikasi token (`flutter_secure_storage`) menunggu backend Sistem Informasi resmi. |

---

## 2. Diagram Alur Data & Integrasi

```mermaid
flowchart LR
    A[Halaman Daftar Pengajuan] -->|kirim id unik| B[Halaman Detail Pengajuan]
    A -->|tambah baru| C[Form Pengajuan & Validasi]
    C -->|opsional| D[Lampiran Foto Kamera/Galeri]
    D -->|XFile path| C
    C -->|simpan melalui Service| E[(Satu Sumber Data / State)]
    B -->|ubah StatusPengajuan| E
    E -->|perbarui otomatis| A
    A --> F[Filter StatusPengajuan]
```