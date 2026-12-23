# Refleksi — Tugas 14

- **Nama:** Intan Nurdewi Sekarnasih
- **NIM:** 230660221089
- **Kelas:** SI-VIIB

Bagian paling menantang dalam menyiapkan *candidate release* **LabKit Mobile** (`1.0.0-rc.1`) adalah menyatukan fitur-fitur yang sebelumnya dikembangkan terpisah pada Tugas 7–13 agar memakai satu model data `DataPengajuan`, satu `enum StatusPengajuan`, dan satu tema visual Material 3 yang konsisten. Penerapan `LayoutBuilder` dengan titik henti 720 piksel serta pemisahan *loading*, *empty state*, dan *error state* membuat aplikasi tetap nyaman dipakai baik pada layar sempit (400 px) maupun lebar (900 px). Ke depannya sebelum rilis final, saya perlu melengkapi pengujian langsung pada emulator/perangkat Android fisik serta menghubungkan aplikasi ke backend resmi kampus yang mendukung autentikasi aman.

Deklarasi penggunaan AI: Gemini — membantu menyusun struktur dokumentasi integrasi, checklist UI/UX, catatan rilis `1.0.0-rc.1`, skenario uji penerima, serta jawaban Quiz Pertemuan 14; hasil build, pengujian, dan verifikasi kode dilakukan oleh penulis.