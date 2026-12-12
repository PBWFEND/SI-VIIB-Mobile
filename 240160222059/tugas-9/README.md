# Tugas 9 — Implementasi Konsumsi REST API (Generasi Coffee Mobile)

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | Gilang Nugraha Priyadi |
| **NPM** | 240160222059 |
| **Kelas** | SI-VIIB |
| **Mata Kuliah** | Pemrograman Aplikasi Bergerak (USA-WP2360241) |
| **Domain Pilihan** | Usaha Mikro — Generasi Coffee |

---

## 1. Deskripsi Singkat Tugas

Tugas ini mengimplementasikan integrasi komunikasi jaringan berbasis **REST API** pada aplikasi **Generasi Coffee Mobile** menggunakan package `http`. Seluruh logika permintaan jaringan (`GET` daftar pesanan dan `POST` pengiriman pesanan baru) beserta serialisasi/deserialisasi JSON (`fromJson` & `toJson`) diisolasi di dalam lapisan service (`service-api.dart`), sedangkan lapisan antarmuka (`halaman-api.dart`) mengelola tampilan untuk kondisi *loading*, *sukses*, dan *error* lengkap dengan tombol *Coba Lagi* serta penonaktifan tombol kirim selama proses berlangsung.

---

## 2. Dokumentasi Tangkapan Layar

### 2.1 Indikator Loading Saat Mengambil Data (`screenshot-loading.png`)
![Screenshot Loading REST API](screenshot-loading.png)

### 2.2 Data Berhasil Dimuat dari REST API (`screenshot-sukses.png`)
![Screenshot Sukses REST API](screenshot-sukses.png)

### 2.3 Tampilan Pesan Error & Tombol Coba Lagi (`screenshot-error.png`)
![Screenshot Error REST API](screenshot-error.png)

---

## 3. Refleksi

Bagian yang paling menantang untuk dipahami secara menyeluruh adalah menyelaraskan **pemrograman asynchronous (`Future`, `async`/`await`)** dengan **penanganan error jaringan dan perubahan state UI**. Pada awalnya, pemanggilan `setState()` setelah operasi `await http.get()` berisiko menimbulkan error apabila pengguna sudah menutup layar sebelum respons server tiba, serta pesan pengecualian mentah dari Dart sulit dipahami pengguna awam. Dengan menambahkan pemeriksaan `if (!mounted) return;`, membungkus panggilan HTTP dalam `try-catch` dengan `.timeout(const Duration(seconds: 10))`, serta memisahkan logika API ke kelas service tersendiri, alur loading, sukses, dan pemulihan error berjalan stabil.

---

## 4. Deklarasi Penggunaan AI

Deklarasi penggunaan AI: Gemini — membantu merancang pemisahan lapisan `GenerasiCoffeeApiService` dari widget UI, penanganan pengecualian `TimeoutException` dan `FormatException`, serta struktur factory constructor `fromJson`; seluruh kode diuji pada Flutter SDK dan dirumuskan ulang oleh penulis.