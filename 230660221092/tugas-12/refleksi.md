# Refleksi Pengerjaan Tugas 12

- **Nama**: Cecilia Erisca
- **NIM**: 230660221092
- **Kelas**: SI-VIIB

---

1. Risiko keamanan paling penting pada project adalah pengiriman data pengajuan dan token sesi tanpa validasi input yang memadai maupun perlindungan enkripsi HTTPS serta potensi kebocoran token melalui log atau penyimpanan lokal yang tidak aman[cite: 22, 23].
2. Mitigasi yang dipilih adalah menerapkan lima validator input terpusat sebelum pengiriman data, mewajibkan protokol HTTPS pada endpoint, mengelola token sesi melalui abstraksi penyimpanan aman yang dihapus saat logout, serta menyaring pesan error agar tidak menampilkan informasi sensitif[cite: 22, 23].
3. Hal yang masih perlu diperbaiki adalah mengintegrasikan aplikasi dengan backend HTTPS kampus yang sesungguhnya beserta implementasi `flutter_secure_storage` dan mekanisme pembaruan token (*refresh token*) pada perangkat seluler[cite: 22, 23].

---

Deklarasi penggunaan AI: Gemini — membantu meninjau kesesuaian item security checklist dengan risiko aplikasi mobile; pengujian validator dan penyusunan refleksi diverifikasi oleh penulis[cite: 22, 23].