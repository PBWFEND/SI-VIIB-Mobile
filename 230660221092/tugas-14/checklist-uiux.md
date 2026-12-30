Checklist Penyempurnaan UI/UX — LabKit Mobile

- **Nama**: Cecilia Erisca
- **NIM**: 230660221092
- **Kelas**: SI-VIIB

---

| No. | Pemeriksaan | Sebelum | Sesudah | Bukti |
|:---:|:------------|:--------|:--------|:------|
| 1 | **Warna dan tipografi dari tema** | Beberapa warna tombol, kartu status, dan ukuran teks masih ditulis langsung (*hardcode*) pada widget halaman. | Seluruh warna tombol, permukaan kartu, indikator status, dan ukuran teks mengambil nilai dari `ThemeData` (`ColorScheme.fromSeed(seedColor: Colors.teal)` dan `TextTheme`). | Konfigurasi `ThemeData` dengan `useMaterial3: true` pada `lib/main.dart`. |
| 2 | **Hierarki judul, informasi, dan aksi** | Judul pengajuan, status, dan tombol hapus memiliki ukuran serta penekanan visual yang hampir sama. | Urutan visual dipertegas: judul halaman → nama alat & badge status → info peminjam & durasi → satu tombol aksi utama (`FilledButton`) → aksi tambahan (`OutlinedButton`/`IconButton`). | Kartu daftar dan halaman detail pada `lib/main.dart`. |
| 3 | **Tata letak pada lebar 400 piksel** | Beberapa teks nama alat yang panjang dan baris tombol sempat memicu peringatan `RenderFlex overflowed`. | `LayoutBuilder` menyusun halaman secara vertikal (`ListView`) di bawah titik henti `720px`, menggunakan `Expanded`, `Flexible`, dan `TextOverflow.ellipsis` sehingga bebas overflow. | Pengujian tampilan Chrome DevTools pada lebar 400 px (`bukti-build/catatan-build.txt`). |
| 4 | **Tata letak pada lebar 900 piksel** | Tampilan hanya satu kolom yang melebar memenuhi seluruh layar desktop sehingga baris teks terlalu panjang. | Pada `constraints.maxWidth >= 720`, `LayoutBuilder` otomatis menampilkan tata letak **dua kolom** (panel daftar/filter di kiri selebar `320px`, detail pengajuan di kanan). | Pengujian tampilan Chrome DevTools pada lebar 900 px (`bukti-build/catatan-build.txt`). |
| 5 | **Keadaan memuat, kosong, dan gagal** | Saat filter tidak menemukan data atau terjadi gagal muat, layar sempat tampil putih kosong tanpa penjelasan. | Membedakan secara tegas keadaan **Memuat** (`CircularProgressIndicator`), **Kosong** (teks penjelasan + tombol tambah/reset filter), dan **Gagal** (pesan aman + tombol **Coba Lagi**). | Skenario uji `skenario-uji-penerima.md` langkah 3, 5, dan 6. |
| 6 | **Target sentuh minimal 48 piksel** | Tombol aksi utama dan ikon hapus pada kartu daftar memiliki tinggi bawaan kecil sehingga sulit ditekan. | Seluruh tombol utama menggunakan `minimumSize: const Size.fromHeight(48)` dan tombol ikon memakai ukuran standar 48×48 piksel. | Properti `style` tombol pada `lib/main.dart`. |
| 7 | **Label ikon dan kontras teks** | Beberapa `IconButton` belum memiliki `tooltip` dan indikator status hanya mengandalkan warna. | Setiap `IconButton` diberi `tooltip` deskriptif (mis. `'Hapus pengajuan'`, `'Muat ulang data'`), dan status selalu menyertakan **teks label** di samping warna `ColorScheme`. | Peninjauan komponen `IconButton` dan badge `StatusPengajuan` pada `lib/main.dart`. |