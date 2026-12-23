# Dokumen Fitur Perangkat — LabKit Mobile (Tugas 11)

- **Nama:** Intan Nurdewi Sekarnasih
- **NIM:** 230660221089
- **Kelas:** SI-VIIB
- **Aplikasi:** LabKit Mobile (Sistem Peminjaman Alat Laboratorium Komputer)
- **Fitur yang Dipilih:** Kamera & Galeri (`image_picker: ^1.1.2`)

---

## 1. Analisis Kebutuhan Fitur

| Komponen | Keterangan |
|:---|:---|
| **Aktor** | Mahasiswa praktikan (contoh: Raka) sebagai pengaju peminjaman; ditinjau oleh Laboran (Bu Sari). |
| **Tujuan pada proses bisnis** | Melampirkan foto bukti kondisi fisik alat laboratorium saat pengajuan/serah-terima untuk mencegah sengketa kerusakan dan mempercepat verifikasi laboran. |
| **Data keluaran** | Objek `XFile` (`name`, `path`, dan `Uint8List` bytes gambar untuk preview lintas platform) dengan validasi batas maksimal **5 MB**. |
| **Permission yang diperlukan** | Android: `CAMERA` (dan `READ_MEDIA_IMAGES` / penyimpanan sesuai versi OS). iOS: `NSCameraUsageDescription` & `NSPhotoLibraryUsageDescription`. |
| **Target platform** | Diuji pada **Flutter Web (Chrome)** untuk pemilihan gambar dan **Perangkat Fisik / Emulator Android** untuk pengujian kamera langsung. |
| **Konsekuensi penolakan / batal** | Jika dibatalkan (`null`), foto sebelumnya dipertahankan tanpa error. Jika izin ditolak (`PlatformException`), aplikasi menampilkan banner alasan izin dan instruksi mengaktifkan izin di Pengaturan perangkat. |

---

## 2. Alur State Fitur Perangkat

```mermaid
flowchart TD
    A[Pengguna menekan Kamera / Galeri] --> B[Loading: memanggil FotoService]
    B --> C{Hasil pemilihan}
    C -->|XFile valid <= 5 MB| D[Berhasil: tampilkan preview & nama file]
    C -->|null| E[Dibatalkan: pertahankan state sebelumnya]
    C -->|PlatformException denied| F[Permission Ditolak: banner alasan + instruksi Pengaturan]
    C -->|Error / > 5 MB| G[Error: banner pesan kegagalan]
```