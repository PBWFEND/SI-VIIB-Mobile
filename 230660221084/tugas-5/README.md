# Tugas 5 — Prototype UI/UX

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Mata Kuliah** | USA-WP2360241 — Pemrograman Aplikasi Bergerak |
| **Domain Sistem Informasi** | Usaha Mikro Dimsum Mentai (**Kumo Mentai**) |

---

## 1. Deskripsi Singkat Tugas

Tugas ini merupakan perancangan dan implementasi prototype UI/UX untuk aplikasi bergerak **Kumo Mentai** berdasarkan hasil analisis kebutuhan pada Tugas 4. Keluaran mencakup penyusunan peta layar pada [`information-architecture.md`](./information-architecture.md), sketsa antarmuka low-fidelity pada [`wireframe.png`](./wireframe.png), implementasi layar utama menggunakan tema terpusat Material 3 pada [`halaman-utama.dart`](./halaman-utama.dart) beserta bukti tangkapan layar [`screenshot-halaman.png`](./screenshot-halaman.png), serta dokumentasi alasan perancangan pada [`catatan-keputusan-ui.md`](./catatan-keputusan-ui.md).

---

## 2. Refleksi

Bagian yang paling sulit dipertahankan konsistensinya adalah menyelaraskan setiap area dan anotasi pada wireframe dengan struktur widget `Card`, `ListTile`, serta skema warna terpusat di dalam kode Flutter. Kesulitan tersebut muncul karena saat menulis kode sering muncul keinginan untuk menambahkan detail teks atau warna langsung pada widget tertentu yang sebelumnya tidak dirancang pada wireframe maupun belum merujuk pada `ThemeData`. Dengan memastikan setiap blok widget ditelusuri kembali ke ID kebutuhan pada information architecture dan seluruh warna diambil dari `colorScheme`, tampilan akhir layar utama tetap konsisten dengan rancangan awal.

---

Deklarasi penggunaan AI: Gemini — membantu memverifikasi pemetaan komponen wireframe ke widget Material 3 dan penggunaan `ColorScheme.fromSeed` agar tidak ada warna hardcoded; seluruh rancangan dan penyesuaian akhir dirumuskan ulang oleh penulis.