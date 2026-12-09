# Tugas 7 — MVP Awal dengan Data Lokal

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Mata Kuliah** | USA-WP2360241 — Pemrograman Aplikasi Bergerak |
| **Domain Sistem Informasi** | Usaha Mikro Dimsum Mentai (**Kumo Mentai**) |

---

## 1. Deskripsi Singkat Tugas

Tugas ini merupakan implementasi MVP awal aplikasi bergerak **Kumo Mentai** dengan pengelolaan data lokal berbasis `StatefulWidget`, `setState`, dan operasi CRUD lengkap (Create, Read, Update, Delete). Seluruh keluaran mencakup perancangan struktur entitas pada [`model-data.md`](./model-data.md), implementasi model data `DataPesananMentai` beserta operasi tambah dari form, tampilkan daftar, ubah status dengan `indexWhere`, dan hapus dengan konfirmasi `AlertDialog` pada [`crud-lokal.dart`](./crud-lokal.dart), dokumentasi alasan perancangan pada [`catatan-keputusan-data.md`](./catatan-keputusan-data.md), serta dua bukti tangkapan layar pada [`screenshot-daftar.png`](./screenshot-daftar.png) dan [`screenshot-hapus.png`](./screenshot-hapus.png).

---

## 2. Refleksi

Bagian yang paling sulit dipertahankan konsistensinya adalah menyelaraskan struktur field pada class model `DataPesananMentai`, operasi pembaruan objek pada CRUD, dan keterlacakan terhadap kebutuhan fungsional Tugas 4. Kesulitan tersebut muncul karena saat menulis kode operasi Update dan form tambah data sering timbul kecenderungan menambah field baru secara langsung atau mengubah data tanpa membuat objek pengganti yang utuh di dalam `setState`. Dengan memetakan asal nilai setiap field sejak awal pada `model-data.md` dan menggunakan `id` unik sebagai kunci pencarian pada `indexWhere` serta `removeWhere`, seluruh operasi CRUD tetap sinkron dengan tampilan dan dokumen kebutuhan.

---

Deklarasi penggunaan AI: Gemini — membantu memverifikasi pemetaan sumber nilai field model serta struktur konfirmasi AlertDialog dan penggantian objek imutabel pada operasi Update; seluruh kode dan dokumentasi dirumuskan ulang oleh penulis.