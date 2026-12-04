# Dokumentasi Penggunaan Aplikasi FasKampus

## 1. Ringkasan Aplikasi

| Keterangan | Informasi |
|:---|:---|
| Nama Aplikasi | FasKampus |
| Masalah yang Diselesaikan | Proses pengajuan peminjaman fasilitas kampus yang masih dapat dilakukan secara manual |
| Pengguna Utama | Mahasiswa dan organisasi kemahasiswaan seperti BEM, HIMA, dan UKM |
| Fungsi Utama | Melihat fasilitas kampus, mengajukan peminjaman fasilitas, dan melihat informasi pengajuan |
| Versi yang Didokumentasikan | 1.0.0 |
| Framework | Flutter |
| Bahasa Pemrograman | Dart |

FasKampus merupakan aplikasi mobile yang dibuat untuk membantu pengguna dalam mengajukan peminjaman fasilitas kampus. Aplikasi ini menyediakan informasi fasilitas dan proses pengajuan yang terhubung dengan layanan REST API.

Dengan adanya aplikasi ini, proses pengajuan diharapkan menjadi lebih mudah, terstruktur, dan dapat dipantau melalui aplikasi.

## 2. Prasyarat

Sebelum menjalankan aplikasi FasKampus, terdapat beberapa perangkat lunak dan kebutuhan yang perlu disiapkan.

| Kebutuhan | Versi atau Kondisi | Cara Memeriksa |
|:---|:---|:---|
| Flutter SDK | Sesuaikan dengan versi yang terpasang | `flutter --version` |
| Dart SDK | Mengikuti versi Dart dari Flutter SDK | `dart --version` |
| Android SDK | Terpasang melalui Android Studio atau SDK Command-line Tools | `flutter doctor` |
| Android Emulator | Emulator Android yang sudah dikonfigurasi, jika menggunakan emulator | `flutter emulators` |
| Perangkat Android | Perangkat dengan USB debugging aktif, jika menggunakan HP langsung | `flutter devices` |
| Koneksi Internet | Dibutuhkan untuk mengakses REST API | Memeriksa koneksi internet |
| Visual Studio Code | Digunakan untuk membuka dan mengelola project | Membuka aplikasi VS Code |

Untuk memastikan lingkungan pengembangan sudah siap, jalankan perintah berikut melalui terminal:

```bash
flutter --version
dart --version
flutter doctor
flutter devices
```

Jika menggunakan perangkat Android, pastikan perangkat sudah terdeteksi oleh Flutter sebelum menjalankan aplikasi.

## 3. Cara Menjalankan Aplikasi

### A. Persiapan Project

Pastikan project FasKampus sudah tersedia di komputer dan buka folder project melalui Visual Studio Code.

Buka terminal pada folder utama project yang memiliki file `pubspec.yaml`.

Jika repository project sudah tersedia secara terpisah, gunakan folder project tersebut. Jika mengambil project melalui repository kelas, sesuaikan lokasi folder dengan struktur repository yang digunakan.

### B. Mengunduh Dependencies

Jalankan perintah berikut:

```bash
flutter pub get
```

Perintah ini digunakan untuk mengunduh seluruh package yang dibutuhkan oleh aplikasi berdasarkan konfigurasi `pubspec.yaml`.

### C. Memeriksa Project

Jalankan:

```bash
flutter analyze
```

Perintah ini digunakan untuk memeriksa kode Dart dan menemukan kesalahan atau peringatan analisis.

Jika project memiliki file pengujian, pengujian dapat dijalankan menggunakan:

```bash
flutter test
```

Catat hasil sebenarnya dari setiap perintah saat melakukan pemeriksaan project.

### D. Menjalankan Aplikasi

Untuk menjalankan aplikasi melalui browser Chrome:

```bash
flutter run -d chrome
```

Untuk menjalankan aplikasi melalui emulator atau perangkat Android:

```bash
flutter devices
```

Setelah mengetahui ID perangkat, jalankan:

```bash
flutter run -d <id_perangkat>
```

Ganti `<id_perangkat>` dengan ID perangkat yang muncul dari perintah `flutter devices`.

### E. Membuat APK

Untuk membuat aplikasi dalam bentuk APK release, jalankan:

```bash
flutter build apk --release
```

Jika project menggunakan konfigurasi API Key melalui `RESTFUL_API_KEY`, masukkan konfigurasi yang sesuai tanpa menuliskan nilai rahasia ke repository.

Contoh penggunaan konfigurasi saat proses build:

```bash
flutter build apk --release --dart-define=RESTFUL_API_KEY="API_KEY_BARU"
```

Ganti `API_KEY_BARU` dengan API Key yang valid melalui lingkungan lokal. Jangan memasukkan API Key asli ke dalam dokumentasi atau commit GitHub.

Jika proses build berhasil, file APK biasanya tersedia pada:

```text
build/app/outputs/flutter-apk/app-release.apk
```

## 4. Akun dan Data Uji

FasKampus menggunakan data pengajuan sebagai bahan pengujian fungsi aplikasi.

| Jenis Data | Keterangan |
|:---|:---|
| Akun Pengguna | Tidak dicantumkan apabila aplikasi tidak menyediakan fitur autentikasi |
| Data Fasilitas | Contoh fasilitas seperti aula kampus, ruang kelas, dan laboratorium |
| Data Pengajuan | Data peminjaman fasilitas yang dimasukkan melalui formulir |
| Tanggal Pengajuan | Menggunakan tanggal pengujian atau tanggal yang sesuai dengan kebutuhan |
| Waktu Penggunaan | Menggunakan waktu mulai dan selesai sesuai data pengujian |
| Status Pengajuan | Menunggu, disetujui, atau ditolak sesuai data yang digunakan aplikasi |
| Data API | Menggunakan layanan REST API yang telah dikonfigurasi |

Data pengujian sebaiknya menggunakan informasi contoh dan tidak menggunakan data pribadi atau kredensial asli.

## 5. Alur Penggunaan Aplikasi

Berikut langkah-langkah penggunaan aplikasi FasKampus.

| No. | Langkah | Tindakan Pengguna | Hasil yang Diharapkan |
|:---|:---|:---|:---|
| 1 | Membuka aplikasi | Menjalankan FasKampus | Halaman utama aplikasi ditampilkan |
| 2 | Melihat fasilitas | Membuka bagian daftar fasilitas | Informasi fasilitas kampus ditampilkan |
| 3 | Mengisi pengajuan | Memilih fasilitas dan mengisi formulir | Data pengajuan dapat dimasukkan |
| 4 | Mengirim pengajuan | Menekan tombol pengajuan setelah mengisi data | Aplikasi memproses dan mengirim data |
| 5 | Melihat daftar pengajuan | Membuka halaman daftar pengajuan | Data pengajuan ditampilkan jika berhasil dimuat |
| 6 | Memeriksa status | Melihat informasi status pengajuan | Status pengajuan ditampilkan sesuai data yang tersedia |

### Bukti Tampilan Aplikasi

Screenshot penggunaan aplikasi disimpan pada folder `bukti-pengujian/` dengan nama berikut:

| Nama Screenshot | Keterangan |
|:---|:---|
| `01-halaman-utama.jpeg` | Tampilan halaman utama FasKampus |
| `02-form-pengajuan.jpeg` | Tampilan formulir peminjaman fasilitas |
| `03-daftar-pengajuan.jpeg` | Tampilan daftar pengajuan |
| `04-status-pengajuan.jpeg` | Tampilan status pengajuan |
| `05-error-api.jpeg` | Tampilan pesan kesalahan ketika permintaan API gagal |

Screenshot tersebut digunakan sebagai bukti tampilan aplikasi yang benar-benar dijalankan dan diperiksa.

## 6. Konfigurasi Aplikasi

FasKampus menggunakan layanan REST API untuk pengelolaan data pengajuan.

| Konfigurasi | Nilai atau Lokasi | Keterangan |
|:---|:---|:---|
| REST API | `https://api.restful-api.dev/collections/faskampus/objects` | Endpoint koleksi data FasKampus |
| Format Data | JSON | Format pertukaran data |
| HTTP Package | `http` | Digunakan untuk komunikasi dengan API |
| API Key | `RESTFUL_API_KEY` | Konfigurasi melalui `--dart-define` apabila digunakan oleh project |
| Izin Internet Android | `AndroidManifest.xml` | Memerlukan izin akses internet untuk komunikasi API |

Untuk aplikasi Android, pastikan izin internet tersedia pada file `android/app/src/main/AndroidManifest.xml` apabila aplikasi melakukan komunikasi dengan REST API.

Contoh deklarasi izin:

```xml
<uses-permission android:name="android.permission.INTERNET"/>
```

Deklarasi tersebut diletakkan di dalam elemen `<manifest>` dan sebelum elemen `<application>`.

API Key tidak boleh dicantumkan secara langsung dalam dokumentasi, screenshot, atau repository publik.

## 7. Batasan Aplikasi

Berikut beberapa batasan yang perlu diperhatikan dalam penggunaan FasKampus:

| No. | Batasan | Penjelasan |
|:---|:---|:---|
| 1 | Koneksi Internet | Fitur yang menggunakan REST API membutuhkan koneksi internet |
| 2 | Ketersediaan API | Data pengajuan bergantung pada layanan REST API yang digunakan |
| 3 | Pengelolaan Fasilitas | Informasi fasilitas mengikuti data yang tersedia dalam aplikasi |
| 4 | Autentikasi Pengguna | Fitur autentikasi tidak dinyatakan sebagai bagian dari cakupan apabila belum tersedia pada versi aplikasi |
| 5 | Penggunaan API Key | Konfigurasi API Key perlu dijaga agar tidak tersebar ke publik |
| 6 | Pengujian Perangkat | Hasil penggunaan dapat berbeda tergantung perangkat dan lingkungan pengujian |

Batasan tersebut perlu diperhatikan agar pengguna memahami bahwa aplikasi masih dapat dikembangkan lebih lanjut.

## 8. Pemecahan Masalah

Berikut beberapa masalah yang mungkin muncul ketika menjalankan aplikasi FasKampus beserta langkah penanganannya.

| Masalah | Kemungkinan Penyebab | Solusi |
|:---|:---|:---|
| Perintah `flutter` tidak dikenali | Flutter belum masuk ke PATH | Periksa lokasi Flutter SDK dan konfigurasi PATH |
| Dependencies gagal diunduh | Koneksi internet bermasalah atau package tidak dapat diakses | Periksa koneksi internet dan jalankan kembali `flutter pub get` |
| Perangkat tidak terdeteksi | USB debugging belum aktif atau emulator belum berjalan | Periksa perangkat menggunakan `flutter devices` |
| Data pengajuan tidak dapat dimuat | Koneksi internet atau layanan API bermasalah | Periksa koneksi dan konfigurasi REST API |
| Pengajuan gagal dikirim | Data tidak sesuai atau permintaan API gagal | Periksa data formulir dan respons API |
| Muncul pesan error API | Endpoint, konfigurasi API Key, atau layanan API bermasalah | Periksa konfigurasi dan akses layanan API |
| APK tidak dapat dibangun | Ada masalah pada konfigurasi project atau dependencies | Periksa pesan kesalahan pada terminal dan jalankan pemeriksaan project |

## 9. Informasi Versi

Informasi versi berikut perlu disesuaikan dengan hasil pemeriksaan lingkungan pengembangan saat dokumentasi dibuat.

| Komponen | Versi atau Informasi |
|:---|:---|
| Nama Aplikasi | FasKampus |
| Versi Aplikasi | 1.0.0 |
| Flutter SDK | Isi berdasarkan hasil `flutter --version` |
| Dart SDK | Isi berdasarkan hasil `dart --version` |
| Target Pengujian | Isi sesuai perangkat yang benar-benar digunakan |
| Tanggal Dokumentasi | 3 Desember 2026 |

## 10. Checklist Dokumentasi

- [x] Ringkasan aplikasi sudah dijelaskan.
- [x] Prasyarat menjalankan aplikasi sudah dicantumkan.
- [x] Perintah instalasi dependencies sudah dicantumkan.
- [x] Perintah menjalankan aplikasi sudah dicantumkan.
- [x] Konfigurasi REST API sudah dijelaskan.
- [x] Data uji sudah dijelaskan.
- [x] Alur penggunaan aplikasi sudah dijelaskan.
- [x] Daftar batasan aplikasi sudah dicantumkan.
- [x] Pemecahan masalah sudah dicantumkan.
- [x] Daftar screenshot sudah disesuaikan dengan folder bukti pengujian.

Catatan: Checklist ini menunjukkan bagian dokumentasi sudah disusun. Sebelum pengumpulan, periksa kembali versi SDK, konfigurasi, perintah, dan kesesuaian setiap langkah dengan aplikasi yang benar-benar dijalankan.