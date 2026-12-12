# Quiz Pertemuan 12 — Validasi dan Keamanan Praktis

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | Gilang Nugraha Priyadi |
| **NPM** | 240160222059 |
| **Kelas** | SI-VIIB |
| **Mata Kuliah** | Pemrograman Aplikasi Bergerak |
| **Pertemuan** | 12 (CPMK-4) |

---

## Soal 1 — Validasi Client dan Server

**Perbedaan Validasi Client dan Server:**
* **Validasi Client (Mobile/Flutter):** Pemeriksaan yang dijalankan langsung pada perangkat pengguna (misalnya melalui `Form` dan `validator` pada `TextFormField`) sebelum request dikirim ke jaringan. Tujuannya adalah memberikan umpan balik instan kepada pengguna, mencegah salah ketik, dan menghemat bandwidth jaringan dari pengiriman data yang jelas tidak valid.
* **Validasi Server (Backend API):** Pemeriksaan otoritatif yang dijalankan di server sebelum data diproses atau disimpan ke basis data. Tujuannya adalah menegakkan aturan bisnis, memverifikasi hak akses pengguna, memastikan integritas relasi data, serta mencegah serangan injeksi.

**Mengapa Validasi pada Form Flutter Tidak Cukup untuk Melindungi Aturan Bisnis:**
Aplikasi mobile berjalan di perangkat yang sepenuhnya berada di bawah kendali pengguna akhir. Pihak yang berniat jahat dapat melewati (*bypass*) antarmuka aplikasi Flutter dengan mengirimkan HTTP request secara langsung ke endpoint API menggunakan perkakas seperti cURL, Postman, atau skrip otomatis dengan payload yang telah dimodifikasi (misalnya mengubah jumlah pesanan menjadi `-5` atau memanipulasi harga). Oleh karena itu, validasi server mutlak diperlukan sebagai benteng pertahanan utama aturan bisnis.

---

## Soal 2 — HTTPS dan Token

**Risiko yang Mungkin Terjadi pada Endpoint `http://api.example.com`:**
Protokol HTTP biasa mengirimkan seluruh paket data—termasuk header `Authorization` yang berisi token akses maupun payload data pengguna—dalam bentuk **teks polos (*plaintext*) tanpa enkripsi**. Pihak ketiga yang berada pada jaringan yang sama (misalnya Wi-Fi publik di kedai kopi atau kampus) dapat melakukan penyadapan lalu lintas jaringan (*Man-in-the-Middle Attack / Packet Sniffing*), mencuri token tersebut, dan membajak akun pengguna (*session hijacking*) untuk mengakses atau memanipulasi data di server.

**Perbaikan yang Harus Dilakukan:**
1. **Wajib Menggunakan HTTPS (`https://api.example.com`):** Mengaktifkan enkripsi TLS (*Transport Layer Security*) pada server dan memperbarui seluruh konfigurasi `baseUrl` di aplikasi client agar menggunakan skema `https://` sehingga data terenkripsi selama transit.
2. **Menempatkan Token pada Header `Authorization`:** Mengirim token melalui header HTTP (`Authorization: Bearer <token>`) di atas koneksi HTTPS, bukan melalui parameter URL (*query string*) yang mudah tercatat di riwayat peramban dan log server.
3. **Menolak Koneksi Tidak Aman & Validasi Sertifikat:** Memastikan aplikasi tidak menonaktifkan pemeriksaan validitas sertifikat SSL/TLS dan memblokir permintaan jika skema bukan `https`.

---

## Soal 3 — Secure Storage

**Mengapa Token Sebaiknya Disimpan Menggunakan Penyimpanan Aman Platform (Bukan Source Code atau Log):**
* **Bahaya Source Code:** Berkas aplikasi (APK/IPA/Web bundle) dapat didekompilasi atau diinspeksi oleh siapa saja, dan kode yang di-push ke repository Git akan menyimpan riwayat teks selamanya, sehingga token yang tertulis di kode sumber mudah bocor.
* **Bahaya Log (`print`/`debugPrint`):** Log sistem perangkat dapat dibaca oleh aplikasi lain yang memiliki akses diagnostik atau terbaca saat perangkat terhubung ke komputer pengembang.
* **Keunggulan Secure Storage (`flutter_secure_storage`):** Penyimpanan aman platform mengenkripsi token menggunakan kunci kriptografi tingkat perangkat keras (**Android Keystore** pada Android dan **Keychain** pada iOS) serta mengisolasi aksesnya hanya untuk aplikasi tersebut.

**Tindakan Saat Pengguna Logout:**
Ketika pengguna menekan tombol **Logout**, aplikasi wajib:
1. Menghapus token akses dan token penyegar (*refresh token*) dari penyimpanan aman perangkat secara eksplisit (`await storage.delete(...)` / `hapusToken()`).
2. Mengirim permintaan ke endpoint logout backend (jika tersedia) agar token tersebut dicabut (*revoked*) di sisi server.
3. Membersihkan state data sensitif pengguna di memori dan mengarahkan antarmuka kembali ke halaman login.

---

## Soal 4 — Permission

**Analisis Masalah (Meminta Permission Kamera Saat Aplikasi Pertama Kali Dibuka):**
Meminta izin kamera di awal pembukaan aplikasi tanpa konteks fitur melanggar prinsip **Least Privilege** dan pedoman pengalaman pengguna (*UX*) platform mobile modern. Pengguna akan merasa curiga karena aplikasi kedai kopi atau layanan kampus langsung meminta akses kamera sebelum pengguna melihat fungsi utamanya. Akibatnya, pengguna cenderung langsung menekan **Tolak (*Deny*)** atau **Jangan Tanya Lagi (*Don't Ask Again*)**, sehingga saat pengguna benar-benar membutuhkan kamera di form tertentu, fitur tersebut sudah terblokir oleh sistem operasi.

**Alur Permission yang Lebih Tepat:**
1. **Tunda Permintaan (*Just-in-Time Permission*):** Jangan meminta izin kamera pada `main()` atau halaman beranda awal; biarkan pengguna menjelajahi katalog dan layanan utama tanpa hambatan izin.
2. **Penjelasan Kontekstual Sebelum Dialog Sistem:** Minta izin kamera hanya ketika pengguna menekan tombol spesifik pada form (misalnya tombol **"Ambil Foto Bukti Pembayaran"**), disertai penjelasan singkat mengenai manfaatnya.
3. **Penanganan Penolakan secara Anggun (*Graceful Degradation*):** Jika pengguna menolak izin kamera, aplikasi tidak boleh *crash*; tampilkan pesan alasan kebutuhan izin, berikan tombol pintasan menuju pengaturan aplikasi jika ditolak permanen, dan sediakan jalur alternatif (misalnya memilih file gambar dari galeri).

---

## Soal 5 — Security Checklist

Berikut lima pemeriksaan keamanan utama untuk project mobile beserta bukti verifikasinya:

| No. | Pemeriksaan Keamanan | Bukti Pemeriksaan yang Dapat Diverifikasi |
| :---: | :--- | :--- |
| 1 | **Validasi dan sanitasi seluruh input wajib serta format data pada form** | Kode `PesananValidator` (`lib/validators/pesanan_validator.dart`) yang dipanggil oleh `FormState.validate()` beserta tangkapan layar pesan error saat input kosong atau salah format dikirimkan. |
| 2 | **Penggunaan protokol HTTPS untuk seluruh endpoint yang mengirim data pengguna/sesi** | Pemeriksaan kode pada `KeamananSesiService.baseUrlApi` (`https://...`) dan fungsi pengecekan `apakahEndpointHttps()` di `lib/services/keamanan_sesi_service.dart`. |
| 3 | **Tidak ada token, password, atau API key rahasia yang ditulis pada source code maupun log** | Hasil pencarian (*search*) seluruh direktori `lib/` dan `pubspec.yaml` yang membuktikan nihilnya kredensial *hardcoded* maupun `print(token)`. |
| 4 | **Penghapusan token sesi secara tuntas saat pengguna melakukan logout** | Pengujian fungsi `logoutDanHapusSesi()` di `lib/main.dart` yang menghapus nilai token pada storage dan mengubah indikator status sesi menjadi nonaktif saat tombol **Logout** diklik. |
| 5 | **Penerapan prinsip *least privilege* dan penanganan kondisi permission ditolak** | Alur tombol kontekstual pada `lib/main.dart` (izin hanya diminta saat fitur dipakai) serta skenario pengujian `PermissionDitolakException` pada `skenario-pengujian.md`. |