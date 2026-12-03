# Quiz Pertemuan 14 — Integrasi Project dan Penyempurnaan UI/UX

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Pertemuan:** 14  
**CPMK:** CPMK-5  

### Soal 1 — Integrasi Fitur

Integrasi fitur memerlukan satu model data yang dipakai bersama agar seluruh halaman menggunakan struktur dan sumber data yang konsisten. Dengan model yang sama, data yang ditampilkan, ditambahkan, diubah, maupun dihapus memiliki format dan atribut yang seragam.

Apabila setiap halaman memiliki model sendiri, dapat terjadi perbedaan nama atribut, tipe data, dan cara pengolahan data. Hal tersebut berisiko menyebabkan ketidaksesuaian data, kesalahan saat berpindah halaman, serta proses pemeliharaan aplikasi menjadi lebih sulit.

**Contoh penerapan:** Pada SIPORA, model `Pengajuan` digunakan bersama oleh halaman daftar, formulir, dan detail pengajuan sehingga informasi pengajuan tetap konsisten.

### Soal 2 — Sumber Data

Satu sumber data adalah konsep penggunaan satu sumber utama sebagai acuan data aplikasi sehingga setiap halaman tidak mengelola salinan data yang berbeda-beda.

Hubungan antara service, state halaman, dan widget adalah:
1. **Service** bertugas berkomunikasi dengan sumber data, seperti mengambil, menambahkan, mengubah, dan menghapus data melalui REST API.
2. **State halaman** menyimpan kondisi dan data yang diperlukan untuk ditampilkan oleh halaman.
3. **Widget** bertugas menampilkan data berdasarkan state yang dimiliki halaman.

Dengan alur tersebut, service mengelola komunikasi data, state mengatur kondisi tampilan, sedangkan widget menampilkan informasi kepada pengguna.

**Contoh penerapan:** Pada SIPORA, `PengajuanApiService` menangani komunikasi dengan REST API, kemudian hasilnya dikelola oleh state halaman dan ditampilkan dalam daftar pengajuan.

### Soal 3 — Tata Letak Responsif

`LayoutBuilder` lebih tepat digunakan ketika penyesuaian tampilan bergantung pada ruang yang tersedia bagi suatu widget atau komponen, bukan hanya ukuran keseluruhan layar. Sementara itu, `MediaQuery.sizeOf` lebih sesuai untuk memperoleh ukuran layar perangkat secara keseluruhan.

**Contoh kasus:** Pada halaman daftar dan detail pengajuan, `LayoutBuilder` dapat digunakan untuk mengatur susunan tampilan berdasarkan lebar area yang tersedia. Jika ruang cukup lebar, daftar dan detail dapat ditampilkan berdampingan. Jika ruang terbatas seperti pada layar mobile, keduanya ditampilkan secara vertikal agar tetap mudah digunakan.

### Soal 4 — Keadaan Antarmuka

Keadaan kosong, gagal, dan memuat perlu dibedakan karena masing-masing menunjukkan kondisi aplikasi yang berbeda.

1. **Keadaan memuat (loading):** Data sedang diproses atau diambil dari server. Pengguna dapat diberikan indikator loading.
2. **Keadaan kosong (empty):** Proses pengambilan data berhasil, tetapi belum ada data yang tersedia. Pengguna dapat diberikan informasi bahwa belum ada pengajuan.
3. **Keadaan gagal (error):** Pengambilan atau pemrosesan data mengalami kegagalan. Pengguna perlu mendapatkan pesan kesalahan dan pilihan untuk mencoba kembali.

Jika ketiganya ditampilkan dengan pesan yang sama, pengguna akan kesulitan memahami kondisi aplikasi. Misalnya, pengguna dapat mengira belum memiliki data padahal sebenarnya koneksi internet sedang bermasalah. Akibatnya, pengalaman penggunaan menjadi kurang baik dan dapat menimbulkan kebingungan.

### Soal 5 — Aksesibilitas

Tiga pemeriksaan aksesibilitas dasar pada aplikasi mobile adalah:

1. **Ukuran area sentuh:** Target praktis minimal 48 × 48 logical pixels agar tombol dan ikon mudah disentuh. Penerapannya dengan memberikan ukuran dan padding yang cukup pada tombol.
2. **Kontras warna:** Rasio kontras teks normal terhadap latar belakang minimal 4,5:1 agar tulisan mudah dibaca. Penerapannya dengan memilih kombinasi warna teks dan latar belakang yang memiliki kontras memadai.
3. **Label aksesibilitas:** Komponen interaktif harus memiliki label yang jelas agar dapat dikenali oleh teknologi pembaca layar. Penerapannya dengan menambahkan `Semantics` atau `Tooltip` pada tombol dan ikon yang tidak memiliki teks.

Pemeriksaan tersebut membantu aplikasi menjadi lebih mudah digunakan oleh berbagai pengguna.

### Soal 6 — Candidate Release

Candidate release merupakan versi aplikasi yang sudah mendekati versi final dan disiapkan untuk menjalani pengujian sebelum dirilis secara resmi.

Komponen catatan rilis candidate release meliputi:
1. Nomor versi, misalnya `1.0.0-rc.1`.
2. Tanggal rilis.
3. Target platform, seperti Android dan Web.
4. Fitur baru atau fitur yang telah diintegrasikan.
5. Perbaikan bug dan penyempurnaan UI/UX.
6. Batasan atau masalah yang masih diketahui.
7. Petunjuk instalasi dan cara menjalankan aplikasi.

Versi bertanda `rc` perlu dicatat dan diuji oleh pihak lain untuk memastikan fitur berjalan dengan baik, menemukan kesalahan yang mungkin belum terdeteksi oleh pengembang, serta memperoleh masukan dari pengguna. Setelah seluruh pengujian dan perbaikan selesai, aplikasi dapat dinyatakan siap menjadi versi final.