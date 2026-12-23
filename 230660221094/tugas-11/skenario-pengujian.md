# Skenario Pengujian Fitur Perangkat – SIPUSKAM

## 1. Tujuan Pengujian

Pengujian dilakukan untuk memastikan fitur pemilihan foto sampul buku pada aplikasi SIPUSKAM dapat berjalan sesuai kebutuhan. Pengujian mencakup penggunaan kamera dan galeri, proses pemilihan gambar, tampilan pratinjau, serta penanganan kondisi pembatalan dan kesalahan.

## 2. Lingkungan Pengujian

| Komponen | Keterangan |
|---|---|
| Aplikasi | SIPUSKAM |
| Framework | Flutter |
| Bahasa Pemrograman | Dart |
| Package | image_picker |
| Platform Pengujian | Google Chrome (Flutter Web) |
| Fitur yang Diuji | Kamera dan Galeri |

## 3. Skenario Pengujian

| ID | Skenario Pengujian | Langkah Pengujian | Hasil yang Diharapkan |
|---|---|---|---|
| PG-01 | Membuka halaman foto sampul | Menekan ikon kamera pada halaman utama | Halaman Foto Sampul Buku berhasil dibuka |
| PG-02 | Memilih gambar dari galeri | Menekan tombol Pilih dari Galeri dan memilih gambar | Gambar berhasil dipilih |
| PG-03 | Menampilkan pratinjau gambar | Memilih gambar dari galeri | Gambar tampil pada area pratinjau |
| PG-04 | Mengambil gambar melalui kamera | Menekan tombol Ambil dari Kamera | Browser menyediakan akses kamera atau antarmuka pengambilan gambar |
| PG-05 | Membatalkan pemilihan gambar | Membuka galeri kemudian menekan tombol Batal | Aplikasi kembali tanpa error dan gambar sebelumnya tetap dipertahankan |
| PG-06 | Menampilkan indikator loading | Memulai proses pemilihan gambar | Indikator loading tampil selama proses berlangsung |
| PG-07 | Menangani kesalahan pemilihan gambar | Menjalankan proses pemilihan ketika terjadi kegagalan atau akses tidak tersedia | Sistem menampilkan pesan error |
| PG-08 | Memilih gambar baru | Memilih gambar lain setelah gambar pertama berhasil dipilih | Pratinjau berubah menjadi gambar terbaru |

## 4. Hasil Pengujian

Keterangan status:

- **Berhasil:** Fungsi berjalan sesuai hasil yang diharapkan.
- **Gagal:** Fungsi tidak berjalan sesuai hasil yang diharapkan.
- **Belum Diuji:** Skenario belum dilakukan secara langsung.

| ID | Hasil Aktual | Status |
|---|---|---|
| PG-01 | Halaman Foto Sampul Buku berhasil dibuka | Berhasil |
| PG-02 | Gambar berhasil dipilih dari galeri | Berhasil |
| PG-03 | Gambar berhasil ditampilkan pada area pratinjau | Berhasil |
| PG-04 | Fitur kamera berhasil diakses | Berhasil |
| PG-05 | Perlu dicatat setelah pengujian pembatalan secara langsung | Belum Diuji |
| PG-06 | Indikator loading tersedia pada proses pemilihan gambar | Berhasil |
| PG-07 | Belum dilakukan pengujian kondisi error secara langsung | Belum Diuji |
| PG-08 | Dapat diuji dengan memilih gambar kedua | Belum Diuji |

## 5. Pengujian Otomatis

Selain pengujian fungsional, dilakukan pemeriksaan kode menggunakan perintah Flutter.

### 5.1 Flutter Analyze

Perintah:

```bash
flutter analyze
```

Hasil:

Pemeriksaan kode selesai tanpa error. Terdapat beberapa informasi berupa saran penamaan file dan penggunaan properti yang sudah deprecated.

### 5.2 Flutter Test

Perintah:

```bash
flutter test
```

Hasil:

```text
00:02 +2: All tests passed!
```

Seluruh dua pengujian otomatis berhasil dijalankan.

## 6. Kesimpulan Pengujian

Berdasarkan pengujian yang telah dilakukan, fitur pemilihan foto sampul buku pada aplikasi SIPUSKAM berhasil diintegrasikan dan dapat digunakan untuk memilih gambar melalui galeri serta mengakses kamera.

Gambar yang dipilih dapat ditampilkan pada area pratinjau. Pemeriksaan kode dan pengujian otomatis juga telah berhasil dilakukan.

Beberapa skenario tambahan, seperti pengujian kondisi error dan pembatalan secara langsung, perlu dilengkapi agar seluruh aspek fitur dapat diverifikasi.

**Catatan:** Gambar yang dipilih pada implementasi ini hanya ditampilkan sebagai pratinjau dan belum disimpan secara permanen ke data buku.