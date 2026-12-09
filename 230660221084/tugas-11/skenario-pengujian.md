# Skenario dan Hasil Pengujian Fitur Perangkat — Tugas 11

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Target Verifikasi** | Flutter Web — Google Chrome (`flutter run -d chrome`) |

---

## Tabel Skenario Pengujian

| No. | Skenario | Langkah Pengujian | Expected Result | Actual Result |
| :-: | :--- | :--- | :--- | :--- |
| 1 | **Fitur berhasil digunakan** | 1. Jalankan aplikasi di Chrome.<br>2. Tekan tombol **Pilih dari Galeri**.<br>3. Pilih satu berkas foto `.jpg` atau `.png` berukuran di bawah 5 MB.<br>4. Tekan tombol **Kirim Konfirmasi Pesanan + Lampiran**. | Indikator `CircularProgressIndicator` muncul sesaat, kemudian pratinjau gambar (`Image.memory`), nama berkas, dan ukuran dalam KB tampil pada kartu; pesanan berhasil dikonfirmasi dengan `SnackBar`. | **Sesuai (Berhasil):** Gambar bukti pembayaran langsung tampil rapi pada pratinjau beserta nama berkas dan ukuran KB, serta berhasil dikirim bersama form konfirmasi pesanan. |
| 2 | **Pengguna membatalkan aksi** | 1. Setelah satu gambar tampil di pratinjau, tekan kembali tombol **Pilih dari Galeri**.<br>2. Pada jendela dialog pemilihan berkas sistem operasi, tekan tombol **Cancel / Batal**. | Aplikasi mendeteksi nilai `XFile? == null` sebagai pembatalan, tidak menampilkan kotak error merah, mempertahankan foto yang sudah dipilih sebelumnya, dan menampilkan `SnackBar` informasi pembatalan. | **Sesuai (Berhasil):** Foto sebelumnya tetap bertahan di layar tanpa pesan error, dan `SnackBar` *"Pemilihan foto dibatalkan. Data sebelumnya tetap dipertahankan."* muncul di bawah layar. |
| 3 | **Permission ditolak** | 1. Klik ikon pengaturan situs di bilah alamat Chrome (`localhost`), ubah izin **Camera** menjadi **Block**.<br>2. Tekan tombol **Ambil Foto (Kamera)** pada aplikasi. | Aplikasi menangkap `PlatformException` berkode penolakan izin, menampilkan kotak peringatan **Izin Akses Perangkat Ditolak**, panduan mengaktifkan izin di pengaturan browser/perangkat, serta tombol **Coba Lagi via Galeri**. | **Sesuai (Berhasil):** Kotak peringatan penolakan izin tampil dengan penjelasan alasan kebutuhan izin kamera, panduan pengaturan browser, dan tombol alternatif untuk mencoba ulang. |
| 4 | **Package atau perangkat menghasilkan error (termasuk validasi berkas)** | 1. Pilih berkas non-gambar (misal `.pdf` atau `.txt` dengan memilih *All Files* pada dialog) atau berkas gambar berukuran `> 5 MB`. | Service melempar `ValidasiLampiranException`, layar menampilkan kotak peringatan **Gagal Memuat Lampiran Foto** beserta alasan format/ukuran tidak valid dan tombol **Coba Lagi**. | **Sesuai (Berhasil):** Berkas non-gambar atau di atas 5 MB ditolak sebelum dirender, dan pesan penjelasan format/ukuran tampil jelas beserta tombol pemulihan. |