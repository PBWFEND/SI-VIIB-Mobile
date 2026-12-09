# Refleksi Tugas 15 — Dokumentasi dan Pengujian Project

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Domain Sistem Informasi** | Usaha Mikro Dimsum Mentai (**Kumo Mentai**) |

---

## Refleksi Hasil Pengujian dan Tindak Lanjut

Hasil pengujian yang paling penting adalah keberhasilan alur terintegrasi mulai dari pembuatan pesanan baru dengan validasi berlapis hingga pembaruan status pesanan secara otomatis di halaman daftar (`TC-01` s.d. `TC-08`), karena hal tersebut membuktikan bahwa satu model dan satu sumber data (`PesananRepository`) mampu menjaga konsistensi transaksi utama Kumo Mentai. Batasan yang masih perlu diperbaiki adalah penyimpanan data yang masih bersifat *in-memory* saat halaman browser dimuat ulang (`TC-10`), integrasi langsung komponen unggah foto bukti bayar ke form utama, serta belum dijalankannya pengujian berkas APK pada emulator Android (`TC-09`). Tindakan utama yang akan dilakukan sebelum UAS adalah menyiapkan Android SDK untuk menguji build APK pada emulator Android, menggabungkan fitur lampiran foto bukti pembayaran ke formulir pemesanan utama, dan menambahkan penyimpanan persisten agar riwayat pesanan tetap terjaga.

---

Deklarasi penggunaan AI: Gemini — membantu memeriksa kelengkapan struktur dokumentasi penggunaan dan menyusun format tabel pemetaan kebutuhan sesuai template Pertemuan 15; seluruh pengujian pada Chrome, eksekusi flutter analyze dan flutter test, pencatatan hasil aktual, serta penentuan prioritas tindak lanjut dilakukan serta diverifikasi oleh penulis.