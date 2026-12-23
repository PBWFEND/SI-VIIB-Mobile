# Catatan Rilis — LabKit Mobile (`1.0.0-rc.1`)

- **Nama:** Intan Nurdewi Sekarnasih
- **NIM:** 230660221089
- **Kelas:** SI-VIIB

---

| Bagian | Isi |
|:-------|:----|
| **Versi** | `1.0.0-rc.1` |
| **Tanggal build** | 16 Desember 2026 |
| **Target** | Web (Chrome) dan Emulator Android |
| **Fitur utama** | Daftar & filter status pengajuan, detail pengajuan berbasis `id` unik, form pengajuan dengan 5 validator input, lampiran foto kamera/galeri (`image_picker`), serta integrasi REST API simulasi dengan error handling. |
| **Perbaikan pada versi ini** | Perbaikan syntax error `halaman-api.dart` (`BUG-01`), penambahan guard *double submit* `_sedangMengirim` (`BUG-02`), penyeragaman tema Material 3 (`ColorScheme` teal), serta penyesuaian tata letak responsif `LayoutBuilder` (breakpoint 720 px). |
| **Batasan pengujian** | API masih menggunakan mock publik (`jsonplaceholder.typicode.com`). Pengujian fitur kamera langsung dan dialog permission OS memerlukan emulator/perangkat Android yang telah dikonfigurasi. |
| **Cara menjalankan** | `flutter pub get` lalu `flutter run -d chrome` (web) atau `flutter build apk --release` (Android). |
| **Versi Flutter dan Dart** | *(Isi sesuai output `flutter --version` pada komputer Anda sebelum push)* |