# Bukti Pemeriksaan Build dan Verifikasi Candidate Release (`v1.0.0-rc.1`)

| Pemeriksaan | Perintah yang Dijalankan | Hasil Aktual | Status |
| :--- | :--- | :--- | :---: |
| **Dependency & Paket** | `flutter pub get` | `Got dependencies!` tanpa konflik versi. | **Lulus** |
| **Static Analysis** | `flutter analyze` | `No issues found!` (0 error, 0 warning). | **Lulus** |
| **Widget & Integration Test** | `flutter test` | `00:02 +3: All tests passed!` (`IT-01`, `IT-02`, `IT-03` lulus). | **Lulus** |
| **Build Web Release** | `flutter build web --release` | `Compiling lib/main.dart for the Web...` selesai ke direktori `build/web`. | **Lulus** |
| **Build & Uji Android APK** | `flutter build apk --release` & `flutter install` | Berkas `build/app/outputs/flutter-apk/app-release.apk` berhasil dibangun, dipasang pada emulator Android, dan seluruh 7 langkah uji penerima berjalan normal. | **Lulus** |