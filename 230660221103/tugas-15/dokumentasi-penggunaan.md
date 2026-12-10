# Dokumentasi Penggunaan — Kantin Kampus Digital

* **Nama:** Reina Anatasya Kusumah Putri
* **NIM:** 230660221103
* **Kelas:** SI-VIIB

---

## 1. Ringkasan Aplikasi

| Bagian | Isi |
| :--- | :--- |
| **Nama Aplikasi** | Kantin Kampus Digital |
| **Masalah yang Diselesaikan** | Antrean pemesanan makanan yang menumpuk saat jam istirahat kuliah serta ketidakkonsistenan pencatatan status pesanan antara pemesan dan pengelola stan kantin. |
| **Pengguna Utama** | Mahasiswa pemesan makanan/minuman dan petugas stan kantin kampus. |
| **Fungsi Utama** | Menampilkan daftar antrean pesanan secara terpusat, menyaring pesanan berdasarkan status (`Menunggu`, `Sedang Dimasak`, `Siap Diambil`), melihat detail pesanan berbasis `id`, memperbarui status proses, serta membuat pesanan baru dengan validasi berlapis. |
| **Versi yang Didokumentasikan** | `1.0.0-rc.1` (Candidate Release) |

---

## 2. Prasyarat

| Kebutuhan | Versi atau Ketentuan | Cara Memeriksa |
| :--- | :--- | :--- |
| **Flutter SDK** | `>= 3.0.0` (mendukung Material 3) | `flutter --version` |
| **Dart SDK** | `>= 3.0.0 < 4.0.0` | `dart --version` |
| **Target Web (Browser)** | Google Chrome terpasang dan terdeteksi oleh Flutter | `flutter devices` |
| **Android SDK (Opsional)** | Android SDK & Emulator terkonfigurasi jika ingin membangun APK | `flutter doctor` |
| **Akses API** | Koneksi internet aktif apabila menjalankan modul sinkronisasi REST API (`https://jsonplaceholder.typicode.com`) | Buka URL di peramban |
| **Akun Uji** | Tidak memerlukan login eksternal pada versi `1.0.0-rc.1`; data awal otomatis dimuat saat aplikasi dibuka. | Langsung buka aplikasi |

---

## 3. Cara Menjalankan

Jalankan perintah berikut secara berurutan dari terminal pada environment bersih:

```bash
# 1. Clone repository kelas dan pindah ke branch NIM
git clone [https://github.com/PBWFEND/SI-VIIB-Mobile.git](https://github.com/PBWFEND/SI-VIIB-Mobile.git)
cd SI-VIIB-Mobile
git checkout 230660221103

# 2. Masuk ke folder project Candidate Release (Tugas 14)
cd tugas-14/230660221103-ReinaAnatasyaKusumahPutri

# 3. Unduh dependency dan lakukan pemeriksaan statis
flutter pub get
flutter analyze

# 4. Jalankan aplikasi pada target Google Chrome
flutter run -d chrome