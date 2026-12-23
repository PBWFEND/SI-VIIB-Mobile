# Tugas 7: MVP Awal dengan Data Lokal

- **Nama**: Intan Nurdewi Sekarnasih
- **NIM**: 230660221089
- **Kelas**: SI-VIIB
- **Aplikasi**: LabKit Mobile (Sistem Peminjaman Alat Laboratorium Komputer)

---

## Ringkasan Tugas

Folder ini memuat dokumentasi dan implementasi pengelolaan data lokal (CRUD) untuk MVP aplikasi **LabKit Mobile**, yang meliputi spesifikasi entitas pada `model-data.md`, kode CRUD lokal pada `crud-lokal.dart`, bukti tangkapan layar `screenshot-daftar.png` dan `screenshot-hapus.png`, serta alasan perancangan struktur data pada `catatan-keputusan-data.md`[cite: 17, 18].

---

## Refleksi

Bagian yang paling sulit dipertahankan konsistensinya antara model data, CRUD, dan kebutuhan adalah memastikan seluruh field pada model `DataPengajuan` tertelusur langsung ke kebutuhan fungsional serta menggunakan `id` unik sebagai kunci operasi pembaruan dan penghapusan. Hal ini terjadi karena pada awalnya saya sempat menggunakan indeks daftar untuk mengubah status pengajuan, yang berisiko salah sasaran ketika posisi item bergeser setelah ada data yang dihapus. Dengan menetapkan `id` unik berbasis stempel waktu sebagai kunci pada `indexWhere` dan `removeWhere` di dalam `setState`, seluruh operasi CRUD dapat berjalan konsisten dan selaras dengan kebutuhan sistem.

---

Deklarasi penggunaan AI: Gemini — membantu merancang tabel model data, mengimplementasikan operasi CRUD lokal berbasis StatefulWidget dan setState, serta menyusun catatan keputusan data; hasilnya dirumuskan ulang oleh penulis.