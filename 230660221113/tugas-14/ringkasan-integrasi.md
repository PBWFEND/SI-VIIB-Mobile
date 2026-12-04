# Ringkasan Integrasi Project FasKampus

## 1. Deskripsi Project

FasKampus merupakan aplikasi berbasis Flutter yang dibuat untuk membantu mahasiswa dalam melakukan pengajuan peminjaman fasilitas kampus. Aplikasi ini dikembangkan untuk mempermudah proses pengajuan fasilitas seperti aula, ruang kelas, laboratorium, proyektor, sound system, mikrofon, dan fasilitas lainnya.

Pada Tugas 14, project FasKampus diintegrasikan menjadi satu aplikasi yang memiliki alur penggunaan lebih terarah, mulai dari halaman utama, pengajuan fasilitas, hingga pengelolaan data pengajuan.

## 2. Integrasi Fitur

Beberapa fitur utama yang telah diintegrasikan dalam aplikasi FasKampus adalah:

1. **Halaman Utama**
   - Menampilkan halaman awal aplikasi FasKampus.
   - Menyediakan akses menuju fitur pengajuan fasilitas.
   - Menggunakan tampilan dan warna yang konsisten.

2. **Pengajuan Fasilitas**
   - Pengguna dapat memilih fasilitas yang ingin dipinjam.
   - Pengguna mengisi tanggal, jam mulai, jam selesai, dan tujuan peminjaman.
   - Data pengajuan dikirim ke server melalui REST API.

3. **Pengelolaan Pengajuan**
   - Menampilkan daftar pengajuan yang tersimpan.
   - Mendukung pengambilan data menggunakan metode GET.
   - Mendukung penambahan data menggunakan metode POST.
   - Mendukung perubahan status menggunakan metode PATCH.
   - Mendukung penghapusan data menggunakan metode DELETE.

## 3. Integrasi Data

Aplikasi menggunakan model `DataPengajuan` sebagai struktur data utama agar informasi pengajuan dapat digunakan secara konsisten.

Data yang digunakan meliputi:

| Field | Keterangan |
|---|---|
| id | Identitas pengajuan |
| namaFasilitas | Nama fasilitas yang dipinjam |
| tanggal | Tanggal peminjaman |
| jamMulai | Waktu mulai |
| jamSelesai | Waktu selesai |
| tujuan | Tujuan peminjaman |
| status | Status pengajuan |

Status pengajuan yang digunakan adalah:

- Menunggu
- Disetujui
- Ditolak

## 4. Integrasi REST API

FasKampus menggunakan layanan REST API dari restful-api.dev dengan koleksi khusus bernama `faskampus`.

File `service_api.dart` digunakan sebagai penghubung antara aplikasi Flutter dan server.

Metode HTTP yang digunakan:

- GET untuk mengambil daftar pengajuan.
- POST untuk menyimpan pengajuan baru.
- PATCH untuk mengubah status pengajuan.
- DELETE untuk menghapus pengajuan.

API Key digunakan melalui konfigurasi `--dart-define` agar tidak ditulis langsung di dalam kode sumber.

## 5. Hasil Integrasi

Berdasarkan proses pengerjaan dan pengujian yang telah dilakukan, hasil integrasi project FasKampus adalah:

- Fitur utama sudah terhubung dalam satu aplikasi.
- Struktur data pengajuan menggunakan model yang sama.
- Komunikasi dengan REST API sudah diterapkan.
- Tampilan aplikasi sudah disesuaikan agar lebih konsisten.
- Aplikasi berhasil dijalankan pada perangkat Android.
- APK Release berhasil dibuat dan dipasang untuk pengujian.

## 6. Kesimpulan

Integrasi project FasKampus pada Tugas 14 telah berhasil dilakukan. Fitur utama aplikasi dapat digunakan dalam satu alur penggunaan dan data pengajuan sudah terhubung dengan REST API. Project juga telah mencapai tahap Candidate Release dengan menghasilkan APK yang dapat dipasang pada perangkat Android.