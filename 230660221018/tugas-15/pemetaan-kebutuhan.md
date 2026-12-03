# Pemetaan Kebutuhan dan Implementasi SIPORA

## 1. Tujuan

Dokumen ini menjelaskan hubungan antara kebutuhan aplikasi SIPORA dengan fitur dan bagian program yang telah diimplementasikan.

Pemetaan dilakukan untuk memastikan bahwa fitur yang tersedia telah sesuai dengan tujuan pengembangan aplikasi.

## 2. Pemetaan Kebutuhan Fungsional

| Kode | Kebutuhan | Implementasi | Status |
|---|---|---|---|
| K-01 | Aplikasi memiliki halaman utama | Halaman Beranda | Terimplementasi |
| K-02 | Pengguna dapat berpindah halaman | Navigasi Beranda, Pengajuan, dan Akun | Terimplementasi |
| K-03 | Aplikasi dapat menampilkan daftar pengajuan | GET melalui `PengajuanApiService` | Terimplementasi |
| K-04 | Pengguna dapat menambahkan pengajuan | POST melalui `PengajuanApiService` | Terimplementasi |
| K-05 | Pengguna dapat melihat detail pengajuan | Tampilan detail data pengajuan | Terimplementasi |
| K-06 | Pengguna dapat mengubah pengajuan | PUT melalui `PengajuanApiService` | Terimplementasi |
| K-07 | Pengguna dapat menghapus pengajuan | DELETE melalui `PengajuanApiService` | Terimplementasi |
| K-08 | Data pengajuan memiliki struktur yang konsisten | Model `Pengajuan` dan `StatusPengajuan` | Terimplementasi |
| K-09 | Beranda menampilkan ringkasan informasi | Data statistik lokal/contoh | Terimplementasi sebagian |
| K-10 | Pengguna dapat memilih dokumen pendukung | Pemilihan file dan penyimpanan nama file | Terimplementasi sebagian |
| K-11 | Navigasi menyesuaikan ukuran layar | `NavigationBar` dan `NavigationRail` | Terimplementasi |

## 3. Pemetaan Halaman dan Komponen

| Halaman/Komponen | Tanggung Jawab |
|---|---|
| `main.dart` | Titik awal aplikasi |
| `HalamanUtama` | Mengatur halaman utama dan navigasi |
| Halaman Beranda | Menampilkan ringkasan informasi |
| `HalamanApiPage` | Mengelola tampilan dan proses data pengajuan |
| `PengajuanApiService` | Menangani komunikasi dengan REST API |
| Model `Pengajuan` | Menyimpan struktur data pengajuan |
| `StatusPengajuan` | Mengelola status pengajuan |
| `form-interaksi.dart` | Menangani formulir pengajuan |
| Halaman Akun | Menampilkan informasi akun |

## 4. Pemetaan Model Data

Model `Pengajuan` digunakan untuk merepresentasikan data pengajuan yang dikelola aplikasi.

Atribut yang digunakan meliputi:

- `id`
- `jenisPengajuan`
- `jenisPelaksanaan`
- `anggota`
- `semester`
- `programStudi`
- `whatsapp`
- `tempat`
- `alamat`
- `tanggalMulai`
- `tanggalSelesai`
- `topik`
- `untukMataKuliah`
- `mataKuliah`
- `dokumenPendukungNama`
- `status`
- `dibuatPada`

Status pengajuan yang digunakan:

1. Diproses
2. Disetujui
3. Ditolak
4. Selesai

## 5. Gambaran Arsitektur Aplikasi

Berikut gambaran sederhana hubungan antarkomponen aplikasi:

```text
                 main.dart
                     |
                 SIPORAApp
                     |
                HalamanUtama
                     |
        +------------+------------+
        |            |            |
     Beranda      Pengajuan      Akun
                     |
               HalamanApiPage
                     |
          +----------+----------+
          |                     |
    FormInteraksiPage       Model Pengajuan
          |                     |
          +----------+----------+
                     |
            PengajuanApiService
                     |
                REST API
                     |
              RESTful API Dev
```

Halaman Beranda menggunakan data lokal/contoh, sedangkan pengelolaan data pada halaman Pengajuan dilakukan melalui layanan API.

## 6. Keputusan Teknis

### A. Menggunakan Model Pengajuan Bersama

**Kebutuhan:** Data pengajuan perlu memiliki struktur yang konsisten ketika ditampilkan, ditambahkan, diubah, dan dihapus.

**Keputusan:** Menggunakan satu model `Pengajuan` bersama dengan pengelolaan status melalui `StatusPengajuan`.

**Alasan:** Penggunaan model bersama membantu mengurangi perbedaan struktur data antarkomponen dan mempermudah proses pengelolaan data.

**Konsekuensi:** Perubahan struktur data perlu disesuaikan pada bagian yang menggunakan model tersebut.

### B. Memisahkan Layanan API

**Kebutuhan:** Aplikasi membutuhkan komunikasi dengan REST API untuk melakukan pengelolaan data pengajuan.

**Keputusan:** Proses komunikasi API dipisahkan ke dalam `PengajuanApiService`.

**Alasan:** Pemisahan tanggung jawab membuat kode halaman lebih terfokus pada tampilan dan interaksi pengguna, sedangkan proses komunikasi data ditangani oleh service.

**Konsekuensi:** Apabila endpoint atau mekanisme API berubah, penyesuaian utama dapat dilakukan pada bagian service dan komponen yang terkait.

### C. Menggunakan IndexedStack untuk Navigasi

**Kebutuhan:** Pengguna dapat berpindah antara halaman Beranda, Pengajuan, dan Akun.

**Keputusan:** Menggunakan `IndexedStack` pada halaman utama.

**Alasan:** Pendekatan ini memungkinkan halaman yang tidak sedang aktif tetap dipertahankan sehingga perpindahan halaman lebih konsisten.

**Konsekuensi:** Widget pada halaman lain tetap dipertahankan selama berada dalam IndexedStack.

### D. Menyesuaikan Navigasi Berdasarkan Ukuran Layar

**Kebutuhan:** Aplikasi perlu memberikan pengalaman navigasi yang sesuai pada ukuran layar berbeda.

**Keputusan:** Menggunakan `NavigationBar` untuk lebar layar di bawah 720 piksel dan `NavigationRail` untuk lebar layar 720 piksel atau lebih.

**Alasan:** Komponen navigasi dapat menyesuaikan ruang yang tersedia pada perangkat.

**Konsekuensi:** Tampilan navigasi memiliki bentuk berbeda sesuai ukuran layar.

## 7. Kesimpulan

Berdasarkan pemetaan kebutuhan, sebagian besar fungsi utama SIPORA telah diimplementasikan, khususnya pengelolaan data pengajuan melalui REST API. Namun, terdapat beberapa bagian yang masih perlu dikembangkan, seperti integrasi data statistik Beranda dengan API dan implementasi unggah dokumen secara aktual.