# Security Checklist Project — LabKit Mobile

- **Nama**: Cecilia Erisca
- **NIM**: 230660221092
- **Kelas**: SI-VIIB
- **Aplikasi**: LabKit Mobile (Layanan Peminjaman Alat Laboratorium Komputer)

---

| No. | Risiko atau pemeriksaan | Status | Bukti |
|:---:|:------------------------|:------:|:------|
| 1 | Input wajib divalidasi | Selesai | Implementasi pengecekan `isEmpty` setelah `trim()` pada seluruh field wajib di `lib/validators/pengajuan_validator.dart` dan `lib/main.dart`. |
| 2 | Format input diperiksa | Selesai | Pemeriksaan regex format email, format tanggal `YYYY-MM-DD`, rentang durasi 1–8 jam pada `lib/validators/pengajuan_validator.dart`, serta ukuran file maks 5 MB pada `tugas-11/lib/services/lampiran_foto_service.dart`. |
| 3 | HTTPS digunakan untuk data sensitif | Selesai | Fungsi `KeamananService.validasiEndpointHttps` pada `lib/services/keamanan_service.dart` memverifikasi skema `https://` sebelum pengiriman data dan tampil pada indikator UI `lib/main.dart`. |
| 4 | Token tidak ditulis pada source code | Selesai | Hasil pemeriksaan seluruh kode pada `lib/` menunjukkan tidak ada token statis, password, maupun API key yang ditulis secara hardcode pada source code. |
| 5 | Token tidak dicetak pada log | Selesai | `SimulasiSecureTokenStorage` dan `KeamananService` pada `lib/services/keamanan_service.dart` tidak menggunakan `print()` atau `debugPrint()` untuk menampilkan nilai token sesi. |
| 6 | Token dihapus saat logout | Selesai | Method `hapus()` pada `TokenStorage` (`lib/services/keamanan_service.dart`) dipanggil melalui tombol **Uji Logout (Hapus Token Sesi)** di `lib/main.dart` dan mengubah status sesi menjadi tidak aktif. |
| 7 | Permission sesuai fitur | Selesai | Menerapkan prinsip *least privilege* sesuai dokumentasi `README.md`: akses kamera/galeri hanya diminta saat pengguna menekan tombol lampiran foto, bukan saat aplikasi pertama kali dibuka[cite: 22, 23]. |
| 8 | Permission ditolak ditangani | Selesai | Penangkapan `PlatformException` menjadi `PermissionDitolakException` beserta tampilan kartu panduan izin ulang pada `tugas-11/lib/services/lampiran_foto_service.dart` dan `README.md`[cite: 22, 23]. |
| 9 | Pesan error tidak membocorkan data | Selesai | Fungsi `KeamananService.formatPesanErrorAman` pada `lib/services/keamanan_service.dart` memetakan status HTTP (`401`, `403`, `404`, `500`) menjadi pesan ramah pengguna tanpa menampilkan stack trace atau kredensial[cite: 22, 23]. |
| 10 | Dependency dan batasan didokumentasikan | Selesai | Daftar dependency tercatat pada `pubspec.yaml`, sedangkan batasan keamanan lingkungan web dan rencana implementasi backend production didokumentasikan pada `README.md`[cite: 22, 23]. |