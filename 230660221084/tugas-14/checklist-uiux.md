# Checklist Penyempurnaan UI/UX — Tugas 14

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Domain Sistem Informasi** | Usaha Mikro Dimsum Mentai (**Kumo Mentai**) |

---

## Tabel Pemeriksaan UI/UX (7 Aspek Utama)

| No. | Pemeriksaan | Sebelum | Sesudah | Bukti Verifikasi |
| :-: | :--- | :--- | :--- | :--- |
| 1 | **Warna dan tipografi dari tema** | Beberapa kartu peringatan dan tombol memakai warna eksplisit (`Colors.red`, `Colors.orange`) yang tidak seragam antarhalaman. | Seluruh warna permukaan, lencana status, dan tipografi mengambil nilai dari `Theme.of(context).colorScheme` (`ColorScheme.fromSeed`) dan `textTheme`. | `lib/main.dart` (`KumoMentaiApp`, `LencanaStatusPesanan`). |
| 2 | **Hierarki judul, informasi, dan aksi** | Informasi pesanan dan tombol aksi memiliki bobot visual yang hampir sama sehingga tombol utama kurang menonjol. | Judul kartu menggunakan `titleMedium` tebal, info pendukung memakai `onSurfaceVariant`, aksi utama memakai `FilledButton` / `FloatingActionButton.extended`, dan aksi sekunder memakai `OutlinedButton`. | `lib/main.dart` (`HalamanDaftarPesananPage` & `HalamanDetailPesananPage`). |
| 3 | **Tata letak pada lebar 400 piksel** | Susunan horizontal pada baris judul kartu dan form berisiko menyempit atau terpotong pada layar ponsel kecil. | Pada `constraints.maxWidth < 720` (`400 px`), seluruh halaman menggunakan susunan vertikal 1 kolom yang dapat digulir tanpa error `RenderFlex overflowed`. | Pengujian otomatis `IT-03` pada `test/integrasi_uiux_test.dart` (`Size(400, 800)`). |
| 4 | **Tata letak pada lebar 900 piksel** | Halaman hanya menampilkan satu kolom memanjang sehingga banyak ruang kosong di sisi kanan pada layar desktop/tablet. | Pada `constraints.maxWidth >= 720` (`900 px`), halaman Daftar, Detail, dan Form otomatis beralih menjadi tata letak 2 kolom yang proporsional menggunakan `LayoutBuilder`. | Pengujian otomatis `IT-03` pada `test/integrasi_uiux_test.dart` (`Size(900, 800)`). |
| 5 | **Keadaan memuat, kosong, dan gagal** | Keadaan kosong saat filter tidak cocok belum dibedakan secara jelas dari gangguan koneksi server. | Tersedia tampilan terpisah untuk keadaan **Memuat** (`CircularProgressIndicator`), **Kosong** (dengan tombol pemulihan), dan **Gagal** (dengan pesan aman dan tombol **Coba Lagi**). | Pengujian otomatis `IT-02` pada `test/integrasi_uiux_test.dart`. |
| 6 | **Target sentuh minimal 48 piksel** | Sebagian tombol aksi sekunder dan tombol ubah status menggunakan tinggi standar yang lebih kecil dari 48 piksel. | Seluruh tombol utama, tombol detail, tombol pemulihan, dan tombol ubah status diatur memakai `minimumSize: const Size.fromHeight(48)` atau `Size(..., 48)`. | `lib/main.dart` (seluruh `FilledButton` dan `OutlinedButton`). |
| 7 | **Label ikon dan kontras teks** | `IconButton` di AppBar belum memiliki `tooltip` dan status hanya dibedakan melalui warna latar. | Seluruh `IconButton` dilengkapi `tooltip` deskriptif dan setiap status pesanan menampilkan ikon + teks label (`LencanaStatusPesanan`) di atas pasangan warna kontras `ColorScheme`. | `lib/main.dart` (`AppBar` actions & `LencanaStatusPesanan`). |