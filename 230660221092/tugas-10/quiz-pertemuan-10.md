# Jawaban Quiz Pertemuan 10 — Integrasi Data dan Proses Bisnis Sistem Informasi

- **Nama**: Cecilia Erisca
- **NIM**: 230660221092
- **Kelas**: SI-VIIB
- **Mata Kuliah**: Pemrograman Aplikasi Bergerak (CPMK-3)

---

## Soal 1 — Integrasi Data

**Integrasi data** pada aplikasi mobile adalah proses menggabungkan data dari beberapa sumber atau endpoint REST API yang terpisah agar dapat disajikan sebagai satu kesatuan informasi proses bisnis yang utuh kepada pengguna.

- **Contoh pada proyek LabKit Mobile**: Halaman daftar pengajuan peminjaman alat laboratorium menampilkan nama mahasiswa pemohon (diambil dari endpoint `/users`), nama alat yang dipinjam (diambil dari endpoint katalog alat), serta rincian keperluan dan status persetujuan (diambil dari endpoint `/posts` pengajuan) dalam satu kartu informasi ringkas[cite: 17].
- **Identifier penghubung**: Field `userId` pada data pengajuan digunakan untuk mencocokkan field `id` pada data pengguna, sedangkan `alatId` pada data pengajuan digunakan untuk mencocokkan field `id` pada data alat laboratorium[cite: 16, 17].

---

## Soal 2 — `Future.wait`

- **Kapan `Future.wait` digunakan**: `Future.wait` digunakan ketika aplikasi perlu menjalankan beberapa request asynchronous yang **tidak saling bergantung** secara bersamaan (paralel)[cite: 17]. Pada proyek **LabKit Mobile**, pengambilan daftar pengguna (`/users`), daftar alat (`/comments`), dan daftar pengajuan (`/posts`) dijalankan bersamaan dengan `Future.wait` karena ketiganya tidak membutuhkan hasil satu sama lain untuk membentuk URL request, sehingga waktu tunggu pengguna menjadi jauh lebih singkat[cite: 17].
- **Kondisi yang mengharuskan request dijalankan berurutan**: Request wajib dijalankan secara berurutan (menggunakan `await` satu per satu) apabila request kedua membutuhkan data atau identifier yang baru diperoleh dari response request pertama[cite: 17]. Misalnya, aplikasi harus melakukan `GET /profil-login` terlebih dahulu untuk memperoleh `userId` mahasiswa yang sedang masuk, baru kemudian memanggil `GET /pengajuan?userId=...` menggunakan `userId` tersebut[cite: 17].

---

## Soal 3 — Model dan `fromJson`

- **Field yang dibutuhkan model `DataPengajuan`**: Untuk menghubungkan pengguna, alat, dan transaksi pengajuan pada **LabKit Mobile**, model `DataPengajuan` membutuhkan field `id` (pengenal unik pengajuan), `userId` (foreign key ke data pemohon), `alatId` (foreign key ke data alat), `keperluan` (deskripsi penggunaan), dan `status` (status proses `menunggu`, `disetujui`, atau `ditolak`)[cite: 17].
- **Cara `fromJson` menangani field yang tidak tersedia**: Factory constructor `fromJson` menggunakan operator null-coalescing (`??`) serta pengecekan tipe data agar aplikasi tidak mengalami runtime error (`TypeError` atau null check error) ketika server mengembalikan field bernilai `null` atau tidak menyertakan key tertentu[cite: 16, 17]. Sebagai contoh, `keperluan: json['title']?.toString() ?? 'Keperluan praktikum'` dan `status: StatusPengajuanExtension.dariString(json['status']?.toString())` yang otomatis memberikan nilai bawaan `StatusPengajuan.menunggu` jika field `status` kosong[cite: 17].

---

## Soal 4 — Service Layer

- **Perbandingan tanggung jawab**: **Service layer** (`IntegrasiService`) bertanggung jawab menangani seluruh komunikasi jaringan HTTP, batas waktu (`timeout`), validasi status code, penguraian string JSON (`jsonDecode`), penggabungan data lintas endpoint berdasarkan identifier, serta penerapan aturan proses bisnis sehingga mengembalikan objek model Dart yang siap pakai[cite: 16, 17]. Sementara itu, **widget** (`HalamanIntegrasiPengajuan`) hanya bertanggung jawab mengelola state tampilan (loading, sukses, kosong, error) dan merender antarmuka pengguna[cite: 16, 17].
- **Alasan penggabungan data tidak ditulis di dalam widget**: Jika logika HTTP dan penggabungan JSON ditulis langsung di dalam widget (terutama di method `build`), proses jaringan berisiko terpanggil berulang kali setiap kali UI dirender ulang, kode antarmuka menjadi panjang serta sulit dibaca, dan logika bisnis tidak dapat digunakan ulang oleh halaman lain maupun diuji secara terpisah dari siklus hidup widget[cite: 16, 17].

---

## Soal 5 — Status Halaman

- **State yang perlu ditangani halaman integrasi data**: Halaman integrasi data perlu mengelola empat kondisi utama, yaitu:
  1. **Loading** (`_sedangMemuat = true`): menampilkan indikator pemuatan (`CircularProgressIndicator`) saat proses pengambilan data berlangsung[cite: 17].
  2. **Sukses dengan data** (`_daftarPengajuan.isNotEmpty`): menampilkan daftar data terintegrasi menggunakan `ListView.builder`[cite: 16, 17].
  3. **Data kosong** (`_daftarPengajuan.isEmpty`): menampilkan informasi bahwa belum ada transaksi yang tercatat[cite: 16, 17].
  4. **Error request** (`_pesanError != null`): menampilkan pesan penyebab kegagalan koneksi atau server disertai tombol **Coba Lagi**[cite: 16, 17].
- **Alasan kondisi data kosong harus dibedakan dari kondisi error**: Kondisi **data kosong** berarti komunikasi dengan server berhasil (`HTTP 200 OK`) dan sistem berjalan normal, hanya saja memang belum ada riwayat pengajuan alat yang dibuat oleh mahasiswa[cite: 17]. Sebaliknya, kondisi **error** menandakan adanya kegagalan teknis seperti koneksi internet terputus, `timeout`, atau gangguan server (`HTTP 404/500`)[cite: 17]. Membedakan keduanya mencegah kesalahpahaman pengguna agar tidak mengira aplikasi rusak saat data memang belum tersedia, sekaligus memberikan tindakan pemulihan yang tepat (tombol **Coba Lagi** khusus saat terjadi kegagalan request)[cite: 16, 17].