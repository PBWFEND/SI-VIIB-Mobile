# Jawaban Quiz Pertemuan 12 — Validasi dan Keamanan Praktis

- **Nama**: Cecilia Erisca
- **NIM**: 230660221092
- **Kelas**: SI-VIIB
- **Mata Kuliah**: Pemrograman Aplikasi Bergerak (CPMK-4)

---

## Soal 1 — Validasi Client dan Server

- **Perbedaan validasi client dan server**:
  - **Validasi client (mobile)** dijalankan pada aplikasi Flutter sebelum permintaan dikirim ke jaringan, bertujuan memberikan umpan balik instan kepada pengguna (misalnya menolak nama kosong, format email salah, atau durasi di luar 1–8 jam pada **LabKit Mobile**) serta menghemat bandwidth dari request yang jelas tidak valid[cite: 23].
  - **Validasi server (API)** dijalankan secara otoritatif di backend sebelum data diproses atau disimpan ke basis data, bertujuan menegakkan aturan bisnis, memeriksa hak akses pengguna, serta memastikan integritas dan keamanan data[cite: 23].
- **Mengapa validasi form Flutter tidak cukup**: Kode aplikasi di sisi client berjalan pada perangkat pengguna sehingga dapat dimodifikasi, direkayasa balik (*reverse engineering*), atau dilewati dengan mengirimkan HTTP request langsung ke endpoint API menggunakan perkakas pihak ketiga[cite: 23]. Selain itu, aplikasi client tidak memiliki visibilitas penuh terhadap kondisi basis data terpusat seperti pengecekan stok alat laboratorium yang sedang dipinjam mahasiswa lain atau status keaktifan akun mahasiswa[cite: 23].

---

## Soal 2 — HTTPS dan Token

- **Risiko yang terjadi jika token dikirim melalui `http://`**: Protokol `http://` mengirimkan seluruh data—termasuk header `Authorization` yang berisi token sesi—dalam bentuk teks biasa (*plaintext*) tanpa enkripsi[cite: 23]. Akibatnya, pihak tidak berwenang yang berada pada jaringan yang sama (seperti Wi-Fi publik kampus) dapat melakukan penyadapan lalu lintas jaringan (*man-in-the-middle* / *packet sniffing*), mencuri token sesi mahasiswa, dan menyalahgunakannya untuk mengajukan atau membatalkan peminjaman alat laboratorium atas nama korban[cite: 23].
- **Perbaikan yang harus dilakukan**:
  1. Mengubah seluruh URL endpoint backend menjadi **`https://`** agar seluruh komunikasi terenkripsi menggunakan protokol TLS[cite: 23].
  2. Memastikan server memiliki sertifikat SSL/TLS yang sah dan tidak menonaktifkan pemeriksaan validasi sertifikat pada kode client[cite: 23].
  3. Mengirimkan token hanya melalui header HTTP (`Authorization: Bearer <token>`), bukan melalui parameter query string pada URL agar tidak tercatat pada riwayat peramban maupun log akses server[cite: 23].

---

## Soal 3 — Secure Storage

- **Alasan token disimpan pada penyimpanan aman platform**:
  - Jika token ditulis langsung di dalam **source code**, siapa pun yang mengakses repository Git atau membongkar paket aplikasi dapat membaca kredensial tersebut secara permanen[cite: 23].
  - Jika token dicetak pada **log**, token berisiko terbaca melalui konsol debugging atau layanan pencatatan error otomatis[cite: 23].
  - Penyimpanan aman platform seperti `flutter_secure_storage` memanfaatkan mekanisme enkripsi tingkat sistem operasi (Android Keystore / iOS Keychain) sehingga token terlindungi dari akses aplikasi lain[cite: 23].
- **Tindakan saat pengguna logout**: Saat pengguna menekan tombol logout, aplikasi wajib segera memanggil fungsi penghapusan token dari secure storage (`await tokenStorage.hapus()`), membersihkan state sesi pengguna di memori aplikasi, dan mengarahkan pengguna kembali ke halaman login agar token lama tidak dapat digunakan lagi pada perangkat tersebut[cite: 23].

---

## Soal 4 — Permission

- **Analisis masalah**: Meminta permission kamera saat aplikasi pertama kali dibuka—padahal fitur foto hanya digunakan pada formulir lampiran bukti kondisi alat—melanggar prinsip **least privilege** (hak akses minimum) dan konteks penggunaan[cite: 23]. Pengguna akan merasa curiga dan cenderung menolak izin karena tidak memahami mengapa aplikasi meminta akses kamera di halaman beranda, yang berakibat fitur kamera terblokir saat benar-benar dibutuhkan[cite: 23].
- **Alur permission yang lebih tepat**:
  1. Jalankan halaman utama dan fitur katalog alat tanpa meminta permission kamera sama sekali[cite: 23].
  2. Minta permission kamera secara *just-in-time* hanya ketika pengguna membuka formulir pengajuan dan menekan tombol **Ambil Kamera** untuk mendokumentasikan kondisi alat[cite: 23].
  3. Apabila pengguna menolak izin tersebut, tangkap pengecualian secara aman, tampilkan penjelasan mengapa foto kondisi alat diperlukan, sediakan opsi alternatif pemilihan berkas dari galeri, serta tombol untuk membuka pengaturan izin ulang[cite: 23].

---

## Soal 5 — Security Checklist

Berikut adalah lima pemeriksaan keamanan beserta bukti verifikasinya pada proyek **LabKit Mobile**[cite: 22, 23]:

| No. | Pemeriksaan Keamanan | Bukti Verifikasi |
|:---:|:---------------------|:-----------------|
| 1 | Input wajib dan format input divalidasi pada form client sebelum request dikirim[cite: 22, 23]. | Berkas `lib/validators/pengajuan_validator.dart` (validator nama, email, alat, tanggal `YYYY-MM-DD`, dan durasi 1–8 jam) serta pengujian form pada `lib/main.dart`[cite: 22, 23]. |
| 2 | Komunikasi data sensitif dan pengiriman token wajib menggunakan protokol terenkripsi HTTPS[cite: 22, 23]. | Fungsi `KeamananService.validasiEndpointHttps` pada `lib/services/keamanan_service.dart` yang memblokir URL non-HTTPS[cite: 22, 23]. |
| 3 | Token sesi tidak di-hardcode pada source code dan tidak pernah dicetak ke konsol log[cite: 22, 23]. | Hasil peninjauan kode pada `lib/services/keamanan_service.dart` dan `lib/main.dart` yang bebas dari kredensial statis maupun perintah `print(token)`[cite: 22, 23]. |
| 4 | Token sesi dihapus sepenuhnya ketika pengguna melakukan logout[cite: 22, 23]. | Pemanggilan `await _tokenStorage.hapus()` pada fungsi `_logoutDanHapusToken()` di `lib/main.dart`[cite: 22, 23]. |
| 5 | Pesan error yang tampil di layar tidak membocorkan stack trace maupun informasi internal server[cite: 22, 23]. | Fungsi `KeamananService.formatPesanErrorAman` pada `lib/services/keamanan_service.dart` yang memetakan kode status HTTP ke pesan aman[cite: 22, 23]. |