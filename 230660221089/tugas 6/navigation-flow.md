# Navigation Flow — LabKit Mobile

- **Nama**: Intan Nurdewi Sekarnasih
- **NIM**: 230660221089
- **Kelas**: SI-VIIB
- **Aplikasi**: LabKit Mobile (Sistem Peminjaman Alat Laboratorium Komputer)

---

## 1. Daftar Route

Daftar route berikut diturunkan dari *Information Architecture* (Tugas 5) untuk memisahkan fungsi tampilan katalog, detail spesifikasi alat, dan formulir pengajuan peminjaman:

| Nama Route | Nama Layar | ID Kebutuhan (Tugas 4–5) | Keterangan Akses |
|:-----------|:-----------|:-------------------------|:-----------------|
| **`/`** *(initialRoute)* | Halaman Utama (Katalog Alat) | **F-01** | Layar pembuka aplikasi; menampilkan daftar alat dan status ketersediaan. |
| **`/detail`** | Halaman Detail Alat | **F-01** | Dibuka saat kartu alat diketuk; menerima `arguments` data alat (*read-only*). |
| **`/form`** | Halaman Form Peminjaman | **F-03** | Dibuka melalui tombol aksi utama atau dari halaman detail untuk mengisi pengajuan pinjam. |

---

## 2. Diagram Navigation Flow (Alur Utama Must Have)

Diagram berikut menggambarkan alur navigasi maju (`pushNamed`), pengiriman data (`arguments`), validasi form, umpan balik (`SnackBar`), serta kembali (`pop`):

```mermaid
flowchart TD
    Main["Halaman Utama: Katalog Alat<br>(route: '/' — F-01)"]
    Detail["Halaman Detail Alat<br>(route: '/detail' — F-01)"]
    Form["Halaman Form Peminjaman<br>(route: '/form' — F-03)"]

    Main -->|"Ketuk kartu alat<br>(pushNamed + arguments AlatLab)"| Detail
    Detail -->|"Tombol Kembali (pop)"| Main
    Detail -->|"Tombol Pinjam Alat Ini<br>(pushNamed + arguments AlatLab)"| Form
    Main -->|"Tombol FAB + Pinjam Alat<br>(pushNamed)"| Form
    Form -->|"Tombol Batal / Back (pop)"| Main
    Form -->|"Submit Valid → SnackBar → (pop)"| Main