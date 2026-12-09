# Refleksi Tugas 10 — Integrasi Data dan Proses Bisnis SI

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Domain Sistem Informasi** | Usaha Mikro Dimsum Mentai (**Kumo Mentai**) |

---

## Refleksi Pembelajaran

1. **Bagian Integrasi Data yang Paling Sulit:**
   Bagian yang paling menantang adalah menyelaraskan identifier penghubung (`userId` dan `menuId`) di antara tiga endpoint simulasi yang struktur JSON-nya berbeda-beda serta menjaga keamanan *type casting* di dalam `fromJson` agar tidak terjadi error ketika salah satu field bernilai `null`. Pemetaan data ke dalam `Map<int, Model>` pada lapisan service sangat membantu memastikan proses penggabungan data berjalan cepat dan tetap aman meskipun ada identifier yang tidak ditemukan.

2. **Cara Menangani Response Kosong atau Error:**
   Kondisi error dan kondisi data kosong dipisahkan secara tegas pada alur logika dan antarmuka pengguna. Ketika terjadi gangguan jaringan, batas waktu habis (`TimeoutException`), atau kode status HTTP `4xx`/`5xx`, service melempar pengecualian yang ditangkap oleh `try-catch` sehingga layar menampilkan pesan error informatif beserta tombol **Coba Lagi**; sebaliknya, apabila response HTTP `200 OK` berhasil tetapi daftar hasil penyaringan berjumlah nol, layar menampilkan tampilan status kosong (*empty state*) tanpa memunculkan peringatan kegagalan sistem.

3. **Alasan Pemisahan Service dan Widget:**
   Memisahkan kode pemanggilan HTTP, `Future.wait`, penguraian JSON, dan aturan transisi status ke dalam `IntegrasiKumoMentaiService` membuat kode widget pada `main.dart` tetap bersih dan hanya berfokus pada pengelolaan state tampilan (`loading`, `sukses`, `kosong`, dan `error`). Pemisahan ini juga mencegah pemanggilan request jaringan berulang kali setiap kali metode `build()` dijalankan ulang oleh Flutter serta memudahkan pengujian aturan proses bisnis secara terpusat.

---

Deklarasi penggunaan AI: Gemini — membantu menjelaskan pola lookup Map untuk penggabungan hasil Future.wait dan penyusunan struktur penanganan TimeoutException pada lapisan service; pemetaan identifier, implementasi aturan proses bisnis, dan pengujian dijalankan serta diverifikasi oleh penulis.