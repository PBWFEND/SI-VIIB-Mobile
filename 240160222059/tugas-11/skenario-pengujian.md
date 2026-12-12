# Skenario dan Hasil Pengujian Fitur Perangkat — Tugas 11

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | Gilang Nugraha Priyadi |
| **NPM** | 240160222059 |
| **Kelas** | SI-VIIB |
| **Target Pengujian** | Flutter SDK Target Web (`flutter run -d chrome`) |

---

## Tabel Skenario Pengujian Lifecycle Fitur Perangkat

| No. | Skenario Pengujian | Langkah Pengujian | Expected Result | Actual Result | Status |
| :---: | :--- | :--- | :--- | :--- | :---: |
| 1 | **Fitur berhasil digunakan** | Klik tombol **Pilih Galeri** (atau **Ambil Kamera**), pilih berkas gambar bukti pembayaran `.jpg`/`.png` berukuran di bawah 5 MB. | Indikator loading muncul sesaat, kemudian preview gambar tampil lengkap dengan nama berkas, sumber, ukuran dalam KB, dan tombol **Kirim Konfirmasi Pembayaran** menjadi aktif. | Preview gambar langsung tampil di dalam kartu menggunakan `Image.memory`, metadata nama dan ukuran berkas terbaca akurat, dan tombol konfirmasi aktif. | **Lulus** |
| 2 | **Pengguna membatalkan aksi** | Klik tombol **Pilih Galeri**, lalu pada dialog pemilihan berkas peramban/perangkat tekan tombol **Cancel / Batal**. | `XFile?` bernilai `null`; aplikasi tidak menampilkan layar error, lampiran gambar sebelumnya tetap dipertahankan, dan muncul `SnackBar` *"Pemilihan gambar dibatalkan. Data sebelumnya tetap dipertahankan."* | Dialog tertutup tanpa error, state lampiran sebelumnya tetap aman, dan `SnackBar` konfirmasi pembatalan tampil dengan jelas. | **Lulus** |
| 3 | **Permission ditolak** | Tolak izin akses kamera pada prompt peramban/perangkat (atau klik chip simulasi **Uji Permission Ditolak**). | Aplikasi menangkap `PermissionDitolakException`, menampilkan kartu peringatan berwarna dengan instruksi mengaktifkan izin kamera/galeri serta tombol **Minta Izin & Coba Lagi**. | Kartu peringatan *"Izin Perangkat Diperlukan"* muncul dengan pesan panduan pengaturan dan tombol coba lagi berfungsi. | **Lulus** |
| 4 | **Package atau perangkat menghasilkan error (Validasi Format/Ukuran/Perangkat)** | Pilih berkas non-gambar (misal `.pdf`), berkas melebihi 5 MB, atau klik chip simulasi **Uji Error Perangkat**. | Blok `try-catch` menangkap pengecualian dan menampilkan kartu error berwarna merah dengan pesan penyebab kegagalan yang jelas serta tombol **Coba Lagi**. | Pesan error informatif tampil tanpa *unhandled exception* dan tombol **Coba Lagi** dapat memicu pemilihan ulang. | **Lulus** |