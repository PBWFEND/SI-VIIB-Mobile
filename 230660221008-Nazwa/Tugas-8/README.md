# UTS (Milestone M4) — Aplikasi Pengaduan Fasilitas Kampus

| Komponen | Keterangan |
|:---------|:-----------|
| **Nama Mahasiswa** | Nazwa Umaira Nanindia Ramdhani |
| **NIM** | `230660221008` |
| **Kelas** | SI-VIIB |
| **Mata Kuliah** | Pemrograman Aplikasi Bergerak (USA-WP2360241) |
| **Domain SI** | Layanan Pengaduan Kerusakan Fasilitas Kampus |
| **Folder Pengumpulan** | `230660221008-Nazwa/Tugas-8/` (Branch: `230660221008`) |

---

## 1. Ringkasan Aplikasi

Aplikasi mobile **Pengaduan Fasilitas Kampus** dirancang untuk membantu mahasiswa melaporkan kerusakan sarana dan prasarana perkuliahan (seperti proyektor, pendingin ruangan, kursi, atau jaringan Wi-Fi) secara cepat dan terstruktur, serta memudahkan petugas sarana prasarana memantau dan memperbarui status tindak lanjut laporan. Pada tahap UTS (Milestone M4), aplikasi telah mengimplementasikan antarmuka daftar pengaduan, navigasi antarlayar, formulir pengajuan dengan validasi masukan, umpan balik `SnackBar`, serta pengelolaan data lokal (Create, Read, Update, Delete).

---

## 2. Daftar Berkas Artefak UTS

| No. | Nama Berkas | Keterangan | Status |
|:---:|:------------|:-----------|:------:|
| 1 | `tes-konsep-uts.md` | Jawaban esai analitis Tes Konsep UTS (Soal 1–10) | Lengkap |
| 2 | `laporan-progress-uts.md` | Laporan evaluasi kemajuan project Milestone M1–M4 | Lengkap |
| 3 | `dokumen-kebutuhan.md` | Analisis persona, kebutuhan fungsional/nonfungsional (MoSCoW), dan user flow | Lengkap |
| 4 | `navigation-flow.md` | Rancangan alur navigasi antarlayar dan pemetaan route | Lengkap |
| 5 | `crud-lokal.dart` | Implementasi MVP data lokal dengan model data, `StatefulWidget`, dan CRUD lengkap | Lengkap |
| 6 | `screenshot-daftar.png` | Tangkapan layar halaman utama daftar pengaduan fasilitas kampus | Lengkap |
| 7 | `screenshot-form.png` | Tangkapan layar halaman formulir pengaduan dengan pesan validasi | Lengkap |
| 8 | `screenshot-hapus.png` | Tangkapan layar dialog konfirmasi penghapusan data pengaduan | Lengkap |

---

## 3. Cara Menjalankan MVP (`crud-lokal.dart`)

### Jalur 1: DartPad (Tanpa Instalasi)
1. Buka [DartPad — Template App](https://dartpad.dev/?template=app).
2. Salin seluruh isi berkas `crud-lokal.dart` ke panel editor kiri.
3. Tekan tombol **Run** untuk menjalankan aplikasi pada panel pratinjau kanan.

### Jalur 2: Flutter SDK (Target Web Chrome)
1. Salin isi `crud-lokal.dart` ke dalam `lib/main.dart` pada project Flutter.
2. Jalankan perintah berikut pada terminal di folder project:
   ```bash
   flutter pub get
   flutter analyze
   flutter run -d chrome

## 4. Refleksi Pembelajaran Tengah Semester
Pengerjaan rangkaian materi Minggu 1–7 hingga evaluasi UTS memperkuat pemahaman saya mengenai alur pengembangan aplikasi bergerak dari tahap analisis kebutuhan hingga implementasi MVP berbasis Flutter. Bagian yang paling menantang adalah menjaga konsistensi antara struktur model data, validasi formulir, dan pembaruan tampilan antarmuka menggunakan setState saat operasi tambah, ubah status, dan hapus data dijalankan. Melalui penyusunan artefak ini, saya memahami pentingnya memisahkan setiap kebutuhan fungsional ke dalam operasi CRUD yang terukur serta memberikan umpan balik visual kepada pengguna pada setiap aksi.

## 5. Deklarasi Penggunaan AI
Plaintext
Deklarasi penggunaan AI: Gemini — membantu menyusun struktur dokumentasi README.md dan merapikan format penulisan laporan perbaikan UTS; seluruh kode program, pengujian aplikasi, dan pengambilan tangkapan layar dilakukan serta diverifikasi secara mandiri oleh penulis.