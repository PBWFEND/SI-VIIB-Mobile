# Refleksi — Tugas 11

- **Nama:** Intan Nurdewi Sekarnasih
- **NIM:** 230660221089
- **Kelas:** SI-VIIB

Bagian paling penting yang saya pelajari pada Pertemuan 11 adalah membedakan antara aksi yang **dibatalkan oleh pengguna** (`XFile?` bernilai `null`) dengan **error sistem atau penolakan permission** (`PlatformException`). Awalnya saya cenderung menganggap setiap hasil `null` sebagai kegagalan, padahal itu akan mengganggu pengalaman pengguna yang hanya ingin membatalkan pemilihan foto. Dengan memisahkan logika `image_picker` ke dalam `FotoService` dan membungkus hasilnya ke dalam `HasilFoto`, widget UI dapat mempertahankan state foto sebelumnya saat dibatalkan dan menampilkan pesan informatif saat permission ditolak atau file melebihi batas ukuran.

---

Deklarasi penggunaan AI: Gemini — membantu merancang pemisahan service layer `FotoService`, menyusun penanganan 5 state fitur perangkat, serta merapikan dokumentasi Tugas 11 dan jawaban Quiz Pertemuan 11; kode, pengujian, dan verifikasi dilakukan oleh penulis.