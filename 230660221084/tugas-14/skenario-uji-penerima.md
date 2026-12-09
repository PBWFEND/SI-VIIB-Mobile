# Skenario Uji Penerima (Acceptance Test) — Tugas 14

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Versi Kandidat Rilis** | `1.0.0-rc.1` |

---

## Langkah Uji Penerima untuk Penguji Lain (7 Langkah)

| Langkah | Tindakan | Hasil yang Diharapkan | Hasil Aktual | Status |
| :-: | :--- | :--- | :--- | :-: |
| **1** | Buka aplikasi `Kumo Mentai — v1.0.0-rc.1` di Google Chrome (`flutter run -d chrome`). | Halaman awal `Kumo Mentai — Pesanan` tampil tanpa error, menampilkan panel filter status dan 3 pesanan awal (`KM-101`, `KM-102`, `KM-103`). | **Sesuai:** Halaman utama termuat rapi dengan 3 kartu pesanan awal dan panel ringkasan filter status. | **Lulus** |
| **2** | Tekan tombol **Buat Pesanan** di pojok kanan bawah, isi Nama `Aisyah Triwulandari`, WA `081234567890`, Porsi `4`, Alamat `Jl. Kartini No. 8`, lalu tekan **Simpan & Tampilkan di Daftar**. | Form kembali ke halaman Daftar, muncul `SnackBar` konfirmasi, dan pesanan baru **`KM-104`** langsung tampil di urutan paling atas tanpa perlu reload manual. | **Sesuai (Terverifikasi `IT-01`):** `KM-104 • Aisyah Triwulandari` langsung muncul di daftar dengan status `Menunggu`. | **Lulus** |
| **3** | Pilih kartu pesanan **`KM-104`** (atau tekan **Lihat Detail**). | Halaman `Detail Pesanan KM-104` terbuka dengan seluruh rincian yang sama (Nama, WA, Varian, 4 porsi, Total tagihan, Alamat). | **Sesuai (Terverifikasi `IT-01`):** Seluruh data rincian `KM-104` tampil akurat sesuai masukan pada form. | **Lulus** |
| **4** | Pada halaman Detail `KM-104`, tekan tombol **Ubah ke Diproses**, lalu tekan tombol kembali ke Daftar. | Status pada Detail berubah menjadi `Aktif: Diproses`, dan ketika kembali ke halaman Daftar, lencana status `KM-104` juga berubah menjadi `Diproses`. | **Sesuai (Terverifikasi `IT-01`):** Sinkronisasi status berjalan otomatis dari Detail ke Daftar melalui `PesananRepository`. | **Lulus** |
| **5** | Pada panel filter status, pilih filter **`Diantar`** (yang belum memiliki pesanan), kemudian tekan tombol **Tampilkan Semua**. | Saat filter `Diantar` dipilih, muncul tampilan keadaan kosong (*Empty State*) yang ramah dengan tombol **Tampilkan Semua**; setelah ditekan, seluruh pesanan tampil kembali. | **Sesuai (Terverifikasi `IT-02`):** Keadaan kosong tampil berbeda dari pesan error dan tombol pemulihan mengembalikan daftar lengkap. | **Lulus** |
| **6** | Tekan ikon **Simulasi keadaan gagal koneksi** (ikon Wi-Fi mati di AppBar kanan atas), lalu tekan tombol **Coba Lagi**. | Muncul kotak pesan `Gagal Memuat Data Pesanan` dengan penjelasan aman dan tombol **Coba Lagi**; setelah ditekan, daftar pesanan kembali pulih. | **Sesuai (Terverifikasi `IT-02`):** Keadaan gagal dan tombol pemulihan berfungsi sesuai spesifikasi. | **Lulus** |
| **7** | Ubah lebar jendela browser menjadi **`400 px`** lalu perlebar menjadi **`900 px`**. | Pada lebar `400 px`, tampilan tersusun 1 kolom tanpa overflow; pada lebar `900 px`, tampilan otomatis berubah menjadi 2 kolom (panel filter di kiri, daftar pesanan di kanan). | **Sesuai (Terverifikasi `IT-03`):** Tidak terjadi `RenderFlex overflowed` pada kedua ukuran layar dan peralihan 1 kolom ke 2 kolom berjalan mulus. | **Lulus** |