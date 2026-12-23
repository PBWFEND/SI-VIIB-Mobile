# Jawaban Quiz Pertemuan 12 — Validasi dan Keamanan Praktis

- **Nama:** Intan Nurdewi Sekarnasih
- **NIM:** 230660221089
- **Kelas:** SI-VIIB
- **Project:** LabKit Mobile (Sistem Peminjaman Alat Laboratorium Komputer)

---

## Soal 1 — Validasi Client dan Server

**Perbedaan:**
* **Validasi client (Flutter):** Dijalankan di perangkat pengguna (misalnya melalui `Form`, `GlobalKey<FormState>`, dan `validator` pada `TextFormField`) untuk memberikan umpan balik instan dan mencegah request yang jelas salah (seperti kolom kosong, format email salah, atau durasi di luar rentang 1–24 jam).
* **Validasi server (Backend SI):** Dijalankan di sisi server sebelum data diproses atau disimpan ke database. Server memeriksa tipe data, hak akses/otorisasi (misalnya hanya akun laboran yang boleh menyetujui peminjaman), serta aturan bisnis lintas data (misalnya mencegah bentrok jadwal peminjaman alat).

**Mengapa validasi Flutter tidak cukup?**
Karena aplikasi client berada di perangkat pengguna sehingga **dapat dimodifikasi, dilewati, atau dikirim ulang langsung** menggunakan perkakas seperti `curl`/Postman tanpa melalui antarmuka Flutter. Oleh karena itu, validasi server adalah pemeriksaan otoritatif yang wajib ada untuk melindungi aturan bisnis dan integritas database.

---

## Soal 2 — HTTPS dan Token

**Risiko mengirim token melalui `http://api.example.com`:**
Komunikasi HTTP biasa tidak terenkripsi (*plaintext*). Pihak ketiga pada jaringan yang sama (misalnya Wi-Fi publik kampus) dapat melakukan penyadapan (*man-in-the-middle attack*) untuk membaca atau mencuri token akses dan menggunakannya untuk menyamar sebagai pengguna sah (*session hijacking*).

**Perbaikan yang harus dilakukan:**
1. Ganti seluruh endpoint menjadi **`https://`** agar payload dan header `Authorization` terenkripsi oleh TLS.
2. Pastikan sertifikat TLS server valid (tidak menonaktifkan verifikasi sertifikat di kode).
3. Kirim token melalui HTTP header (`Authorization: Bearer <token>`), **bukan** melalui query string URL.
4. Jangan mencetak header `Authorization` atau body sensitif ke log aplikasi.

---

## Soal 3 — Secure Storage

**Mengapa token harus disimpan di penyimpanan aman platform?**
Token merupakan bukti akses aktif akun pengguna. Jika token ditulis di *source code*, siapa pun yang membaca repositori Git dapat menyalahgunakannya. Jika dicetak di log, token berisiko bocor melalui riwayat log perangkat atau tangkapan layar. Sementara itu, penyimpanan biasa seperti `shared_preferences` menyimpan data sebagai teks biasa tanpa enkripsi perangkat keras. Mekanisme aman platform seperti `flutter_secure_storage` (Keystore di Android / Keychain di iOS) melindungi token dengan enkripsi sistem operasi.

**Tindakan saat pengguna logout:**
1. Kirim permintaan ke endpoint logout backend (jika didukung) untuk mencabut (*revoke*) token di sisi server.
2. Hapus token dari *secure storage* (`await storage.delete(...)`).
3. Bersihkan state data pengguna sensitif di memori dan arahkan pengguna kembali ke halaman login/awal.

---

## Soal 4 — Permission

**Analisis masalah:**
Meminta permission kamera saat aplikasi pertama kali dibuka—padahal fitur foto hanya dipakai pada form lampiran tertentu—melanggar prinsip **least privilege** dan menurunkan kepercayaan pengguna. Pengguna cenderung menolak izin karena belum melihat konteks manfaatnya, sehingga saat nanti benar-benar ingin memfoto kondisi alat, izin sudah berstatus ditolak (*denied*).

**Alur permission yang lebih tepat:**
1. Minta permission kamera **hanya saat pengguna menekan tombol Kamera** di form lampiran bukti kondisi alat.
2. Sebelum atau saat meminta, jelaskan alasan singkat mengapa izin tersebut dibutuhkan (mendokumentasikan kondisi fisik alat).
3. Jika izin ditolak, tampilkan pesan edukatif beserta alternatif (misalnya memilih dari galeri atau membuka Pengaturan perangkat) tanpa membuat aplikasi *crash*.

---

## Soal 5 — Security Checklist

Lima pemeriksaan keamanan untuk **LabKit Mobile** beserta buktinya:

| No. | Pemeriksaan Keamanan | Bukti Verifikasi |
|:---:|:---------------------|:-----------------|
| 1 | Input wajib dan format dasar divalidasi di client | Kode 5 validator (`nama`, `email`, `namaAlat`, `durasi`, `keperluan`) pada `tugas-12/lib/main.dart`. |
| 2 | Endpoint data menggunakan HTTPS | URL `https://` pada `tugas-9/service-api.dart` dan `tugas-10/lib/services/integrasi_service.dart`. |
| 3 | Tidak ada token/password/API key di source code | Pemeriksaan kode seluruh folder `lib/` pada branch `230660221089` tanpa secret *hardcoded*. |
| 4 | Permission kamera diminta sesuai fitur (*least privilege*) dan penolakan ditangani | `tugas-11/lib/services/foto_service.dart` hanya memanggil kamera saat tombol ditekan dan menangkap `PlatformException`. |
| 5 | Pesan error tidak membocorkan detail internal/stack trace | Pesan error ramah pengguna pada `tugas-9/halaman-api.dart` dan `tugas-12/lib/main.dart`. |