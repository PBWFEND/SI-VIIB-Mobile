# Refleksi Pembelajaran — Tugas 10

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | Gilang Nugraha Priyadi |
| **NPM** | 240160222059 |
| **Kelas** | SI-VIIB |

---

## 1. Bagian Integrasi Data yang Paling Sulit

Bagian yang paling menantang dalam pengerjaan Tugas 10 adalah menyinkronkan tipe data *identifier* (`userId` dan `menuId`) di antara tiga response JSON yang berbeda struktur sekaligus menangani kegagalan serentak pada `Future.wait`. Karena `Future.wait` akan langsung melemparkan pengecualian apabila salah satu dari tiga endpoint gagal merespons, saya perlu memastikan pemetaan `Map<int, DataPelanggan>` dan `Map<int, DataMenuApi>` menggunakan *null-aware fallback* agar penggabungan data tetap aman dan tidak memicu *null pointer exception*.

## 2. Cara Menangani Response Kosong atau Error

Aplikasi membedakan secara tegas antara kondisi **data kosong** dan **kondisi error jaringan**: apabila pemanggilan HTTP berhasil (`200 OK`) tetapi hasil penyaringan filter status menghasilkan daftar berjumlah nol (`daftarTampil.isEmpty`), antarmuka menampilkan ikon kotak masuk kosong disertai panduan memilih filter lain. Sebaliknya, apabila terjadi kegagalan koneksi, `TimeoutException`, atau kode galat HTTP (`4xx`/`5xx`), blok `try-catch` menangkap pesan kesalahan yang ramah pengguna dan menampilkan tombol **"Coba Lagi"** untuk memicu ulang `_muatDataTerintegrasi()`.

## 3. Alasan Pemisahan Service dan Widget

Pemisahan logika HTTP, parsing `fromJson`, penggabungan `Future.wait`, dan aturan transisi `StatusPesanan` ke dalam `IntegrasiCoffeeService` membuat kode widget pada `main.dart` tetap bersih, deklaratif, dan hanya berfokus pada pengelolaan state tampilan (*loading*, *sukses*, *kosong*, *error*). Selain itu, struktur modular (`models/`, `services/`, `main.dart`) memudahkan pemeliharaan kode karena perubahan struktur endpoint API di masa mendatang cukup disesuaikan pada lapisan service tanpa mengubah tata letak UI.

---

## 4. Deklarasi Penggunaan AI

Deklarasi penggunaan AI: Gemini — membantu merancang struktur pemisahan folder `models/` dan `services/`, pola lookup berbasis `Map` untuk penggabungan hasil `Future.wait`, serta penyusunan dokumentasi diagram Mermaid; seluruh kode diuji langsung pada Flutter SDK target web dan diverifikasi oleh penulis.