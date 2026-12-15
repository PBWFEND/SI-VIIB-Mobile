
# Catatan Keputusan Navigasi – APK Catatan

| Keputusan | Pilihan | Alasan |
|---|---|---|
| Nama route | `/`, `/detail`, dan `/form` | Nama route dibuat singkat dan konsisten dengan layar pada Information Architecture Tugas 5. |
| Initial route | `/` | Beranda menjadi titik awal karena pengguna perlu melihat daftar catatan terlebih dahulu. |
| Data antarlayar | Menggunakan objek `Catatan` melalui `arguments` | Detail membutuhkan data catatan yang dipilih agar dapat menampilkan judul, isi, kategori, dan status. |
| Pengembalian data | Menggunakan `Navigator.pop(context, hasil)` | Form dapat mengirim hasil tambah atau edit kembali ke layar sebelumnya. |
| Validator judul | Wajib diisi dan minimal 3 karakter | Judul diperlukan sebagai identitas catatan dan harus cukup jelas untuk dikenali. |
| Validator isi | Wajib diisi dan minimal 5 karakter | Isi diperlukan agar catatan memiliki informasi yang dapat dibaca pengguna. |
| Validator kategori dan status | Pengguna wajib memilih nilai dari dropdown | Kategori dan status diperlukan untuk mengelompokkan serta mengetahui kondisi catatan. |
| Feedback aksi | Menggunakan `SnackBar` setelah tambah, edit, dan hapus | Pengguna memperoleh konfirmasi bahwa tindakan telah diproses. |
| Tombol kembali | Menggunakan `Navigator.pop` | Pengguna dapat kembali ke layar sebelumnya tanpa membuat route baru. |
| Controller form | Menggunakan `TextEditingController` dan dibersihkan pada `dispose` | Menghindari controller tetap digunakan setelah layar form tidak aktif. |

## Kesimpulan

Keputusan navigasi dibuat agar alur aplikasi tetap sederhana dan konsisten dengan rancangan layar Tugas 5. Penggunaan named route memudahkan pengelolaan perpindahan layar, sedangkan arguments dan hasil Navigator digunakan untuk mengirim data catatan antarlayar.
