# Tugas 6: Navigation Flow dan Interaksi

- **Nama**: Intan Nurdewi Sekarnasih
- **NIM**: 230660221089
- **Kelas**: SI-VIIB
- **Aplikasi**: LabKit Mobile (Sistem Peminjaman Alat Laboratorium Komputer)

---

## Ringkasan Tugas

Folder ini berisi rancangan dan implementasi alur navigasi aplikasi **LabKit Mobile** yang mencakup diagram alur `navigation-flow.md`, implementasi navigasi route bernama dan validasi formulir pada `form-interaksi.dart`, bukti tangkapan layar `screenshot-alur.png` dan `screenshot-feedback.png`, serta dokumentasi pertimbangan teknis pada `catatan-keputusan-navigasi.md`.

---

## Refleksi

Bagian yang paling sulit dipertahankan konsistensinya antara navigation flow, kode Flutter, dan catatan keputusan adalah kesamaan nama route serta penanganan pengiriman data antarlayar melalui arguments. Hal ini terjadi karena perbedaan satu karakter huruf pada nama route atau kelalaian memeriksa tipe data arguments dapat menyebabkan error saat layar detail dibuka. Dengan menyelaraskan daftar route pada diagram terlebih dahulu dan menerapkan pemeriksaan tipe menggunakan operator `is` beserta cabang `null` di kode, seluruh alur navigasi dapat berjalan konsisten dan aman.

---

Deklarasi penggunaan AI: Gemini — membantu merancang diagram navigation flow, menyusun kode navigasi route bernama dengan validasi form, dan merapikan catatan keputusan navigasi; hasilnya dirumuskan ulang oleh penulis.