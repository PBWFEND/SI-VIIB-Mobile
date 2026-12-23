# TINDAK LANJUT SIPUSKAM

## 1. Pendahuluan

Dokumen tindak lanjut ini disusun berdasarkan hasil pengembangan dan pengujian aplikasi SIPUSKAM (Sistem Informasi Perpustakaan Kampus) pada Tugas Pertemuan 15. Tujuannya adalah mencatat keterbatasan yang ditemukan serta menentukan rencana perbaikan dan penyempurnaan aplikasi sebelum pelaksanaan UAS.

## 2. Daftar Temuan dan Keterbatasan

| No. | Temuan/Keterbatasan | Dampak | Prioritas | Status |
|---|---|---|---|---|
| 1 | Fitur pengubahan data buku belum tersedia. | Petugas belum dapat memperbarui informasi buku yang sudah tersimpan melalui fitur edit. | Sedang | Belum dikerjakan |
| 2 | Fitur login dan autentikasi pengguna belum diterapkan. | Aplikasi belum memiliki mekanisme identifikasi dan pembagian hak akses pengguna. | Rendah | Belum diterapkan |
| 3 | Penamaan beberapa file belum mengikuti standar `lower_case_with_underscores`. | Pemeriksaan `flutter analyze` menampilkan 12 informasi terkait penamaan file. | Rendah | Perlu perapian |
| 4 | Pengujian belum dilakukan pada berbagai perangkat Android fisik. | Kompatibilitas pada perangkat dengan spesifikasi dan ukuran layar berbeda belum dapat dipastikan. | Sedang | Belum diuji |
| 5 | Pengujian performa dalam skala besar belum dilakukan. | Performa aplikasi ketika digunakan dengan jumlah data yang lebih banyak belum diketahui. | Rendah | Belum diuji |

## 3. Rencana Tindak Lanjut

| No. | Rencana Perbaikan | Prioritas | Target |
|---|---|---|---|
| 1 | Mengevaluasi kebutuhan dan kemungkinan penambahan fitur edit data buku. | Sedang | Sebelum UAS |
| 2 | Mengevaluasi kebutuhan autentikasi dan pembagian hak akses pengguna. | Rendah | Pengembangan berikutnya jika diperlukan |
| 3 | Merapikan penamaan file agar mengikuti standar penamaan Dart. | Rendah | Sebelum UAS jika memungkinkan |
| 4 | Melakukan pengujian aplikasi pada perangkat Android tambahan. | Sedang | Sebelum UAS jika perangkat tersedia |
| 5 | Melakukan pengujian tambahan terhadap pengelolaan data dan kestabilan aplikasi. | Rendah | Sebelum UAS jika diperlukan |

## 4. Fokus Penyempurnaan Sebelum UAS

Berdasarkan hasil pengujian, fokus penyempurnaan aplikasi SIPUSKAM adalah:

1. Memastikan fitur utama aplikasi tetap berjalan dengan baik.
2. Meninjau kembali hasil pemeriksaan kode dan merapikan penamaan file jika diperlukan.
3. Memastikan proses build APK release dapat dilakukan kembali.
4. Melakukan pengujian tambahan pada perangkat yang tersedia.
5. Memeriksa kembali dokumentasi dan kelengkapan project sebelum pengumpulan akhir.

## 5. Kesimpulan

Berdasarkan hasil pengujian, aplikasi SIPUSKAM telah berhasil menjalankan fungsi utama yang dikembangkan. Meskipun demikian, masih terdapat beberapa keterbatasan, seperti belum tersedianya fitur edit buku, autentikasi pengguna, dan pengujian pada berbagai perangkat. Temuan tersebut menjadi bahan evaluasi untuk menentukan penyempurnaan aplikasi sebelum UAS dan pengembangan selanjutnya.