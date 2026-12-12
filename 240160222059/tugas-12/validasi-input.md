# Rancangan Validasi Input Client & Server — Generasi Coffee Mobile

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | Gilang Nugraha Priyadi |
| **NPM** | 240160222059 |
| **Kelas** | SI-VIIB |
| **Lokasi Kode Validator** | `lib/validators/pesanan_validator.dart` |

---

## Tabel Aturan Validasi Input (5 Field Utama)

| No. | Input | Aturan Validasi Client (Flutter) | Pemeriksaan Otoritatif Server (Backend API) | Pesan Error yang Ditampilkan ke Pengguna |
| :---: | :--- | :--- | :--- | :--- |
| 1 | **Nama Pelanggan** | Wajib diisi (`trim().isEmpty` ditolak), panjang minimal 3 karakter dan maksimal 60 karakter, serta hanya mengizinkan huruf, angka, spasi, titik, atau tanda hubung. | Memastikan tipe string valid, melakukan sanitasi XSS/SQL escaping sebelum disimpan ke database, serta menolak karakter kontrol berbahaya. | • *"Nama pelanggan wajib diisi."*<br>• *"Nama pelanggan minimal 3 karakter."*<br>• *"Nama pelanggan maksimal 60 karakter."* |
| 2 | **Email Struk Digital** | Wajib diisi, panjang maksimal 100 karakter, dan sesuai pola format alamat email (`nama@domain.tld`). | Memvalidasi ulang format email sesuai RFC 5322, memeriksa domain MX valid, dan mencegah pengiriman berulang (*rate limiting*). | • *"Email penerima struk wajib diisi."*<br>• *"Format email tidak valid (contoh: pelanggan@email.com)."* |
| 3 | **Nomor Meja / Take Away** | Wajib diisi (`trim().isEmpty` ditolak) dan panjang maksimal 20 karakter. | Mencocokkan kode meja terhadap daftar nomor meja aktif yang terdaftar di sistem POS kedai kopi. | • *"Nomor meja atau keterangan Take Away wajib diisi."*<br>• *"Keterangan meja maksimal 20 karakter."* |
| 4 | **Jumlah Cup Pesanan** | Wajib diisi, harus dapat dikonversi menjadi bilangan bulat (`int.tryParse != null`), dan berada pada rentang nilai `1` hingga `20`. | Memverifikasi tipe integer positif, memeriksa ketersediaan stok bahan baku minuman di server, dan menghitung ulang total tagihan berdasarkan harga resmi di database. | • *"Jumlah pesanan wajib diisi."*<br>• *"Jumlah pesanan harus berupa angka bulat."*<br>• *"Jumlah pesanan per transaksi harus antara 1 hingga 20 cup."* |
| 5 | **Tanggal Pengambilan** | Wajib diisi, sesuai format tanggal ISO (`YYYY-MM-DD`), tidak boleh sebelum hari ini, dan maksimal 7 hari ke depan. | Memvalidasi zona waktu server, memastikan tanggal jatuh pada hari dan jam operasional kedai Generasi Coffee. | • *"Tanggal pengambilan wajib diisi."*<br>• *"Format tanggal tidak valid. Gunakan format YYYY-MM-DD."*<br>• *"Tanggal pengambilan tidak boleh sebelum hari ini."* |

---

## Cara Menguji Validator pada Aplikasi

1. Jalankan aplikasi dengan `flutter run -d chrome`.
2. **Uji Kondisi Gagal (Kosong):** Biarkan kolom *Nama Pelanggan* dan *Email Struk Digital* kosong, lalu tekan **Validasi & Kirim Pesanan Aman** → aplikasi menahan pengiriman dan memunculkan pesan error merah di bawah masing-masing kolom.
3. **Uji Kondisi Gagal (Format & Rentang):** Masukkan email tanpa `@` (misal `gilang.kampus`), jumlah cup `0` atau `25`, serta tanggal kemarin (misal `2025-01-01`) → masing-masing validator menolak input dengan pesan spesifik.
4. **Uji Kondisi Lolos Validasi:** Isi seluruh kolom sesuai aturan saat status sesi aktif → transaksi tervalidasi dan dikonfirmasi terkirim melalui HTTPS.