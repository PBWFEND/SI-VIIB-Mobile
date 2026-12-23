# Skenario Pengujian Fitur Perangkat — Tugas 11

- **Nama:** Intan Nurdewi Sekarnasih
- **NIM:** 230660221089
- **Target Pengujian:** Flutter SDK (`flutter run -d chrome` / Emulator Android)

---

| No. | Skenario | Langkah Pengujian | Expected Result | Actual Result |
|:---:|:---|:---|:---|:---|
| 1 | **Fitur berhasil digunakan** | Tekan tombol **Kamera** atau **Galeri**, pilih satu file gambar (≤ 5 MB). | Indikator loading muncul sebentar, lalu preview gambar, nama file, dan ukuran KB tampil di layar. | *(Isi setelah Anda jalankan uji di Chrome/HP: mis. Berhasil tampil preview & ukuran file)* |
| 2 | **Pengguna membatalkan aksi** | Pastikan sudah ada foto terpilih (atau kosong), tekan **Galeri**, lalu tekan **Cancel / Back**. | Tidak muncul error; foto sebelumnya tetap dipertahankan dan `SnackBar` netral *"Pemilihan foto dibatalkan oleh pengguna."* tampil. | *(Isi hasil aktual setelah uji)* |
| 3 | **Permission ditolak** | Tolak izin akses kamera/galeri pada dialog OS (atau nonaktifkan di Pengaturan Android), lalu tekan **Kamera**. | Banner peringatan **Izin Diperlukan** tampil menjelaskan alasan izin dibutuhkan beserta instruksi mengaktifkan di Pengaturan. | *(Isi hasil aktual setelah uji)* |
| 4 | **Package atau perangkat error / file terlalu besar** | Pilih file gambar > 5 MB atau uji kamera pada perangkat tanpa dukungan kamera. | Banner merah **Gagal Memuat Foto** tampil dengan pesan penyebab yang informatif tanpa membuat aplikasi *crash*. | *(Isi hasil aktual setelah uji)* |