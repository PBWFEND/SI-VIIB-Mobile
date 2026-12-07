# Catatan Verifikasi Build

## 1. Verifikasi Web (Berhasil)
- Perintah: `flutter run -d chrome`
- Status: **Berhasil**. Aplikasi berjalan normal pada target web (Chrome).
- Bukti: Terdapat file `screenshot-mobile.png` dan `screenshot-desktop.png` di direktori utama tugas.

## 2. Verifikasi Android (Tidak Dapat Dijalankan)
- Perintah: `flutter build apk --release`
- Status: **Gagal / Tidak Dapat Dijalankan**.
- Pesan Error: 
  `[!] No Android SDK found. Try setting the ANDROID_HOME environment variable.`
- Kendala: Laptop pengembang belum terinstal Android Studio / Android SDK. 
- Sesuai instruksi dosen, pengujian tidak dipaksakan dan hasil ini dicatat secara jujur apa adanya. Aplikasi hanya diuji pada target Web.