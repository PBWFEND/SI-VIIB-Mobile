# Checklist UI/UX — Tugas 14

| No. | Pemeriksaan | Sebelum | Sesudah | Bukti |
|:---:|:------------|:--------|:--------|:------|
| 1 | Warna dan tipografi dari tema | Menggunakan warna hardcode (Colors.green) | Menggunakan `ColorScheme` dari `ThemeData` | `main.dart` baris 31 & 219 |
| 2 | Hierarki judul, informasi, dan aksi | Teks berukuran sama | Judul menggunakan `headlineSmall`, info lebih kecil | `main.dart` baris 180 |
| 3 | Tata letak pada lebar 400 piksel | Tata letak berantakan | Layout menggunakan `ListView` 1 kolom | `screenshot-mobile.png` |
| 4 | Tata letak pada lebar 900 piksel | Memaksa 1 kolom, banyak ruang kosong | Menggunakan `Row` 2 kolom (Filter di kiri, Daftar di kanan) | `screenshot-desktop.png` |
| 5 | Keadaan memuat, kosong, dan gagal | Belum ada state kosong | Ada penanganan `isEmpty` yang menampilkan teks khusus | `main.dart` baris 151 |
| 6 | Target sentuh minimal 48 piksel | Tombol kecil | Menggunakan `SizedBox(height: 48)` pada tombol aksi | `main.dart` baris 189 |
| 7 | Label ikon dan kontras teks | Ikon tanpa label | Menggunakan `FilledButton.icon` dengan teks yang jelas | `main.dart` baris 190 |