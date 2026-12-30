Dokumentasi Penggunaan — LabKit Mobile

## 1. Ringkasan Aplikasi

| Bagian | Isi |
|:-------|:----|
| **Nama aplikasi** | LabKit Mobile |
| **Masalah yang diselesaikan** | Pencatatan peminjaman alat laboratorium yang masih manual menyulitkan pemantauan status persetujuan dan bukti kondisi fisik alat saat serah terima. |
| **Pengguna utama** | Mahasiswa peminjam dan Laboran pengelola laboratorium komputer. |
| **Fungsi utama** | 1. Menampilkan daftar dan filter status pengajuan (`Menunggu`, `Disetujui`, `Ditolak`)<br>2. Menambahkan pengajuan baru dengan 5 validator input<br>3. Melihat detail pengajuan berbasis `id` unik dan memperbarui status<br>4. Melampirkan foto bukti kondisi fisik alat dari kamera/galeri |
| **Versi yang didokumentasikan** | `1.0.0-rc.1` |

---

## 2. Prasyarat

| Kebutuhan | Versi atau ketentuan | Cara memeriksa |
|:----------|:---------------------|:---------------|
| **Flutter SDK** | `>= 3.0.0` (channel stable) | `flutter --version` |
| **Dart** | `>= 3.0.0 < 4.0.0` | `dart --version` |
| **Android SDK** | Opsional (hanya jika menguji APK di emulator/perangkat Android) | `flutter doctor` |
| **Emulator atau perangkat** | Google Chrome (target utama) atau emulator Android | `flutter devices` |
| **Akses API** | Koneksi internet aktif untuk endpoint simulasi `jsonplaceholder.typicode.com` (pada modul REST API) | Buka URL endpoint di peramban |
| **Akun uji** | Tidak memerlukan akun nyata; sesi autentikasi disimulasikan secara lokal di memori | — |

---

## 3. Cara Menjalankan

Jalankan perintah berikut secara berurutan pada environment bersih:

```bash
git clone [https://github.com/ceciliaerisca/SI-VIIB-Mobile.git](https://github.com/ceciliaerisca/SI-VIIB-Mobile.git)
cd SI-VIIB-Mobile
git checkout 230660221092
cd 230660221092/tugas-14
flutter pub get
flutter analyze
flutter test
flutter run -d chrome