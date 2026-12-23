# Dokumentasi Fitur Perangkat – SIPUSKAM

## 1. Identitas Proyek

- **Nama Aplikasi:** SIPUSKAM (Sistem Informasi Perpustakaan Kampus)
- **Mata Kuliah:** Pemrograman Aplikasi Bergerak (PAB)
- **Kelas:** SI-VIIB
- **Pertemuan:** 11
- **Topik:** Fitur Perangkat Sesuai Kebutuhan

## 2. Latar Belakang

Aplikasi SIPUSKAM merupakan aplikasi sistem informasi perpustakaan kampus yang digunakan untuk membantu pengelolaan informasi buku. Salah satu informasi pendukung dalam pengelolaan buku adalah foto sampul buku.

Untuk mendukung kebutuhan tersebut, aplikasi SIPUSKAM dikembangkan dengan fitur pemilihan gambar yang memanfaatkan kemampuan perangkat, yaitu kamera dan galeri.

Dengan adanya fitur ini, petugas perpustakaan dapat memilih gambar sampul buku melalui kamera maupun galeri perangkat dan melihat hasilnya secara langsung pada halaman aplikasi.

## 3. Identifikasi Kebutuhan

Fitur perangkat yang dikembangkan disesuaikan dengan kebutuhan petugas perpustakaan sebagai pengguna aplikasi.

Kebutuhan fungsional:

1. Sistem menyediakan akses untuk memilih gambar dari galeri.
2. Sistem menyediakan akses untuk mengambil gambar menggunakan kamera.
3. Sistem dapat menerima hasil gambar dalam bentuk `XFile`.
4. Sistem dapat menampilkan gambar yang telah dipilih.
5. Sistem dapat menangani pembatalan pemilihan gambar.
6. Sistem dapat menampilkan indikator loading selama proses berlangsung.
7. Sistem dapat menampilkan pesan apabila terjadi kesalahan.

## 4. Aktor dan Hak Akses

**Aktor:** Petugas Perpustakaan.

Petugas perpustakaan dapat membuka halaman Foto Sampul Buku, memilih sumber gambar melalui kamera atau galeri, serta melihat hasil gambar yang dipilih melalui area pratinjau.

## 5. Teknologi dan Package

Teknologi yang digunakan dalam implementasi fitur:

| Teknologi | Kegunaan |
|---|---|
| Flutter | Framework pengembangan aplikasi |
| Dart | Bahasa pemrograman |
| `image_picker` | Mengakses kamera dan galeri |
| `XFile` | Menampung referensi file gambar yang dipilih |
| `Image.memory()` | Menampilkan gambar dari data bytes |
| Material Design | Membuat antarmuka pengguna |

Package utama yang digunakan adalah:

```yaml
dependencies:
  image_picker: ^1.2.4
```

## 6. Rancangan Alur Fitur

Alur penggunaan fitur Foto Sampul Buku:

1. Petugas membuka aplikasi SIPUSKAM.
2. Petugas menekan ikon kamera pada halaman utama.
3. Sistem membuka halaman Foto Sampul Buku.
4. Sistem menyediakan dua pilihan sumber gambar:
   - Ambil dari Kamera.
   - Pilih dari Galeri.
5. Petugas memilih salah satu sumber gambar.
6. Sistem menjalankan proses pengambilan gambar secara asynchronous.
7. Jika gambar berhasil diperoleh, sistem menampilkan gambar pada area pratinjau.
8. Jika pemilihan dibatalkan, sistem mempertahankan gambar sebelumnya.
9. Jika terjadi kesalahan, sistem menampilkan pesan error.

## 7. Struktur Implementasi

Implementasi fitur perangkat menggunakan beberapa file berikut:

| File | Tanggung Jawab |
|---|---|
| `lib/halaman-gambar.dart` | Antarmuka pemilihan dan pratinjau gambar |
| `lib/services/layanan-gambar.dart` | Logika pengambilan gambar dari kamera dan galeri |
| `lib/form-interaksi.dart` | Integrasi fitur ke halaman utama SIPUSKAM |
| `lib/main.dart` | Entry point aplikasi |
| `pubspec.yaml` | Konfigurasi dependensi package |

### 7.1 Layanan Pengambilan Gambar

File `layanan-gambar.dart` berfungsi sebagai penghubung antara aplikasi dan fitur perangkat.

Layanan menyediakan dua method utama:

- `ambilDariKamera()`: mengambil gambar menggunakan kamera.
- `ambilDariGaleri()`: memilih gambar dari galeri.

Kedua method menggunakan `Future<XFile?>` karena proses pemilihan gambar berlangsung secara asynchronous dan dapat menghasilkan nilai kosong ketika pengguna membatalkan proses.

### 7.2 Halaman Foto Sampul Buku

File `halaman-gambar.dart` berfungsi menampilkan antarmuka pengguna.

Komponen yang tersedia meliputi:

- Judul halaman Foto Sampul Buku.
- Area pratinjau gambar.
- Tombol Ambil dari Kamera.
- Tombol Pilih dari Galeri.
- Indikator loading.
- Pesan keberhasilan dan kesalahan.

Gambar yang dipilih ditampilkan menggunakan `Image.memory()` berdasarkan data bytes yang dibaca dari `XFile`, sehingga dapat mendukung tampilan pada Flutter Web.

## 8. Penanganan Kondisi Sistem

Sistem dirancang untuk menangani beberapa kondisi berikut:

| Kondisi | Respons Sistem |
|---|---|
| Proses pemilihan berlangsung | Menampilkan indikator loading |
| Gambar berhasil dipilih | Menampilkan gambar pada area pratinjau |
| Pengguna membatalkan pemilihan | Tidak mengganti gambar sebelumnya |
| Terjadi kesalahan | Menampilkan pesan error |
| Pengguna memilih gambar baru | Mengganti pratinjau dengan gambar terbaru |

## 9. Konsep Penyimpanan Gambar

Pada implementasi Pertemuan 11 ini, gambar yang dipilih hanya digunakan untuk kebutuhan pratinjau pada halaman Foto Sampul Buku.

Gambar belum disimpan secara permanen ke dalam database maupun dihubungkan dengan data buku. Pengembangan penyimpanan gambar dapat dilakukan pada tahap selanjutnya apabila diperlukan.

## 10. Pengujian Fitur

Pengujian dilakukan untuk memastikan seluruh fungsi berjalan sesuai kebutuhan.

Skenario pengujian meliputi:

1. Membuka halaman Foto Sampul Buku.
2. Memilih gambar dari galeri.
3. Mengambil gambar menggunakan kamera.
4. Menampilkan gambar pada area pratinjau.
5. Membatalkan pemilihan gambar.
6. Memastikan sistem menangani kondisi error.

Rincian hasil pengujian dicatat dalam dokumen `skenario-pengujian.md`.

## 11. Kesimpulan

Pengembangan fitur perangkat pada aplikasi SIPUSKAM dilakukan dengan memanfaatkan package `image_picker` untuk mengakses kamera dan galeri. Fitur ini memungkinkan petugas perpustakaan memilih gambar sampul buku serta melihat hasilnya melalui area pratinjau.

Implementasi tersebut menjadi salah satu bentuk pemanfaatan kemampuan perangkat dalam mendukung kebutuhan fungsional aplikasi SIPUSKAM.