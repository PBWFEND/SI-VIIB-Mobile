# Refleksi Tugas 15 — Dokumentasi dan Pengujian Project

* **Nama:** Reina Anatasya Kusumah Putri
* **NIM:** 230660221103
* **Kelas:** SI-VIIB

---

## Refleksi Pembelajaran

1. Hasil pengujian paling penting pada evaluasi ini adalah terbuktinya konsistensi aliran data antara halaman daftar, panel detail, filter status, dan form pemesanan pada dua ukuran layar (`400px` dan `900px`) tanpa terjadi `RenderFlex overflow` maupun ketidaksinkronan status.
2. Batasan utama yang masih ditemukan adalah data antrean pesanan pada versi `1.0.0-rc.1` masih disimpan pada memori sesi aktif sehingga belum persisten ketika browser dimuat ulang, serta pengujian langsung pada emulator/perangkat Android (`TC-08`) belum dijalankan.
3. Tindakan utama yang akan dilakukan sebelum UAS adalah menambahkan persistensi penyimpanan data agar riwayat pesanan tidak hilang saat halaman dimuat ulang serta menyelesaikan verifikasi build APK pada emulator Android.

---

Deklarasi penggunaan AI: Gemini — membantu menyusun kerangka dokumentasi penggunaan dan pemetaan keputusan teknis; pengujian aktual dan penentuan tindak lanjut diverifikasi oleh penulis.