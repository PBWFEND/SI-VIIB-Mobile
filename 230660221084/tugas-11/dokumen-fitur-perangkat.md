# Analisis Kebutuhan Fitur Perangkat — Kumo Mentai

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Domain Sistem Informasi** | Usaha Mikro Dimsum Mentai (**Kumo Mentai**) |

---

## 1. Pemilihan Fitur Perangkat dan Alasan Proses Bisnis

Berdasarkan evaluasi proses bisnis pemesanan dimsum mentai pada **Kumo Mentai** (Tugas 4), pelanggan yang memilih metode pembayaran transfer/QRIS maupun layanan pesan antar sering kali harus mengirimkan bukti transfer atau foto patokan rumah secara terpisah melalui chat WhatsApp. Hal tersebut menyebabkan admin dapur kesulitan mencocokkan bukti bayar dengan nomor pesanan.

Oleh karena itu, fitur perangkat yang dipilih untuk diintegrasikan adalah **Kamera dan Galeri (`image_picker: ^1.1.2`)**.

| Komponen Analisis | Penjelasan Detail |
| :--- | :--- |
| **Aktor Pengguna** | **Pelanggan Kumo Mentai** (mengunggah foto bukti transfer/QRIS atau foto patokan titik pengantaran pesanan) dan **Admin Dapur** (memverifikasi lampiran bukti pada pesanan masuk). |
| **Tujuan pada Proses Bisnis** | Menyatukan bukti visual pembayaran atau lokasi pengantaran langsung ke dalam formulir konfirmasi pesanan (`F-03`) sehingga pesanan dapat langsung divalidasi oleh dapur tanpa berpindah aplikasi pesan instan. |
| **Data Keluaran Fitur** | Objek `XFile` dari `image_picker` yang dipetakan menjadi model `DataLampiranFoto` berisi `namaFile` (`String`), `bytes` (`Uint8List` untuk pratinjau `Image.memory` dan kesiapan unggah), `ukuranBytes` (`int`, maks. 5 MB), serta `sumber` (`Kamera` / `Galeri`). |
| **Permission yang Diperlukan** | **Web (Chrome):** Izin akses kamera peramban (*Browser Camera Site Permission*) saat memilih `ImageSource.camera`, dan akses dialog berkas OS saat memilih `ImageSource.gallery`.<br>**Android / iOS:** `android.permission.CAMERA` & `READ_MEDIA_IMAGES` (Android 13+), serta `NSCameraUsageDescription` & `NSPhotoLibraryUsageDescription` pada `Info.plist` (iOS). |
| **Target Platform Pengujian** | Target utama verifikasi adalah **Flutter Web (`flutter run -d chrome`)** menggunakan Google Chrome pada desktop, dengan struktur kode (`Uint8List` + `Image.memory`) yang kompatibel lintas platform Android dan iOS. |
| **Konsekuensi Batal / Permission Ditolak** | **Jika pengguna membatalkan (`XFile? == null`):** Aplikasi tidak menganggapnya sebagai error, melainkan mempertahankan lampiran foto yang sudah dipilih sebelumnya.<br>**Jika permission ditolak (`PlatformException`):** Aplikasi menampilkan kotak informasi alasan mengapa izin dibutuhkan, panduan mengaktifkan izin di pengaturan browser/perangkat, dan tombol alternatif untuk memilih via galeri. |

---

## 2. Diagram Alur Siklus Hidup & Penanganan State Fitur Perangkat

```mermaid
flowchart TD
    START["Pelanggan Menekan Tombol<br>Ambil Foto / Pilih dari Galeri"] --> LOAD["Set State: _sedangMemuatFoto = true<br>(Tampilkan CircularProgressIndicator)"]
    LOAD --> CALL["Panggil LampiranFotoService"]
    CALL --> CHECK{"Hasil Pemanggilan"}
    CHECK -->|"XFile Valid (< 5 MB, JPG/PNG/WEBP)"| OK["Set State: _fotoTerpilih = DataLampiranFoto<br>(Tampilkan Pratinjau Image.memory)"]
    CHECK -->|"null (Pengguna Membatalkan)"| CANCEL["Pertahankan _fotoTerpilih Sebelumnya<br>+ Tampilkan SnackBar Info"]
    CHECK -->|"PlatformException (Denied)"| DENY["Tampilkan Pesan Izin Ditolak<br>+ Panduan Pengaturan + Tombol Coba Lagi"]
    CHECK -->|"Validasi / Error Perangkat"| ERR["Tampilkan Pesan Error Informatif<br>+ Tombol Coba Lagi"]
    OK --> SUBMIT["Integrasi ke Form Konfirmasi Pesanan"]
```