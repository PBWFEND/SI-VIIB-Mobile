# Skrip Skenario Uji Penerima (User Acceptance Test) — v1.0.0-rc.1

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | Gilang Nugraha Priyadi |
| **NPM** | 240160222059 |
| **Kelas** | SI-VIIB |

---

## Tabel Skenario Pengujian Penerima

| Langkah | Tindakan Penguji | Hasil yang Diharapkan | Hasil Aktual | Status |
| :---: | :--- | :--- | :--- | :---: |
| **1** | Buka aplikasi Generasi Coffee (`v1.0.0-rc.1`). | Halaman utama terbuka tanpa error, menampilkan `AppBar`, panel ringkasan operasional, dan daftar pesanan awal (`ORD-101`, `ORD-102`). | Halaman utama langsung tampil bersih dengan ringkasan operasional dan 2 pesanan awal. | **Lulus** |
| **2** | Tekan tombol **Pesanan Baru**, isi Nama `Gilang Nugraha`, Meja `Meja 08`, Jumlah `3`, lalu tekan **Simpan ke Antrean**. | Form tervalidasi, kembali ke halaman utama, dan `ORD-103 • Gilang Nugraha` langsung muncul di urutan teratas daftar tanpa muat ulang manual. | `ORD-103 • Gilang Nugraha` langsung muncul di daftar utama dan `SnackBar` konfirmasi tampil (`IT-01` Lulus). | **Lulus** |
| **3** | Klik kartu pesanan `ORD-101 • Raka Pratama`. | Halaman `Detail Pesanan ORD-101` terbuka menampilkan rincian pelanggan, meja, menu, catatan barista, dan status yang sama. | Halaman detail menampilkan data lengkap `ORD-101` sesuai daftar. | **Lulus** |
| **4** | Pada halaman detail, tekan tombol **Tandai Siap Diambil**, lalu tekan tombol kembali (`Back`). | Status pada detail berubah menjadi *Siap Diambil*, dan ketika kembali ke halaman daftar, status `ORD-101` ikut terbarui menjadi *Siap Diambil*. | Status pada halaman detail dan daftar utama langsung sinkron menjadi *Siap Diambil* (`IT-02` Lulus). | **Lulus** |
| **5** | Pada panel filter halaman utama, pilih chip **Sedang Diracik**, lalu pilih **Semua**. | Daftar tersaring hanya menampilkan pesanan berstatus *Sedang Diracik* (atau keadaan kosong bila tidak ada), dan kembali lengkap saat **Semua** dipilih. | Penyaringan berjalan instan tanpa menghilangkan data asli di repository. | **Lulus** |
| **6** | Tekan ikon gangguan koneksi (`wifi_off`) di `AppBar`, amati pesan gagal, lalu tekan **Coba Lagi**. | Muncul kartu pesan error ramah pengguna dengan tombol **Coba Lagi**, dan daftar kembali normal setelah tombol ditekan. | Kartu error tampil jelas dan tombol **Coba Lagi** memulihkan tampilan daftar. | **Lulus** |
| **7** | Ubah lebar jendela Chrome menjadi sempit (`400 px`) dan lebar (`900 px`), serta uji APK pada emulator Android. | Pada `400 px` tampil 1 kolom tanpa overflow; pada `900 px` tampil 2 kolom; pada emulator Android seluruh alur berjalan sama. | Tidak ada `RenderFlex overflowed` pada lebar 400 px maupun 900 px (`IT-03` Lulus), dan APK berjalan stabil di emulator. | **Lulus** |