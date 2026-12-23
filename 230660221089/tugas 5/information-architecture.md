# Information Architecture — LabKit Mobile

- **Nama**: Intan Nurdewi Sekarnasih
- **NIM**: 230660221089
- **Kelas**: SI-VIIB
- **Aplikasi**: LabKit Mobile (Sistem Peminjaman Alat Laboratorium Komputer)

---

## 1. Inventaris Layar

Daftar layar berikut disusun berdasarkan tabel pemetaan kebutuhan ke antarmuka pada Tugas 4:

| Nama Layar | Peran Pengguna | ID Kebutuhan | Fungsi Utama Layar |
|:-----------|:---------------|:-------------|:-------------------|
| **Halaman Utama (Katalog Alat)** | Mahasiswa | **F-01, F-02** | Menampilkan daftar seluruh alat laboratorium beserta status ketersediaannya dan fitur pencarian cepat. |
| **Halaman Detail & Form Peminjaman** | Mahasiswa | **F-03** | Menampilkan spesifikasi alat yang dipilih serta formulir pengajuan peminjaman (tanggal, durasi, keperluan). |
| **Halaman Riwayat Peminjaman** | Mahasiswa | **F-04** | Menampilkan daftar pengajuan peminjaman milik mahasiswa beserta status persetujuan terkini. |
| **Halaman Daftar Persetujuan Laboran** | Laboran | **F-05** | Menampilkan daftar permohonan peminjaman berstatus *Menunggu* untuk disetujui atau ditolak oleh laboran. |

---

## 2. Diagram Information Architecture

```mermaid
flowchart TD
    Main["Halaman Utama (Katalog Alat)<br>[Layar Utama — F-01, F-02]"] --> Form["Halaman Detail & Form Peminjaman<br>[Layar Pendukung — F-03]"]
    Main --> Riwayat["Halaman Riwayat Peminjaman<br>[Layar Pendukung — F-04]"]
    Admin["Halaman Daftar Persetujuan Laboran<br>[Layar Khusus Peran Laboran — F-05]"]