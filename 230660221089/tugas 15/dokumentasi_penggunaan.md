# Dokumentasi Penggunaan — LabKit Mobile

## 1. Ringkasan Aplikasi

| Bagian | Isi |
|:-------|:----|
| **Nama aplikasi** | LabKit Mobile |
| **Masalah yang diselesaikan** | Pencatatan peminjaman alat laboratorium komputer secara manual rawan kehilangan riwayat, sulit dipantau statusnya, dan minim bukti kondisi fisik alat. |
| **Pengguna utama** | Mahasiswa praktikan (mengajukan & melampirkan foto bukti alat) dan Laboran (meninjau & memperbarui status pengajuan). |
| **Fungsi utama** | Daftar & filter status pengajuan, detail pengajuan, form pengajuan tervalidasi, lampiran foto kamera/galeri, serta integrasi data REST API. |
| **Versi yang didokumentasikan** | `1.0.0-rc.1` |

---

## 2. Prasyarat

| Kebutuhan | Versi atau Ketentuan | Cara Memeriksa |
|:----------|:---------------------|:---------------|
| **Flutter SDK** | `>=3.0.0` (channel stable) | `flutter --version` |
| **Dart SDK** | `>=3.0.0 <4.0.0` | `dart --version` |
| **Android SDK** | Opsional (diperlukan untuk uji kamera & APK) | `flutter doctor` |
| **Emulator atau perangkat** | Browser Chrome (web) / Emulator Android | `flutter devices` |
| **Akses API** | Koneksi internet ke `https://jsonplaceholder.typicode.com` (API simulasi) | Buka URL pada browser |
| **Akun uji** | Tidak diperlukan (endpoint simulasi publik tanpa autentikasi) | — |

---

## 3. Cara Menjalankan

Jalankan perintah berikut pada terminal:

```bash
git clone https://github.com/PBWFEND/SI-VIIB-Mobile.git
cd SI-VIIB-Mobile
git checkout 230660221089
cd <folder-project-flutter>
flutter pub get
flutter analyze
flutter test
flutter run -d chrome
```

Untuk target Android (jika Android SDK & emulator sudah siap):

```bash
flutter run -d <id_perangkat>
flutter build apk --release
```

> **Catatan:** Pastikan `flutter analyze` tidak menghasilkan error baru sebelum menjalankan aplikasi. Jika menjalankan berkas dari folder `tugas-11` hingga `tugas-14`, salin `lib/` dan `pubspec.yaml` terkait ke direktori root proyek Flutter Anda.

---

## 4. Akun dan Data Uji

| Jenis | Nilai | Keterangan |
|:------|:------|:-----------|
| **Akun uji** | Tidak diperlukan | Aplikasi belum menggunakan login backend resmi. |
| **Kredensial uji** | Tidak ada | Tidak ada token atau kata sandi di repository. |
| **Data awal** | Data simulasi lokal / `jsonplaceholder.typicode.com` | Muat ulang aplikasi atau tekan tombol **Coba Lagi** untuk mengambil ulang data dari API simulasi. |

---

## 5. Alur Penggunaan

| Langkah | Tindakan | Hasil yang Terlihat | Tangkapan Layar |
|:--------|:---------|:--------------------|:----------------|
| 1 | Buka aplikasi LabKit Mobile | Halaman daftar/utama tampil dengan tema Material 3 (teal) tanpa error. | `bukti-pengujian/01-halaman-utama.png` |
| 2 | Pilih salah satu item dari daftar | Halaman detail menampilkan informasi pengajuan sesuai `id` unik item tersebut. | `bukti-pengujian/02-detail-pengajuan.png` |
| 3 | Buka form pengajuan, coba kirim dalam keadaan kosong | Pesan validasi tampil pada setiap field wajib dan data tidak dikirim. | `bukti-pengujian/03-validasi-gagal.png` |
| 4 | Isi form dengan data valid (dan lampirkan foto bila perlu) lalu kirim | Indikator loading muncul sebentar, lalu konfirmasi berhasil tampil dan daftar diperbarui. | `bukti-pengujian/04-pengajuan-berhasil.png` |
| 5 | Ubah ukuran jendela (400 px ke 900 px) | Tata letak menyesuaikan dari satu kolom vertikal menjadi dua kolom tanpa `RenderFlex overflowed`. | `bukti-pengujian/05-responsif.png` |

---

## 6. Konfigurasi

| Konfigurasi | Lokasi | Nilai Contoh | Keterangan |
|:------------|:-------|:-------------|:-----------|
| **Alamat API** | `lib/services/` (`service-api.dart` / `integrasi_service.dart`) | `https://jsonplaceholder.typicode.com` | Endpoint publik simulasi berbasis HTTPS. |
| **Permission Kamera & Galeri** | `android/app/src/main/AndroidManifest.xml` & `ios/Runner/Info.plist` | `android.permission.CAMERA` | Diminta *on-demand* saat tombol Kamera/Galeri ditekan. |
| **Batas Ukuran Foto** | `lib/services/foto_service.dart` | `5 MB` (`5 * 1024 * 1024` bytes) | Mencegah pengunggahan file gambar yang terlalu besar. |

---

## 7. Batasan

| Batasan | Penjelasan | Target yang Sudah Diuji | Target yang Belum Diuji |
|:--------|:-----------|:------------------------|:------------------------|
| **API Simulasi** | Backend resmi Sistem Informasi belum tersedia; data memakai `jsonplaceholder.typicode.com` sehingga POST tidak tersimpan permanen di server. | Web (Chrome) | Backend produksi SI |
| **Kamera Langsung** | Target web hanya mendukung pemilihan file gambar/galeri; pengujian dialog permission kamera OS membutuhkan Android. | Web (Chrome) — galeri & validasi | Perangkat fisik Android *(isi sesuai kondisi nyata)* |
| **Autentikasi Token** | Kontrak `TokenStorage` sudah dirancang, tetapi login/logout nyata belum diaktifkan. | — | Implementasi `flutter_secure_storage` dengan server asli |

---

## 8. Pemecahan Masalah

| Gejala | Kemungkinan Penyebab | Tindakan |
|:-------|:---------------------|:---------|
| Error `Target of URI doesn't exist` saat `flutter test` | Path import di file test belum sesuai nama package proyek | Sesuaikan baris `import` di `test/labkit_widget_test.dart` ke `package:<nama_project>/main.dart`. |
| Muncul pesan error koneksi / `timeout` | Tidak ada koneksi internet atau URL API salah | Periksa koneksi internet, pastikan URL diawali `https://`, lalu tekan tombol **Coba Lagi**. |
| Banner **Izin Diperlukan** saat menekan tombol Kamera | Permission kamera ditolak pada perangkat/browser | Aktifkan izin kamera pada pengaturan browser/OS atau gunakan tombol **Galeri** sebagai alternatif. |
| `RenderFlex overflowed` pada layar sempit | Widget `Row` atau teks tidak dibungkus `Expanded` / `Flexible` | Pastikan layar diuji pada lebar 400 px dan gunakan `LayoutBuilder` (breakpoint 720 px). |

---

## 9. Versi

| Komponen | Versi |
|:---------|:------|
| **Aplikasi** | `1.0.0-rc.1` |
| **Flutter** | *(Isi sesuai output `flutter --version`)* |
| **Dart** | *(Isi sesuai output `dart --version`)* |
| **Tanggal dokumentasi** | 23 Desember 2026 |

---

## 10. Daftar Periksa Dokumentasi

- [ ] Perintah dapat dijalankan dari awal tanpa langkah tersembunyi.
- [ ] Nama berkas dan folder sesuai repository.
- [ ] Data atau akun uji dijelaskan tanpa mengungkap kredensial asli.
- [ ] Tangkapan layar di `bukti-pengujian/` sesuai versi aplikasi yang diuji.
- [ ] Batasan pengujian ditulis apa adanya.
- [ ] Tidak ada token, kata sandi asli, atau data pribadi.
- [ ] Satu orang selain penulis pernah mencoba mengikuti dokumentasi ini.