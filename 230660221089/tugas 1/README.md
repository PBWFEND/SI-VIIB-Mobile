# Tugas 1: Identifikasi Kebutuhan Aplikasi Bergerak

- **Nama**: [Intan Nurdewi Sekarnasih]
- **NIM**: [230660221089]
- **Kelas**: [SI-VIIA / SI-VIIB]
- **Domain**: Peminjaman Alat Laboratorium Komputer

---

## 1. Deskripsi Sistem

Sistem Peminjaman Alat Laboratorium dirancang untuk mahasiswa sebagai pengguna utama yang sering mengalami kesulitan mengecek ketersediaan peralatan praktikum secara langsung di lokasi, serta petugas laboratorium yang mengelola transaksi peminjaman. Penggunaan aplikasi berbasis mobile sangat krusial karena aktivitas peminjaman dan pengecekan alat dilakukan dalam **konteks bergerak** saat mahasiswa berada di sekitar area kampus, serta didukung oleh **sesi penggunaan singkat** di mana pengguna hanya memerlukan waktu beberapa detik untuk memindai kode alat atau melihat status persetujuan tanpa perlu membuka komputer desktop.

---

## 2. Tabel Kebutuhan

| No. | Permintaan | Pengguna | Karakteristik Mobile yang Terkait | Fitur Aplikasi | Materi Pemenuh |
|:---:|:-----------|:---------|:----------------------------------|:---------------|:----------------|
| 1 | Melihat daftar dan ketersediaan alat laboratorium | Mahasiswa | Layar kecil dan variatif, sesi penggunaan singkat | Halaman katalog alat (ListView) dan detail alat | Minggu 3, 5 |
| 2 | Mengajukan peminjaman alat secara langsung | Mahasiswa | Interaksi sentuh, konteks bergerak | Form pengajuan pinjam & tombol konfirmasi | Minggu 6, 7 |
| 3 | Menerima pengingat tenggat pengembalian alat | Mahasiswa | Daya dan data terbatas, notifikasi seketika | local notification pengingat jam pengembalian | Minggu 11 |
| 4 | Menampilkan data alat terakhir saat jaringan terputus | Mahasiswa | Konektivitas terbatas | Penyimpanan cache lokal (SQLite / Shared Preferences) | Minggu 7 |
| 5 | Mengintegrasikan pengajuan pinjam dengan server kampus | Mahasiswa | Konektivitas terbatas | Service HTTP Client REST API | Minggu 9, 10 |
| 6 | Mengelola stok alat, persetujuan pinjam, dan inventarisasi | Petugas Lab | N/A — Tugas Backend Server | Di luar lingkup (backend SI) | Non-Mobile (Prak-Backend) |

---

## 3. Refleksi

Fitur perangkat yang paling relevan untuk domain peminjaman alat laboratorium ini adalah **kamera** dan **notifikasi**. Kamera sangat dibutuhkan untuk memindai kode QR yang terempel pada alat laboratorium secara cepat saat proses pengambilan alat. Sementara itu, notifikasi pengingat secara otomatis memperingatkan mahasiswa sebelum masa peminjaman berakhir agar tidak dikenakan sanksi keterlambatan.