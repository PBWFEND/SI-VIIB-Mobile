# Refleksi Pembelajaran — Tugas 15

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | Gilang Nugraha Priyadi |
| **NPM** | 240160222059 |
| **Kelas** | SI-VIIB |

---

## Refleksi Tiga Kalimat

Hasil pengujian paling penting pada Tugas 15 adalah verifikasi sinkronisasi data antara halaman daftar, detail, dan form melalui satu sumber data `PesananRepository` (`IT-01` s.d. `IT-03` lulus dan `flutter analyze` bebas error) karena membuktikan bahwa seluruh alur operasional utama Generasi Coffee berjalan konsisten tanpa kehilangan data maupun *overflow* tampilan. Batasan utama yang masih perlu diperbaiki adalah sifat penyimpanan data yang masih berada di memori sementara (hilang saat halaman dimuat ulang) serta belum digabungkannya fitur lampiran bukti pembayaran QRIS ke dalam alur detail pesanan utama. Tindakan utama yang akan dilakukan sebelum pengumpulan final UAS pada Pertemuan 16 adalah menambahkan persistensi penyimpanan lokal pada `PesananRepository`, menambahkan dialog konfirmasi hapus pesanan, serta menyatukan fitur lampiran bukti pembayaran ke dalam satu aplikasi final yang siap diuji menyeluruh.

Deklarasi penggunaan AI: Gemini — membantu menyusun struktur dokumentasi penggunaan, pemetaan kebutuhan, dan kerangka tabel pengujian; seluruh skenario pengujian dijalankan langsung oleh penulis dan hasil aktualnya dicatat apa adanya.