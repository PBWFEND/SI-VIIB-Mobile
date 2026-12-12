# Checklist Penyempurnaan UI/UX — Tugas 14

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | Gilang Nugraha Priyadi |
| **NPM** | 240160222059 |
| **Kelas** | SI-VIIB |

---

## Tabel Evaluasi Perbaikan UI/UX (Sebelum vs Sesudah)

| No. | Pemeriksaan | Kondisi Sebelum | Kondisi Sesudah | Bukti Verifikasi |
| :---: | :--- | :--- | :--- | :--- |
| 1 | **Warna dan tipografi dari tema** | Beberapa warna status ditulis manual (*hardcoded*) pada kartu sehingga kontras antarhalaman tidak seragam. | Seluruh warna dan ukuran huruf mengambil nilai dari `Theme.of(context).colorScheme` (`seedColor: Colors.brown`) dan `textTheme` di `lib/main.dart`. | Kode `ThemeData` pada `GenerasiCoffeeCandidateApp` dan pemeriksaan konsistensi kartu di 3 halaman. |
| 2 | **Hierarki judul, informasi, dan aksi** | Informasi nomor meja, menu, dan aksi utama memiliki bobot visual yang sama. | Hierarki disusun berurutan: AppBar → Ringkasan & Filter → Daftar Utama (`ID • Nama` tebal) → satu `FloatingActionButton.extended` sebagai aksi utama. | Tampilan `HalamanUtamaAntrean` dan `HalamanDetailPesanan` di `lib/main.dart`. |
| 3 | **Tata letak pada lebar 400 piksel** | Kartu filter dan daftar sempat terasa sempit ketika dibuka di jendela layar kecil. | `LayoutBuilder` mendeteksi `constraints.maxWidth < 720` dan menyusun ringkasan serta daftar dalam 1 kolom `ListView` tanpa overflow. | Widget test `IT-03` (`Size(400, 800)`) lulus tanpa `RenderFlex overflowed`. |
| 4 | **Tata letak pada lebar 900 piksel** | Pada layar desktop/tablet lebar, daftar memanjang penuh dari kiri ke kanan sehingga sulit dipindai. | `LayoutBuilder` mendeteksi `constraints.maxWidth >= 720` dan membagi layar menjadi 2 kolom: panel filter `300 px` di kiri dan daftar `Expanded` di kanan. | Widget test `IT-03` (`Size(900, 800)`) dan tampilan Chrome layar penuh. |
| 5 | **Keadaan memuat, kosong, dan gagal** | Saat filter tidak menemukan data, halaman hanya menampilkan ruang kosong tanpa penjelasan. | Tersedia 4 tampilan terpisah: `CircularProgressIndicator` (memuat), kartu ikon + tombol **Reset Filter / Buat Pesanan** (kosong), dan kartu `errorContainer` + tombol **Coba Lagi** (gagal). | Method `_bangunAreaDaftar()` pada `lib/main.dart`. |
| 6 | **Target sentuh minimal 48 piksel** | Tombol aksi pada halaman detail dan form menggunakan tinggi bawaan yang bervariasi. | Seluruh tombol utama (`FilledButton`, `OutlinedButton`) diatur dengan `minimumSize: const Size.fromHeight(48)` atau minimal `48x48 px`. | Kode `FilledButton.styleFrom(minimumSize: const Size.fromHeight(48))` pada `lib/main.dart`. |
| 7 | **Label ikon dan kontras teks** | `IconButton` pada `AppBar` belum memiliki `tooltip` untuk pembaca layar dan status hanya mengandalkan warna. | Setiap `IconButton` dilengkapi `tooltip` deskriptif dan setiap `Chip` status menampilkan teks eksplisit (*Menunggu*, *Sedang Diracik*, *Siap Diambil*) beserta ikonnya. | Kode `AppBar` actions dan `enum StatusPesananCoffee` di `lib/models/pesanan_coffee.dart`. |