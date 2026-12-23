# Checklist UI/UX SIPUSKAM

## 1. Tujuan Pemeriksaan

Pemeriksaan UI/UX dilakukan untuk memastikan tampilan aplikasi SIPUSKAM memiliki desain yang konsisten, mudah digunakan, responsif terhadap ukuran layar, serta memberikan informasi yang jelas kepada pengguna.

## 2. Checklist Perbaikan UI/UX

| No. | Pemeriksaan | Sebelum | Sesudah | Bukti |
|:---:|---|---|---|---|
| 1 | Warna dan tipografi dari tema | Tampilan belum sepenuhnya menggunakan pengaturan tema yang konsisten. | Menggunakan Material Design 3 dengan warna utama biru, navy, dan latar belakang terang. | Screenshot halaman utama |
| 2 | Hierarki judul, informasi, dan aksi | Informasi dan tombol belum sepenuhnya memiliki hierarki visual yang jelas. | Judul, informasi buku, statistik, dan tombol aksi ditata lebih terstruktur. | Screenshot halaman utama |
| 3 | Tata letak pada lebar 400 piksel | Tampilan perlu disesuaikan agar nyaman pada layar sempit. | Tampilan halaman utama, detail buku, dan tambah buku telah diuji pada lebar 400 piksel. | Screenshot layar 400 px |
| 4 | Tata letak pada lebar 900 piksel | Tampilan perlu disesuaikan untuk layar lebih lebar. | Halaman utama telah diuji pada lebar 900 piksel. | Screenshot layar 900 px |
| 5 | Keadaan memuat, kosong, dan gagal | Penanganan kondisi data perlu diperhatikan. | Halaman API dan integrasi menyediakan penanganan loading dan error. | Screenshot halaman API dan integrasi |
| 6 | Target sentuh minimal 48 piksel | Ukuran seluruh target sentuh belum diukur secara khusus. | Perlu pemeriksaan lanjutan terhadap ukuran tombol dan area sentuh. | Screenshot komponen aplikasi |
| 7 | Label ikon dan kontras teks | Label dan kontras belum diperiksa secara menyeluruh. | Menggunakan ikon dan teks dengan tema warna biru serta latar belakang terang. Pemeriksaan aksesibilitas lanjutan masih diperlukan. | Screenshot tampilan aplikasi |

## 3. Perbaikan UI/UX yang Dilakukan

Beberapa penyempurnaan tampilan yang dilakukan pada aplikasi SIPUSKAM antara lain:

1. **Konsistensi warna:** Menggunakan warna utama biru `#2563EB`, navy `#173B67`, dan latar belakang `#F4F7FC`.
2. **Konsistensi komponen:** Menggunakan tema Material Design 3 untuk menyelaraskan tampilan komponen aplikasi.
3. **Hierarki informasi:** Menata judul halaman, informasi buku, statistik, dan tombol agar lebih mudah dipahami.
4. **Responsive layout:** Menggunakan `LayoutBuilder` agar tampilan menyesuaikan ukuran layar.
5. **Penanganan kondisi aplikasi:** Menyediakan tampilan loading dan error pada halaman API dan integrasi.

## 4. Pengujian Responsive Layout

Pengujian dilakukan melalui Chrome DevTools dengan mengubah lebar tampilan.

| Halaman | Lebar 400 px | Lebar 900 px |
|---|---|---|
| Halaman Utama | Berhasil diuji | Berhasil diuji |
| Detail Buku | Berhasil diuji | Belum dikonfirmasi |
| Tambah Buku | Berhasil diuji | Belum dikonfirmasi |

## 5. Kesimpulan

Penyempurnaan UI/UX aplikasi SIPUSKAM dilakukan melalui penerapan tema yang konsisten, penataan hierarki informasi, serta penyesuaian tata letak menggunakan responsive layout. Pengujian pada lebar 400 piksel dan 900 piksel telah dilakukan pada halaman utama. Beberapa pemeriksaan aksesibilitas, seperti ukuran target sentuh dan kontras teks, masih memerlukan verifikasi lebih lanjut.