# Refleksi Pertemuan 11 – Fitur Perangkat Sesuai Kebutuhan

## 1. Pengalaman Pengerjaan

Pada Pertemuan 11, saya mengembangkan fitur perangkat pada aplikasi SIPUSKAM (Sistem Informasi Perpustakaan Kampus). Fitur yang dikembangkan adalah pemilihan foto sampul buku menggunakan kamera dan galeri.

Dalam proses pengerjaan, saya menggunakan package `image_picker` untuk mengakses sumber gambar dari perangkat. Saya juga membuat layanan pengambilan gambar dan halaman khusus untuk menampilkan gambar yang telah dipilih.

Fitur ini dikembangkan untuk mendukung kebutuhan petugas perpustakaan dalam memilih foto sampul buku agar informasi buku dapat dilengkapi dengan gambar.

## 2. Kendala yang Dihadapi

Selama proses pengembangan, terdapat beberapa kendala, yaitu:

1. **Penyesuaian package:** Memahami cara menggunakan package `image_picker` untuk mengambil gambar dari kamera dan galeri.
2. **Pratinjau gambar:** Pada awalnya, gambar tidak dapat ditampilkan ketika aplikasi dijalankan melalui Google Chrome karena penggunaan `Image.file()` yang tidak mendukung Flutter Web.
3. **Penyesuaian tipe data:** Setelah menggunakan `Image.memory()`, terdapat kesalahan tipe data karena membutuhkan `Uint8List`, bukan `List<int>`.

## 3. Solusi yang Dilakukan

Untuk mengatasi kendala tersebut, dilakukan beberapa perbaikan:

1. Menggunakan package `image_picker` untuk mengakses kamera dan galeri.
2. Mengganti penggunaan `Image.file()` menjadi `Image.memory()` agar gambar dapat ditampilkan pada Flutter Web.
3. Menambahkan import `dart:typed_data` dan menyesuaikan tipe data gambar menjadi `Uint8List`.
4. Menambahkan penanganan loading, pembatalan pemilihan gambar, dan error agar proses lebih terstruktur.

## 4. Hal yang Dipelajari

Dari pengerjaan Pertemuan 11, saya memperoleh beberapa pembelajaran, antara lain:

1. Memahami cara mengintegrasikan fitur perangkat ke dalam aplikasi Flutter.
2. Memahami penggunaan package eksternal melalui `pubspec.yaml`.
3. Memahami penggunaan `Future` untuk menjalankan proses asynchronous.
4. Memahami penggunaan `XFile` untuk menerima file gambar.
5. Memahami perbedaan cara menampilkan gambar pada Flutter Web dan platform lainnya.
6. Memahami pentingnya penanganan loading, pembatalan, dan error dalam pengembangan aplikasi.

## 5. Evaluasi Hasil Pengembangan

Fitur pemilihan foto sampul buku berhasil diintegrasikan ke dalam aplikasi SIPUSKAM. Pengguna dapat membuka halaman Foto Sampul Buku, memilih gambar melalui galeri, mengakses kamera, dan melihat gambar pada area pratinjau.

Selain itu, pemeriksaan kode menggunakan `flutter analyze` telah selesai tanpa error dan pengujian otomatis menggunakan `flutter test` berhasil dengan hasil dua pengujian lulus.

Meskipun demikian, fitur ini masih dapat dikembangkan lebih lanjut, khususnya pada proses penyimpanan gambar agar foto sampul yang dipilih dapat dihubungkan dengan data buku.

## 6. Kesimpulan Refleksi

Melalui penugasan Pertemuan 11, saya memahami bahwa pengembangan aplikasi mobile tidak hanya berfokus pada tampilan antarmuka, tetapi juga perlu memanfaatkan kemampuan perangkat sesuai kebutuhan pengguna.

Pengembangan fitur kamera dan galeri pada SIPUSKAM memberikan pengalaman dalam menggunakan package eksternal, mengelola proses asynchronous, serta menangani perbedaan dukungan platform.

Secara keseluruhan, penugasan ini menambah pemahaman dan keterampilan saya dalam mengembangkan aplikasi Flutter yang lebih interaktif dan sesuai dengan kebutuhan pengguna.