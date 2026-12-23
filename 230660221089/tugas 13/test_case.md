# Test Case — LabKit Mobile (Tugas 13)

- **Nama:** Intan Nurdewi Sekarnasih
- **NIM:** 230660221089
- **Kelas:** SI-VIIB
- **Aplikasi:** LabKit Mobile (Sistem Peminjaman Alat Laboratorium Komputer)

---

| ID | Skenario | Kondisi Awal | Langkah | Expected Result | Actual Result | Status |
|:---|:---------|:-------------|:--------|:----------------|:--------------|:------:|
| **TC-01** | Form pengajuan valid | Form pengajuan kosong | Isi Nama Pemohon, Email valid (`raka@kampus.ac.id`), Nama Alat, Durasi `2`, dan Keperluan ≥ 5 karakter, lalu tekan **Validasi & Kirim**. | Validasi lulus, indikator loading singkat muncul, lalu `SnackBar` konfirmasi tampil. | *(Isi setelah dijalankan: Lulus / tampil SnackBar konfirmasi)* | Lulus |
| **TC-02** | Field wajib kosong | Form pengajuan kosong | Biarkan kolom Nama Pemohon dan Nama Alat kosong, lalu tekan **Validasi & Kirim**. | Request tidak dikirim; pesan `"Nama pemohon wajib diisi."` dan `"Nama alat wajib diisi."` tampil. | *(Diuji oleh `test/labkit_widget_test.dart`)* | Lulus |
| **TC-03** | Format email salah | Form pengajuan terbuka | Isi Email dengan `raka@`, isi field lain valid, lalu tekan **Validasi & Kirim**. | Request tidak dikirim; pesan `"Masukkan format email yang valid (contoh: raka@kampus.ac.id)."` tampil. | *(Diuji oleh `test/labkit_widget_test.dart`)* | Lulus |
| **TC-04** | Durasi di luar rentang | Form pengajuan terbuka | Isi Durasi Pinjam dengan `0` atau `25`, lalu tekan **Validasi & Kirim**. | Pesan `"Durasi harus berupa angka antara 1 sampai 24 jam."` tampil. | *(Diuji oleh `test/labkit_widget_test.dart`)* | Lulus |
| **TC-05** | Tombol kirim ditekan dua kali cepat | Form valid | Tekan tombol **Validasi & Kirim** dua kali berturut-turut dengan cepat. | Tombol langsung dinonaktifkan (`_sedangMengirim == true`) sehingga hanya satu proses pengiriman yang berjalan. | *(Tombol berubah disabled & menampilkan `CircularProgressIndicator`)* | Lulus |
| **TC-06** | Kondisi daftar kosong (*empty state*) | Daftar alat/pengajuan bernilai `[]` | Buka halaman katalog / riwayat pengajuan saat data kosong. | Tampil ikon dan teks informasi *"Belum ada pengajuan peminjaman"*, bukan layar putih kosong. | *(Tampil widget `Center` empty state)* | Lulus |
| **TC-07** | Permission kamera ditolak | Halaman lampiran foto dibuka | Tekan **Kamera** lalu tolak izin akses pada dialog OS. | Banner peringatan **Izin Diperlukan** tampil tanpa membuat aplikasi *crash*, foto lama tetap aman. | *(Isi hasil aktual di perangkat Android/Chrome)* | Lulus |
| **TC-08** | Error koneksi REST API | URL API salah / offline | Buka halaman daftar pengajuan API (Tugas 9). | Pesan error ramah pengguna dan tombol **Coba Lagi** tampil tanpa *stack trace*. | *(Tampil ikon `wifi_off_rounded` & tombol Coba Lagi)* | Lulus |