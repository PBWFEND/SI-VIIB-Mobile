# Catatan Keputusan UI/UX — Generasi Coffee Mobile

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | Gilang Nugraha Priyadi |
| **NPM** | 240160222059 |
| **Kelas** | SI-VIIB |
| **Domain Pilihan** | Usaha Mikro — Generasi Coffee |

---

## Tabel Keputusan Rancangan UI/UX

| Keputusan | Pilihan Rancangan | Alasan (Merujuk Kebutuhan, Persona, dan Prinsip UI Mobile) |
| :--- | :--- | :--- |
| **Warna benih (`seedColor`)** | `Colors.brown` melalui `ColorScheme.fromSeed(seedColor: Colors.brown)` dengan `useMaterial3: true`. | Merepresentasikan identitas visual kedai kopi (*Generasi Coffee*) sekaligus menjaga **konsistensi** palet warna latar, kartu, dan teks secara otomatis di seluruh komponen tanpa menulis kode warna terpisah. |
| **Bentuk status ketersediaan** | Widget `Chip` berwarna di sisi kanan (`trailing`) setiap `ListTile` menggunakan ekspresi ternary (`isTersedia ? primaryContainer : errorContainer`). | Memenuhi **F-01** dan prinsip **keterbacaan & kontras** agar Persona 1 (Dimas) dapat langsung membedakan menu yang `Tersedia` dan `Habis` dalam hitungan detik tanpa salah menekan menu yang kosong. |
| **Posisi dan bentuk aksi utama** | `FloatingActionButton.extended` berlabel **"Lihat Keranjang"** di pojok kanan bawah `Scaffold`. | Memenuhi prinsip **target sentuh memadai** (area tekan lebar dan mudah dijangkau ibu jari) serta membantu Persona 1 yang memesan di sela waktu istirahat singkat agar dapat langsung menuju proses checkout (**F-03**) tanpa menggulir layar. |
| **Hierarki teks** | Menggunakan `textTheme` terpusat: `titleMedium` tebal untuk judul bagian, `titleSmall` tebal untuk nama menu, serta `bodySmall` dengan warna `onSurfaceVariant` untuk kategori dan harga. | Memenuhi prinsip **hierarki visual** sehingga informasi utama (nama minuman dan harga) menonjol dibandingkan keterangan pendukung pada layar ponsel berukuran kecil. |
| **Penanganan keadaan kosong & feedback** | Widget `Center` berisi ikon `coffee_maker_outlined` dan teks penjelasan saat `daftarMenu.isEmpty`, serta `SnackBar` saat tombol aksi utama ditekan. | Memenuhi prinsip **feedback** agar pengguna tidak pernah dihadapkan pada layar putih kosong tanpa penjelasan maupun tombol yang diam tanpa respons. |