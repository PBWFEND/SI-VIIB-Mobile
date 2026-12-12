# Refleksi Pembelajaran — Tugas 13

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | Gilang Nugraha Priyadi |
| **NPM** | 240160222059 |
| **Kelas** | SI-VIIB |

---

## Refleksi Tiga Kalimat

Pengujian sistematis menggunakan `flutter test` dan skenario manual membuktikan bahwa fitur yang tampak berjalan normal pada jalur sukses tetap dapat menyimpan celah bug kritis seperti duplikasi data pesanan saat tombol simpan ditekan dua kali dengan cepat (`BUG-01`). Dengan menerapkan debugging berbasis bukti—mereproduksi masalah, menambahkan pengunci state `_sedangMenyimpan`, dan menjalankan kembali seluruh pengujian regresi (`WT-01` hingga `WT-04`)—perbaikan bug dapat dipastikan tidak merusak validasi input yang sudah berjalan sebelumnya. Untuk tahap integrasi akhir menuju Pertemuan 14, pengujian perlu diperluas ke skenario integrasi menyeluruh antar-halaman agar konsistensi antarmuka tetap terjaga di seluruh alur aplikasi Generasi Coffee.