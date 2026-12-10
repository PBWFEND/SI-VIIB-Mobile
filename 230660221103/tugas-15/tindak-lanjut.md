# Daftar Tindak Lanjut Perbaikan Sebelum UAS — Kantin Kampus Digital

* **Nama:** Reina Anatasya Kusumah Putri
* **NIM:** 230660221103
* **Kelas:** SI-VIIB

---

## Tabel Temuan dan Rencana Tindak Lanjut

| No. | Temuan dan Bukti | Prioritas | Tindakan Perbaikan | Status |
| :-: | :--- | :---: | :--- | :---: |
| 1 | **Persistensi data antrean saat halaman dimuat ulang:** Pada pengujian `TC-01` s.d. `TC-03`, data baru (`KTN-004`) tersimpan di memori sesi aktif tetapi kembali ke 3 data awal apabila browser di-refresh (`dokumentasi-penggunaan.md` Bagian 7). | **Tinggi** | Menghubungkan penyimpanan daftar pesanan ke penyimpanan lokal persisten (`shared_preferences`) atau endpoint REST API agar riwayat pesanan tetap bertahan meskipun aplikasi dimuat ulang sebelum pengumpulan UAS. | **Proses** |
| 2 | **Pengujian target perangkat Android (`TC-08`):** Build web release telah terverifikasi, namun pemasangan dan pengujian APK pada emulator/perangkat Android belum dijalankan (`catatan-pengujian.md` Bagian 2). | **Sedang** | Menyiapkan Android SDK & emulator lokal, menjalankan `flutter build apk --release`, serta menguji alur utama dan tampilan layar sentuh pada emulator Android sebelum UAS. | **Belum** |
| 3 | **Fitur penghapusan atau pembatalan pesanan pada halaman terintegrasi:** Pada versi `1.0.0-rc.1`, pengguna dapat menambah pesanan dan mengubah statusnya, tetapi tombol pembatalan pesanan (`Menunggu` → `Dibatalkan`) belum disediakan pada panel detail. | **Rendah** | Menambahkan opsi status `Dibatalkan` beserta dialog konfirmasi pada panel detail pesanan agar siklus hidup pesanan semakin lengkap. | **Belum** |