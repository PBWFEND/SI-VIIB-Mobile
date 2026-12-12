# Tugas 6 — Navigation Flow dan Interaksi (Generasi Coffee Mobile)

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | Gilang Nugraha Priyadi |
| **NPM** | 240160222059 |
| **Kelas** | SI-VIIB |
| **Mata Kuliah** | Pemrograman Aplikasi Bergerak (USA-WP2360241) |
| **Domain Pilihan** | Usaha Mikro — Generasi Coffee |

---

## 1. Deskripsi Singkat Tugas

Tugas ini menghubungkan layar rancangan Tugas 5 menjadi alur bernavigasi penuh pada aplikasi **Generasi Coffee Mobile** menggunakan route bernama (`'/'`, `'/detail'`, dan `'/form-pesan'`). Implementasi mencakup pengiriman data objek menu antarlayar melalui *arguments* dengan pemeriksaan tipe `is` dan cabang *null*, formulir pemesanan berbasis `StatefulWidget` yang dilengkapi validasi pada seluruh kolom input serta pembersihan `TextEditingController` di dalam `dispose()`, dan umpan balik interaksi menggunakan `SnackBar`.

---

## 2. Dokumentasi Tangkapan Layar

### 2.1 Layar Detail Menu Terbuka dari Katalog (`screenshot-alur.png`)
![Screenshot Alur Navigasi Detail Menu](screenshot-alur.png)

### 2.2 Feedback `SnackBar` Setelah Pengiriman Form Valid (`screenshot-feedback.png`)
![Screenshot Feedback SnackBar Form](screenshot-feedback.png)

---

## 3. Refleksi

Bagian yang paling sulit dipertahankan konsistensinya antara *navigation flow*, kode Flutter, dan catatan keputusan adalah sinkronisasi pengiriman *arguments* antarlayar beserta penanganan kondisi ketika argumen bernilai *null*. Pada awalnya, saya langsung melakukan *type casting* `as DataMenuKopi` di layar detail tanpa memeriksa apakah objek yang dikirim benar-benar tersedia, sehingga berisiko memicu error jika rute dibuka secara langsung. Dengan menerapkan pemeriksaan tipe `args is DataMenuKopi ? args : null` serta menyelaraskan nama route di peta `MaterialApp` dengan diagram alur, seluruh perpindahan layar berjalan aman dan konsisten.

---

## 4. Deklarasi Penggunaan AI

Deklarasi penggunaan AI: Gemini — membantu merancang struktur pengecekan tipe `ModalRoute.of(context)?.settings.arguments` dengan cabang null, urutan validasi `FormState` sebelum `SnackBar` dan `Navigator.pop()`, serta penyelarasan dokumentasi tabel keputusan navigasi; hasil kode diuji langsung pada Flutter SDK dan dirumuskan ulang oleh penulis.