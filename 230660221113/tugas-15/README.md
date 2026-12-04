# Tugas 15 — Dokumentasi dan Pengujian Project FasKampus

## 1. Identitas Project

| Keterangan | Informasi |
|:---|:---|
| Nama Aplikasi | FasKampus |
| Nama Mahasiswa | Muhammad Andre Nugraha |
| NIM | 230660221113 |
| Program Studi | Sistem Informasi |
| Fakultas | Fakultas Teknologi Informasi |
| Universitas | Universitas Sebelas April |
| Mata Kuliah | Pemrograman Aplikasi Bergerak |
| Kelas | SI-VIIB |
| Pertemuan | 15 |
| CPMK | CPMK-5 |
| Milestone | M9 — Dokumentasi dan Evaluasi Project |

## 2. Deskripsi Aplikasi

FasKampus merupakan aplikasi mobile yang dikembangkan untuk membantu proses pengajuan peminjaman fasilitas kampus oleh mahasiswa atau organisasi kemahasiswaan, seperti BEM, HIMA, dan UKM.

Aplikasi ini dibuat untuk mempermudah proses pengajuan penggunaan fasilitas kampus yang sebelumnya dapat dilakukan secara manual. Melalui FasKampus, pengguna dapat melihat fasilitas yang tersedia, mengisi formulir pengajuan, serta memantau informasi pengajuan.

Fasilitas yang menjadi cakupan aplikasi antara lain:

- Aula kampus.
- Ruang kelas.
- Laboratorium.
- Proyektor.
- Sound system.
- Mikrofon.
- Meja dan kursi.

Pengembangan aplikasi menggunakan Flutter dan Dart, dengan integrasi REST API untuk pengelolaan data pengajuan.

## 3. Tujuan Tugas 15

Tugas 15 merupakan tahap dokumentasi dan evaluasi project FasKampus setelah pengembangan dan integrasi fitur pada tugas sebelumnya.

Tujuan pengerjaan tugas ini adalah:

1. Menyusun dokumentasi penggunaan aplikasi.
2. Memetakan kebutuhan pengguna dengan fitur yang telah dikembangkan.
3. Menjelaskan keputusan teknis dan struktur project.
4. Melakukan pengujian terhadap fitur aplikasi.
5. Menyimpan bukti hasil pengujian.
6. Mengidentifikasi kekurangan dan menyusun rencana perbaikan sebelum UAS.

## 4. Teknologi yang Digunakan

| Teknologi | Kegunaan |
|:---|:---|
| Flutter | Framework pengembangan aplikasi mobile |
| Dart | Bahasa pemrograman |
| Material Design | Komponen dan tampilan antarmuka |
| HTTP | Komunikasi aplikasi dengan REST API |
| JSON | Format pertukaran data |
| REST API | Layanan pengelolaan data pengajuan |
| Git dan GitHub | Pengelolaan versi dan pengumpulan tugas |
| Markdown | Dokumentasi project dan laporan pengujian |

## 5. Daftar Berkas Tugas 15

Berikut struktur berkas yang dikumpulkan:

```text
tugas-15/
├── README.md
├── dokumentasi-penggunaan.md
├── pemetaan-kebutuhan.md
├── catatan-pengujian.md
├── bukti-pengujian/
├── tindak-lanjut.md
└── refleksi.md
```

Keterangan setiap berkas:

| Berkas | Keterangan |
|:---|:---|
| `README.md` | Identitas, deskripsi, teknologi, dan informasi pengumpulan project |
| `dokumentasi-penggunaan.md` | Petunjuk persiapan, konfigurasi, menjalankan, dan menggunakan aplikasi |
| `pemetaan-kebutuhan.md` | Pemetaan kebutuhan pengguna dengan fitur dan bagian project |
| `catatan-pengujian.md` | Skenario pengujian, hasil yang diharapkan, hasil aktual, dan status pengujian |
| `bukti-pengujian/` | Tangkapan layar atau keluaran test sebagai bukti pengujian |
| `tindak-lanjut.md` | Daftar temuan, prioritas, dan rencana perbaikan |
| `refleksi.md` | Refleksi hasil pemeriksaan project dan deklarasi penggunaan AI |

## 6. Ruang Lingkup Pengujian

Pengujian dilakukan untuk memeriksa kesesuaian fungsi aplikasi dengan kebutuhan yang telah ditentukan.

Beberapa bagian yang menjadi perhatian dalam pemeriksaan FasKampus meliputi:

1. Tampilan halaman utama dan daftar fasilitas.
2. Proses pengisian formulir pengajuan.
3. Proses pengiriman dan penyimpanan data pengajuan.
4. Tampilan daftar dan informasi status pengajuan.
5. Penanganan kondisi loading, kosong, dan error.
6. Validasi masukan pada formulir.
7. Koneksi aplikasi dengan layanan REST API.

Hasil aktual, status setiap pengujian, dan bukti pelaksanaannya dicatat pada `catatan-pengujian.md`.

## 7. Informasi Keamanan

Aplikasi menggunakan konfigurasi API untuk menghubungkan Flutter dengan layanan REST API.

Informasi rahasia seperti API Key, token, kata sandi, dan kredensial lainnya tidak dicantumkan dalam dokumentasi maupun repository.

Konfigurasi yang diperlukan untuk menjalankan aplikasi dijelaskan pada `dokumentasi-penggunaan.md` tanpa membagikan nilai kredensial asli.

## 8. Status Pengerjaan

Bagian ini digunakan untuk memantau kelengkapan berkas Tugas 15.

- [x] README.md
- [x] Dokumentasi penggunaan
- [x] Pemetaan kebutuhan
- [x] Catatan pengujian
- [x] Bukti pengujian
- [x] Daftar tindak lanjut
- [x] Refleksi

Checklist di atas diperbarui sesuai kondisi pengerjaan dan pengumpulan sebenarnya.

## 9. Deklarasi Penggunaan AI

Dalam pengerjaan Tugas 15, ChatGPT digunakan sebagai alat bantu untuk memahami materi perkuliahan, menyusun kerangka dokumentasi, dan membantu membuat draf skenario pengujian.

Seluruh isi dokumentasi, keputusan teknis, serta hasil pengujian tetap diperiksa dan disesuaikan oleh penulis dengan kondisi project FasKampus yang sebenarnya.

AI digunakan sebagai asisten pembelajaran, bukan sebagai pengganti pemahaman dan tanggung jawab penulis terhadap project.

## 10. Penutup

Melalui Tugas 15, project FasKampus diperiksa kembali dari sisi dokumentasi, kesesuaian kebutuhan, dan hasil pengujian. Dokumentasi dan hasil evaluasi ini diharapkan dapat membantu proses perbaikan serta finalisasi aplikasi sebelum pengumpulan project akhir pada Pertemuan 16.

---