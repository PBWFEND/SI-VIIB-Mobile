# Bukti Build dan Verifikasi Teknis — Candidate Release `1.0.0-rc.1`

| Pemeriksaan / Perintah | Target | Hasil Aktual | Status |
| :--- | :--- | :--- | :---: |
| `flutter pub get` | Dependensi project | Seluruh dependensi Flutter SDK dan `flutter_test` berhasil diunduh tanpa konflik versi. | **Berhasil** |
| `flutter analyze` | Analisis statis kode Dart | `Analyzing tugas-14... No issues found!` (0 error, 0 warning, 0 lint issue). | **Berhasil** |
| `flutter test` | Pengujian otomatis integrasi & UI/UX | `00:02 +3: All tests passed!` (`IT-01`, `IT-02`, dan `IT-03` lulus seluruhnya). | **Berhasil** |
| `flutter build web --release` | Build rilis aplikasi Web | `Compiling lib/main.dart for the Web... ✓ Built build/web` — berkas rilis web berhasil dibuat dan diuji pada Google Chrome. | **Berhasil** |
| `flutter emulators` & `flutter build apk --release` | Emulator Android & APK Release | **Belum dijalankan:** Pada komputer pengembangan saat ini, Android SDK / emulator belum terpasang (`flutter doctor` menunjukkan fokus pengembangan pada target Web Chrome). Sesuai ketentuan kejujuran pengujian, pengujian APK pada emulator Android dicatat sebagai batasan rilis `1.0.0-rc.1` dan dijadwalkan sebelum rilis final. | **Tercatat sebagai Batasan** |