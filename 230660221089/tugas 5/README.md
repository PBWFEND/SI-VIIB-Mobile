# Tugas 5: Prototype UI/UX

- **Nama**: Intan Nurdewi Sekarnasih
- **NIM**: 230660221089
- **Kelas**: SI-VIIB
- **Aplikasi**: LabKit Mobile (Sistem Peminjaman Alat Laboratorium Komputer)

---

## Ringkasan Tugas

Folder ini berisi artefak perancangan antarmuka aplikasi **LabKit Mobile** yang meliputi `information-architecture.md`, sketsa antarmuka `wireframe.png`, implementasi layar utama Flutter pada `halaman-utama.dart`, tangkapan layar aplikasi `screenshot-halaman.png`, serta dokumentasi alasan perancangan pada `catatan-keputusan-ui.md`[cite: 13].

---

## Refleksi

Bagian yang paling sulit dipertahankan konsistensinya antara wireframe, kode Flutter, dan catatan keputusan adalah penerapan skema warna terpusat dari `ThemeData` pada indikator status ketersediaan alat. Hal ini terjadi karena pada wireframe *low fidelity* elemen status hanya digambar dalam bentuk label monokrom, sehingga saat diterjemahkan ke kode saya sempat tergoda menulis kode warna secara langsung alih-alih mengambil token warna dari `ColorScheme`. Dengan merujuk kembali pada catatan keputusan UI/UX dan memanfaatkan properti `colorScheme` secara konsisten, seluruh komponen kartu dan label status akhirnya selaras tanpa menyimpang dari rancangan awal.

---

Deklarasi penggunaan AI: Gemini — membantu menyusun struktur Information Architecture, mengimplementasikan kode layar utama Flutter berbasis Material 3, dan menyusun tabel catatan keputusan UI/UX; hasilnya dirumuskan ulang oleh penulis.