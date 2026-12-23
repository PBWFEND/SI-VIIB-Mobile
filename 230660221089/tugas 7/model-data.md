# Model Data — LabKit Mobile

- **Nama**: Intan Nurdewi Sekarnasih
- **NIM**: 230660221089
- **Kelas**: SI-VIIB
- **Aplikasi**: LabKit Mobile (Sistem Peminjaman Alat Laboratorium Komputer)

---

## 1. Daftar Entitas dan Field

Entitas utama yang dikelola pada tahap MVP lokal adalah **`DataPengajuan`** (merepresentasikan transaksi peminjaman alat laboratorium oleh mahasiswa), yang diturunkan langsung dari kebutuhan fungsional Tugas 4:

| Entitas | Field | Tipe Data | ID Kebutuhan (Tugas 4) | Keterangan |
|:--------|:------|:----------|:-----------------------|:-----------|
| **`DataPengajuan`** | `id` | `String` | **F-03, F-04, F-05** | Pengenal unik setiap data pengajuan sebagai kunci operasi *Update* dan *Delete*. |
| **`DataPengajuan`** | `namaAlat` | `String` | **F-01, F-03** | Nama alat laboratorium yang diajukan untuk dipinjam. |
| **`DataPengajuan`** | `tanggalPinjam` | `String` | **F-03, F-04** | Tanggal pelaksanaan peminjaman alat. |
| **`DataPengajuan`** | `durasiJam` | `int` | **F-03, F-04** | Lama peminjaman alat dalam satuan jam. |
| **`DataPengajuan`** | `keperluan` | `String` | **F-03, F-05** | Keterangan kegiatan praktikum atau penggunaan alat. |
| **`DataPengajuan`** | `status` | `String` | **F-03, F-04, F-05** | Status terkini pengajuan (`Menunggu`, `Disetujui`, atau `Ditolak`). |

---

## 2. Penjelasan Sumber Nilai Setiap Field

1. **`id` (Sumber: Sistem)** — Dihasilkan secara otomatis oleh sistem menggunakan stempel waktu (`DateTime.now().millisecondsSinceEpoch.toString()`) saat pengajuan baru dibuat agar setiap entri memiliki kunci unik yang tidak berubah meskipun posisi data dalam daftar bergeser.
2. **`namaAlat` (Sumber: Form)** — Diisi oleh mahasiswa melalui kolom input nama alat pada formulir pengajuan peminjaman (**F-03**).
3. **`tanggalPinjam` (Sumber: Form)** — Diisi oleh mahasiswa melalui kolom input tanggal pada formulir pengajuan peminjaman (**F-03**).
4. **`durasiJam` (Sumber: Form)** — Diisi oleh mahasiswa berupa angka durasi jam pinjam pada formulir pengajuan dan dikonversi ke tipe bilangan bulat (`int`) setelah lolos validasi (**F-03**).
5. **`keperluan` (Sumber: Form)** — Diisi oleh mahasiswa melalui kolom deskripsi keperluan pada formulir pengajuan sebagai bahan pertimbangan persetujuan laboran (**F-03, F-05**).
6. **`status` (Sumber: Sistem)** — Ditetapkan otomatis oleh sistem bernilai awal `'Menunggu'` saat pengajuan pertama kali disimpan (**F-03**), dan dapat diperbarui menjadi `'Disetujui'` atau `'Ditolak'` melalui aksi pembaruan status (**F-04, F-05**).