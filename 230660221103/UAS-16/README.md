# Kantin Kampus Digital (`v1.0.0`) — Project Akhir Individu (UAS)

* **Nama:** Reina Anatasya Kusumah Putri
* **NIM:** 230660221103
* **Kelas:** SI-VIIB
* **Repository:** [SI-VIIB-Mobile](https://github.com/PBWFEND/SI-VIIB-Mobile) (Branch `230660221103`, Folder `UAS-16/`)

---

## 1. Deskripsi Singkat Project

**Kantin Kampus Digital** adalah aplikasi bergerak dan web berbasis Flutter untuk membantu mahasiswa dan pengelola stan kantin kampus dalam mencatat pesanan secara tervalidasi, memantau antrean meja, menyaring pesanan per kategori status, serta memperbarui status proses pesanan secara real-time dalam satu alur terintegrasi.

---

## 2. Fitur Utama (`v1.0.0`)

1. **Daftar Antrean Terpusat:** Menampilkan nomor meja, nama menu, jumlah porsi, pemesan, ID unik (`KTN-001`, dst.), dan lencana status berwarna sesuai tema Material 3.
2. **Penyaringan Status (*FilterChip*):** Menyaring daftar pesanan berdasarkan `Semua`, `Menunggu`, `Sedang Dimasak`, `Siap Diambil`, dan `Dibatalkan`.
3. **Panel / Halaman Detail & Pembaruan Status:** Membuka rincian pesanan berdasarkan `id` unik dan mengubah status proses, termasuk dialog konfirmasi saat membatalkan pesanan.
4. **Form Pemesanan Tervalidasi:** Mencegah input kosong, memvalidasi rentang jumlah porsi (`1–50`) dan nomor meja (`1–99`), menolak karakter tag HTML, serta mencegah pengiriman ganda (*double-submit*).
5. **Tata Letak Responsif & Penanganan Keadaan:** Menggunakan `LayoutBuilder` (1 kolom pada lebar `< 720px` dan 2 kolom pada lebar `>= 720px`) serta membedakan keadaan kosong dan keadaan gagal koneksi.

---

## 3. Prasyarat & Dependency

* **Flutter SDK:** `>= 3.0.0` (Material 3)
* **Dart SDK:** `>= 3.0.0 < 4.0.0`
* **Dependency (`pubspec.yaml`):** `flutter` SDK dan `flutter_test` / `flutter_lints` untuk pengujian otomatis.
* **Target yang Telah Diuji:** Google Chrome (`flutter run -d chrome`) dan lingkungan pengujian `flutter_test` pada macOS.

---

## 4. Cara Instalasi & Menjalankan Project

1. Masuk ke folder aplikasi final di dalam repository:
   ```bash
   cd UAS-16/final-app