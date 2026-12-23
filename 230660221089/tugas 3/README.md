# Tugas 3: Halaman Aplikasi Sederhana

- **Nama**: [Intan Nurdewi Sekarnasih]
- **NIM**: [230660221089]
- **Kelas**: [SI-VIIB]
- **Domain SI**: Peminjaman Alat Laboratorium Komputer

---

## 1. Deskripsi Halaman

Halaman utama aplikasi ini menyajikan katalog inventaris alat laboratorium komputer yang dapat dipinjam oleh mahasiswa secara terstruktur. Halaman dibangun menggunakan `Scaffold` dengan `AppBar` sebagai penunjuk navigasi utama, bagian header informasi ringkasan jumlah alat, serta daftar utama yang memuat status ketersediaan masing-masing perangkat. Penggunaan kombinasi widget `Column`, `Row`, `Padding`, dan `ListView.builder` memastikan antarmuka tetap rapi, responsif, serta mudah dipahami oleh pengguna.

---

## 2. Struktur Widget Tree

Diagram hirarki *widget tree* disimpan pada berkas `widget-tree.png` yang menggambarkan susunan komponen dari root `MaterialApp` hingga widget bagian terdalam.

---

## 3. Refleksi

Widget layout yang paling sulit dirangkai adalah kombinasi antara `Column` dan `ListView.builder` karena sempat memicu error `RenderFlex overflow`. Masalah ini terjadi akibat `ListView.builder` mencoba mengambil tinggi tanpa batas di dalam `Column` yang juga bersifat dinamis. Saya akhirnya memahami bahwa menyematkan widget `Expanded` sebagai pembungkus `ListView` merupakan solusi efektif agar daftar dapat terbatasi sesuai sisa ruang layar.