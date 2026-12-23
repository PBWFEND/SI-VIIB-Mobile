# Catatan Keputusan UI/UX — LabKit Mobile

- **Nama**: Intan Nurdewi Sekarnasih
- **NIM**: 230660221089
- **Kelas**: SI-VIIB

---

| Keputusan | Pilihan Anda | Alasan (Merujuk Kebutuhan / Persona / Prinsip) |
|:----------|:-------------|:-----------------------------------------------|
| **Warna benih** | `Colors.teal` pada `ColorScheme.fromSeed` | Memberikan kesan bersih, teknis, dan nyaman dibaca di koridor kampus oleh persona mahasiswa (Raka) maupun laboran (Bu Sari), sekaligus menjaga kontras teks otomatis sesuai prinsip keterbacaan[cite: 11, 14]. |
| **Bentuk status** | Badge `Container` membulat dengan warna tema (`primaryContainer` untuk Tersedia, `secondaryContainer` untuk Dipinjam/Perbaikan) | Memenuhi kebutuhan **F-01** agar mahasiswa dapat membedakan alat yang tersedia dan tidak tersedia secara instan dalam sesi penggunaan singkat tanpa harus membaca seluruh detail[cite: 11, 14]. |
| **Posisi aksi utama** | `FloatingActionButton.extended` berlabel *"Pinjam Alat"* di pojok kanan bawah | Memenuhi prinsip target sentuh (area tekan besar dan mudah dijangkau ibu jari) serta memastikan akses cepat ke kebutuhan **F-03** tanpa perlu menggulir halaman[cite: 11, 14]. |
| **Hierarki teks** | Judul layar di `AppBar` dan nama alat menggunakan `titleMedium` tebal, sedangkan kategori alat menggunakan `bodySmall` berwarna redup (`onSurfaceVariant`) | Menerapkan prinsip hierarki visual agar nama perangkat langsung menonjol saat daftar dipindai cepat oleh pengguna yang terburu-buru di sela jadwal kuliah[cite: 11, 14]. |
| **Keadaan kosong** | Widget `Center` berisi ikon inventaris besar dan teks penjelasan di area daftar | Menerapkan prinsip *feedback* agar pengguna baru atau saat data belum tersedia tidak melihat layar putih kosong tanpa informasi. |