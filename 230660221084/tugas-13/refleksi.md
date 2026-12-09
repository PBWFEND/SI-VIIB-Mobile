# Refleksi Tugas 13 — Testing, Debugging, dan Perbaikan

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Domain Sistem Informasi** | Usaha Mikro Dimsum Mentai (**Kumo Mentai**) |

---

## Refleksi Pengujian dan Debugging

Proses pengujian dan debugging pada project Kumo Mentai membuktikan bahwa fitur yang tampak berjalan normal tetap berisiko menghasilkan data pesanan ganda akibat klik ganda pada tombol simpan maupun kesalahan penghapusan item ketika urutan daftar berubah. Dengan menerapkan debugging berbasis bukti melalui reproduksi skenario dan menulis widget test otomatis menggunakan `flutter_test`, setiap perbaikan kode pada tombol simpan (`_sedangMenyimpan`) dan penghapusan berbasis `ValueKey` dapat diverifikasi secara objektif sekaligus menjaga fitur lain dari regresi. Ke depannya, cakupan pengujian perlu diperluas ke integration test dengan layanan backend nyata serta pengujian langsung pada perangkat Android fisik untuk memastikan stabilitas menyeluruh sebelum rilis akhir.

---

Deklarasi penggunaan AI: Gemini — membantu menjelaskan penggunaan pump dan ValueKey pada widget test Flutter; penulisan test case, reproduksi bug, perbaikan kode, dan verifikasi hasil flutter test dilakukan serta diverifikasi oleh penulis.