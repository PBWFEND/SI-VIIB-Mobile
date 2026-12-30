# Analisis Kebutuhan Fitur Perangkat — LabKit Mobile

- **Nama**: Cecilia Erisca
- **NIM**: 230660221092
- **Kelas**: SI-VIIB
- **Aplikasi**: LabKit Mobile (Layanan Peminjaman Alat Laboratorium Komputer)

---

## 1. Spesifikasi Fitur Perangkat Terpilih

| Aspek Analisis | Uraian |
|:---------------|:-------|
| **Fitur Perangkat** | Kamera dan Galeri menggunakan package `image_picker` |
| **Aktor Pengguna** | Mahasiswa peminjam dan Laboran pengelola laboratorium[cite: 19] |
| **Tujuan pada Proses Bisnis** | Mendokumentasikan bukti kondisi fisik alat laboratorium sebelum dipinjam dan saat dikembalikan untuk mencegah sengketa kerusakan alat. |
| **Data Keluaran Fitur** | Objek `HasilLampiranFoto` berisi nama berkas, data biner `Uint8List`, dan ukuran berkas dalam satuan byte. |
| **Permission yang Diperlukan** | Izin akses kamera dan penyimpanan media pada perangkat seluler atau dialog pemilihan berkas pada peramban web. |
| **Target Platform** | Flutter Web pada peramban Google Chrome sebagai target verifikasi utama. |

---

## 2. Konsekuensi Penolakan Permission dan Pembatalan Aksi

1. **Pengguna Membatalkan Aksi**: Ketika pengguna membuka kamera atau galeri lalu menekan tombol batal tanpa memilih gambar, method `pickImage` mengembalikan nilai `null`. Aplikasi tidak menganggap kondisi ini sebagai kesalahan teknis, melainkan mempertahankan pratinjau foto sebelumnya dan menampilkan informasi singkat[cite: 19, 20].
2. **Permission Ditolak**: Ketika izin akses kamera atau galeri ditolak oleh pengguna atau peramban, `PlatformException` ditangkap oleh lapisan service dan diterjemahkan menjadi `PermissionDitolakException`[cite: 19, 20]. Antarmuka menampilkan kartu peringatan yang menjelaskan alasan perlunya izin akses serta menyediakan tombol **Minta Izin Ulang**[cite: 19, 20].