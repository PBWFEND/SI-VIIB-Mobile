# Quiz Pertemuan 12 — Validasi dan Keamanan Praktis

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Mata Kuliah** | Pemrograman Aplikasi Bergerak (Pertemuan 12 — CPMK-4) |
| **Domain Project** | Usaha Mikro Dimsum Mentai (**Kumo Mentai**) |

---

## Soal 1 — Validasi Client dan Server

**Perbedaan Validasi Client dan Validasi Server:**
* **Validasi Client (Mobile/Flutter):** Dilakukan di perangkat pengguna sebelum permintaan jaringan dikirim (misalnya menggunakan `Form` dan `TextFormField` validator). Tujuannya memberikan umpan balik instan kepada pengguna, mencegah kesalahan ketik dasar (kolom kosong, format email/nomor telepon salah), dan menghemat bandwidth dengan menahan request yang jelas tidak valid.
* **Validasi Server (Backend API):** Dilakukan di sisi server setelah request diterima dan sebelum data diproses atau disimpan ke basis data. Validasi server bersifat **otoritatif** karena memeriksa keabsahan hak akses pengguna, konsistensi relasi data, ketersediaan stok, serta sanitasi serangan seperti SQL Injection atau XSS.

**Mengapa Validasi pada Form Flutter Tidak Cukup untuk Melindungi Aturan Bisnis:**
Kode aplikasi client berjalan di perangkat yang sepenuhnya berada di bawah kendali pengguna atau pihak luar. Penyerang dapat melewati form Flutter dengan membongkar aplikasi (*reverse engineering*), memodifikasi memori client, atau mengirim request HTTP langsung ke endpoint API menggunakan alat seperti Postman atau `curl` dengan nilai yang dimanipulasi (misalnya mengubah jumlah porsi menjadi negatif atau memanipulasi harga total). Oleh karena itu, server wajib selalu memvalidasi ulang seluruh aturan bisnis dan menghitung ulang nilai transaksi secara mandiri.

---

## Soal 2 — HTTPS dan Token

**Risiko yang Terjadi Jika Token Dikirim Melalui `[http://api.example.com](http://api.example.com)`:**
1. **Penyadap Lalu Lintas Jaringan (*Packet Sniffing / Man-in-the-Middle*):** Protokol `http://` mengirimkan seluruh header dan isi request dalam bentuk teks terang (*plaintext*) tanpa enkripsi. Siapa pun yang berada di jaringan publik yang sama (seperti Wi-Fi kafe atau hotspot terbuka) dapat membaca header `Authorization` dan menyalin nilai token pengguna.
2. **Pembajakan Sesi (*Session Hijacking / Replay Attack*):** Setelah token berhasil disadap, pihak tidak berwenang dapat menggunakan token tersebut untuk mengirim request atas nama pengguna sah, mengakses data pribadi, atau membuat transaksi palsu hingga masa berlaku token berakhir.
3. **Manipulasi Isi Request (*Tampering*):** Tanpa perlindungan integritas TLS pada HTTPS, pihak ketiga di tengah jalur jaringan dapat mengubah payload transaksi yang sedang dikirim menuju server.

**Perbaikan yang Harus Dilakukan:**
1. **Migrasi ke `https://` dengan Sertifikat TLS Valid:** Mengubah seluruh URL endpoint menjadi `https://` agar komunikasi antara aplikasi Flutter dan server terenkripsi secara menyeluruh (*end-to-end transport encryption*), serta tidak menonaktifkan validasi sertifikat SSL/TLS di kode client.
2. **Mengirim Token Melalui Header `Authorization`:** Menyertakan token pada header HTTP (`Authorization: Bearer <token>`) dan tidak pernah meletakkannya di parameter URL (*query string*) agar tidak tercatat di riwayat URL atau log server web.
3. **Rotasi dan Pencabutan Token Lama:** Mencabut (*revoke*) token yang sempat dikirim melalui jalur HTTP tidak aman dan mewajibkan pengguna login ulang melalui HTTPS untuk memperoleh token baru.

---

## Soal 3 — Secure Storage

**Mengapa Token Sebaiknya Disimpan Menggunakan Penyimpanan Aman Platform, Bukan pada Source Code atau Log:**
* **Tidak di Source Code:** Source code sering disimpan pada repositori Git (seperti GitHub) dan dapat dikompilasi ulang dari berkas APK/IPA. Jika token atau kredensial ditulis di dalam kode sumber, siapa pun yang memiliki akses ke repositori atau membongkar paket aplikasi dapat mengekstrak kredensial tersebut secara permanen.
* **Tidak di Log Konsol:** Log sistem (`print`, `debugPrint`, atau crash logger) dapat dibaca melalui alat debugging perangkat atau terkirim ke layanan pemantauan error pihak ketiga, sehingga mencetak token ke log membuka celah kebocoran akses akun.
* **Keunggulan Secure Storage Platform:** Penyimpanan aman seperti `flutter_secure_storage` memanfaatkan mekanisme enkripsi tingkat perangkat keras/sistem operasi (**Android Keystore** pada Android dan **iOS Keychain** pada iOS) sehingga nilai token dienkripsi dan terisolasi dari aplikasi lain maupun akses file biasa.

**Tindakan yang Wajib Dilakukan Saat Pengguna Logout:**
1. **Menghapus Token dari Secure Storage:** Memanggil fungsi penghapusan (misalnya `await storage.delete(...)` atau `tokenStorage.hapus()`) agar token tidak lagi tersimpan di perangkat.
2. **Membersihkan State Sesi di Memori Aplikasi:** Menghapus variabel token atau profil pengguna yang aktif di memori RAM dan mengarahkan pengguna kembali ke halaman login.
3. **Memberitahu Server untuk Mencabut Token (*Token Revocation*):** Jika backend mendukung mekanisme daftar hitam (*blacklist*) atau *refresh token*, aplikasi mengirim permintaan logout ke server agar token lama tidak dapat dipakai lagi meskipun sempat disalin sebelumnya.

---

## Soal 4 — Permission

**Analisis Masalah Meminta Permission Kamera Saat Aplikasi Pertama Kali Dibuka:**
1. **Melanggar Prinsip *Least Privilege* dan Konteks Penggunaan:** Pengguna baru saja membuka aplikasi dan belum melihat manfaat fitur foto, sehingga permintaan izin kamera secara tiba-tiba terasa mencurigakan dan mengganggu pengalaman pengguna.
2. **Tingginya Risiko Penolakan Permanen (*Permanently Denied*):** Karena tidak memahami alasan permintaan izin tersebut, pengguna cenderung menekan tombol *Tolak / Deny*. Pada Android dan iOS, penolakan berulang membuat sistem operasi memblokir dialog izin otomatis di masa mendatang, sehingga fitur kamera justru gagal digunakan ketika pengguna benar-benar membutuhkannya di dalam form.

**Usulan Alur Permission yang Lebih Tepat (*Just-in-Time Permission*):**
1. **Tunda Permintaan Hingga Fitur Dipicu:** Jangan meminta izin apa pun di halaman utama atau `initState()` awal aplikasi.
2. **Berikan Penjelasan Kontekstual Sebelum Meminta Izin:** Ketika pengguna membuka form konfirmasi pesanan dan menekan tombol **Ambil Foto Bukti Pembayaran**, tampilkan penjelasan singkat mengenai tujuan penggunaan kamera (hanya untuk memotret bukti transfer atau patokan lokasi antar).
3. **Tangani Penolakan Secara Anggun (*Graceful Fallback*):** Jika pengguna menolak izin kamera, tangkap status penolakan tanpa membuat aplikasi *crash*, tampilkan panduan cara mengaktifkan izin di menu Pengaturan perangkat, dan sediakan jalur alternatif agar pengguna tetap dapat memilih gambar dari galeri.

---

## Soal 5 — Security Checklist

Berikut adalah lima pemeriksaan keamanan praktis untuk project aplikasi mobile beserta bukti verifikasi nyata yang dapat diperiksa:

| No. | Pemeriksaan Keamanan | Bukti yang Dapat Digunakan |
| :-: | :--- | :--- |
| 1 | **Validasi Input Berlapis pada Form Client** (menolak input kosong, format tidak sesuai, dan nilai di luar batas wajar sebelum request dikirim) | Berkas kode `lib/validators/pesanan_validator.dart` yang diuji langsung pada form `lib/main.dart` dengan skenario input kosong, format email/nomor salah, dan ukuran file melebihi batas maksimal 5 MB. |
| 2 | **Penggunaan Protokol Terenkripsi HTTPS untuk Komunikasi API** | Berkas layanan jaringan (`lib/services/keamanan_sesi_service.dart` dan `integrasi_service.dart`) yang seluruh URL endpoint-nya menggunakan skema `https://` serta lolos fungsi pengecekan `adalahEndpointHttps()`. |
| 3 | **Bebas Kredensial, Password, dan Token Tertanam (*Hardcoded*) pada Source Code** | Hasil pemeriksaan seluruh berkas pada repositori GitHub (`git grep` / tinjauan manual kode `.dart` dan `.md`) yang membuktikan tidak ada token, API key rahasia, maupun kata sandi nyata yang tersimpan. |
| 4 | **Pengelolaan Siklus Hidup Token Sesi & Penghapusan Saat Logout** | Implementasi abstraksi `TokenStorage` (`hapus()` saat tombol **Logout & Hapus Token** ditekan pada `lib/main.dart`) dan verifikasi bahwa tidak ada pernyataan `print()` yang mencetak nilai token ke konsol. |
| 5 | **Penerapan Prinsip *Least Privilege* dan Penanganan Penolakan Permission** | Implementasi alur permintaan izin kamera hanya saat tombol fitur ditekan (`_mintaIzinKameraSaatDibutuhkan` pada `lib/main.dart`) beserta skenario pengujian saat izin ditolak pada `skenario-pengujian.md`. |