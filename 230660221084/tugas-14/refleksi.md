# Refleksi Tugas 14 — Integrasi Project dan Candidate Release

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Domain Sistem Informasi** | Usaha Mikro Dimsum Mentai (**Kumo Mentai**) |

---

## Refleksi Integrasi dan Penyempurnaan UI/UX

Integrasi fitur-fitur Kumo Mentai menjadi satu alur utuh membuktikan bahwa penggunaan satu model data terpadu (`PesananKumo`) dan satu sumber data (`PesananRepository`) sangat penting untuk mencegah ketidaksinkronan status antara halaman Form, Detail, dan Daftar Pesanan. Penyempurnaan UI/UX melalui tema Material 3, tata letak responsif `LayoutBuilder` pada lebar 400 px dan 900 px, pembedaan keadaan kosong dan gagal, serta target sentuh minimal 48 piksel menghasilkan versi kandidat rilis `1.0.0-rc.1` yang siap diuji oleh penguji lain. Hal yang masih perlu disempurnakan sebelum rilis final adalah melengkapi instalasi Android SDK untuk menguji build APK pada emulator Android serta menghubungkan `PesananRepository` dengan penyimpanan persisten atau backend API produksi.

---

Deklarasi penggunaan AI: Gemini — membantu mereview pola LayoutBuilder responsif dan kelengkapan checklist UI/UX; pengkodean integrasi, pengujian skenario penerima, dan verifikasi build web dilakukan serta diverifikasi oleh penulis.