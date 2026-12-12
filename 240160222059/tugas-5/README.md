# Tugas 5 — Prototype UI/UX (Generasi Coffee Mobile)

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | Gilang Nugraha Priyadi |
| **NPM** | 240160222059 |
| **Kelas** | SI-VIIB |
| **Mata Kuliah** | Pemrograman Aplikasi Bergerak (USA-WP2360241) |
| **Domain Pilihan** | Usaha Mikro — Generasi Coffee |

---

## 1. Deskripsi Singkat Tugas

Tugas ini berisi perancangan *Information Architecture* (`information-architecture.md`), sketsa *wireframe* dua layar (`wireframe.png`), catatan keputusan desain antarmuka (`catatan-keputusan-ui.md`), serta implementasi layar utama katalog menu menggunakan Flutter (`halaman-utama.dart`) untuk aplikasi **Generasi Coffee Mobile**. Seluruh komponen dibangun menerapkan tema terpusat `ColorScheme.fromSeed(seedColor: Colors.brown)`, hierarki tipografi Material 3, kartu daftar menu berbasis `ListView.builder` dan `ListTile`, label status berwarna (`Chip`), serta penanganan keadaan kosong tanpa menggunakan `Navigator`.

---

## 2. Tangkapan Layar Hasil Halaman Utama

![Screenshot Halaman Utama Generasi Coffee](screenshot-halaman.png)

---

## 3. Refleksi

Bagian yang paling sulit dipertahankan konsistensinya antara *wireframe*, kode Flutter, dan catatan keputusan adalah menjaga keselarasan hierarki teks serta pemilihan warna status dari skema tema terpusat (`ColorScheme`). Pada awalnya, saya cenderung menuliskan warna manual seperti `Colors.green` atau `Colors.red` langsung di dalam `ListTile`, yang ternyata menyimpang dari prinsip konsistensi tema pada catatan keputusan UI. Dengan memanfaatkan properti `skemaWarna.primaryContainer` dan `skemaWarna.errorContainer` dari `Theme.of(context).colorScheme`, tampilan kode akhir menjadi serasi dengan anotasi *wireframe* sekaligus menjamin kontras teks tetap terbaca jelas.

---

## 4. Deklarasi Penggunaan AI

Deklarasi penggunaan AI: Gemini — membantu menyusun struktur kode `ThemeData` berbasis `ColorScheme.fromSeed`, pengecekan konsistensi pemetaan area wireframe ke widget Flutter, dan perumusan struktur tabel keputusan UI/UX; hasilnya ditinjau, diuji pada Flutter SDK, dan dirumuskan ulang oleh penulis.