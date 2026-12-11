# Catatan Rilis PustakaKu

## 1. Informasi Rilis

| Keterangan | Detail |
|---|---|
| Nama Aplikasi | PustakaKu |
| Versi | Versi Pengembangan |
| Tanggal | 11 Desember 2026 |
| Platform Pengujian | Web (Google Chrome) |
| Framework | Flutter |
| Bahasa Pemrograman | Dart |

## 2. Deskripsi Rilis

Rilis pengembangan PustakaKu merupakan tahap penyelesaian dan pemeriksaan fitur-fitur utama aplikasi perpustakaan. Pada tahap ini dilakukan pemeriksaan terhadap tampilan aplikasi, pengelolaan data buku, serta proses peminjaman dan pengembalian stok buku.

Pengembangan juga mencakup pemeriksaan kode menggunakan perintah `flutter analyze` untuk memastikan tidak terdapat kesalahan analisis yang menghambat proses pengembangan aplikasi.

## 3. Fitur yang Dikembangkan

Beberapa fitur utama yang menjadi bagian dari pengembangan PustakaKu meliputi:

1. **Beranda:** menampilkan halaman utama aplikasi.
2. **Katalog Buku:** menampilkan daftar buku yang tersedia.
3. **Tambah Buku:** memungkinkan pengguna menambahkan data buku.
4. **Detail Buku:** menampilkan informasi buku secara lebih lengkap.
5. **Edit Buku:** memungkinkan pengguna memperbarui informasi buku.
6. **Hapus Buku:** memungkinkan pengguna menghapus data buku.
7. **Peminjaman Buku:** mencatat data peminjaman buku.
8. **Pengelolaan Status Peminjaman:** mengelola perubahan status peminjaman.
9. **Pengelolaan Stok:** menyesuaikan stok buku berdasarkan status peminjaman.

## 4. Perbaikan dan Penyempurnaan

Beberapa perbaikan yang dilakukan selama tahap pengembangan antara lain:

- Memperbaiki kesalahan sintaks pada bagian pemuatan data peminjaman.
- Memastikan data peminjaman dapat dimuat kembali ke dalam aplikasi.
- Menyesuaikan perubahan stok berdasarkan status peminjaman.
- Memastikan perubahan data peminjaman tetap tersimpan setelah aplikasi dibuka kembali.
- Memeriksa kembali kode menggunakan `flutter analyze`.

## 5. Hasil Pengujian

Pengujian dilakukan terhadap fitur utama aplikasi menggunakan skenario pengujian penerimaan.

| Kode | Skenario Pengujian | Status |
|---|---|---|
| TC-01 | Menampilkan halaman beranda | Sudah diuji |
| TC-02 | Menampilkan katalog buku | Sudah diuji |
| TC-03 | Menambahkan data buku | Sudah diuji |
| TC-04 | Menampilkan detail buku | Sudah diuji |
| TC-05 | Mengubah data buku | Sudah diuji |
| TC-06 | Menghapus data buku | Sudah diuji |
| TC-07 | Menambahkan data peminjaman | Berhasil |
| TC-08 | Mengubah status Diproses menjadi Disetujui | Berhasil |
| TC-09 | Mengubah status Disetujui menjadi Ditolak | Berhasil |
| TC-10 | Mengubah status Ditolak menjadi Disetujui | Berhasil |
| TC-11 | Menghapus peminjaman yang Disetujui | Berhasil |
| TC-12 | Menghapus peminjaman yang masih Diproses | Berhasil |

### Hasil Pemeriksaan Kode

Pemeriksaan kode dilakukan menggunakan perintah:

```bash
flutter analyze
```

Hasil pemeriksaan terakhir menunjukkan:
- Tidak terdapat error.
- Terdapat 30 informasi (info) berupa peringatan atau saran terkait penulisan kode.
- Aplikasi dapat melanjutkan ke tahap pengujian fitur.

## 6. Ketentuan Pengelolaan Stok Buku

Berdasarkan pengujian proses peminjaman, ketentuan perubahan stok pada aplikasi adalah sebagai berikut:

| Kondisi Peminjaman | Perubahan Stok |
|---|---|
| Peminjaman ditambahkan dengan status Diproses | Tidak berubah |
| Status Diproses menjadi Disetujui | Stok berkurang 1 |
| Status Disetujui menjadi Ditolak | Stok bertambah 1 |
| Status Ditolak menjadi Disetujui | Stok berkurang 1 |
| Peminjaman Disetujui dihapus | Stok bertambah 1 |
| Peminjaman Diproses dihapus | Tidak berubah |
| Stok buku kosong | Peminjaman tidak dapat disetujui |

## 7. Catatan Pengembangan

Meskipun fitur utama telah melalui pengujian, aplikasi masih dapat dikembangkan lebih lanjut, terutama dalam penyempurnaan tampilan, pemeriksaan fitur pendukung, serta penyesuaian aplikasi sebelum digunakan secara lebih luas.

Catatan ini menjadi dokumentasi perkembangan aplikasi pada tahap pengembangan dan pengujian.

## 8. Kesimpulan

Berdasarkan proses pengembangan dan pengujian yang telah dilakukan, fitur utama PustakaKu telah melalui pemeriksaan sesuai skenario yang disusun. Pengelolaan data buku dan proses peminjaman menjadi bagian utama yang diperiksa, termasuk konsistensi perubahan stok berdasarkan status peminjaman.

Hasil `flutter analyze` terakhir juga menunjukkan bahwa tidak terdapat error pada pemeriksaan kode. Dengan demikian, aplikasi dapat dilanjutkan ke tahap penyempurnaan dan pemeriksaan akhir.