# Skenario Uji Penerima (Candidate Release `1.0.0-rc.1`) — LabKit Mobile

- **Nama**: Cecilia Erisca
- **NIM**: 230660221092
- **Kelas**: SI-VIIB

---

| Langkah | Tindakan | Hasil yang diharapkan | Hasil aktual | Status |
|:--------|:---------|:----------------------|:-------------|:------:|
| **1** | Buka aplikasi (`flutter run -d chrome` atau hasil build web release). | Halaman utama tampil tanpa error dengan tema teal Material 3, judul aplikasi jelas, dan indikator memuat muncul singkat sebelum daftar tampil. | Halaman awal tampil bersih tanpa error konsol dan daftar pengajuan awal dimuat dengan baik. | **Lulus** |
| **2** | Periksa alur tambah data: tekan tombol **Tambah Pengajuan**, isi seluruh field dengan data valid, lalu tekan **Simpan Pengajuan**. | Formulir memvalidasi input, tombol berubah menjadi nonaktif saat menyimpan, lalu data baru langsung muncul di `HalamanDaftarPengajuan` tanpa perlu muat ulang manual. | Data baru langsung tampil di urutan teratas daftar dan tidak terjadi duplikasi saat tombol ditekan cepat. | **Lulus** |
| **3** | Pilih salah satu item pada daftar untuk membuka `HalamanDetailPengajuan`. | Halaman detail menampilkan informasi yang identik (nama alat, pemohon, durasi, status) sesuai `id` unik item yang diklik. | Data pada halaman detail sesuai sepenuhnya dengan item yang dipilih pada daftar. | **Lulus** |
| **4** | Pada halaman detail, ubah status pengajuan dari `Menunggu` menjadi `Disetujui`, lalu kembali ke halaman daftar. | Status pada halaman detail berubah menjadi `Disetujui` dan pada halaman daftar ikut terbarui menjadi `Disetujui`. | Status langsung sinkron antara halaman detail dan halaman daftar. | **Lulus** |
| **5** | Gunakan filter status `Ditolak` ketika belum ada data berstatus ditolak. | Aplikasi menampilkan keadaan **kosong** yang informatif beserta tombol untuk mereset filter, bukan pesan error merah. | Pesan keadaan kosong tampil jelas dan daftar kembali penuh saat filter direset ke `Semua`. | **Lulus** |
| **6** | Ubah ukuran jendela peramban ke lebar **400 piksel**, lalu perlebar ke **900 piksel**. | Pada 400px tampil satu kolom tanpa `RenderFlex overflowed`; pada 900px tampil tata letak dua kolom (daftar/filter di kiri dan detail di kanan). | Peralihan tata letak responsif berjalan mulus pada kedua ukuran layar tanpa teks terpotong. | **Lulus** |