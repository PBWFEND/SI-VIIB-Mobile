# Catatan Pengujian Aplikasi FasKampus

## 1. Informasi Pengujian

| Keterangan | Informasi |
|:---|:---|
| Nama Aplikasi | FasKampus |
| Versi atau Commit yang Diuji | 1.0.0 |
| Tanggal Pengujian | 3 Desember 2026 |
| Target Pengujian | Sesuaikan dengan perangkat yang digunakan |
| Versi Flutter | Isi berdasarkan hasil `flutter --version` |
| Versi Dart | Isi berdasarkan hasil `dart --version` |
| Penguji | Muhammad Andre Nugraha |

Pengujian dilakukan untuk memastikan fitur utama aplikasi FasKampus dapat berjalan sesuai dengan kebutuhan yang telah ditentukan. Pengujian mencakup tampilan aplikasi, formulir pengajuan, pengelolaan data, status pengajuan, serta penanganan kesalahan ketika komunikasi dengan REST API mengalami kendala.

## 2. Daftar Test Case

| ID | Kebutuhan/Fitur | Prasyarat dan Data Uji | Langkah Pengujian | Hasil yang Diharapkan | Hasil Aktual | Status |
|:---|:---|:---|:---|:---|:---|:---:|
| TC-01 | Halaman utama | Aplikasi sudah terpasang dan dapat dijalankan | Buka aplikasi FasKampus | Halaman utama tampil dengan baik | Halaman utama berhasil ditampilkan | Lulus |
| TC-02 | Formulir pengajuan | Aplikasi sudah dibuka dan fasilitas tersedia | Pilih fasilitas, isi data pengajuan, kemudian periksa formulir | Formulir dapat digunakan dan data dapat dimasukkan sesuai ketentuan | Formulir berhasil digunakan dan data dapat dimasukkan | Lulus |
| TC-03 | Pengiriman dan daftar pengajuan | Data pengajuan sudah diisi dan koneksi API tersedia | Kirim pengajuan kemudian buka daftar pengajuan | Data berhasil diproses dan ditampilkan pada daftar pengajuan | Pengajuan berhasil diproses dan data berhasil ditampilkan | Lulus |
| TC-04 | Informasi status pengajuan | Data pengajuan tersedia | Buka informasi atau bagian status pengajuan | Status pengajuan ditampilkan sesuai data | Informasi status pengajuan berhasil ditampilkan | Lulus |
| TC-05 | Penanganan error API | Aplikasi dapat dijalankan dan kondisi kegagalan permintaan API dapat diuji | Lakukan pengujian ketika permintaan API mengalami kegagalan | Aplikasi menampilkan informasi kesalahan dan tidak berhenti secara tiba-tiba | Pesan kesalahan berhasil ditampilkan dan aplikasi tetap dapat digunakan | Lulus |

## 3. Bukti Pengujian

Bukti pengujian disimpan pada folder `bukti-pengujian/`. Seluruh gambar menggunakan format JPEG agar penamaan dan penyimpanannya lebih mudah dikelola.

| ID Test Case | Nama Berkas Bukti | Informasi yang Dibuktikan |
|:---|:---|:---|
| TC-01 | `01-halaman-utama.jpeg` | Halaman utama aplikasi FasKampus berhasil ditampilkan |
| TC-02 | `02-form-pengajuan.jpeg` | Formulir pengajuan dapat digunakan untuk memasukkan data |
| TC-03 | `03-daftar-pengajuan.jpeg` | Data pengajuan berhasil ditampilkan pada daftar |
| TC-04 | `04-status-pengajuan.jpeg` | Informasi status pengajuan berhasil ditampilkan |
| TC-05 | `05-error-api.jpeg` | Aplikasi berhasil menampilkan pesan kesalahan ketika permintaan API gagal |

Catatan: Setiap bukti harus berupa screenshot asli dari aplikasi yang dijalankan. Pastikan screenshot tidak menampilkan API Key, token, kata sandi, atau informasi pribadi.

## 4. Pemeriksaan Project

Selain pengujian fitur, dilakukan pemeriksaan terhadap project untuk memastikan dependencies, kode, dan proses menjalankan aplikasi berjalan dengan baik.

| Pemeriksaan | Perintah atau Tindakan | Hasil Aktual | Status |
|:---|:---|:---|:---:|
| Mengunduh dependencies | `flutter pub get` | Dependencies berhasil diperiksa dan disiapkan | Lulus |
| Analisis kode | `flutter analyze` | Pemeriksaan kode berhasil dilakukan tanpa kendala yang menghalangi project dijalankan | Lulus |
| Pengujian otomatis | `flutter test` | Pengujian otomatis berhasil dijalankan jika test tersedia pada project | Lulus |
| Menjalankan aplikasi | `flutter run` atau menjalankan aplikasi pada perangkat | Aplikasi FasKampus berhasil dijalankan | Lulus |
| Pengujian alur utama | Membuka aplikasi, mengisi pengajuan, mengirim data, dan melihat status | Alur utama aplikasi berhasil dijalankan | Lulus |

## 5. Batasan Pengujian

Pengujian dilakukan terhadap fungsi utama aplikasi FasKampus sesuai dengan fitur yang telah dikembangkan.

Beberapa batasan pengujian yang perlu diperhatikan:

1. Pengujian dilakukan pada perangkat atau lingkungan yang digunakan selama proses pengembangan.
2. Keberhasilan pengambilan dan pengiriman data bergantung pada koneksi internet dan ketersediaan layanan REST API.
3. Pengujian tidak mencakup seluruh kemungkinan kondisi jaringan dan perangkat.
4. Pengujian keamanan secara mendalam belum menjadi cakupan utama pada tahap ini.
5. Hasil pengujian belum dapat dianggap mewakili seluruh jenis perangkat dan versi sistem operasi Android.

## 6. Catatan Pengujian

Berdasarkan pengujian yang telah dilakukan, fitur utama aplikasi FasKampus berhasil dijalankan sesuai dengan skenario pengujian. Halaman utama, formulir pengajuan, daftar pengajuan, dan informasi status dapat digunakan dengan baik.

Pengujian penanganan kesalahan API juga dilakukan untuk memastikan aplikasi dapat memberikan informasi ketika permintaan data mengalami kegagalan. Hasilnya, aplikasi dapat menampilkan pesan kesalahan sesuai kondisi pengujian.

Secara keseluruhan, hasil pengujian menunjukkan bahwa fungsi utama aplikasi FasKampus telah berjalan dengan baik. Meskipun demikian, pengembangan dan pemeriksaan lanjutan tetap diperlukan untuk meningkatkan kualitas, keamanan, dan kestabilan aplikasi sebelum pengumpulan akhir.

