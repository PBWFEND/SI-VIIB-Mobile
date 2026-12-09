# Tabel Test Case dan Hasil Pengujian — Tugas 13

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Domain Sistem Informasi** | Usaha Mikro Dimsum Mentai (**Kumo Mentai**) |
| **Hasil `flutter analyze`** | `No issues found!` |
| **Hasil `flutter test`** | `All tests passed!` (6/6 pengujian otomatis lulus) |

---

## Daftar Test Case Fungsional, Widget Test, dan Uji Regresi (10 Skenario)

| ID | Skenario | Kondisi Awal | Langkah Pengujian | Expected Result | Actual Result | Status |
| :-: | :--- | :--- | :--- | :--- | :--- | :-: |
| **TC-01** | Form pemesanan valid disimpan | Halaman terbuka, form kosong, daftar pesanan kosong. | Isi Nama `Nabila Putri`, WA `081234567890`, Porsi `3`, tekan **Simpan Pesanan**. | Data tersimpan satu kali (`Daftar Pesanan (1)`), total harga dihitung (`Rp75000`), dan form dikosongkan kembali. | **Sesuai:** Pesanan `#1` atas nama `Nabila Putri (3 porsi)` tampil di daftar dengan total `Rp75000` dan form ter-reset. | **Lulus** |
| **TC-02** | Field wajib dikosongkan | Halaman terbuka, kolom Nama dan WA kosong. | Biarkan Nama dan WA kosong, tekan **Simpan Pesanan**. | Pesan error *"Nama pemesan wajib diisi."* dan *"Nomor WhatsApp wajib diisi."* tampil; tidak ada data tersimpan. | **Sesuai (Terverifikasi `WT-01`):** Kedua pesan validasi muncul di bawah kolom dan daftar tetap kosong. | **Lulus** |
| **TC-03** | Format nomor WhatsApp tidak valid | Halaman terbuka, Nama terisi valid. | Isi WA dengan `998877`, tekan **Simpan Pesanan**. | Pesan *"Format nomor WhatsApp tidak valid (contoh: 081234567890)."* tampil dan pesanan ditolak. | **Sesuai (Terverifikasi `WT-02`):** Pesan panduan format WhatsApp muncul dan pesanan tidak ditambahkan ke daftar. | **Lulus** |
| **TC-04** | Tombol simpan ditekan dua kali cepat (*Double-Tap*) | Form sudah terisi data pelanggan valid. | Tekan tombol **Simpan Pesanan** dua kali berturut-turut dalam jeda `< 300 ms`. | Saat tap pertama, tombol berubah menjadi `Menyimpan...` dan nonaktif sehingga tap kedua diabaikan; hanya **1** pesanan dibuat. | **Sesuai (Terverifikasi `WT-03`):** Setelah perbaikan `BUG-01`, hanya satu pesanan yang tercatat pada `Daftar Pesanan (1)`. | **Lulus** |
| **TC-05** | Jumlah porsi di luar batas (`0` atau `> 50`) | Form terbuka, Nama & WA terisi valid. | Isi Jumlah Porsi dengan `0`, lalu uji ulang dengan `51`, tekan **Simpan Pesanan**. | Pesan *"Jumlah porsi harus antara 1 sampai 50 porsi."* tampil dan penyimpanan dibatalkan. | **Sesuai (Terverifikasi `UT-02`):** Angka `0` dan `51` ditolak dengan pesan batas rentang porsi yang jelas. | **Lulus** |
| **TC-06** | Hapus item setelah urutan daftar dibalik | Terdapat 2 pesanan (`#1 Rani` dan `#2 Dina`). | Tekan **Balik Urutan Daftar**, lalu tekan ikon hapus pada pesanan `#1 Rani`. | Pesanan `#1 Rani` terhapus dari daftar, sedangkan pesanan `#2 Dina` tetap bertahan. | **Sesuai (Terverifikasi `WT-04`):** Setelah perbaikan `BUG-02` menggunakan `ValueKey` dan `removeWhere` berbasis ID, item yang dihapus akurat. | **Lulus** |
| **TC-07** | Simulasi gangguan koneksi / error server | Halaman pemesanan terbuka. | Tekan tombol **Uji Error** untuk mensimulasikan kegagalan komunikasi ke server dapur. | Kotak pesan error ramah pengguna tampil tanpa stack trace internal dan form tetap dapat digunakan kembali. | **Sesuai:** Kotak error *"Gagal terhubung ke server dapur. Silakan periksa koneksi dan tekan Simpan kembali."* tampil jelas. | **Lulus** |
| **TC-08** | Nama pemesan kurang dari 3 karakter | Form terbuka, WA & porsi valid. | Isi Nama dengan `Ai` (2 huruf), tekan **Simpan Pesanan**. | Pesan *"Nama pemesan minimal 3 karakter."* tampil dan data tidak disimpan. | **Sesuai (Terverifikasi `UT-01`):** Input `Ai` ditolak dan pesan batas panjang minimal ditampilkan. | **Lulus** |
| **TC-09** | Pembatalan pemilihan foto lampiran (`null`) | Fitur lampiran foto (Tugas 11) sudah memuat 1 gambar. | Buka pemilih galeri lalu tekan tombol **Cancel / Batal**. | Foto sebelumnya tetap dipertahankan di layar dan tidak muncul pesan error merah. | **Sesuai:** State foto sebelumnya tetap aman dan muncul `SnackBar` konfirmasi pembatalan netral. | **Lulus** |
| **TC-10** | Permission kamera ditolak pengguna | Izin kamera diblokir pada pengaturan situs Chrome. | Tekan tombol **Ambil Foto (Kamera)** pada halaman lampiran bukti bayar. | Aplikasi tidak *crash*, menampilkan informasi alasan kebutuhan izin kamera dan tombol pemulihan lewat galeri. | **Sesuai:** Kotak informasi penolakan izin tampil dengan panduan pengaturan dan tombol **Coba Lagi via Galeri**. | **Lulus** |