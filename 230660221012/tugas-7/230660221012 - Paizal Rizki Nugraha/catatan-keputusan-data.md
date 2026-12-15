
# Catatan Keputusan Data – APK Catatan

| Keputusan | Pilihan | Alasan (Merujuk Kebutuhan) |
|---|---|---|
| Field model | id, judul, isi, kategori, status | Field dipilih berdasarkan kebutuhan pengelolaan catatan F-01 sampai F-07 pada Tugas 4. |
| Kunci data (`id`) | String unik yang dibuat menggunakan DateTime.now().microsecondsSinceEpoch | ID digunakan untuk mengenali setiap catatan secara unik ketika menjalankan update F-04 dan delete F-05. |
| Operasi Create | Menambahkan objek Catatan dari form menggunakan setState | Memenuhi F-01 agar pengguna dapat membuat catatan baru. |
| Operasi Read | ListView.builder membaca daftar catatan pada State | Memenuhi F-02 dan F-03 agar pengguna dapat melihat daftar dan detail catatan. |
| Operasi Update | Menggunakan indexWhere berdasarkan id, kemudian mengganti objek | Memenuhi F-04 agar perubahan hanya diterapkan pada catatan yang dipilih. |
| Operasi Delete | Menggunakan removeWhere berdasarkan id setelah konfirmasi AlertDialog | Memenuhi F-05 sekaligus menghindari penghapusan yang tidak disengaja. |
| Pencarian | Memfilter judul berdasarkan kata kunci | Memenuhi F-06 agar pengguna lebih mudah menemukan catatan. |
| Kategori | Menggunakan pilihan Kuliah, Akademik, Ide, dan Pribadi | Memenuhi F-07 agar catatan dapat dikelompokkan sesuai kebutuhan pengguna. |
| Persistensi | Data disimpan sementara pada State aplikasi | Sesuai batas cakupan tugas, yaitu CRUD lokal tanpa package tambahan; data belum bertahan setelah aplikasi ditutup. |

## Kesimpulan

Model data dan operasi CRUD dirancang berdasarkan kebutuhan fungsional aplikasi APK Catatan. Penggunaan ID sebagai kunci operasi membantu menjaga ketepatan proses perubahan dan penghapusan data. Penyimpanan sementara pada State dipilih agar implementasi tetap sesuai dengan cakupan MVP awal Tugas 7.
