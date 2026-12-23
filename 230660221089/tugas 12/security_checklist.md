# Security Checklist — LabKit Mobile (Tugas 12)

- **Nama:** Intan Nurdewi Sekarnasih
- **NIM:** 230660221089
- **Kelas:** SI-VIIB
- **Aplikasi:** LabKit Mobile (Sistem Peminjaman Alat Laboratorium Komputer)

---

| No. | Risiko atau Pemeriksaan | Status | Bukti |
|:---:|:------------------------|:------:|:------|
| 1 | Input wajib divalidasi | Selesai | Validator `value.trim().isEmpty` pada kolom Nama Pemohon, Email, Nama Alat, Durasi, dan Keperluan di `tugas-12/lib/main.dart`. |
| 2 | Format input diperiksa | Selesai | Validator format email (regex dasar), angka bulat positif 1–24 jam untuk durasi, serta batas panjang teks di `tugas-12/lib/main.dart` dan `tugas-12/validasi-input.md`. |
| 3 | HTTPS digunakan untuk data sensitif | Selesai | Seluruh endpoint API pada Tugas 9 (`service-api.dart`) dan Tugas 10 (`integrasi_service.dart`) menggunakan skema `https://jsonplaceholder.typicode.com`. |
| 4 | Token tidak ditulis pada source code | Selesai | Tidak ada token, password, atau API key yang di-*hardcode* di seluruh file `lib/` pada repositori branch `230660221089`. |
| 5 | Token tidak dicetak pada log | Selesai | Tidak ada pemanggilan `print()` atau `debugPrint()` yang memuat header `Authorization`, kredensial, atau data pribadi. |
| 6 | Token dihapus saat logout | Sebagian | Kontrak antarmuka `TokenStorage` (`simpan`, `baca`, `hapus`) terdokumentasi di `tugas-12/README.md`; implementasi penuh menunggu backend autentikasi SI. |
| 7 | Permission sesuai fitur | Selesai | Hanya meminta izin kamera/galeri saat pengguna menekan tombol **Kamera** atau **Galeri** (bukan saat aplikasi dibuka) sesuai prinsip *least privilege* pada `tugas-11/lib/services/foto_service.dart`. |
| 8 | Permission ditolak ditangani | Selesai | `PlatformException` untuk izin ditolak ditangkap di `FotoService` dan menampilkan banner peringatan ramah beserta instruksi Pengaturan di `tugas-11/lib/main.dart`. |
| 9 | Pesan error tidak membocorkan data | Selesai | Seluruh pesan error pada validator (`tugas-12/lib/main.dart`) dan jaringan (`tugas-9/service-api.dart`) menggunakan bahasa ramah pengguna tanpa *stack trace* atau detail internal server. |
| 10 | Dependency dan batasan didokumentasikan | Selesai | Seluruh dependency (`http`, `image_picker`), platform uji, dan batasan API simulasi tercatat di `tugas-12/README.md`. |