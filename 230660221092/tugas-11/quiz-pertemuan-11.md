# Jawaban Quiz Pertemuan 11 — Fitur Perangkat Sesuai Kebutuhan

- **Nama**: Cecilia Erisca
- **NIM**: 230660221092
- **Kelas**: SI-VIIB
- **Mata Kuliah**: Pemrograman Aplikasi Bergerak (CPMK-3)

---

## Soal 1 — Pemilihan Fitur

- **Cara memilih fitur perangkat**: Pemilihan fitur perangkat harus dimulai dari analisis kebutuhan aktor, tujuan proses bisnis, data keluaran yang dihasilkan, serta kemampuan platform target, bukan sekadar menambahkan banyak fitur sekaligus[cite: 20].
- **Contoh pada proyek LabKit Mobile**: Fitur **kamera dan galeri** dipilih untuk mendukung proses serah terima peminjaman peralatan laboratorium[cite: 20]. Alasan pemilihannya adalah mahasiswa dan laboran memerlukan bukti foto kondisi fisik alat sebelum digunakan agar terdapat rekaman objektif apabila terjadi kerusakan saat pengembalian[cite: 20].

---

## Soal 2 — Permission

- **Mengapa fitur perangkat memerlukan permission**: Fitur perangkat seperti kamera, galeri, lokasi, dan berkas mengakses perangkat keras dan data pribadi pengguna sehingga sistem operasi mewajibkan izin eksplisit guna menjaga privasi dan keamanan pengguna[cite: 20].
- **Kondisi yang harus ditangani aplikasi**:
  1. **Permission diminta dan disetujui**: Aplikasi melanjutkan pemanggilan fitur perangkat dan memproses data keluaran yang dihasilkan[cite: 20].
  2. **Permission ditolak**: Aplikasi menangkap pengecualian penolakan izin tanpa berhenti mendadak, lalu menampilkan pesan penjelasan mengapa izin dibutuhkan beserta petunjuk mengaktifkannya kembali di pengaturan perangkat[cite: 20].
  3. **Permission atau fitur tidak tersedia**: Misalnya pada target peramban web atau perangkat tanpa sensor tertentu, aplikasi menyediakan jalur alternatif seperti pemilihan berkas dari galeri atau pesan informasi keterbatasan perangkat[cite: 20].

---

## Soal 3 — Pembatalan Pemilihan

- **Arti nilai `XFile?` bernilai `null`**: Pada pemanggilan `ImagePicker().pickImage()`, nilai kembalian `null` berarti pengguna secara sadar menutup antarmuka kamera atau galeri tanpa memilih gambar, bukan merupakan kesalahan sistem maupun kegagalan package[cite: 20].
- **Cara aplikasi merespons kondisi tersebut**: Aplikasi harus menghentikan indikator loading, **mempertahankan state foto sebelumnya** jika pengguna sudah pernah memilih foto, dan tidak menampilkan pesan error merah[cite: 20]. Sebagai gantinya, aplikasi cukup menampilkan informasi singkat bahwa aksi pemilihan dibatalkan[cite: 20].

---

## Soal 4 — Service Layer

- **Tanggung jawab service layer**: Pada penggunaan fitur perangkat, service layer (`LampiranFotoService`) bertanggung jawab membungkus pemanggilan package eksternal (`image_picker`), membaca dan memvalidasi data keluaran seperti ukuran berkas, serta menangkap `PlatformException` untuk diterjemahkan menjadi informasi yang terstruktur bagi pemanggil[cite: 19, 20].
- **Alasan tidak ditulis langsung di widget**: Jika pemanggilan package dan pengelolaan permission ditulis langsung di dalam widget, kode antarmuka menjadi terlalu kompleks dan sulit dirawat, aturan validasi berkas tidak dapat digunakan ulang di halaman lain, serta pengujian alur aplikasi menjadi sulit dilakukan secara terpisah dari siklus hidup widget[cite: 19, 20].

---

## Soal 5 — State Fitur Perangkat

- **State minimal yang perlu ditangani**: Saat menggunakan fitur perangkat, aplikasi minimal harus menangani lima kondisi state, yaitu state awal belum ada data, **loading** saat perangkat memproses aksi, **berhasil** memperoleh hasil fitur, **dibatalkan** oleh pengguna, **permission ditolak**, dan **error** teknis perangkat atau validasi[cite: 19, 20].
- **Perbedaan perlakuan ketiga kondisi**:
  1. **Kondisi berhasil**: Aplikasi menyimpan hasil berkas baru ke dalam state, mengganti data lama, dan menampilkan pratinjau gambar beserta informasi nama dan ukuran berkas pada layar[cite: 20].
  2. **Kondisi dibatalkan**: Aplikasi tidak mengubah state data yang sudah ada sebelumnya dan tidak memunculkan tampilan error, melainkan hanya memberi tahu pengguna bahwa pemilihan dibatalkan[cite: 20].
  3. **Kondisi permission ditolak**: Aplikasi menampilkan pesan khusus terkait kebutuhan izin akses perangkat disertai panduan menuju pengaturan dan tombol untuk meminta izin ulang[cite: 20].