# Jawaban Kuis Formatif Pertemuan 14
**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Pertemuan:** 14  
**CPMK:** CPMK-5  
**Project:** PustakaKu

### Soal 1 — Integrasi Fitur

Integrasi fitur memerlukan satu model data yang digunakan bersama agar setiap halaman dalam aplikasi memiliki struktur data yang konsisten. Dengan menggunakan model yang sama, data yang ditampilkan, ditambahkan, diubah, maupun dihapus akan memiliki format dan atribut yang seragam.

Pada project PustakaKu, penggunaan model data bersama diterapkan pada pengelolaan data buku dan peminjaman. Misalnya, data buku yang ditampilkan pada halaman katalog juga digunakan ketika pengguna membuka halaman detail buku. Dengan demikian, informasi seperti judul, penulis, dan stok buku tetap mengacu pada data yang sama.

Selain itu, data peminjaman digunakan untuk mengelola status peminjaman, seperti Diproses, Disetujui, dan Ditolak. Penggunaan struktur data yang konsisten membantu mengurangi kemungkinan perbedaan informasi antarhalaman serta memudahkan proses pengembangan dan pemeliharaan aplikasi.

### Soal 2 — Sumber Data

Satu sumber data merupakan konsep penggunaan satu sumber utama sebagai acuan data aplikasi agar setiap halaman tidak mengelola salinan data yang berbeda-beda.

Pada project PustakaKu, pengelolaan data dilakukan secara lokal menggunakan penyimpanan Sembast. Data buku dan peminjaman disimpan sehingga dapat digunakan kembali oleh halaman lain dalam aplikasi.

Hubungan antara pengelolaan data, state halaman, dan widget adalah:

1. **Pengelolaan data:** Bertugas melakukan proses penyimpanan, pengambilan, penambahan, perubahan, dan penghapusan data.
2. **State halaman:** Mengelola kondisi serta data yang diperlukan oleh halaman, termasuk memperbarui tampilan ketika terjadi perubahan data.
3. **Widget:** Bertugas menampilkan informasi berdasarkan data dan state yang dimiliki halaman.

Contohnya, ketika pengguna menambahkan buku melalui formulir, data buku disimpan ke penyimpanan lokal. Setelah proses tersebut berhasil, daftar buku dapat diperbarui sehingga buku yang baru ditambahkan muncul pada halaman katalog.

Dengan alur tersebut, data yang ditampilkan pada aplikasi tetap terintegrasi dan perubahan yang dilakukan dapat tercermin pada halaman yang menggunakan data tersebut.

### Soal 3 — Tata Letak Responsif

`LayoutBuilder` lebih tepat digunakan ketika penyesuaian tampilan bergantung pada ruang yang tersedia untuk suatu widget atau komponen. Sementara itu, `MediaQuery.sizeOf` lebih sesuai untuk memperoleh ukuran layar perangkat secara keseluruhan.

Pada project PustakaKu, penerapan tata letak responsif diperlukan agar halaman aplikasi tetap nyaman digunakan pada perangkat dengan ukuran layar yang berbeda.

Contohnya, pada halaman katalog buku, susunan kartu buku dapat disesuaikan berdasarkan lebar area yang tersedia. Pada layar yang lebih lebar, buku dapat ditampilkan dalam beberapa kolom. Sementara itu, pada layar mobile yang lebih sempit, jumlah kolom dapat dikurangi agar informasi buku tetap mudah dibaca.

Dengan demikian, penggunaan tata letak responsif membantu menjaga kenyamanan pengguna ketika mengakses PustakaKu melalui perangkat dengan ukuran layar yang berbeda.

### Soal 4 — Keadaan Antarmuka

Keadaan kosong, gagal, dan memuat perlu dibedakan karena masing-masing menunjukkan kondisi aplikasi yang berbeda.

1. **Keadaan memuat (loading):** Aplikasi sedang mengambil atau memproses data dari penyimpanan lokal. Pengguna dapat diberikan indikator loading agar mengetahui bahwa aplikasi sedang bekerja.
2. **Keadaan kosong (empty):** Proses pengambilan data berhasil, tetapi belum terdapat data yang tersedia. Contohnya, ketika katalog buku belum memiliki data buku, aplikasi dapat menampilkan informasi bahwa belum ada buku yang tersedia.
3. **Keadaan gagal (error):** Proses pengambilan atau penyimpanan data mengalami kegagalan. Aplikasi perlu menampilkan pesan kesalahan agar pengguna mengetahui bahwa terjadi masalah.

Pada project PustakaKu, ketiga keadaan tersebut penting untuk memberikan informasi yang sesuai dengan kondisi aplikasi. Misalnya, ketika katalog belum memiliki data buku, aplikasi seharusnya menampilkan keadaan kosong, bukan pesan kesalahan.

Pembedaan keadaan antarmuka tersebut dapat membantu pengguna memahami kondisi aplikasi dan mengurangi kebingungan ketika menggunakan fitur yang tersedia.

### Soal 5 — Aksesibilitas

Aksesibilitas merupakan salah satu aspek penting dalam penyempurnaan UI/UX agar aplikasi dapat digunakan dengan lebih mudah oleh berbagai pengguna.

Tiga pemeriksaan aksesibilitas dasar yang perlu diperhatikan pada project PustakaKu adalah:

1. **Ukuran area sentuh:** Tombol dan ikon harus memiliki area sentuh yang cukup, dengan target praktis minimal 48 × 48 logical pixels. Contohnya, tombol tambah buku, edit, hapus, dan tombol proses peminjaman perlu memiliki ukuran yang nyaman untuk disentuh.
2. **Kontras warna:** Warna teks dan latar belakang harus memiliki kontras yang memadai agar informasi mudah dibaca. Rasio kontras yang disarankan untuk teks normal adalah minimal 4,5:1.
3. **Label aksesibilitas:** Komponen interaktif perlu memiliki label yang jelas agar dapat dikenali oleh teknologi pembaca layar. Contohnya, ikon edit dan hapus pada daftar buku dapat diberikan label menggunakan `Semantics` atau `Tooltip`.

Pemeriksaan tersebut dapat membantu meningkatkan kenyamanan dan kemudahan penggunaan aplikasi PustakaKu, khususnya ketika pengguna berinteraksi dengan berbagai fitur yang tersedia.

### Soal 6 — Candidate Release

Candidate release merupakan versi aplikasi yang sudah mendekati versi final dan disiapkan untuk menjalani pengujian sebelum dirilis secara resmi.

Pada project PustakaKu, candidate release dapat digunakan untuk mendokumentasikan kondisi aplikasi setelah fitur utama selesai diintegrasikan dan dilakukan pemeriksaan.

Komponen catatan rilis candidate release meliputi:

1. **Nomor versi:** Misalnya `1.0.0-rc.1` sebagai contoh penamaan versi kandidat rilis.
2. **Tanggal rilis:** Tanggal ketika versi kandidat rilis disiapkan.
3. **Target platform:** Platform yang menjadi tujuan aplikasi, seperti Android dan Web.
4. **Fitur yang tersedia:** Meliputi halaman beranda, katalog buku, tambah buku, detail buku, edit buku, hapus buku, serta pengelolaan peminjaman.
5. **Perbaikan dan penyempurnaan:** Meliputi perbaikan proses perubahan stok berdasarkan status peminjaman dan penyempurnaan tampilan aplikasi.
6. **Hasil pemeriksaan:** Mencatat hasil pengujian fitur, pemeriksaan kode menggunakan `flutter analyze`, dan proses build aplikasi.
7. **Batasan yang diketahui:** Mencatat fitur atau kondisi yang masih memerlukan pengujian lebih lanjut.

Pada PustakaKu, proses build versi Web telah berhasil dijalankan menggunakan perintah `flutter build web`. Hasil build kemudian dijalankan melalui server lokal menggunakan PHP dan berhasil ditampilkan melalui browser pada alamat `localhost:8000`.

Sebelum dinyatakan sebagai versi final, aplikasi tetap perlu melalui pengujian lebih lanjut, termasuk pemeriksaan fitur, konsistensi data, dan tampilan pada perangkat yang berbeda. Dengan adanya candidate release, pengembang dapat mengetahui bagian yang masih perlu diperbaiki sebelum aplikasi diserahkan atau digunakan secara resmi.

### Kesimpulan

Berdasarkan pembahasan tersebut, integrasi project dan penyempurnaan UI/UX pada PustakaKu bertujuan untuk memastikan seluruh fitur aplikasi dapat berjalan secara terhubung, data tetap konsisten, dan tampilan mudah digunakan. Penggunaan model data bersama, penyimpanan lokal, tata letak responsif, serta pemeriksaan aksesibilitas menjadi bagian penting dalam pengembangan aplikasi. Selain itu, proses candidate release membantu memastikan aplikasi telah melalui pemeriksaan sebelum dinyatakan siap digunakan.