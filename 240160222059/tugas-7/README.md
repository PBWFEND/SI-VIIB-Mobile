# Tugas 7 — MVP Awal dengan Data Lokal (Generasi Coffee Mobile)

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | Gilang Nugraha Priyadi |
| **NPM** | 240160222059 |
| **Kelas** | SI-VIIB |
| **Mata Kuliah** | Pemrograman Aplikasi Bergerak (USA-WP2360241) |
| **Domain Pilihan** | Usaha Mikro — Generasi Coffee |

---

## 1. Deskripsi Singkat Tugas

Tugas ini mengembangkan aplikasi **Generasi Coffee Mobile** menjadi MVP awal yang mengelola data pesanan secara dinamis di perangkat menggunakan model data `DataPesananKopi` (`model-data.md`) dan `StatefulWidget` (`crud-lokal.dart`). Seluruh operasi CRUD lokal diterapkan secara penuh: menambah pesanan baru dari formulir tervalidasi (**Create**), menampilkan daftar antrean aktif secara reaktif dengan `ListView.builder` (**Read**), memperbarui status racikan pesanan berdasarkan `id` unik (**Update**), serta menghapus pesanan disertai dialog konfirmasi `AlertDialog` (**Delete**).

---

## 2. Dokumentasi Tangkapan Layar

### 2.1 Daftar Pesanan Hasil Penambahan Data (`screenshot-daftar.png`)
![Screenshot Daftar Pesanan CRUD Lokal](screenshot-daftar.png)

### 2.2 Dialog Konfirmasi Penghapusan Data (`screenshot-hapus.png`)
![Screenshot Konfirmasi Hapus AlertDialog](screenshot-hapus.png)

---

## 3. Refleksi

Bagian yang paling sulit dipertahankan konsistensinya antara model data, operasi CRUD, dan dokumen kebutuhan adalah memastikan setiap perubahan data pada fungsi **Update** dan **Delete** selalu menggunakan `id` unik yang sama serta terbungkus rapi di dalam `setState()`. Pada awalnya, saya sempat menggunakan `index` posisi daftar secara langsung saat menghapus item, yang berpotensi menghapus entitas yang keliru apabila urutan daftar berubah setelah penambahan data baru di posisi teratas. Dengan memanfaatkan `indexWhere((item) => item.id == id)` dan `removeWhere((item) => item.id == id)`, seluruh operasi CRUD berjalan akurat dan selaras dengan kebutuhan pemantauan antrean pada Tugas 4.

---

## 4. Deklarasi Penggunaan AI

Deklarasi penggunaan AI: Gemini — membantu merancang struktur class model `DataPesananKopi` yang immutable, pola penggantian objek pada operasi Update dengan `indexWhere`, serta penyusunan dialog konfirmasi `AlertDialog` pada operasi Delete; hasil kode diuji langsung pada Flutter SDK dan dirumuskan ulang oleh penulis.