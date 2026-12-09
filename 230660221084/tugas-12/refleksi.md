# Refleksi Tugas 12 — Validasi dan Keamanan Praktis

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Domain Sistem Informasi** | Usaha Mikro Dimsum Mentai (**Kumo Mentai**) |

---

## Refleksi Keamanan Project

Risiko keamanan paling penting pada project Kumo Mentai adalah pengiriman data pesanan, bukti pembayaran, dan token sesi melalui jalur yang tidak terenkripsi atau manipulasi input transaksi (seperti jumlah porsi dan tanggal pengiriman) apabila aplikasi hanya mengandalkan pemeriksaan di sisi antarmuka pengguna. Mitigasi yang dipilih adalah menerapkan enam validator berlapis pada form Flutter sebelum request dikirim, mewajibkan endpoint HTTPS, mengisolasi pengelolaan token melalui abstraksi penyimpanan aman yang dihapus saat logout, serta membatasi permintaan izin kamera berdasarkan prinsip *least privilege*. Hal yang masih perlu diperbaiki adalah mengganti penyimpanan sesi simulasi dengan `flutter_secure_storage` pada target perangkat seluler serta menghubungkan aplikasi ke backend production yang melakukan validasi otoritatif dan verifikasi *MIME type* berkas di sisi server.

---

Deklarasi penggunaan AI: Gemini — membantu mereview skenario pengujian validator gagal dan struktur tabel security checklist; seluruh implementasi kode, verifikasi analyzer, dan pengisian bukti dilakukan oleh penulis.