# Refleksi Tugas 10

1. **Bagian integrasi tersulit:** Menghubungkan post dengan pengguna karena data berasal dari endpoint berbeda. Penggabungan dilakukan dengan mencocokkan `posts.userId` dan `users.id`.

2. **Response kosong atau error:** Data kosong ditampilkan melalui pesan khusus, sedangkan error request menampilkan pesan dan tombol Coba Lagi. Service juga menangani timeout, kesalahan koneksi, status HTTP, dan JSON yang tidak valid.

3. **Pemisahan service dan widget:** Service mengelola HTTP, parsing, dan penggabungan data sehingga widget berfokus pada tampilan dan state. Pemisahan membuat kode lebih mudah dibaca, diuji, dan dikembangkan.

**Deklarasi AI:** ChatGPT digunakan untuk membantu menyusun model, service, UI, dan dokumentasi. Penulis bertanggung jawab menguji dan memahami kode sebelum pengumpulan.
