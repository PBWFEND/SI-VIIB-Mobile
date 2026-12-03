# Dokumentasi Penggunaan SIPORA

## 1. Ringkasan Aplikasi

| Bagian | Isi |
|:-------|:----|
| Nama aplikasi | SIPORA (Sistem Informasi Pengajuan Surat Observasi dan Riset Akademik) |
| Masalah yang diselesaikan | Membantu proses pengelolaan pengajuan surat observasi dan riset akademik agar data pengajuan dapat ditambahkan, ditampilkan, diubah, dan dihapus melalui aplikasi. |
| Pengguna utama | Mahasiswa yang melakukan pengajuan surat observasi dan riset akademik. |
| Fungsi utama | Menampilkan informasi pada halaman Beranda, mengelola data pengajuan melalui REST API, serta menampilkan halaman Akun. |
| Versi yang didokumentasikan | `1.0.0-rc.1` (sesuaikan kembali dengan versi pada `pubspec.yaml`). |

## 2. Prasyarat

| Kebutuhan | Versi atau ketentuan | Cara memeriksa |
|:----------|:---------------------|:---------------|
| Flutter SDK | Sesuaikan dengan versi yang terpasang pada environment pengujian. | `flutter --version` |
| Dart | Mengikuti versi Dart yang digunakan oleh Flutter SDK. | `dart --version` |
| Android SDK | Dibutuhkan apabila menjalankan aplikasi pada perangkat atau emulator Android. | `flutter doctor` |
| Emulator atau perangkat | Perangkat Android atau emulator yang terdeteksi oleh Flutter. | `flutter devices` |
| Akses API | Membutuhkan koneksi internet dan API key untuk mengakses RESTful API Dev. | Periksa konfigurasi `SIPORA_API_KEY` dan koneksi internet. |
| Akun uji | Tidak memerlukan akun login karena aplikasi tidak menggunakan autentikasi pengguna pada alur yang diuji. | Tidak diperlukan. |

## 3. Cara Menjalankan

Berikut tahapan untuk menyiapkan dan menjalankan project SIPORA.

### A. Mengambil Project

```bash
git clone <url-repository>
cd <folder-repository>
git checkout <nim>
cd <folder-project>
```

Keterangan:
- `<url-repository>` diisi dengan URL repository GitHub yang digunakan.
- `<nim>` diisi dengan nama branch sesuai NIM.
- `<folder-project>` disesuaikan dengan lokasi folder project Flutter SIPORA.

### B. Menginstal Dependency

```bash
flutter pub get
```

**Hasil:** Berhasil. Dependency project berhasil disiapkan. Terdapat informasi mengenai beberapa package yang memiliki versi lebih baru, tetapi tidak kompatibel dengan batasan versi dependency yang digunakan. Informasi tersebut tidak menyebabkan proses pengambilan dependency gagal.

### C. Memeriksa Kode Program

```bash
flutter analyze
```

**Hasil:** Berhasil. Analyzer menampilkan pesan:

```text
No issues found! (ran in 5.4s)
```

### D. Menjalankan Pengujian Otomatis

```bash
flutter test
```

**Hasil:** Berhasil. Seluruh pengujian otomatis yang tersedia berhasil dijalankan dengan hasil:

```text
00:06 +4: All tests passed!
```

### E. Menjalankan Aplikasi pada Browser

```bash
flutter run -d chrome --dart-define=SIPORA_API_KEY=ISI_API_KEY
```

Perintah ini digunakan untuk menjalankan aplikasi melalui Google Chrome. Keberhasilan menjalankan aplikasi perlu disesuaikan dengan hasil pengujian pada environment yang digunakan.

### F. Menjalankan Aplikasi pada Perangkat Android

```bash
flutter run -d <id_perangkat> --dart-define=SIPORA_API_KEY=ISI_API_KEY
```

Ganti `<id_perangkat>` dengan ID perangkat yang ditampilkan melalui perintah:

```bash
flutter devices
```

### G. Membuat Build APK

```bash
flutter build apk --release --dart-define=SIPORA_API_KEY=ISI_API_KEY
```

Apabila proses build berhasil, file APK akan tersimpan pada:

```text
build/app/outputs/flutter-apk/app-release.apk
```

**Catatan:** Perintah menjalankan aplikasi dan build APK di atas merupakan panduan penggunaan. Status keberhasilannya perlu diisi berdasarkan proses yang benar-benar dilakukan. Jangan mencantumkan API key asli pada dokumentasi atau repository.

## 4. Akun dan Data Uji

| Jenis | Nilai | Keterangan |
|:------|:------|:-----------|
| Akun uji | Tidak diperlukan | Aplikasi tidak menggunakan fitur login pada alur penggunaan yang diuji. |
| Kredensial uji | API key RESTful API Dev | Digunakan untuk mengakses layanan API dan diberikan melalui `--dart-define`. Nilai rahasia tidak dicantumkan dalam dokumentasi. |
| Data awal | Data pengajuan contoh (dummy) | Digunakan untuk menguji proses menampilkan, menambahkan, melihat detail, mengubah, dan menghapus data pengajuan. |

Data pengujian menggunakan data contoh agar proses pengelolaan pengajuan dapat diperiksa tanpa menggunakan informasi pribadi atau data pengajuan sebenarnya.

## 5. Alur Penggunaan

| Langkah | Tindakan | Hasil yang terlihat | Tangkapan layar |
|:--------|:---------|:--------------------|:----------------|
| 1 | Membuka aplikasi SIPORA. | Halaman Beranda ditampilkan. | `beranda.jpeg` |
| 2 | Memilih menu Pengajuan. | Daftar data pengajuan berhasil ditampilkan. | `TC-01-daftar-pengajuan.jpeg` |
| 3 | Memilih tombol tambah dan mengisi formulir pengajuan. | Data pengajuan berhasil ditambahkan dan ditampilkan pada daftar. | `TC-02-tambah-pengajuan.jpeg` |
| 4 | Mengosongkan kolom wajib kemudian menekan tombol simpan. | Aplikasi menampilkan pesan validasi pada formulir. | `TC-03-validasi-form.jpeg` |
| 5 | Memilih salah satu data pengajuan. | Informasi detail pengajuan ditampilkan sesuai data yang dipilih. | `TC-04-detail-pengajuan.jpeg` |
| 6 | Memilih fitur edit, mengubah data, kemudian menyimpannya. | Perubahan data berhasil disimpan. | `TC-05-edit-pengajuan.jpeg` |
| 7 | Memilih fitur hapus pada salah satu data pengajuan. | Data berhasil dihapus dari daftar pengajuan. | `TC-06-hapus-pengajuan.jpeg` |
| 8 | Memilih menu Akun. | Halaman Akun ditampilkan. | `akun.jpeg` |

## 6. Konfigurasi

| Konfigurasi | Lokasi | Nilai contoh | Keterangan |
|:------------|:-------|:-------------|:-----------|
| Alamat API | `service-api.dart` | `https://api.restful-api.dev` | Alamat layanan REST API yang digunakan aplikasi. |
| Nama collection/objek | Konfigurasi endpoint pada `PengajuanApiService` | `pengajuan-sipora` | Digunakan untuk pengelolaan data pengajuan. |
| API key | `service-api.dart` | `SIPORA_API_KEY` | Diambil menggunakan `String.fromEnvironment('SIPORA_API_KEY')`. |
| Variabel lain | Parameter saat menjalankan aplikasi | `--dart-define=SIPORA_API_KEY=ISI_API_KEY` | Digunakan untuk memberikan API key tanpa menuliskan nilai rahasia secara langsung pada source code. |
| Permission | Konfigurasi aplikasi sesuai platform | Sesuai kebutuhan platform | Periksa konfigurasi permission apabila terdapat fitur yang membutuhkan akses perangkat. |

Contoh menjalankan aplikasi dengan konfigurasi API key:

```bash
flutter run -d chrome --dart-define=SIPORA_API_KEY=ISI_API_KEY
```

API key harus diisi menggunakan nilai yang valid pada environment masing-masing. Jangan menuliskan nilai API key asli pada dokumentasi, screenshot, atau repository publik.

## 7. Batasan

| Batasan | Penjelasan | Target yang sudah diuji | Target yang belum diuji |
|:--------|:-----------|:------------------------|:------------------------|
| Data statistik Beranda | Informasi statistik masih menggunakan data lokal atau data contoh dan belum sepenuhnya terhubung dengan API. | Halaman Beranda sesuai pengujian yang dilakukan. | Integrasi statistik dengan data API. |
| Unggah dokumen | Fitur pemilihan dokumen baru menyimpan nama file dan belum melakukan unggah berkas secara aktual. | Pemilihan nama file sesuai implementasi. | Proses unggah dan penyimpanan berkas pada server. |
| Layanan backend | Aplikasi menggunakan RESTful API Dev untuk pengelolaan data pengajuan. | Pengujian operasi CRUD pada layanan API yang digunakan. | Penerapan pada backend produksi. |
| Kompatibilitas perangkat | Pengujian perangkat perlu disesuaikan dengan perangkat yang benar-benar digunakan. | Isi berdasarkan perangkat yang telah diuji. | Perangkat atau platform lain yang belum diuji. |

Batasan tersebut dicatat agar kemampuan aplikasi tidak dinyatakan melebihi implementasi dan pengujian yang telah dilakukan.

## 8. Pemecahan Masalah

| Gejala | Kemungkinan penyebab | Tindakan |
|:-------|:---------------------|:---------|
| Dependency tidak berhasil dipasang. | Koneksi internet bermasalah atau terdapat kendala pada dependency. | Periksa koneksi internet, kemudian jalankan kembali `flutter pub get`. |
| Perangkat tidak terdeteksi. | Emulator belum berjalan atau perangkat belum terhubung dengan benar. | Periksa koneksi perangkat dan jalankan `flutter devices`. |
| Data pengajuan tidak muncul. | Koneksi internet bermasalah, API tidak dapat diakses, atau konfigurasi API key tidak sesuai. | Periksa koneksi internet, endpoint API, dan konfigurasi `SIPORA_API_KEY`. |
| Data gagal disimpan atau diperbarui. | Terjadi kendala pada komunikasi dengan REST API atau data yang dikirim tidak sesuai. | Periksa data formulir, konfigurasi API, dan respons layanan API. |
| Aplikasi tidak dapat dijalankan. | Terdapat masalah pada konfigurasi project atau dependency. | Jalankan `flutter doctor`, `flutter pub get`, dan `flutter analyze` untuk membantu menemukan masalah. |

## 9. Versi

| Komponen | Versi |
|:---------|:------|
| Aplikasi | `1.0.0-rc.1` (periksa kembali `pubspec.yaml`) |
| Flutter | [Isi berdasarkan hasil `flutter --version`] |
| Dart | [Isi berdasarkan hasil `dart --version`] |
| Tanggal dokumentasi | 3 Desember 2026 |

## 10. Daftar Periksa Dokumentasi

- [x] Perintah dapat dijalankan dari awal tanpa langkah tersembunyi.
- [x] Nama berkas dan folder disesuaikan dengan struktur repository.
- [x] Data atau akun uji dijelaskan tanpa mengungkap kredensial asli.
- [x] Tangkapan layar sesuai versi aplikasi yang diuji.
- [x] Batasan pengujian ditulis sesuai kondisi implementasi.
- [x] Tidak ada token, kata sandi asli, atau data pribadi.
- [x] Satu orang selain penulis pernah mencoba mengikuti dokumentasi ini.