# Refleksi — Tugas 12

- **Nama:** Intan Nurdewi Sekarnasih
- **NIM:** 230660221089
- **Kelas:** SI-VIIB

Risiko keamanan paling penting pada project **LabKit Mobile** adalah pengiriman data pengajuan yang tidak tervalidasi di server serta potensi kebocoran token/izin kamera apabila dikelola secara sembarangan. Mitigasi yang dipilih adalah menerapkan lima validator ketat di sisi client, memastikan seluruh endpoint menggunakan HTTPS, menerapkan prinsip *least privilege* pada permission kamera, dan tidak pernah menulis kredensial maupun detail internal server ke source code atau pesan error. Hal yang masih perlu diperbaiki adalah mengintegrasikan `flutter_secure_storage` bersama mekanisme login/logout serta otorisasi peran mahasiswa dan laboran saat backend Sistem Informasi resmi sudah tersedia.

Deklarasi penggunaan AI: Gemini — membantu merumuskan tabel security checklist, validasi input client/server, kode validator Flutter, serta jawaban Quiz Pertemuan 12; pengujian dan verifikasi berkas dilakukan oleh penulis.