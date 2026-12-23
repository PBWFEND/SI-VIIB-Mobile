 # Refleksi Pertemuan 10 — Integrasi Data dan Proses Bisnis

**Nama:** Kikania Zahra  
**NIM:** 230660221094  
**Kelas:** SI-VIIB  
**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Pertemuan:** 10  
**Proyek:** SIPUSKAM — Sistem Informasi Perpustakaan Kampus

## 1. Pengalaman Pengerjaan

Pada Pertemuan 10, saya mengembangkan aplikasi SIPUSKAM dengan menambahkan fitur integrasi data dari dua endpoint REST API. Endpoint yang digunakan adalah `/posts` dan `/users` dari JSONPlaceholder sebagai sumber data simulasi.

Dalam pengerjaan ini, saya membuat model `DataBuku` dan `DataPengguna`, kemudian membuat service integrasi untuk mengambil dan menggabungkan data dari kedua endpoint tersebut. Hasil integrasi ditampilkan melalui halaman Integrasi Data SIPUSKAM.

## 2. Hal yang Dipelajari

Beberapa materi dan kemampuan yang saya pelajari pada Pertemuan 10 adalah:

1. Memahami konsep integrasi data dari beberapa endpoint REST API.
2. Memahami penggunaan HTTP GET untuk mengambil data dari server.
3. Memahami proses parsing JSON menggunakan fungsi `fromJson()`.
4. Memahami penggunaan `Future.wait()` untuk menjalankan beberapa permintaan asynchronous secara bersamaan.
5. Memahami penggabungan data berdasarkan identifier, yaitu `userId` dan `id`.
6. Memahami pemisahan tanggung jawab antara service layer dan widget.
7. Memahami penanganan kondisi loading, success, empty, dan error menggunakan `FutureBuilder`.

## 3. Kendala yang Dihadapi

Kendala yang saya hadapi selama pengerjaan adalah memahami proses penggabungan data dari dua endpoint yang memiliki struktur JSON berbeda. Saya juga perlu memahami cara mencocokkan identifier agar data buku simulasi dapat dihubungkan dengan informasi pengguna yang sesuai.

Selain itu, saya perlu menyesuaikan navigasi aplikasi agar halaman integrasi dapat diakses tanpa mengganggu fitur dari tugas sebelumnya.

## 4. Solusi yang Dilakukan

Untuk mengatasi kendala tersebut, saya memisahkan kode berdasarkan tanggung jawabnya, yaitu model data, service integrasi, dan halaman tampilan.

Saya menggunakan `Future.wait()` untuk mengambil kedua sumber data secara bersamaan, kemudian mencocokkan `userId` pada data post dengan `id` pada data pengguna.

Setelah fitur selesai dibuat, saya menjalankan aplikasi dan melakukan pemeriksaan menggunakan perintah `flutter analyze` serta pengujian menggunakan `flutter test`.

## 5. Hasil Pengerjaan

Hasil pengerjaan Pertemuan 10 adalah fitur integrasi data pada aplikasi SIPUSKAM yang dapat mengambil data dari dua endpoint, melakukan parsing JSON, menggabungkan data berdasarkan identifier, dan menampilkan hasilnya pada halaman integrasi.

Pengujian menggunakan perintah:

```bash
flutter test
```

Menghasilkan:

```text
00:01 +2: All tests passed!
```

Hasil tersebut menunjukkan bahwa dua pengujian yang tersedia berhasil dijalankan tanpa kegagalan.

## 6. Refleksi Pembelajaran

Melalui pengerjaan Pertemuan 10, saya mendapatkan pemahaman yang lebih baik mengenai proses integrasi data dalam pengembangan aplikasi mobile. Saya menyadari bahwa aplikasi tidak hanya membutuhkan tampilan yang baik, tetapi juga pengelolaan data yang terstruktur dan hubungan antar-data yang tepat.

Saya juga belajar bahwa pemisahan service layer dan widget dapat membuat kode lebih mudah dipahami, dikembangkan, dan diperbaiki. Materi ini menjadi pengalaman penting untuk mengembangkan SIPUSKAM agar dapat menggunakan sumber data yang lebih kompleks pada tahap berikutnya.

## 7. Deklarasi Penggunaan AI

Dalam proses pengerjaan Pertemuan 10, saya menggunakan ChatGPT sebagai alat bantu pembelajaran untuk memahami konsep integrasi REST API, memperoleh arahan penyusunan kode, membantu mengidentifikasi kesalahan, dan menyusun dokumentasi.

Saya tetap memeriksa, menyesuaikan, dan menjalankan kode pada lingkungan pengembangan Flutter untuk memahami proses pengerjaan serta memastikan fitur dapat dijalankan sesuai kebutuhan tugas.