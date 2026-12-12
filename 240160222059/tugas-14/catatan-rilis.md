# Catatan Rilis (Release Notes) — Candidate Release

| Bagian | Isi |
| :--- | :--- |
| **Versi** | `1.0.0-rc.1` (`version: 1.0.0-rc.1+1` pada `pubspec.yaml`) |
| **Tanggal Build** | 16 Desember 2026 |
| **Target Platform** | Web (`chrome`) dan Android (`app-release.apk`) |
| **Fitur Utama** | 1. Daftar Antrean Pesanan Generasi Coffee<br>2. Filter Status Pesanan (*Semua*, *Menunggu*, *Sedang Diracik*, *Siap Diambil*)<br>3. Halaman Detail Pesanan & Pembaruan Status Racikan secara Real-Time<br>4. Form Tambah Pesanan Baru dengan Validasi Input & Pencegahan Double-Submit |
| **Perbaikan pada Versi Ini** | • Menyatukan model `PesananCoffee` dan `PesananRepository` sebagai satu sumber data.<br>• Menambahkan tata letak responsif 2 kolom (`LayoutBuilder >= 720 px`) pada Halaman Utama dan Halaman Detail.<br>• Menambahkan keadaan memuat, kosong, dan gagal koneksi beserta tombol pemulihan.<br>• Menstandarkan target sentuh tombol minimal `48 px` dan `tooltip` ikon. |
| **Batasan Pengujian** | Data antrean masih disimpan pada memori lokal aplikasi (`PesananRepository`); pengujian Android dilakukan melalui `flutter run` dan pemasangan `app-release.apk` pada emulator Android (perangkat fisik multi-ukuran belum diuji). |
| **Cara Menjalankan** | • **Mode Web:** `flutter pub get && flutter run -d chrome`<br>• **Mode Android / APK:** `flutter build apk --release` lalu pasang `build/app/outputs/flutter-apk/app-release.apk` pada emulator/perangkat Android. |
| **Versi Flutter & Dart** | Flutter SDK 3.24+ / Dart SDK 3.5+ (`environment: sdk: ^3.5.0`) |