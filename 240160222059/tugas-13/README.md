# Tugas 13 — Testing, Debugging, dan Bug Fixes (Generasi Coffee Mobile)

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | Gilang Nugraha Priyadi |
| **NPM** | 240160222059 |
| **Kelas** | SI-VIIB |
| **Mata Kuliah** | Pemrograman Aplikasi Bergerak (USA-WP2360241) |
| **Domain Pilihan** | Usaha Mikro — Generasi Coffee |

---

## 1. Ringkasan Pengujian & Perbaikan

Pada **Pertemuan 13**, fitur pemesanan **Generasi Coffee Mobile** diuji menggunakan kombinasi **Static Analysis (`flutter analyze`)**, **Unit Test** (`PesananValidator`), **Widget Test** (`HalamanPemesananTeruji`), dan **Manual Functional Test** (8 skenario pada `test-case.md`). Hasil debugging menemukan dan memperbaiki bug duplikasi data akibat klik ganda pada tombol simpan (`BUG-01`) serta penghapusan item berbasis indeks (`BUG-02`), diikuti pengujian regresi otomatis pada `test/widget_test.dart`.

---

## 2. Perintah Verifikasi Kode & Hasil Pemeriksaan

```bash
flutter pub get
flutter analyze
flutter test
flutter run -d chrome
```

* **Hasil `flutter analyze`:** `No issues found!` (0 error, 0 warning).
* **Hasil `flutter test`:** `00:02 +6: All tests passed!` (2 Unit Test + 4 Widget Test lulus seluruhnya).

---

## 3. Batasan Pengujian

Pengujian otomatis pada `test/widget_test.dart` mencakup logika validator terisolasi dan interaksi widget form beserta simulasi latensi asynchronous (`300 ms`). Pengujian integrasi jaringan nyata ke REST API eksternal serta izin perangkat keras kamera/galeri diverifikasi secara terpisah melalui skenario uji manual pada target Web Chrome.

---

## 4. Deklarasi Penggunaan AI

Deklarasi penggunaan AI: Gemini — membantu menyusun struktur skenario `WidgetTester` untuk simulasi klik ganda (`BUG-01`) dan pengujian regresi penghapusan item (`BUG-02`); seluruh kode validator, perbaikan bug, `flutter analyze`, dan `flutter test` dijalankan serta diverifikasi langsung oleh penulis.