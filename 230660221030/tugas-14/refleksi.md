# Refleksi Pengembangan Aplikasi PustakaKu

## 1. Pengalaman Pengembangan

Selama proses pengembangan aplikasi PustakaKu, saya mempelajari bagaimana mengintegrasikan beberapa fitur ke dalam satu aplikasi berbasis Flutter. Fitur yang dikembangkan mencakup pengelolaan data buku, katalog buku, peminjaman, pengelolaan stok, foto sampul buku, serta penyimpanan data lokal.

Proses pengembangan memberikan pengalaman dalam memahami hubungan antara tampilan aplikasi, pengolahan data, dan penyimpanan data.

## 2. Kendala yang Dihadapi

Beberapa kendala yang ditemukan selama pengembangan aplikasi antara lain:

1. Penyesuaian struktur kode ketika mengintegrasikan beberapa fitur.
2. Pengelolaan penyimpanan data agar informasi buku dan peminjaman tetap tersimpan.
3. Penyesuaian stok buku berdasarkan perubahan status peminjaman.
4. Perbaikan kesalahan sintaks dan pemeriksaan kode menggunakan Flutter Analyze.

## 3. Solusi yang Dilakukan

Untuk mengatasi kendala tersebut, dilakukan beberapa langkah, yaitu:

1. Memeriksa kembali struktur kode dan hubungan antarbagian aplikasi.
2. Memanfaatkan layanan penyimpanan lokal untuk mengelola data buku dan peminjaman.
3. Menyesuaikan logika stok berdasarkan status peminjaman.
4. Menjalankan `flutter analyze` untuk menemukan kesalahan kode.
5. Menjalankan aplikasi dan melakukan pengujian langsung terhadap fitur peminjaman.

## 4. Hasil yang Diperoleh

Setelah dilakukan perbaikan dan pengujian, fitur pengelolaan peminjaman telah berjalan sesuai dengan aturan stok yang ditentukan.

Peminjaman dengan status Diproses tidak mengurangi stok. Ketika status berubah menjadi Disetujui, stok berkurang satu. Apabila peminjaman yang telah disetujui ditolak atau dihapus, stok akan dikembalikan.

Pemeriksaan terakhir menggunakan `flutter analyze` juga sudah tidak menunjukkan error, meskipun masih terdapat beberapa informasi berupa saran perbaikan gaya penulisan kode.

## 5. Pembelajaran

Melalui pengembangan PustakaKu, saya memperoleh pemahaman mengenai pengembangan aplikasi menggunakan Flutter, pengelolaan data lokal, integrasi fitur, serta proses debugging.

Saya juga memahami bahwa pengujian perlu dilakukan tidak hanya untuk memastikan aplikasi dapat dijalankan, tetapi juga untuk memastikan setiap fungsi menghasilkan proses dan perubahan data yang benar.

## 6. Kesimpulan

Secara keseluruhan, pengembangan PustakaKu memberikan pengalaman dalam membangun aplikasi pengelolaan perpustakaan secara bertahap. Proses perbaikan dan pengujian membantu meningkatkan kestabilan fungsi aplikasi serta memastikan fitur utama berjalan sesuai kebutuhan.