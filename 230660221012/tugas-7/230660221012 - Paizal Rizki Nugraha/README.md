
# Tugas 7 – MVP Awal dengan Data Lokal

**Nama:** Paizal Rizki Nugraha  
**NIM:** 230660221012  
**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Nama Aplikasi:** APK Catatan

## Deskripsi Aplikasi

APK Catatan merupakan aplikasi pencatatan sederhana yang membantu pengguna menyimpan dan mengelola catatan kegiatan akademik maupun pribadi. Aplikasi ini menyediakan fitur tambah catatan, melihat daftar dan detail catatan, mengubah catatan, menghapus catatan, serta mencari catatan berdasarkan judul. Pengelolaan data dilakukan secara lokal menggunakan List pada State Flutter tanpa package tambahan.

## Daftar File

| File | Keterangan |
|---|---|
| `model-data.md` | Dokumentasi entitas, field, tipe data, kebutuhan, dan sumber nilai. |
| `crud-lokal.dart` | Implementasi CRUD lokal menggunakan Flutter. |
| `screenshot-daftar.png` | Bukti tampilan daftar catatan setelah penambahan data. |
| `screenshot-hapus.png` | Bukti dialog konfirmasi penghapusan catatan. |
| `catatan-keputusan-data.md` | Dokumentasi keputusan model data dan operasi CRUD. |

## Refleksi

Bagian yang paling sulit adalah menjaga konsistensi antara field pada model Catatan dengan kebutuhan fungsional yang telah ditentukan pada Tugas 4. Kesulitan lainnya adalah memastikan operasi update dan delete menggunakan ID yang tepat sehingga data yang diubah atau dihapus tidak tertukar dengan catatan lainnya. Hal tersebut penting karena model data, operasi CRUD, dan kebutuhan aplikasi harus saling berhubungan agar aplikasi dapat berjalan sesuai tujuan.

## Deklarasi Penggunaan AI

ChatGPT digunakan sebagai coding assistant untuk membantu menyusun model data, implementasi CRUD lokal, dan dokumentasi keputusan data. Kode dan dokumentasi tetap perlu diperiksa serta diuji kembali oleh penulis sebelum dikumpulkan.
