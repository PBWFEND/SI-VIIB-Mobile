# Tugas 15 — Dokumentasi dan Pengujian Project (Kumo Mentai)

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Mata Kuliah** | USA-WP2360241 — Pemrograman Aplikasi Bergerak |
| **Domain Sistem Informasi** | Usaha Mikro Dimsum Mentai (**Kumo Mentai**) |
| **Versi Kandidat Rilis** | `1.0.0-rc.1` (Milestone M9 — Dokumentasi dan Evaluasi Project) |

---

## 1. Ringkasan Project

**Kumo Mentai** adalah aplikasi bergerak berbasis Flutter untuk membantu pengelolaan pemesanan dimsum mentai pada usaha mikro **Kumo Mentai**. Aplikasi ini mengintegrasikan alur pencatatan pesanan pelanggan dengan validasi input berlapis, pemantauan daftar pesanan berdasarkan status pengerjaan dapur (`Menunggu`, `Diproses`, `Diantar`, `Selesai`), pembaruan status pada halaman detail, serta penyesuaian tata letak responsif untuk layar sempit maupun lebar.

---

## 2. Daftar Berkas Tugas 15

Seluruh keluaran dokumentasi dan evaluasi pengujian pada folder `tugas-15/` disusun sebagai berikut:

1. **`README.md`** — Identitas project, daftar berkas tugas, perintah verifikasi, dan deklarasi penggunaan AI.
2. **`dokumentasi-penggunaan.md`** — Panduan lengkap prasyarat, instalasi, konfigurasi, cara menjalankan, alur penggunaan, batasan, dan pemecahan masalah bagi penguji atau pengguna lain.
3. **`pemetaan-kebutuhan.md`** — Pemetaan tujuh kebutuhan utama sistem ke halaman dan komponen kode, diagram arsitektur aplikasi, serta empat keputusan teknis utama.
4. **`catatan-pengujian.md`** — Catatan hasil pengujian fungsional dan otomatis (`TC-01` s.d. `TC-10`) lengkap dengan prasyarat, langkah pengujian, hasil harapan, hasil aktual, dan status.
5. **`bukti-pengujian/`** — Folder berisi log keluaran perintah verifikasi (`log-verifikasi-dan-pengujian.md`) dan tangkapan layar aplikasi saat dijalankan pada Google Chrome.
6. **`tindak-lanjut.md`** — Daftar temuan dari hasil pengujian yang diprioritaskan (`Tinggi`, `Sedang`, `Rendah`) beserta rencana perbaikan sebelum pengumpulan UAS.
7. **`refleksi.md`** — Refleksi tiga kalimat mengenai hasil pengujian paling penting, batasan yang masih ada, dan rencana tindakan utama sebelum UAS.

---

## 3. Verifikasi Singkat Project

Pengujian dan pemeriksaan kode dilakukan terhadap aplikasi terintegrasi versi `1.0.0-rc.1` (pada folder `tugas-14/`):

```bash
flutter pub get
flutter analyze
flutter test
flutter run -d chrome
```

* **Status `flutter analyze`:** `No issues found!`
* **Status `flutter test`:** `All tests passed!` (3 skenario pengujian otomatis alur terintegrasi dan tata letak responsif lulus).

---

Deklarasi penggunaan AI: Gemini — membantu merapikan struktur dokumentasi penggunaan, pemetaan kebutuhan ke arsitektur, dan pengelompokan daftar tindak lanjut sesuai template pertemuan; seluruh pengujian aplikasi, pengambilan tangkapan layar bukti, pencatatan hasil aktual, dan penentuan prioritas perbaikan dilakukan serta diverifikasi oleh penulis.