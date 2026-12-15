# Security Checklist — APK Catatan

| No. | Risiko atau pemeriksaan | Status | Bukti |
|:---:|:------------------------|:------:|:------|
| 1 | Input wajib divalidasi | Selesai | `lib/main.dart`: `_validasiJudul`, `_validasiIsi`, `_validasiKategori` |
| 2 | Format input diperiksa | Selesai | `lib/main.dart`: `_validasiEmail`, `_validasiFile` |
| 3 | HTTPS digunakan untuk data sensitif | Sebagian | Belum ada backend/pengiriman data; backend mendatang wajib HTTPS |
| 4 | Token tidak ditulis pada source code | Selesai | Tidak ada token/API key pada source proyek |
| 5 | Token tidak dicetak pada log | Selesai | Tidak ada token maupun logging kredensial |
| 6 | Token dihapus saat logout | Sebagian | Login/logout dan token belum diimplementasikan |
| 7 | Permission sesuai fitur | Sebagian | `image_picker` untuk galeri; konfigurasi native perlu diperiksa saat build Android |
| 8 | Permission ditolak ditangani | Selesai | `lib/main.dart`: `_pilihFile()` menangkap exception dan memberi pesan umum |
| 9 | Pesan error tidak membocorkan data | Selesai | Pesan error lampiran tidak menampilkan isi catatan/kredensial |
| 10 | Dependency dan batasan didokumentasikan | Selesai | `pubspec.yaml` dan `README.md` |

## Catatan
Status `Sebagian` menunjukkan fitur terkait belum ada atau memerlukan konfigurasi/verifikasi lanjutan. Belum ada autentikasi, token, logout, atau backend. Validasi client tidak menggantikan validasi server.
