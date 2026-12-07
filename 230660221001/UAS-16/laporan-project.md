# Laporan Project Akhir — Sistem Penjualan Beras BSM

**Nama:** Ghatan Zalfaa Kautsar  
**NIM:** 230660221001  
**Mata Kuliah:** Pemrograman Aplikasi Bergerak (PAB)  

---

## 1. Judul
**Sistem Penjualan Beras BSM (Aplikasi Pemantauan & Pengelolaan Pesanan)**

## 2. Pendahuluan
- **Masalah:** Pada proses operasional di Pabrik BSM, pelacakan pesanan beras yang masuk masih dilakukan secara manual sehingga rentan terjadi kesalahan pencatatan, keterlambatan pembaruan status, serta kesulitan dalam memantau progres pesanan.
- **Pengguna:** Karyawan Pabrik BSM.
- **Tujuan:** Membangun aplikasi bergerak yang memudahkan karyawan pabrik untuk memantau daftar pesanan beras, menyaring pesanan berdasarkan status, dan memperbarui status pesanan secara cepat dan terpusat.

## 3. Metodologi

### 3.1 Kebutuhan
Kebutuhan aplikasi diturunkan dari alur bisnis pengelolaan pesanan beras di Pabrik BSM:
1. **Melihat Daftar Pesanan (Must-have):** Menampilkan seluruh data pesanan (ID pesanan, nama pemesan, berat dalam kg, dan status pesanan).
2. **Mengubah Status Pesanan (Must-have):** Membuka detail pesanan dan menandai pesanan menjadi `Selesai` dengan pembaruan langsung pada daftar.
3. **Menyaring Status Pesanan (Should-have):** Memfilter daftar pesanan berdasarkan kategori status (`Semua`, `Diproses`, `Dikirim`, `Selesai`).

### 3.2 Rancangan dan Keputusan Teknis
- **Responsive Layout (`LayoutBuilder`):** Untuk memberikan pengalaman pengguna yang nyaman di perangkat seluler maupun desktop/web, halaman daftar menggunakan `LayoutBuilder`. Layar dengan lebar `< 720px` (HP/Mobile) menampilkan tata letak **1 kolom** vertikal (`ListView`), sedangkan layar `>= 720px` (Desktop/Web) menampilkan tata letak **2 kolom** horizontal (`Row` dengan panel filter di sisi kiri dan daftar pesanan di sisi kanan). Konsekuensinya, kode UI memiliki dua cabang tata letak yang harus dijaga konsistensinya.
- **Sinkronisasi State (`Navigator.pop`):** Untuk menjaga agar status pesanan yang diubah di halaman detail langsung tercermin di halaman daftar, digunakan mekanisme `await Navigator.push<Pesanan>` dan `Navigator.pop(context, pesanan.copyWith(status: StatusPesanan.selesai))`, diikuti pembaruan daftar via `setState`. Pendekatan ini sederhana dan tepat untuk skala aplikasi kecil, namun perlu migrasi ke state management terpusat (seperti Provider atau Bloc) apabila alur aplikasi berkembang lebih kompleks.

### 3.3 Implementasi (Struktur Modular)
Kode aplikasi di dalam direktori `final-app/lib/` telah direfaktor dari berkas tunggal menjadi arsitektur modular dengan pemisahan folder sebagai berikut:
- `lib/main.dart`: Titik masuk aplikasi (`runApp(const MyApp())`) dan konfigurasi root `MaterialApp` (`MyApp`).
- `lib/models/pesanan_model.dart`: Mendefinisikan `enum StatusPesanan` (`diproses`, `dikirim`, `selesai`) serta `class Pesanan` beserta method `copyWith`.
- `lib/pages/daftar_pesanan_page.dart`: Berisi `HalamanDaftarPesanan` yang mengelola data pesanan, `FilterChip`, tata letak responsif `LayoutBuilder`, dan sinkronisasi state.
- `lib/pages/detail_pesanan_page.dart`: Berisi `HalamanDetailPesanan` yang menampilkan informasi rinci pesanan, tombol `Tandai Selesai`, dan notifikasi `SnackBar`.
- `lib/widgets/label_status_widget.dart`: Berisi widget reusable `LabelStatusWidget` untuk menampilkan lencana status dengan skema warna Material 3.

## 4. Hasil

### 4.1 Pemetaan Kebutuhan ke Fitur
| ID | Kebutuhan | Fitur / Halaman | File Implementasi | Status | Bukti |
|:---|:----------|:----------------|:------------------|:-------|:------|
| F-01 | Melihat daftar pesanan | `HalamanDaftarPesanan` (`ListView.builder`) | `lib/pages/daftar_pesanan_page.dart` | Selesai | `bukti-pengujian/tc-01-desktop.png` |
| F-02 | Menyaring pesanan berdasarkan status | `FilterChip` (`Semua`, `Diproses`, `Dikirim`, `Selesai`) | `lib/pages/daftar_pesanan_page.dart` | Selesai | `bukti-pengujian/tc-02-mobile.png` |
| F-03 | Mengubah status pesanan | `HalamanDetailPesanan` & tombol `Tandai Selesai` (`Navigator.pop`) | `lib/pages/detail_pesanan_page.dart` | Selesai | Terintegrasi pada alur navigasi & sinkronisasi state |

### 4.2 Hasil Pengujian

#### Pengujian Otomatis dan Analisis Statis (Pasca-Modularisasi)
| Perintah | Cakupan | Hasil Aktual | Status | Bukti |
|:---------|:--------|:-------------|:-------|:------|
| `flutter pub get` | Resolusi dependensi pada `final-app/pubspec.yaml` | Dependensi terunduh tanpa error | Lulus | Terminal |
| `flutter analyze` | Seluruh kode modular di `lib/` dan `test/` | `No issues found!` (0 error/warning) | Lulus | `bukti-pengujian/tc-03-test-terminal.png` (diverifikasi ulang pasca-refactor) |
| `flutter test` | `test/widget_test.dart` (`Menampilkan halaman daftar pesanan BSM`) | `All tests passed!` (1 tes lulus) | Lulus | `bukti-pengujian/tc-03-test-terminal.png` (diverifikasi ulang pasca-refactor) |

#### Pengujian Antarmuka & Skenario Penggunaan (Target Web Chrome)
| ID Test | Skenario | Hasil yang Diharapkan | Hasil Aktual | Status | Bukti |
|:--------|:---------|:----------------------|:-------------|:-------|:------|
| TC-01 | Buka aplikasi pada layar lebar (`>= 720px`) | Tampil tata letak 2 kolom dan 4 pesanan mock | 4 pesanan (`Rani`, `Budi`, `Toko Makmur`, `Ibu Siti`) tampil dalam 2 kolom | Lulus | `bukti-pengujian/tc-01-desktop.png` |
| TC-02 | Buka/perkecil layar ke mode mobile (`< 720px`) | Tata letak berubah menjadi 1 kolom vertikal | Tata letak berubah menjadi 1 kolom | Lulus | `bukti-pengujian/tc-02-mobile.png` |
| TC-03 | Klik filter `Diproses` pada panel filter | Hanya menampilkan pesanan berstatus `Diproses` | Menampilkan 2 pesanan (`Rani` & `Ibu Siti`) sesuai logika filter | Lulus | Tercatat pada uji Web |
| TC-04 | Buka detail pesanan dan klik `Tandai Selesai` | Status pesanan pada halaman daftar berubah menjadi `Selesai` | Status tersinkronisasi kembali ke daftar via `Navigator.pop` | Lulus | Tercatat pada uji Web |

## 5. Pembahasan
Hasil aktual pada pengujian kode modular dan antarmuka **sesuai** dengan yang diharapkan. Analisis statis `flutter analyze` bersih tanpa isu (`No issues found!`) dan `flutter test` meluluskan 1 widget test (`All tests passed!`). Penggunaan `LayoutBuilder` berhasil menyesuaikan tata letak 1 kolom untuk mobile dan 2 kolom untuk desktop/web, sementara `Navigator.pop` menjaga sinkronisasi state antar halaman dengan baik.

Kendala yang ditemukan selama pengembangan dan pengujian adalah:
1. **Data masih statis (mock data):** Data pesanan masih tersimpan secara lokal di memori (`_daftarPesanan`), sehingga belum terhubung ke REST API/database backend dan perubahan status belum persisten saat aplikasi dimuat ulang.
2. **Build APK Android gagal:** Perintah `flutter build apk --release` gagal dijalankan karena **Android SDK belum terinstal** pada environment pengembang. Sebagai tindak lanjut, pengujian difokuskan pada target Web (Chrome) serta automated testing melalui `flutter test`.

## 6. Kesimpulan
- **Ketercapaian CPMK:** Aplikasi mobile Sistem Penjualan Beras BSM telah berhasil diselesaikan dalam arsitektur Flutter modular (`models/`, `pages/`, `widgets/`), memenuhi fitur daftar pesanan, filter status, pembaruan status, serta lolos `flutter analyze` dan `flutter test` (1 tes lulus).
- **Batasan:** Data masih bersifat statis (mock data) belum terhubung ke backend/REST API, dan build APK Android belum tersedia karena Android SDK belum terinstal.
- **Refleksi:** Pemisahan kode menjadi model, halaman, dan widget membuat proyek lebih mudah dipelihara, dibaca, dan diuji. Prioritas pengembangan selanjutnya adalah mengintegrasikan aplikasi dengan REST API backend serta menyiapkan Android SDK untuk verifikasi build APK di perangkat Android.
- **Kontribusi:** **Ghatan Zalfaa Kautsar (NIM: 230660221001)** berkontribusi penuh dalam perancangan kebutuhan, implementasi antarmuka responsif dan sinkronisasi state, refaktorisasi kode modular, verifikasi pengujian (`flutter analyze` dan `flutter test`), serta penyusunan dokumentasi akhir.
