# Refleksi Pengerjaan Tugas 13

- **Nama**: Cecilia Erisca
- **NIM**: 230660221092
- **Kelas**: SI-VIIB

---

Penyusunan test case sebelum melakukan pengujian membantu saya menemukan celah perilaku aplikasi di luar alur normal, terutama risiko duplikasi data ketika tombol simpan ditekan berulang kali secara cepat[cite: 26]. Melalui proses debugging berbasis bukti dan penulisan widget test otomatis dengan `flutter_test`, penyebab masalah pada pengelolaan state `_sedangMenyimpan` dapat diperbaiki secara terukur tanpa merusak fungsi validasi yang sudah berjalan baik[cite: 26]. Setelah seluruh perbaikan selesai, pengujian regresi dan pemeriksaan `flutter analyze` memastikan kualitas kode tetap bersih dan siap dilanjutkan ke tahap integrasi akhir proyek[cite: 26].

---

Deklarasi penggunaan AI: Gemini — membantu menjelaskan penggunaan tester.pump pada simulasi jeda asinkron di widget test; penulisan test case, perbaikan bug, dan verifikasi hasil dijalankan oleh penulis[cite: 26].