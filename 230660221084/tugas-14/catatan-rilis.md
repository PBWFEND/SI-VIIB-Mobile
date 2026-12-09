# Catatan Rilis Candidate Release — Tugas 14

| Bagian | Isi |
| :--- | :--- |
| **Versi** | `1.0.0-rc.1` |
| **Tanggal Build** | 16 Desember 2026 |
| **Target** | Flutter Web (`build/web`) dan Android (siap dikompilasi ke APK release apabila Android SDK tersedia) |
| **Fitur Utama** | 1. Manajemen Daftar Pesanan Kumo Mentai dengan ringkasan jumlah transaksi.<br>2. Filter pesanan berdasarkan status (`Semua`, `Menunggu`, `Diproses`, `Diantar`, `Selesai`).<br>3. Halaman Detail Pesanan terhubung melalui `id` unik (`KM-101`, dst.) dan pembaruan status langsung.<br>4. Halaman Form Tambah Pesanan baru dengan validasi berlapis dan sinkronisasi otomatis ke Daftar. |
| **Perbaikan pada Versi Ini** | • Menyatukan model `PesananKumo` dan `enum StatusPesanan` ke dalam satu sumber data (`PesananRepository`).<br>• Menerapkan tata letak responsif 2 kolom (`LayoutBuilder` breakpoint `720 px`) pada halaman Daftar, Detail, dan Form.<br>• Menyeragamkan tema Material 3, target sentuh minimal `48 px`, `tooltip` ikon, serta membedakan tampilan keadaan memuat, kosong, dan gagal. |
| **Batasan Pengujian** | • Verifikasi kode, unit/widget integration test, dan build release dijalankan pada target **Flutter Web (`flutter build web --release`)** menggunakan Google Chrome.<br>• Pengujian pemasangan APK pada emulator Android belum dijalankan pada lingkungan ini karena Android SDK / emulator belum terpasang (didokumentasikan pada `bukti-build/hasil-build-dan-verifikasi.md`).<br>• Penyimpanan data masih bersifat *in-memory* pada sesi berjalan. |
| **Cara Menjalankan** | 1. Masuk ke folder `tugas-14/` lalu jalankan `flutter pub get`.<br>2. Jalankan `flutter analyze` dan `flutter test` untuk verifikasi.<br>3. Jalankan mode pengembangan web dengan `flutter run -d chrome` atau buka hasil build rilis pada folder `build/web`. |
| **Versi Flutter dan Dart** | Flutter `3.24+` / Dart SDK `^3.5.0` (Material 3 aktif). |