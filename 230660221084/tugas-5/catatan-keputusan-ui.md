# Catatan Keputusan UI/UX — Kumo Mentai

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Domain Sistem Informasi** | Usaha Mikro Dimsum Mentai (**Kumo Mentai**) |

---

## Tabel Keputusan Desain UI/UX

| Keputusan | Pilihan Anda | Alasan (Merujuk Kebutuhan, Persona, dan Prinsip UI Mobile) |
| :--- | :--- | :--- |
| **Warna benih (`seedColor`)** | `Colors.deepOrange` dengan `ColorScheme.fromSeed` dan `useMaterial3: true` pada `ThemeData` | Memberikan nuansa hangat dan menggugah selera yang identik dengan proses *torch* saus mentai, sekaligus menjaga **konsistensi** dan **keterbacaan/kontras** otomatis di seluruh komponen tanpa menuliskan kode warna manual pada tiap widget. |
| **Bentuk status ketersediaan** | Label kontainer membulat (*badge*) di sisi kanan `ListTile` dengan warna kontras dari `colorScheme` (`tertiaryContainer` untuk stok tersedia, `errorContainer` untuk habis) melalui operator ternary | Memenuhi kebutuhan **`F-01`** dan kendala **Persona 1 (Nabila)** yang sering kehabisan varian favorit, sehingga pengguna dapat langsung membedakan menu yang tersedia dan habis secara visual (**feedback** dan **hierarki visual**) tanpa membaca detail panjang. |
| **Posisi aksi utama** | `FloatingActionButton.extended` berlabel **"Mulai Pesan"** di pojok kanan bawah layar | Mendukung prinsip **target sentuh memadai** (ukuran tombol besar dan mudah dijangkau ibu jari pada layar ponsel) serta menjawab kendala **Persona 1** yang mengakses aplikasi dalam sesi singkat (2–5 menit) agar dapat langsung memulai pemesanan (`F-02`, `F-03`) tanpa menggulir halaman. |
| **Hierarki teks** | Menggunakan `textTheme` terpusat: judul halaman (`titleLarge` tebal), nama menu (`titleSmall` tebal), serta keterangan varian dan harga (`bodySmall` dengan warna redup `onSurfaceVariant`) | Menerapkan prinsip **hierarki visual** dan **keterbacaan** pada layar ponsel berukuran kecil sehingga mata pelanggan langsung tertuju pada nama paket dimsum dan status stok terlebih dahulu sebelum membaca deskripsi varian. |
| **Komponen daftar & keadaan kosong** | `ListView.builder` berisi kartu `Card` + `ListTile`, serta tampilan `Center` + `Icon` + `Text` saat daftar menu kosong | Memisahkan setiap item menu agar rapi dan tidak berdempetan saat disentuh (**konsistensi** & **target sentuh**), sekaligus mencegah tampilan layar putih kosong ketika kuota menu harian belum dibuka. |