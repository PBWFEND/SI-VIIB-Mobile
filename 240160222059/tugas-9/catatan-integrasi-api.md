# Catatan Integrasi API — Tugas 9

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | Gilang Nugraha Priyadi |
| **NPM** | 240160222059 |
| **Kelas** | SI-VIIB |
| **Domain Pilihan** | Usaha Mikro — Generasi Coffee |

---

## 1. Endpoint yang Digunakan

| Operasi | Metode HTTP | URL Endpoint | Header | Payload Request / Response |
| :--- | :---: | :--- | :--- | :--- |
| **Ambil daftar antrean pesanan** | `GET` | `https://jsonplaceholder.typicode.com/posts` | — | **Request:** —<br>**Response (`200 OK`):** Array JSON objek `[{"id": 1, "title": "...", "body": "...", "userId": 1}, ...]` |
| **Kirim pesanan kopi baru** | `POST` | `https://jsonplaceholder.typicode.com/posts` | `Content-Type: application/json; charset=UTF-8` | **Request:** `{"title": "Gilang - Meja 05", "body": "2x Kopi Susu Gula Aren (Ice)", "status": "Menunggu Konfirmasi", "userId": 1}`<br>**Response (`201 Created`):** Objek JSON dengan `id` baru dari server |

---

## 2. Struktur Model Data (`DataPesananApi`)

| Field | Tipe Dart | Key JSON | Sumber Nilai | Penanganan Null / Fallback |
| :--- | :---: | :---: | :--- | :--- |
| `id` | `int` | `"id"` | Server REST API | Pemeriksaan tipe `json['id'] is int` atau `int.tryParse` dengan default `0`. |
| `namaPemesan` | `String` | `"title"` | Input Form / Server | Operator null-coalescing `?? 'Pelanggan Generasi Coffee'`. |
| `detailPesanan` | `String` | `"body"` | Input Form / Server | Operator null-coalescing `?? 'Kopi Susu Gula Aren (Ice)'`. |
| `status` | `String` | `"status"` | Sistem / Server | Operator null-coalescing `?? 'Menunggu Konfirmasi'`. |

---

## 3. Penanganan Error dan Tiga State Antarmuka

1. **Strategi `try-catch` dan `timeout`:** Seluruh pemanggilan `http.get` dan `http.post` pada class `GenerasiCoffeeApiService` dibungkus dalam blok `try-catch` serta dilengkapi batas waktu `.timeout(const Duration(seconds: 10))`. Pengecualian spesifik seperti `TimeoutException` (jaringan lambat/putus) dan `FormatException` (JSON rusak) ditangkap dan diterjemahkan menjadi pesan bahasa Indonesia yang mudah dipahami pengguna.
2. **Validasi HTTP Status Code:** Kode respons server diperiksa secara eksplisit (`statusCode == 200` pada `GET` dan `statusCode == 201 || 200` pada `POST`). Apabila server mengembalikan kode galat (seperti `404` atau `500`), service melempar `Exception` dengan keterangan kode HTTP yang jelas.
3. **Visualisasi 3 State pada Antarmuka (`HalamanAntreanApi`):**
   * **Loading State:** Ketika `_sedangMemuat == true`, layar menampilkan `CircularProgressIndicator` beserta keterangan status pemuatan; pada form `POST`, tombol kirim dinonaktifkan (`onPressed: null`) selama `_sedangMengirim == true` untuk mencegah pengiriman ganda.
   * **Success State:** Data hasil deserialisasi `fromJson` dirender ke dalam `ListView.builder` yang mendukung *pull-to-refresh* (`RefreshIndicator`).
   * **Error State:** Ketika `_pesanError != null`, aplikasi menampilkan kartu peringatan berwarna `errorContainer` lengkap dengan tombol **"Coba Lagi"** yang memanggil ulang `_muatDataDariApi()`.