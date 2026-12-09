# Catatan Integrasi API — Tugas 9

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Domain Sistem Informasi** | Usaha Mikro Dimsum Mentai (**Kumo Mentai**) |

---

## 1. Endpoint yang Digunakan

Aplikasi **Kumo Mentai** menggunakan layanan simulasi REST API publik **JSONPlaceholder** (`https://jsonplaceholder.typicode.com`) untuk menguji operasi pembacaan daftar pesanan (`GET`) dan pengiriman transaksi pesanan baru (`POST`):

| Operasi | Metode HTTP | URL Endpoint | Payload Request | Respons Diharapkan |
| :--- | :--- | :--- | :--- | :--- |
| Ambil daftar pesanan (`F-04`) | `GET` | `https://jsonplaceholder.typicode.com/posts?_limit=8` | — | HTTP `200 OK` berupa array JSON berisi daftar objek pesanan |
| Kirim pesanan baru (`F-02`, `F-03`) | `POST` | `https://jsonplaceholder.typicode.com/posts` | `{"title": "Dimsum Udang Mentai Torch (6 pcs)", "body": "Aisyah - Mentai Extra Spicy (2 porsi)", "userId": 1, "namaPemesan": "Aisyah", "namaMenu": "Dimsum Udang Mentai Torch (6 pcs)", "varianSausPedas": "Mentai Extra Spicy", "jumlahPorsi": 2, "totalHarga": 50000, "statusPesanan": "Menunggu Konfirmasi"}` | HTTP `201 Created` berupa objek JSON pesanan yang telah diberi `id` baru oleh server |

---

## 2. Struktur Model Data (`DataPesananApi`)

Model `DataPesananApi` pada file `service-api.dart` menggunakan factory constructor `DataPesananApi.fromJson(Map<String, dynamic> json)` dengan operator *null-coalescing* (`??`) agar aplikasi tetap aman apabila ada atribut JSON yang bernilai `null` atau belum disediakan server:

| Field | Tipe Dart | Key JSON | Sumber Nilai |
| :--- | :--- | :--- | :--- |
| `id` | `int` | `"id"` | **Server** (nomor unik transaksi yang dihasilkan REST API) |
| `namaPemesan` | `String` | `"namaPemesan"` (fallback `"userId"`) | **Input Form / Server** (nama pelanggan pemesan dimsum mentai) |
| `namaMenu` | `String` | `"namaMenu"` (fallback `"title"`) | **Input Form / Server** (nama paket menu dimsum mentai) |
| `varianSausPedas` | `String` | `"varianSausPedas"` | **Input Form** (pilihan saus mentai dan level kepedasan) |
| `jumlahPorsi` | `int` | `"jumlahPorsi"` | **Input Form** (jumlah porsi yang dipesan pelanggan) |
| `totalHarga` | `int` | `"totalHarga"` | **Perhitungan & Payload** (`jumlahPorsi * 25000`) |
| `statusPesanan` | `String` | `"statusPesanan"` | **Sistem / Server** (status awal `"Menunggu Konfirmasi"`) |

---

## 3. Penanganan Error

Strategi penanganan error diterapkan secara berlapis pada lapisan service (`KumoMentaiApiService`) dan lapisan antarmuka (`HalamanDaftarPesananApi` serta `HalamanFormPesananApi`):

1. **Batas Waktu Tunggu (`timeout`):** Setiap pemanggilan `http.get` dan `http.post` dibatasi maksimal **10 detik** menggunakan `.timeout(const Duration(seconds: 10))` agar aplikasi tidak menunggu tanpa batas saat koneksi internet melambat atau terputus.
2. **Validasi Kode Status HTTP:** Aplikasi memeriksa `response.statusCode` secara eksplisit (`200` untuk `GET` dan `201`/`200` untuk `POST`). Apabila server mengembalikan status `404` atau kode error server (`4xx`/`5xx`), service melempar `Exception` dengan pesan yang menjelaskan penyebab kegagalan.
3. **Blok `try-catch` Spesifik:** Menangkap `TimeoutException` (waktu tunggu koneksi habis), `http.ClientException` (kegagalan koneksi jaringan/URL tidak terjangkau), serta pengecualian umum `catch (e)` sehingga tidak terjadi *unhandled exception* yang menghentikan aplikasi.
4. **Pemulihan Antarmuka Pengguna (*Graceful Recovery*):** Pada halaman daftar (`HalamanDaftarPesananApi`), kegagalan memuat data menampilkan ikon peringatan, teks pesan error yang mudah dipahami pengguna, serta tombol **"Coba Lagi"** untuk memanggil ulang `_muatDataPesanan()`. Pada halaman form (`HalamanFormPesananApi`), kegagalan `POST` menampilkan `SnackBar` berwarna merah dan mengaktifkan kembali tombol **"Kirim Pesanan"** agar pengguna dapat mengirim ulang tanpa kehilangan isian form.