# Catatan Integrasi API — Tugas 9

- **Nama**: Intan Nurdewi Sekarnasih
- **NIM**: 230660221089
- **Kelas**: SI-VIIB
- **Aplikasi**: LabKit Mobile (Sistem Peminjaman Alat Laboratorium Komputer)

---

## 1. Endpoint yang Digunakan

| Operasi | Metode HTTP | URL Endpoint | Payload Request |
|:--------|:-----------|:-------------|:----------------|
| Ambil daftar pengajuan | `GET` | `https://jsonplaceholder.typicode.com/posts` | — |
| Kirim pengajuan baru | `POST` | `https://jsonplaceholder.typicode.com/posts` | `{"title": "Laptop Dell XPS 13", "body": "Praktikum PAB", "status": "Menunggu", "userId": 1}` |

---

## 2. Struktur Model Data

| Field | Tipe Dart | Key JSON | Sumber Nilai |
|:------|:----------|:---------|:-------------|
| `id` | `int` | `"id"` | Server |
| `namaAlat` | `String` | `"title"` / `"nama_alat"` | Form Pengguna / Server |
| `keperluan` | `String` | `"body"` / `"keperluan"` | Form Pengguna / Server |
| `status` | `String` | `"status"` | Sistem / Server (default `"Menunggu"`) |

---

## 3. Penanganan Error

1. **Isolasi Logika Jaringan:** Seluruh pemanggilan `http.get` dan `http.post` ditempatkan pada class terpisah `LabKitApiService` sehingga tidak tercampur dengan kode antarmuka pengguna.
2. **Batas Waktu (`timeout`):** Setiap permintaan HTTP dibatasi waktu tunggunya maksimal **10 detik** menggunakan `.timeout(const Duration(seconds: 10))` agar aplikasi tidak menggantung saat koneksi jaringan lambat.
3. **Blok `try-catch` dan Status Code:** Setiap respon diperiksa kode status HTTP-nya (`200` untuk `GET` dan `201`/`200` untuk `POST`). Apabila server mengembalikan kode gagal (`404`, `500`), terjadi `TimeoutException`, atau kesalahan format JSON, pengecualian ditangkap dan diterjemahkan menjadi pesan error yang mudah dipahami[cite: 21, 22].
4. **Pemulihan Antarmuka (`Retry` & `Disabled Button`):** Pada layar daftar, kondisi gagal menampilkan ikon peringatan, pesan penyebab error, dan tombol **Coba Lagi** untuk memicu ulang pemanggilan API, sedangkan pada formulir `POST` tombol kirim dinonaktifkan sementara selama permintaan berlangsung untuk mencegah pengiriman ganda[cite: 21, 22].