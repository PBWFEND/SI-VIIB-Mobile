# Quiz Pertemuan 10 — Integrasi Data dan Proses Bisnis Sistem Informasi

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | Gilang Nugraha Priyadi |
| **NPM** | 240160222059 |
| **Kelas** | SI-VIIB |
| **Mata Kuliah** | Pemrograman Aplikasi Bergerak |
| **Pertemuan** | 10 (CPMK-3) |

---

## Soal 1 — Integrasi Data

**Pengertian Integrasi Data:**
Integrasi data pada aplikasi mobile adalah proses menggabungkan dan menyelaraskan data yang berasal dari beberapa sumber atau endpoint REST API yang terpisah ke dalam satu kesatuan model informasi yang utuh, sehingga dapat mendukung berjalannya suatu proses bisnis Sistem Informasi secara lengkap di antarmuka pengguna.

**Contoh pada Proses Bisnis Sistem Informasi (Generasi Coffee Mobile):**
Pada aplikasi pemesanan mandiri dan antrean barista **Generasi Coffee**, data transaksi pesanan disimpan terpisah dari data master pelanggan dan data master menu agar basis data tetap ternormalisasi:
* Endpoint `/posts` hanya menyimpan catatan transaksi pesanan (`id`, `userId`, `menuId`, `status`).
* Endpoint `/users` menyimpan profil pelanggan (`id`, `nama`, `nomorMeja`).
* Endpoint `/comments` menyimpan daftar katalog minuman (`id`, `namaMenu`, `harga`).

Aplikasi mobile mengintegrasikan ketiga sumber tersebut sehingga barista maupun pelanggan tidak hanya melihat angka ID mentah, melainkan kartu antrean lengkap berisi nama pelanggan, nomor meja, nama minuman, harga, dan status racikan.

**Identifier Penghubung:**
Identifier yang digunakan untuk menghubungkan data adalah **`userId`** (menghubungkan `DataPesananApi.userId` dengan `DataPelanggan.id`) serta **`menuId`** (menghubungkan `DataPesananApi.menuId` dengan `DataMenuApi.id`).

---

## Soal 2 — `Future.wait`

**Kapan `Future.wait` Digunakan:**
`Future.wait` digunakan ketika aplikasi perlu menjalankan **beberapa pemanggilan API asynchronous yang saling independen secara bersamaan (paralel)** dan membutuhkan seluruh hasilnya siap sebelum data diproses atau ditampilkan ke layar. Pada project **Generasi Coffee**, pemanggilan `ambilDaftarPelanggan()`, `ambilDaftarMenu()`, dan `ambilDaftarPesanan()` tidak saling bergantung karena URL endpoint masing-masing tidak membutuhkan nilai kembalian dari endpoint lainnya, sehingga dijalankan serentak lewat `Future.wait` untuk mempercepat waktu muat halaman.

**Kondisi yang Mengharuskan Request Dijalankan Secara Berurutan (*Sequential*):**
Request wajib dijalankan secara berurutan (menggunakan `await` satu per satu) apabila **request kedua atau berikutnya membutuhkan data atau identifier yang baru diperoleh dari hasil respons request pertama**. Contohnya: aplikasi harus menjalankan `POST /login` terlebih dahulu untuk memperoleh `userId` atau token sesi, baru kemudian memanggil `GET /orders?userId={id}` menggunakan `userId` hasil respons pertama tersebut.

---

## Soal 3 — Model dan `fromJson`

**Field yang Dibutuhkan Model `DataPengajuan` untuk Menghubungkan Pengguna dan Pengajuan:**
Untuk menghubungkan entitas pengguna dan entitas pengajuan secara relasional, model `DataPengajuan` membutuhkan:
1. **`id` (`int` / `String`):** Primary identifier unik milik transaksi pengajuan itu sendiri.
2. **`userId` (`int` / `String`):** Foreign identifier yang merujuk langsung ke `id` pada model pengguna (`DataPengguna`) untuk mengetahui siapa pemohonnya.
3. **Atribut inti proses bisnis:** Seperti `roomId` / `menuId` (identifier objek yang diajukan), `tanggal`, dan `status` (status progres pengajuan).

**Cara `fromJson` Menangani Field yang Tidak Tersedia pada Response:**
Factory constructor `fromJson` membaca nilai dari `Map<String, dynamic>` menggunakan *safe type casting* (`as TipeData?`) yang digabungkan dengan **operator null-coalescing (`??`)** untuk memberikan nilai bawaan (*default/fallback*) apabila key tersebut bernilai `null` atau tidak dikirim oleh server. Contohnya pada model project saya:
```dart
nama: json['name'] as String? ?? 'Pelanggan Walk-In',
id: json['id'] is int ? json['id'] as int : int.tryParse('${json['id'] ?? 0}') ?? 0,
```
Pendekatan ini mencegah terjadinya *runtime type cast error* (`Null is not a subtype of String`) sehingga aplikasi tetap stabil meskipun payload JSON dari backend tidak lengkap.

---

## Soal 4 — Service Layer

**Perbandingan Tanggung Jawab Service Layer dan Widget:**
* **Service Layer (`IntegrasiCoffeeService`):** Bertanggung jawab penuh atas komunikasi jaringan (`http.get`/`http.post`), manajemen batas waktu (`timeout`) dan pengecualian (`try-catch`), penguraian JSON (`jsonDecode` & `fromJson`), penggabungan data antar-endpoint (`Future.wait`), serta penerapan aturan proses bisnis (seperti perubahan urutan status racikan).
* **Widget UI (`HalamanIntegrasiPesanan`):** Bertanggung jawab hanya pada penyajian visual antarmuka, merespons interaksi sentuhan pengguna (seperti klik filter atau tombol *Coba Lagi*), dan merender tampilan berdasarkan state siap pakai (`List<DataPesananTerintegrasi>`).

**Mengapa Penggabungan Data Sebaiknya Tidak Ditulis Langsung di Dalam Widget:**
1. **Memisahkan Kepentingan (*Separation of Concerns*):** Mencampur logika HTTP, perulangan lookup `Map`, dan aturan bisnis di dalam method `build()` atau `State` widget membuat kode sulit dibaca, rawan bug saat UI dibangun ulang (*rebuild*), dan melanggar arsitektur bersih.
2. **Reusabilitas dan Kemudahan Pemeliharaan:** Jika kontrak endpoint backend berubah (misalnya perubahan nama key JSON atau perubahan aturan penggabungan), perbaikan cukup dilakukan di satu titik pada kelas Service tanpa harus membongkar banyak file widget tampilan.

---

## Soal 5 — Status Halaman

**State yang Perlu Ditangani Halaman Integrasi Data:**
Halaman integrasi data wajib menangani empat kondisi siklus hidup antarmuka:
1. **State Loading (`_sedangMemuat == true`):** Ditampilkan saat `Future.wait` sedang memproses permintaan ke server, misalnya menggunakan `CircularProgressIndicator` dan teks keterangan agar pengguna mengetahui sistem sedang bekerja.
2. **State Sukses (Data Tersedia):** Ditampilkan ketika respons server berhasil diterima, digabungkan, dan memiliki minimal satu item untuk dirender melalui `ListView.builder`.
3. **State Data Kosong (`daftarTampil.isEmpty` tanpa error):** Ditampilkan ketika komunikasi API berhasil (`HTTP 200`), tetapi tidak ada catatan data yang tersedia atau tidak ada item yang cocok dengan filter status saat ini.
4. **State Error (`_pesanError != null`):** Ditampilkan ketika terjadi kegagalan jaringan, waktu tunggu habis (`TimeoutException`), atau kode galat HTTP (`4xx`/`5xx`), disertai pesan informatif dan tombol **"Coba Lagi"**.

**Mengapa Kondisi Data Kosong Perlu Dibedakan dari Kondisi Error:**
Kondisi **data kosong** adalah hasil operasi yang **valid dan normal** (server merespons dengan benar, namun memang belum ada transaksi antrean masuk atau hasil filter berjumlah nol), sehingga pengguna cukup diberi informasi netral tanpa perlu merasa sistem rusak. Sebaliknya, **kondisi error** menandakan adanya **kegagalan teknis** dalam pengambilan atau penguraian data (server tidak merespons atau internet terputus), sehingga pengguna perlu mendapat peringatan masalah koneksi serta tombol tindakan pemulihan (**Coba Lagi**) untuk mengulang request.