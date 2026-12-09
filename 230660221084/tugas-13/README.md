# Tugas 13 — Testing, Debugging, dan Perbaikan (Kumo Mentai)

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Mata Kuliah** | USA-WP2360241 — Pemrograman Aplikasi Bergerak |
| **Domain Sistem Informasi** | Usaha Mikro Dimsum Mentai (**Kumo Mentai**) |

---

## 1. Perintah Verifikasi Kode

Jalankan perintah berikut secara berurutan di dalam direktori project (`tugas-13/`):

1. **Mengunduh dependensi project:**
   ```bash
   flutter pub get
   ```
2. **Menjalankan analisis statis (*Static Analysis*):**
   ```bash
   flutter analyze
   ```
   *Hasil aktual:* `No issues found!`
3. **Menjalankan pengujian otomatis (*Unit Test* & *Widget Test*):**
   ```bash
   flutter test
   ```
   *Hasil aktual:* `00:02 +6: All tests passed!` (2 unit test validator + 4 widget test & uji regresi lulus).
4. **Menjalankan pengujian fungsional manual di peramban Chrome:**
   ```bash
   flutter run -d chrome
   ```

---

## 2. Ringkasan Cakupan Pengujian

* **Static Analysis (`flutter analyze`):** Memastikan tidak ada kesalahan tipe data, variabel tidak terpakai, atau pelanggaran aturan lint Dart.
* **Unit Test (`test/pesanan_widget_test.dart` — `UT-01`, `UT-02`):** Menguji logika murni `PesananValidator` untuk input kosong, batas panjang nama, format nomor WhatsApp Indonesia, dan rentang jumlah porsi `1–50`.
* **Widget Test & Uji Regresi (`test/pesanan_widget_test.dart` — `WT-01` s.d. `WT-04`):** Mensimulasikan interaksi pengguna (`enterText`, `tap`, `pump`) untuk memastikan validasi form tampil, perlindungan *double-tap* tombol simpan (`BUG-01`) bekerja, dan penghapusan item berbasis ID (`BUG-02`) tetap akurat saat urutan daftar berubah.

---

## 3. Batasan Pengujian

1. Pengujian otomatis pada `flutter test` berjalan di lingkungan simulasi headless Dart VM tanpa antarmuka perangkat keras asli, sehingga skenario yang bergantung pada permission kamera sistem operasi atau peramban (`TC-09` dan `TC-10`) diverifikasi melalui pengujian fungsional manual pada Google Chrome.
2. Backend pada tahap ini masih disimulasikan dengan jeda lokal (`Future.delayed`) sehingga pengujian integrasi penuh terhadap server API produksi maupun basis data nyata belum tercakup pada suite `flutter test`.

---

Deklarasi penggunaan AI: Gemini — membantu menyusun struktur widget test dengan flutter_test dan memeriksa skenario regresi double-tap serta penghapusan item berbasis ValueKey; eksekusi flutter analyze, flutter test, perbaikan bug, dan pengisian laporan pengujian dilakukan serta diverifikasi oleh penulis.