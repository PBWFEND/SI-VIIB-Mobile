# Hasil Pengujian SIPUSKAM

## 1. Identitas Pengujian

| Keterangan | Detail |
|---|---|
| Nama Aplikasi | SIPUSKAM (Sistem Informasi Perpustakaan Kampus) |
| Jenis Pengujian | Fungsional dan Otomatis |
| Platform | Android |
| Perangkat Pengujian | Emulator Android Pixel 6 |
| Sistem Operasi | Android 15 |
| Dokumen Acuan | `test-case.md` |
| Jumlah Test Case | 12 |

## 2. Hasil Pengujian Fungsional

| ID | Fitur yang Diuji | Hasil Aktual | Status | Bukti |
|---|---|---|---|---|
| TC-01 | Halaman Beranda | Halaman beranda berhasil ditampilkan dengan baik. | Pass | `TC-01-beranda.png` |
| TC-02 | Daftar Buku | Daftar buku berhasil ditampilkan beserta informasi buku. | Pass | `TC-02-daftar-buku.png` |
| TC-03 | Pencarian Buku | Pencarian berjalan sesuai kata kunci. Ketika buku tidak ditemukan, aplikasi menampilkan pesan "Buku tidak ditemukan". | Pass | `TC-03-pencarian-buku.png` |
| TC-04 | Detail Buku | Informasi detail buku berhasil ditampilkan sesuai buku yang dipilih. | Pass | `TC-04-detail-buku.png` |
| TC-05 | Form Tambah Buku | Form tambah buku berhasil ditampilkan dan dapat digunakan untuk mengisi data. | Pass | `TC-05-tambah-buku.png` |
| TC-06 | Hasil Tambah Buku | Data buku berhasil disimpan dan ditampilkan pada daftar buku. | Pass | `TC-06-hasil-tambah-buku.png` |
| TC-07 | Validasi Input | Validasi input berjalan dan memberikan pemberitahuan ketika data tidak memenuhi ketentuan. | Pass | `TC-07-validasi-input.png` |
| TC-08 | REST API | Aplikasi berhasil mengambil dan menampilkan data dari layanan REST API. | Pass | `TC-08-api.png` |
| TC-09 | Integrasi Data | Fitur integrasi data berhasil dijalankan dan menampilkan data. | Pass | `TC-09-integrasi-data.png` |
| TC-10 | Foto Sampul Buku | Gambar berhasil dipilih dan ditampilkan pada aplikasi. | Pass | `TC-10-foto-sampul.png` |
| TC-11 | Hapus Buku | Data buku yang dipilih berhasil dihapus dari daftar. | Pass | `TC-11-hapus-buku.png` |

## 3. Hasil Pengujian Otomatis

Pengujian otomatis dilakukan menggunakan perintah:

```bash
flutter test
```

Hasil pengujian:

| Keterangan | Hasil |
|---|---|
| Total pengujian | 6 |
| Pengujian berhasil | 6 |
| Pengujian gagal | 0 |
| Status | Pass |

Pengujian otomatis mencakup pemeriksaan model data `DataBuku`, `DataPengguna`, serta validasi input aplikasi.

Bukti pengujian:
- `TC-12-unit-test.png`

## 4. Rekapitulasi Hasil Pengujian

| Keterangan | Jumlah |
|---|---:|
| Total test case | 12 |
| Pengujian fungsional | 11 |
| Pengujian otomatis | 1 |
| Pass | 12 |
| Fail | 0 |

Berdasarkan hasil pengujian, seluruh 12 test case SIPUSKAM dinyatakan berhasil. Fitur-fitur yang diuji telah berjalan sesuai dengan hasil yang diharapkan.

## 5. Kesimpulan

Berdasarkan pengujian fungsional dan otomatis, aplikasi SIPUSKAM telah berhasil melewati seluruh skenario pengujian yang ditentukan. Pengujian mencakup tampilan halaman, pengelolaan data buku, pencarian, validasi input, integrasi REST API, pemilihan foto sampul, penghapusan data, dan pengujian otomatis.

Hasil pengujian menunjukkan bahwa 12 test case memperoleh status Pass, dengan 6 pengujian otomatis berhasil dan tidak ditemukan kegagalan pada pelaksanaan pengujian.

