# Refleksi Pembelajaran — Tugas 11

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | Gilang Nugraha Priyadi |
| **NPM** | 240160222059 |
| **Kelas** | SI-VIIB |

---

## 1. Alasan Teknis Pemilihan Fitur Perangkat

Fitur **Kamera dan Galeri (`image_picker`)** dipilih karena menjawab secara langsung kebutuhan proses bisnis **Generasi Coffee** dalam memverifikasi bukti pembayaran digital (QRIS/transfer) tanpa mengharuskan pelanggan meninggalkan meja atau mengantre di depan kasir. Data keluaran berupa objek `XFile` dibaca dalam bentuk `Uint8List` melalui `readAsBytes()` sehingga kompatibel lintas platform (baik saat dirender memakai `Image.memory` di target Web Chrome maupun saat dijalankan pada perangkat Android/iOS).

## 2. Kendala Konfigurasi dan Penanganan Lifecycle yang Ditemui

Kesulitan teknis utama yang ditemui adalah perbedaan perilaku antara target Web dan perangkat seluler—khususnya penggunaan `Image.file(File(path))` yang menyebabkan error `Unsupported operation: _Namespace` apabila dijalankan di peramban Web, serta perbedaan antara pengguna yang menekan tombol **Batal** (`XFile? == null`) dengan kegagalan izin (`PlatformException`). Masalah ini diselesaikan dengan memisahkan logika `ImagePicker` ke dalam `LampiranBuktiService`, memvalidasi ekstensi serta ukuran berkas (maksimal 5 MB), dan merender gambar menggunakan `Image.memory(bytes)` sambil mempertahankan state lampiran sebelumnya ketika pengguna membatalkan pemilihan.

---

## 3. Deklarasi Penggunaan AI

Deklarasi penggunaan AI: Gemini — membantu merancang pemisahan `LampiranBuktiService` dari widget UI, validasi ekstensi dan ukuran `Uint8List` agar kompatibel dengan target Web Chrome, serta penyusunan tabel skenario pengujian lifecycle; seluruh kode diuji pada Flutter SDK dan diverifikasi oleh penulis.