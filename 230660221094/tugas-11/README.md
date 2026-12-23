# Tugas 11 – Fitur Perangkat Sesuai Kebutuhan

## Identitas Proyek

- **Nama Aplikasi:** SIPUSKAM (Sistem Informasi Perpustakaan Kampus)
- **Mata Kuliah:** Pemrograman Aplikasi Bergerak (PAB)
- **Kelas:** SI-VIIB
- **Pertemuan:** 11
- **Topik:** Fitur Perangkat Sesuai Kebutuhan

## 1. Deskripsi Tugas

Pada Pertemuan 11, dilakukan pengembangan fitur yang memanfaatkan kemampuan perangkat pada aplikasi SIPUSKAM. Fitur yang dikembangkan adalah pemilihan foto sampul buku menggunakan kamera dan galeri perangkat.

Fitur ini ditujukan untuk membantu petugas perpustakaan dalam memilih gambar yang nantinya dapat digunakan sebagai foto sampul buku.

Pengembangan dilakukan menggunakan Flutter dan package `image_picker`.

## 2. Tujuan Pengembangan

Tujuan pengembangan fitur ini adalah:

1. Mengintegrasikan fitur kamera dan galeri ke dalam aplikasi Flutter.
2. Memungkinkan pengguna memilih gambar dari galeri perangkat.
3. Memungkinkan pengguna mengambil gambar menggunakan kamera.
4. Menampilkan gambar yang telah dipilih pada area pratinjau.
5. Menangani proses pemilihan gambar, pembatalan, loading, dan error.

## 3. Teknologi yang Digunakan

- Flutter
- Dart
- Package `image_picker`
- Material Design

## 4. Implementasi Fitur

Fitur pemilihan gambar diimplementasikan melalui beberapa file berikut:

| File | Fungsi |
|---|---|
| `lib/halaman-gambar.dart` | Menampilkan halaman pemilihan dan pratinjau gambar. |
| `lib/services/layanan-gambar.dart` | Menangani proses pengambilan gambar dari kamera dan galeri. |
| `lib/form-interaksi.dart` | Mengintegrasikan halaman fitur gambar ke aplikasi SIPUSKAM. |
| `lib/main.dart` | Menjalankan aplikasi SIPUSKAM. |
| `pubspec.yaml` | Menambahkan dependensi `image_picker`. |

## 5. Alur Penggunaan Fitur

1. Pengguna membuka aplikasi SIPUSKAM.
2. Pengguna memilih menu foto sampul buku melalui ikon kamera.
3. Sistem menampilkan halaman Foto Sampul Buku.
4. Pengguna memilih salah satu sumber gambar, yaitu kamera atau galeri.
5. Sistem menjalankan proses pemilihan gambar.
6. Jika gambar berhasil dipilih, sistem menampilkan gambar pada area pratinjau.
7. Jika pengguna membatalkan pemilihan, sistem tidak mengganti gambar yang sebelumnya telah dipilih.
8. Jika terjadi kesalahan, sistem menampilkan pesan error.

## 6. Penanganan Kondisi Sistem

Fitur ini memiliki beberapa kondisi yang ditangani:

- **Loading:** Menampilkan indikator ketika proses pemilihan gambar berlangsung.
- **Berhasil:** Menampilkan gambar yang berhasil dipilih.
- **Dibatalkan:** Tidak mengubah gambar sebelumnya apabila pengguna membatalkan pemilihan.
- **Error:** Menampilkan pesan kesalahan apabila proses pemilihan gambar mengalami kendala.

## 7. Pengujian

Pengujian dilakukan untuk memastikan fitur dapat berjalan sesuai kebutuhan. Pengujian mencakup:

1. Membuka halaman Foto Sampul Buku.
2. Memilih gambar melalui galeri.
3. Menampilkan gambar pada area pratinjau.
4. Mengakses fitur kamera.
5. Membatalkan proses pemilihan gambar.
6. Memeriksa penanganan kondisi error.

Hasil pengujian lebih lanjut didokumentasikan dalam file `skenario-pengujian.md`.

## 8. Hasil Pengembangan

Fitur pemilihan foto sampul buku berhasil diintegrasikan ke dalam aplikasi SIPUSKAM. Pengguna dapat mengakses kamera dan galeri, memilih gambar, serta melihat hasilnya pada area pratinjau.

Fitur ini merupakan implementasi pemanfaatan kemampuan perangkat untuk mendukung kebutuhan aplikasi perpustakaan kampus.

**Catatan:** Gambar yang dipilih pada implementasi ini ditampilkan sebagai pratinjau dan belum disimpan secara permanen ke dalam data buku.

## 9. Kesimpulan

Melalui penugasan Pertemuan 11, aplikasi SIPUSKAM telah dilengkapi dengan fitur pemilihan foto sampul buku menggunakan kamera dan galeri. Implementasi ini memberikan pengalaman penggunaan yang lebih interaktif serta menjadi dasar pengembangan fitur pengelolaan gambar pada aplikasi selanjutnya.