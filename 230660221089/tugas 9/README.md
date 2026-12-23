# Tugas 9: Implementasi Konsumsi REST API

- **Nama**: Intan Nurdewi Sekarnasih
- **NIM**: 230660221089
- **Kelas**: SI-VIIB
- **Aplikasi**: LabKit Mobile (Sistem Peminjaman Alat Laboratorium Komputer)

---

## Ringkasan Tugas

Folder ini berisi implementasi konsumsi REST API (metode HTTP `GET` dan `POST`) untuk aplikasi **LabKit Mobile** yang meliputi lapisan service `service-api.dart`, antarmuka pengelolaan tiga state jaringan pada `halaman-api.dart`, bukti tangkapan layar (`screenshot-loading.png`, `screenshot-sukses.png`, `screenshot-error.png`), serta dokumentasi kontrak endpoint pada `catatan-integrasi-api.md`[cite: 21, 22].

---

## Refleksi

Bagian yang paling sulit dipahami dalam pengerjaan tugas ini adalah mekanisme *asynchronous programming* menggunakan `Future`, `async`, dan `await` saat menyinkronkan siklus pemanggilan API dengan perubahan state antarmuka. Hal ini terjadi karena pemanggilan jaringan berjalan secara non-blocking di latar belakang, sehingga tanpa pengelolaan flag loading dan pemeriksaan kondisi `mounted` yang tepat, tampilan layar dapat mengalami ketidaksesuaian urutan pembaruan. Dengan memisahkan logika HTTP ke dalam lapisan service tersendiri dan mengatur state secara terstruktur pada setiap tahap proses, alur pengambilan dan pengiriman data dapat berjalan stabil tanpa membekukan antarmuka pengguna.

---

Deklarasi penggunaan AI: Gemini — membantu menyusun pemisahan lapisan service HTTP GET dan POST, memetakan factory constructor fromJson, serta merancang penanganan tiga state antarmuka; kode, penanganan error, dan pengujian diverifikasi oleh penulis.