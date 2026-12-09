# Tugas 6 — Navigasi dan Interaksi

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Mata Kuliah** | USA-WP2360241 — Pemrograman Aplikasi Bergerak |
| **Domain Sistem Informasi** | Usaha Mikro Dimsum Mentai (**Kumo Mentai**) |

---

## 1. Deskripsi Singkat Tugas

Tugas ini merupakan implementasi alur navigasi dan interaksi pengguna untuk aplikasi bergerak **Kumo Mentai** yang menghubungkan layar katalog menu, layar detail menu, dan layar form checkout berdasarkan Information Architecture Tugas 5. Seluruh keluaran mencakup pemetaan route bernama pada [`navigation-flow.md`](./navigation-flow.md), kode Flutter dengan `Navigator.pushNamed`, pengiriman `arguments`, `Form` bervalidasi, pembersihan controller pada `dispose()`, dan feedback `SnackBar` pada [`form-interaksi.dart`](./form-interaksi.dart), dokumentasi alasan perancangan pada [`catatan-keputusan-navigasi.md`](./catatan-keputusan-navigasi.md), serta dua bukti tangkapan layar pada [`screenshot-alur.png`](./screenshot-alur.png) dan [`screenshot-feedback.png`](./screenshot-feedback.png).

---

## 2. Refleksi

Bagian yang paling sulit dipertahankan konsistensinya adalah menyelaraskan penamaan route, struktur pengiriman data arguments, dan aturan validasi input antara diagram navigation flow, kode Flutter, dan tabel catatan keputusan. Kesulitan tersebut muncul karena saat menulis kode layar form dan detail sering timbul keinginan untuk menambah jalur perpindahan baru atau mengubah tipe data yang dikirim tanpa memperbarui diagram dan catatan dokumentasi terlebih dahulu. Dengan menetapkan seluruh nama route dari peta information architecture Tugas 5 sejak awal dan memeriksa tipe data arguments secara eksplisit, alur navigasi pada kode tetap selaras dengan rancangan dan catatan keputusan.

---

Deklarasi penggunaan AI: Gemini — membantu memverifikasi struktur pemeriksaan tipe arguments dan urutan validasi form sebelum pemanggilan SnackBar serta Navigator.pop; seluruh alur navigasi dan penyesuaian akhir dirumuskan ulang oleh penulis.