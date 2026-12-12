# Security Checklist Project — Generasi Coffee Mobile

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | Gilang Nugraha Priyadi |
| **NPM** | 240160222059 |
| **Kelas** | SI-VIIB |
| **Domain Pilihan** | Usaha Mikro — Generasi Coffee |

---

## Tabel Pemeriksaan Keamanan Praktis (10 Item)

| No. | Risiko atau Pemeriksaan | Status | Bukti Pemeriksaan |
| :---: | :--- | :---: | :--- |
| 1 | Input wajib divalidasi sebelum request dikirim | **Selesai** | Seluruh 5 field pada `lib/main.dart` menggunakan `Form` (`_formKey.currentState?.validate()`) dan menolak input kosong pada `lib/validators/pesanan_validator.dart`. |
| 2 | Format input, panjang teks, dan rentang nilai diperiksa | **Selesai** | `PesananValidator.validasiEmailStruk` memeriksa regex email, `validasiNamaPelanggan` membatasi 3–60 karakter, `validasiJumlahCup` membatasi angka 1–20, dan `validasiTanggalAmbil` membatasi hari ini hingga +7 hari. |
| 3 | HTTPS digunakan untuk endpoint yang membawa data sensitif | **Selesai** | `KeamananSesiService.baseUrlApi` menggunakan `https://` dan divalidasi oleh `apakahEndpointHttps()` sebelum pengiriman pesanan pada `lib/main.dart`. |
| 4 | Token atau kredensial tidak ditulis (*hardcoded*) pada source code | **Selesai** | Pemeriksaan seluruh berkas di folder `lib/` menunjukkan tidak ada API key, password, maupun token statis yang tertanam di dalam kode sumber. |
| 5 | Token tidak dicetak pada log console maupun pesan error UI | **Selesai** | Tidak ada pemanggilan `print()` atau `debugPrint()` yang mencetak token pada `lib/services/keamanan_sesi_service.dart` maupun `lib/main.dart`. |
| 6 | Token dihapus saat pengguna melakukan logout | **Selesai** | Tombol **Logout** pada `AppBar` (`lib/main.dart`) memanggil `KeamananSesiService.logoutDanHapusSesi()` yang menghapus token via `_storage.hapusToken()` dan mengubah status sesi menjadi nonaktif. |
| 7 | Permission diminta sesuai prinsip *least privilege* (hanya saat fitur dipakai) | **Selesai** | Aplikasi tidak meminta izin kamera saat `initState()`; izin kamera hanya diminta secara kontekstual ketika pengguna menekan tombol **Lampirkan Foto Bukti QRIS** (`_mintaIzinKameraKontekstual`). |
| 8 | Kondisi permission ditolak dan pembatalan ditangani tanpa crash | **Selesai** | Implementasi `LampiranBuktiService` (Tugas 11) dan `HalamanPemesananAman` menangani kembalian `null` (batal) serta `PermissionDitolakException` dengan pesan panduan yang jelas. |
| 9 | Pesan error tidak membocorkan detail internal server atau stack trace | **Selesai** | Seluruh pesan error pada `PesananValidator` dan `SnackBar` menggunakan bahasa Indonesia yang ringkas dan informatif tanpa menampilkan stack trace atau struktur database. |
| 10 | Dependency, target pengujian, dan batasan keamanan didokumentasikan | **Selesai** | Tercatat lengkap pada `pubspec.yaml`, `validasi-input.md`, dan `README.md` (termasuk catatan penggunaan `flutter_secure_storage` untuk lingkungan produksi). |