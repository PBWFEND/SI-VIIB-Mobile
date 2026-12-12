# Daftar Tindak Lanjut Perbaikan Menjelang UAS — Tugas 15

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | Gilang Nugraha Priyadi |
| **NPM** | 240160222059 |
| **Kelas** | SI-VIIB |
| **Domain Pilihan** | Usaha Mikro — Generasi Coffee |

---

## Tabel Temuan Pengujian dan Rencana Tindak Lanjut

| No. | Temuan dan Bukti | Prioritas | Tindakan Perbaikan Sebelum UAS (Pertemuan 16) | Status |
| :---: | :--- | :---: | :--- | :---: |
| 1 | **Data antrean belum tersimpan permanen saat aplikasi di-refresh** (tercatat pada batasan `dokumentasi-penggunaan.md` bagian 7 & `catatan-pengujian.md` bagian 5). | **Tinggi** | Menambahkan mekanisme persistensi penyimpanan lokal (misalnya `shared_preferences` atau penyimpanan terstruktur JSON lokal) pada `PesananRepository` agar data pesanan tidak hilang ketika peramban dimuat ulang. | **Proses** |
| 2 | **Pengujian langsung pada perangkat fisik Android (`TC-08`) belum dijalankan** (tercatat pada `catatan-pengujian.md` baris `TC-08` dengan status *Belum diuji*). | **Sedang** | Menginstal berkas `app-release.apk` ke perangkat fisik Android (atau emulator Android API 34) serta melampirkan bukti hasil aktual pengujian layar sentuh sebelum pengumpulan final UAS. | **Belum** |
| 3 | **Integrasi modul bukti pembayaran (Tugas 11) dan validasi keamanan (Tugas 12) ke dalam satu navigasi utama** masih terpisah folder per pertemuan. | **Sedang** | Menyatukan tombol lampiran bukti pembayaran QRIS ke dalam `HalamanDetailPesanan` pada build final UAS (Pertemuan 16) agar seluruh alur dari pemesanan, pembayaran, hingga racikan menyatu dalam satu aplikasi utuh. | **Proses** |
| 4 | **Penambahan dialog konfirmasi sebelum menghapus pesanan** pada `HalamanDetailPesanan` (`lib/main.dart`) untuk mencegah ketidaksengajaan sentuhan barista. | **Rendah** | Menambahkan `AlertDialog` konfirmasi (*"Yakin ingin menghapus pesanan ini?"*) sebelum `repository.hapusPesanan(pesanan.id)` dijalankan. | **Belum** |