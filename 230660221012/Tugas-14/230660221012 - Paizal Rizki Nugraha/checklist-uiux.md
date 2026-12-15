# Checklist UI/UX — APK Catatan

Panduan tugas meminta kolom Sebelum dan Sesudah diisi berdasarkan kondisi nyata. Karena aplikasi belum dijalankan pada perangkat dan belum tersedia screenshot pembanding, status visual di bawah tidak direkayasa; lengkapi setelah pengukuran dan pengambilan bukti.

| No. | Pemeriksaan | Sebelum | Sesudah | Bukti |
|:---:|:---|:---|:---|:---|
| 1 | Warna dan tipografi dari tema | Belum diverifikasi pada project asal | Kandidat memakai `ThemeData` Material 3 dengan seed indigo; perlu inspeksi visual | Screenshot halaman utama |
| 2 | Hierarki judul, informasi, dan aksi | Belum diverifikasi | Judul halaman, daftar, metadata kategori, dan tombol aksi dipisahkan; perlu inspeksi visual | Screenshot daftar/detail |
| 3 | Tata letak pada lebar 400 piksel | Belum diukur | Layout menggunakan padding responsif dan lebar konten maksimum 900; wajib diuji pada viewport 400 px | Screenshot viewport 400 px |
| 4 | Tata letak pada lebar 900 piksel | Belum diukur | Konten dibatasi maksimum 900 px dan form/detail maksimum 600/700 px; wajib diuji pada viewport 900 px | Screenshot viewport 900 px |
| 5 | Keadaan memuat, kosong, dan gagal | Belum diverifikasi | Kondisi kosong dan hasil pencarian kosong ditampilkan; loading/error layanan nyata belum diintegrasikan | Screenshot kondisi kosong; catatan simulasi error bila ditambahkan |
| 6 | Target sentuh minimal 48 piksel | Belum diukur | Menggunakan komponen Material standar; ukuran target perlu diukur/diinspeksi pada emulator | Screenshot/hasil inspeksi widget |
| 7 | Label ikon dan kontras teks | Belum diverifikasi | Tombol ikon memiliki tooltip; kontras tema perlu diperiksa pada perangkat | Screenshot dan hasil pemeriksaan kontras |

## Perbaikan yang diterapkan pada kandidat

- Tema warna Material 3 dipusatkan melalui `ThemeData`.
- Lebar konten dibatasi dan padding berubah pada breakpoint 700 px.
- Form diberi validasi, batas panjang input, dan label aksi.
- Tombol ikon informasi, hapus pencarian, dan navigasi memiliki tooltip/label.
- Penghapusan memerlukan konfirmasi.
- Kondisi daftar kosong dan pencarian tanpa hasil memiliki pesan yang jelas.

Catatan: daftar di atas menjelaskan implementasi pada kandidat kode ini, bukan klaim bahwa seluruh pemeriksaan visual sudah lulus.
