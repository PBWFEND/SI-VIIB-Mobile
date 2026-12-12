# Dokumen Analisis Kebutuhan Fitur Perangkat — Generasi Coffee Mobile

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | Gilang Nugraha Priyadi |
| **NPM** | 240160222059 |
| **Kelas** | SI-VIIB |
| **Domain Pilihan** | Usaha Mikro — Generasi Coffee |

---

## 1. Spesifikasi Fitur Perangkat Terpilih (`image_picker`)

| Aspek Analisis | Keterangan |
| :--- | :--- |
| **Fitur Perangkat** | **Kamera & Galeri** menggunakan package `image_picker: ^1.1.2`. |
| **Aktor Pengguna** | **Pelanggan Generasi Coffee** yang melakukan pemesanan mandiri (*self-order*) dengan metode pembayaran non-tunai (QRIS / transfer). |
| **Tujuan pada Proses Bisnis** | Memungkinkan pelanggan melampirkan foto struk transfer atau tangkapan layar bukti pembayaran QRIS secara langsung sebelum pesanan diteruskan ke antrean racikan barista, sehingga kasir dapat memverifikasi pembayaran tanpa pelanggan harus mengantre di meja kasir. |
| **Data Keluaran Fitur** | Objek `XFile?` yang dikonversi oleh `LampiranBuktiService` menjadi `HasilLampiranBukti` (`namaFile`, `path`, `Uint8List bytes`, `ukuranKb`, dan `sumber`). |
| **Permission yang Diperlukan** | • **Android (`AndroidManifest.xml`):** `<uses-permission android:name="android.permission.CAMERA"/>` (untuk tangkapan kamera langsung) dan akses *Photo Picker* sistem.<br>• **iOS (`Info.plist`):** `NSCameraUsageDescription` dan `NSPhotoLibraryUsageDescription`.<br>• **Web (Chrome):** Menggunakan Web File Input API (`<input type="file" accept="image/*">`) dan izin akses webcam peramban saat menggunakan kamera. |
| **Target Platform Verifikasi** | Flutter SDK Target Web (`flutter run -d chrome`) sebagai lingkungan pengujian utama mata kuliah, dengan dukungan pembacaan `Uint8List` (`Image.memory`) agar kompatibel penuh di Web, Android, dan iOS. |
| **Konsekuensi Batal / Permission Ditolak** | • **Dibatalkan (`XFile? == null`):** Aplikasi tidak menganggapnya sebagai error; berkas lampiran sebelumnya (jika ada) tetap dipertahankan dan pengguna diberi notifikasi ringan via `SnackBar`.<br>• **Permission Ditolak:** Aplikasi menampilkan kartu peringatan khusus beserta penjelasan cara mengaktifkan izin kamera/galeri dan tombol **"Minta Izin & Coba Lagi"**. |

---

## 2. Diagram Alur Lifecycle Fitur Perangkat

```mermaid
flowchart TD
    A["Pelanggan menekan 'Ambil Kamera' atau 'Pilih Galeri'"] --> B["State Loading aktif<br>(CircularProgressIndicator)"]
    B --> C["LampiranBuktiService.pilihBuktiGambar()"]
    C --> D{"Hasil XFile?"}
    D -->|"XFile valid (JPG/PNG <= 5MB)"| E["State Berhasil:<br>Tampilkan Preview Image.memory & aktifkan tombol Kirim"]
    D -->|"null (Pengguna menekan Batal)"| F["State Dibatalkan:<br>Pertahankan lampiran sebelumnya + SnackBar"]
    C -->|"PlatformException (Permission Denied)"| G["State Permission Ditolak:<br>Tampilkan panduan izin + tombol Coba Lagi"]
    C -->|"Error format/ukuran/perangkat"| H["State Error:<br>Tampilkan pesan kesalahan + tombol Coba Lagi"]
```