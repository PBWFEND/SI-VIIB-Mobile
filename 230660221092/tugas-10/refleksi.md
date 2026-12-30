# Refleksi Pengerjaan Tugas 10

- **Nama**: Cecilia Erisca
- **NIM**: 230660221092
- **Kelas**: SI-VIIB

## 1. Bagian Integrasi Data yang Paling Sulit

Bagian yang paling menantang adalah menyelaraskan struktur response dari tiga endpoint simulasi yang berbeda ke dalam satu model ringkas menggunakan identifier `userId` dan `alatId`. Selain itu, memastikan seluruh pemanggilan paralel melalui `Future.wait` tetap aman apabila salah satu kunci JSON bernilai null membutuhkan penanganan nilai bawaan pada setiap factory constructor `fromJson`.

## 2. Cara Menangani Response Kosong atau Error

Kondisi error jaringan, batas waktu tunggu (`timeout`), maupun kode status HTTP gagal ditangkap di dalam blok `try-catch` pada lapisan service lalu diterjemahkan menjadi pesan yang ramah pengguna disertai tombol **Coba Lagi**. Sementara itu, kondisi response berhasil dengan daftar kosong dipisahkan melalui pengecekan `_daftarPengajuan.isEmpty` sehingga aplikasi menampilkan tampilan informasi data kosong, bukan pesan kesalahan sistem.

## 3. Alasan Pemisahan Service dan Widget

Pemisahan `IntegrasiService` dari widget UI menjaga agar method `build` tetap fokus pada penyajian antarmuka tanpa terbebani logika permintaan HTTP, penguraian JSON, maupun aturan status proses bisnis. Dengan pemisahan ini, kode lebih mudah dibaca, diuji ulang, dan diperbarui apabila struktur endpoint backend berubah pada pengembangan selanjutnya.

---

Deklarasi penggunaan AI: Gemini — membantu menjelaskan pola penggabungan data paralel menggunakan Future.wait dan pemetaan identifier antarmodel; implementasi kode, dokumentasi, dan verifikasi dijalankan oleh penulis.