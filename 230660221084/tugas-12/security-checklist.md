# Security Checklist Project — Tugas 12

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Domain Sistem Informasi** | Usaha Mikro Dimsum Mentai (**Kumo Mentai**) |

---

## Daftar Pemeriksaan Keamanan Praktis (10 Item)

| No. | Risiko atau Pemeriksaan | Status | Bukti Verifikasi |
| :-: | :--- | :---: | :--- |
| 1 | **Input wajib divalidasi** sebelum form dikirim ke server | **Selesai** | `lib/validators/pesanan_validator.dart` (fungsi `validasiNamaPemesan`, `validasiNomorWhatsApp`, `validasiEmail`, `validasiJumlahPorsi`, `validasiTanggalPengantaran`) & pengujian tombol kirim pada `lib/main.dart` menolak field kosong. |
| 2 | **Format, panjang teks, rentang nilai, dan berkas input diperiksa** | **Selesai** | `lib/validators/pesanan_validator.dart` membatasi nama `3–60` karakter, pola nomor WA Indonesia, regex email, rentang porsi `1–50`, tanggal `YYYY-MM-DD` (maks. 14 hari), serta ekstensi gambar `jpg/png/webp` maks. `5 MB`. |
| 3 | **HTTPS digunakan untuk seluruh endpoint data transaksi** | **Selesai** | `lib/services/keamanan_sesi_service.dart` (`endpointPesananProduction = '[https://jsonplaceholder.typicode.com/posts](https://jsonplaceholder.typicode.com/posts)'` dan fungsi pemeriksaan `KebijakanKeamananApi.adalahEndpointHttps()`). |
| 4 | **Token, password, atau kredensial tidak ditulis (hardcoded) pada source code** | **Selesai** | Pemeriksaan seluruh berkas `.dart` dan `.md` pada folder `tugas-12/`; tidak ada API key, password, maupun token nyata yang tertanam di kode sumber. |
| 5 | **Token tidak dicetak pada log konsol (`print`/`debugPrint`) atau pesan error** | **Selesai** | `lib/services/keamanan_sesi_service.dart` (`statusSesiAman()` hanya menampilkan status tanpa nilai token, dan `sanitasiPesanError()` menyensor pola `Bearer`/`token`/`password`). |
| 6 | **Token sesi dihapus saat pengguna melakukan logout** | **Selesai** | `lib/services/keamanan_sesi_service.dart` (`SimulasiSecureTokenStorage.hapus()`) dipanggil oleh tombol **Logout & Hapus Token** di `lib/main.dart`. |
| 7 | **Permission hanya diminta sesuai kebutuhan fitur (prinsip *least privilege*)** | **Selesai** | `lib/main.dart` (`_mintaIzinKameraSaatDibutuhkan`) tidak meminta izin kamera saat aplikasi dibuka, melainkan hanya ketika pengguna menekan tombol fitur kamera; izin lokasi/kontak tidak diminta karena tidak dibutuhkan. |
| 8 | **Kondisi permission ditolak dan pembatalan fitur perangkat ditangani** | **Selesai** | `lib/main.dart` menangani status `_StatusIzinKamera.ditolak` dengan tetap mengizinkan pengguna melanjutkan lewat galeri, serta menangani `XFile? == null` pada Tugas 11 (`lampiran_foto_service.dart`). |
| 9 | **Pesan error tidak membocorkan detail internal server atau stack trace** | **Selesai** | `lib/services/keamanan_sesi_service.dart` (`KebijakanKeamananApi.sanitasiPesanError()`) mengganti stack trace atau informasi teknis panjang menjadi pesan ramah pengguna. |
| 10 | **Penyimpanan aman platform (`flutter_secure_storage`) & validasi sisi server backend** | **Sebagian** | Abstraksi `TokenStorage` sudah disiapkan pada `lib/services/keamanan_sesi_service.dart`, namun saat ini masih menggunakan simulasi memori karena backend masih memakai API publik JSONPlaceholder (rencana integrasi `flutter_secure_storage` dan validasi otoritatif server dicatat pada `README.md`). |