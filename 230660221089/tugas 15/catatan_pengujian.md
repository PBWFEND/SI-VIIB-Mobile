# Catatan Pengujian — LabKit Mobile

## 1. Informasi Pengujian

| Bagian | Isi |
|:-------|:----|
| **Nama aplikasi** | LabKit Mobile |
| **Versi atau commit yang diuji** | `1.0.0-rc.1` (branch `230660221089`) |
| **Tanggal pengujian** | 23 Desember 2026 |
| **Target pengujian** | Chrome (Web) & *(isi jika sudah diuji di emulator Android)* |
| **Versi Flutter dan Dart** | *(Isi sesuai output `flutter --version`)* |

---

## 2. Test Case

| ID | Kebutuhan atau Fitur | Prasyarat dan Data Uji | Langkah Pengujian | Hasil yang Diharapkan | Hasil Aktual | Status |
|:---|:---------------------|:-----------------------|:------------------|:----------------------|:-------------|:------:|
| **TC-01** | Form pengajuan valid | Form kosong; nama `Raka Pratama`, email `raka@kampus.ac.id`, alat `Laptop Dell XPS 13`, durasi `2`, keperluan `Praktikum PAB` | Isi seluruh field lalu tekan **Validasi & Kirim**. | Indikator loading muncul sebentar, lalu `SnackBar` konfirmasi tampil. | *(Isi hasil aktual setelah dijalankan)* | Belum diuji |
| **TC-02** | Validasi field wajib kosong | Form kosong | Kosongkan semua field lalu tekan **Validasi & Kirim**. | Pesan validasi tampil pada field wajib dan data tidak dikirim. | *(Isi hasil aktual / output `flutter test`)* | Belum diuji |
| **TC-03** | Validasi format email salah | Form terbuka; email `raka@` | Isi email tidak lengkap lalu tekan **Validasi & Kirim**. | Pesan format email tidak valid tampil. | *(Isi hasil aktual / output `flutter test`)* | Belum diuji |
| **TC-04** | Pencegahan *double submit* | Form valid | Tekan tombol **Validasi & Kirim** dua kali dengan cepat. | Tombol nonaktif sementara sehingga hanya satu proses berjalan. | *(Isi hasil aktual setelah dijalankan)* | Belum diuji |
| **TC-05** | Lampiran foto dibatalkan (`null`) | Halaman lampiran foto terbuka | Tekan **Galeri** lalu tekan **Cancel / Back**. | Tidak muncul error; state foto sebelumnya dipertahankan dan info netral tampil. | *(Isi hasil aktual setelah dijalankan)* | Belum diuji |
| **TC-06** | Permission kamera ditolak | Perangkat/emulator Android | Tekan **Kamera** lalu tolak izin OS. | Banner **Izin Diperlukan** tampil tanpa *crash*. | *(Isi jika sudah diuji di Android)* | Belum diuji |
| **TC-07** | Error koneksi REST API | URL endpoint diubah sementara menjadi tidak valid | Buka halaman API (Tugas 9). | Pesan error aman dan tombol **Coba Lagi** tampil. | *(Isi hasil aktual setelah dijalankan)* | Belum diuji |
| **TC-08** | Responsivitas layar | Web Chrome | Ubah lebar jendela ke `400` px lalu `900` px. | Tidak ada `RenderFlex overflowed`; beralih dari 1 kolom ke 2 kolom. | *(Isi hasil aktual setelah dijalankan)* | Belum diuji |

---

## 3. Bukti Pengujian

| ID Test Case | Nama Berkas Bukti | Informasi yang Dibuktikan |
|:-------------|:------------------|:--------------------------|
| `TC-01` | `bukti-pengujian/01-form-valid.png` | Form valid menampilkan konfirmasi pengiriman. |
| `TC-02`, `TC-03` | `bukti-pengujian/02-flutter-test.txt` | Hasil keluaran `flutter test` untuk widget test validasi. |
| `TC-07` | `bukti-pengujian/03-api-error.png` | Tampilan error ramah pengguna beserta tombol **Coba Lagi**. |
| `TC-08` | `bukti-pengujian/04-responsif.png` | Tampilan layar sempit (`400` px) dan lebar (`900` px) tanpa overflow. |

> Simpan bukti di folder `bukti-pengujian/`. Pastikan tangkapan layar atau log tidak memuat token, kata sandi, atau data pribadi.

---

## 4. Pemeriksaan Project

| Perintah atau Pemeriksaan | Hasil Aktual | Catatan |
|:--------------------------|:-------------|:--------|
| `flutter pub get` | *(Isi hasil aktual)* | Unduh dependency `http`, `image_picker`, `flutter_test`. |
| `flutter analyze` | *(Isi hasil aktual)* | Pastikan 0 error baru. |
| `flutter test` | *(Isi hasil aktual)* | Menjalankan `test/labkit_widget_test.dart`. |
| Menjalankan alur utama | *(Isi hasil aktual)* | `flutter run -d chrome` |

---

## 5. Batasan Pengujian

* Jangan mengisi status **Lulus** sebelum pengujian benar-benar dijalankan. Jika belum dijalankan, biarkan **Belum diuji** dan pindahkan ke `tindak-lanjut.md`.
* Pengujian dialog permission kamera OS (`TC-06`) hanya dapat dilakukan secara penuh pada perangkat fisik atau emulator Android.