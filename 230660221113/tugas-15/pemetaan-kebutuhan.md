# Pemetaan Kebutuhan Aplikasi FasKampus

## 1. Pendahuluan

FasKampus merupakan aplikasi mobile yang dikembangkan untuk membantu proses pengajuan peminjaman fasilitas kampus oleh mahasiswa dan organisasi kemahasiswaan seperti BEM, HIMA, dan UKM.

Pemetaan kebutuhan ini dibuat untuk menghubungkan kebutuhan pengguna dengan fitur yang telah dikembangkan dalam aplikasi. Dengan adanya pemetaan ini, proses evaluasi dapat dilakukan untuk mengetahui apakah fitur yang tersedia sudah sesuai dengan tujuan awal pengembangan aplikasi.

Pemetaan juga digunakan sebagai dasar pemeriksaan dan pengujian sebelum project memasuki tahap akhir.

## 2. Identifikasi Kebutuhan Pengguna

Berdasarkan tujuan pengembangan FasKampus, terdapat beberapa kebutuhan utama pengguna sebagai berikut.

| ID | Kebutuhan Pengguna | Penjelasan | Prioritas |
|:---|:---|:---|:---|
| K-01 | Melihat informasi fasilitas | Pengguna membutuhkan informasi fasilitas kampus yang dapat dipinjam | Tinggi |
| K-02 | Memilih fasilitas | Pengguna membutuhkan pilihan fasilitas sesuai kebutuhan kegiatan | Tinggi |
| K-03 | Mengisi formulir pengajuan | Pengguna membutuhkan formulir untuk memasukkan data peminjaman | Tinggi |
| K-04 | Mengirim pengajuan | Pengguna membutuhkan proses pengiriman data pengajuan | Tinggi |
| K-05 | Melihat daftar pengajuan | Pengguna membutuhkan informasi pengajuan yang sudah dibuat | Tinggi |
| K-06 | Melihat status pengajuan | Pengguna membutuhkan informasi status pengajuan | Tinggi |
| K-07 | Mendapatkan informasi kesalahan | Pengguna membutuhkan pesan ketika proses pengajuan atau pemuatan data mengalami kegagalan | Sedang |
| K-08 | Memastikan data yang dimasukkan sesuai | Pengguna membutuhkan validasi agar data pengajuan tidak kosong atau tidak sesuai | Tinggi |

## 3. Pemetaan Kebutuhan ke Fitur Aplikasi

Berikut hubungan antara kebutuhan pengguna dengan fitur dan bagian aplikasi FasKampus.

| ID Kebutuhan | Fitur Aplikasi | Halaman atau Bagian Project | Status |
|:---|:---|:---|:---|
| K-01 | Menampilkan informasi fasilitas | Halaman utama dan daftar fasilitas | Sudah dikembangkan |
| K-02 | Memilih fasilitas yang akan dipinjam | Bagian pemilihan fasilitas pada formulir | Sudah dikembangkan |
| K-03 | Mengisi data pengajuan | Halaman formulir pengajuan | Sudah dikembangkan |
| K-04 | Mengirim data pengajuan ke REST API | Service API dan halaman pengajuan | Sudah dikembangkan |
| K-05 | Menampilkan data pengajuan | Halaman daftar pengajuan | Sudah dikembangkan |
| K-06 | Menampilkan status pengajuan | Bagian informasi status pengajuan | Sudah dikembangkan |
| K-07 | Menampilkan pesan error ketika proses gagal | Penanganan error pada halaman dan service API | Sudah dikembangkan |
| K-08 | Memeriksa data sebelum diproses | Validasi pada formulir pengajuan | Perlu diperiksa kembali |

Catatan: Status pada tabel merupakan pemetaan berdasarkan pengembangan tugas sebelumnya. Kesesuaian setiap fitur tetap perlu diperiksa kembali melalui aplikasi yang dijalankan dan hasil pengujian Tugas 15.

## 4. Pemetaan Data Pengajuan

Aplikasi FasKampus menggunakan model data pengajuan untuk menyimpan informasi peminjaman fasilitas.

Berikut atribut utama yang digunakan dalam model data pengajuan:

| Atribut | Keterangan |
|:---|:---|
| `id` | Identitas data pengajuan |
| `namaFasilitas` | Nama fasilitas yang diajukan |
| `tanggal` | Tanggal penggunaan fasilitas |
| `jamMulai` | Waktu mulai penggunaan |
| `jamSelesai` | Waktu selesai penggunaan |
| `tujuan` | Tujuan atau keperluan peminjaman |
| `status` | Status proses pengajuan |

Status pengajuan yang digunakan dalam model meliputi:

- Menunggu
- Disetujui
- Ditolak

Data tersebut digunakan untuk membantu aplikasi mengelola informasi pengajuan dan menampilkan statusnya kepada pengguna.

## 5. Gambaran Arsitektur Aplikasi

Secara umum, arsitektur aplikasi FasKampus terdiri dari bagian antarmuka pengguna, model data, service API, dan layanan REST API.

Alur komunikasi aplikasi dapat digambarkan sebagai berikut:

```mermaid
flowchart TD
    A[Pengguna] --> B[Antarmuka Flutter]
    B --> C[Halaman Utama dan Form Pengajuan]
    C --> D[Model Data Pengajuan]
    C --> E[Service API]
    E --> F[REST API]
    F --> E
    E --> G[Respons JSON]
    G --> D
    D --> B
    B --> H[Tampilan Daftar dan Status Pengajuan]
```

### Penjelasan Arsitektur

1. **Pengguna:** Menggunakan aplikasi untuk melihat fasilitas dan mengajukan peminjaman.
2. **Antarmuka Flutter:** Menampilkan halaman dan menerima masukan dari pengguna.
3. **Model Data Pengajuan:** Menjadi struktur data untuk menyimpan informasi pengajuan.
4. **Service API:** Menangani komunikasi antara aplikasi dengan layanan REST API.
5. **REST API:** Menyediakan layanan untuk mengambil dan mengelola data pengajuan.
6. **Respons JSON:** Data dari layanan API diterima dan diproses oleh aplikasi sebelum ditampilkan kembali kepada pengguna.

Arsitektur tersebut memisahkan bagian tampilan, pengelolaan data, dan komunikasi API agar proses pengembangan serta pemeliharaan aplikasi lebih mudah dilakukan.

## 6. Keputusan Teknis

Dalam pengembangan FasKampus terdapat beberapa keputusan teknis yang digunakan untuk mendukung kebutuhan aplikasi.

### 6.1 Pemisahan Model Data dan Service API

| Aspek | Penjelasan |
|:---|:---|
| Kebutuhan | Aplikasi membutuhkan struktur data pengajuan dan komunikasi dengan REST API yang dapat dikelola dengan jelas |
| Keputusan | Menggunakan model `DataPengajuan` untuk struktur data dan `PengajuanService` untuk menangani komunikasi API |
| Alasan | Pemisahan ini membuat pengelolaan data dan proses komunikasi API tidak seluruhnya berada di dalam halaman tampilan |
| Konsekuensi | Terdapat beberapa bagian kode yang perlu dikelola secara terpisah, tetapi perubahan pada proses API lebih mudah dilakukan tanpa harus mengubah seluruh tampilan aplikasi |

### 6.2 Menggunakan REST API dan Format JSON

| Aspek | Penjelasan |
|:---|:---|
| Kebutuhan | Data pengajuan perlu dikirim dan diambil melalui layanan yang dapat diakses aplikasi |
| Keputusan | Menggunakan REST API dengan package `http` dan format pertukaran data JSON |
| Alasan | REST API memungkinkan aplikasi melakukan permintaan data menggunakan metode HTTP, sedangkan JSON digunakan untuk pertukaran data |
| Konsekuensi | Aplikasi membutuhkan koneksi internet dan harus menangani kondisi ketika permintaan API gagal atau tidak mendapatkan respons yang sesuai |

### 6.3 Menggunakan Proses Asynchronous

| Aspek | Penjelasan |
|:---|:---|
| Kebutuhan | Proses pengambilan dan pengiriman data melalui API membutuhkan waktu sehingga tidak boleh mengganggu respons tampilan aplikasi |
| Keputusan | Menggunakan `Future`, `async`, dan `await` dalam proses komunikasi API |
| Alasan | Proses asynchronous memungkinkan aplikasi menunggu hasil permintaan data tanpa menjalankan seluruh proses secara sinkron |
| Konsekuensi | Pengelolaan loading, keberhasilan, dan kegagalan perlu diperhatikan agar pengguna mendapatkan informasi yang jelas |

## 7. Pemetaan Pengujian

Pemetaan berikut digunakan sebagai acuan untuk memeriksa kesesuaian kebutuhan dengan hasil pengujian aplikasi.

| ID Pengujian | Kebutuhan yang Diperiksa | Skenario Pengujian | Hasil yang Diharapkan |
|:---|:---|:---|:---|
| TC-01 | K-01 | Membuka halaman utama | Halaman utama dan informasi fasilitas tampil |
| TC-02 | K-03, K-08 | Mengisi formulir pengajuan | Data dapat diisi dan validasi berjalan sesuai ketentuan |
| TC-03 | K-04 | Mengirim pengajuan | Data pengajuan berhasil diproses |
| TC-04 | K-05 | Membuka daftar pengajuan | Data pengajuan dapat ditampilkan |
| TC-05 | K-06 | Melihat status pengajuan | Status pengajuan tampil sesuai data |
| TC-06 | K-07 | Menguji kondisi permintaan API gagal | Aplikasi memberikan informasi kesalahan |

Hasil aktual dari setiap skenario dicatat pada file `catatan-pengujian.md`. Apabila suatu skenario belum dilakukan, statusnya ditulis sebagai belum diuji.

## 8. Catatan Evaluasi

Berdasarkan pemetaan kebutuhan, pengembangan FasKampus telah mencakup beberapa fungsi utama, yaitu menampilkan informasi fasilitas, mengisi formulir pengajuan, mengirim data melalui REST API, dan menampilkan informasi pengajuan.

Meskipun demikian, seluruh fitur tetap perlu diperiksa kembali melalui pengujian langsung. Pemeriksaan terutama dilakukan terhadap validasi formulir, proses komunikasi dengan REST API, serta penanganan kondisi ketika data tidak berhasil dimuat atau dikirim.

Hasil pemeriksaan tersebut akan digunakan untuk menentukan bagian yang masih perlu diperbaiki sebelum pengumpulan project akhir.

## 9. Kesimpulan

Pemetaan kebutuhan ini menunjukkan hubungan antara kebutuhan pengguna dengan fitur yang dikembangkan pada aplikasi FasKampus. Pemisahan model data, service API, serta penggunaan REST API dan proses asynchronous menjadi bagian dari keputusan teknis yang mendukung pengembangan aplikasi.

Dokumen ini juga menjadi acuan dalam melakukan pengujian dan evaluasi agar fitur yang dikembangkan tetap sesuai dengan tujuan awal aplikasi FasKampus.