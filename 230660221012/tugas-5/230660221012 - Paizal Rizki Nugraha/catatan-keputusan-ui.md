# Catatan Keputusan UI/UX — APK Catatan

| Keputusan | Pilihan | Alasan (kebutuhan/persona/prinsip) |
|---|---|---|
| Warna benih | Ungu (`Color(0xFF6750A4)`) melalui `ColorScheme.fromSeed` | Warna benih digunakan secara konsisten oleh tema Material 3. Warna turunan tema membantu membedakan elemen tanpa menetapkan warna acak pada setiap widget. |
| Bentuk status | Status ditampilkan sebagai teks dengan warna latar turunan `ColorScheme`; status selesai dan belum selesai dibedakan menggunakan ternary | Membantu pengguna mahasiswa mengenali progres catatan dengan cepat. Keputusan ini mendukung F-02 dan F-07 serta prinsip *visibility of system status*. |
| Posisi aksi utama | Tombol `FloatingActionButton.extended` di kanan bawah | Aksi membuat catatan (F-01) menjadi mudah ditemukan dan dijangkau pada layar ponsel, sesuai kebutuhan persona yang perlu mencatat aktivitas secara praktis. |
| Hierarki teks | Judul sapaan menggunakan `headlineSmall`, judul bagian menggunakan `titleLarge`, dan keterangan menggunakan `bodyMedium` | Membedakan informasi utama, judul bagian, dan keterangan agar daftar mudah dipindai dan tidak terasa padat. Mendukung kebutuhan pengguna untuk melihat catatan (F-02). |
| Penyajian daftar | Setiap catatan ditampilkan dalam `Card` dan `ListTile` dengan judul, kategori, serta status | Pola kartu memisahkan setiap item secara visual dan mendukung pemindaian daftar, sesuai F-02 dan pengelompokan kategori F-07. |
| Keadaan kosong | Ikon catatan, teks “Belum ada catatan”, dan arahan tindakan di tengah area daftar | Memberi umpan balik ketika belum ada data sehingga pengguna tidak mengira aplikasi mengalami kesalahan. Mendukung kejelasan dan kemudahan penggunaan. |
