# Catatan Rilis — Candidate Release

| Bagian | Isi |
|:---|:---|
| Versi | `1.0.0-rc.1+1` |
| Tanggal dokumen | 10 Desember 2026 |
| Tanggal build | Belum dilakukan / belum tercatat |
| Target | Web dan emulator Android (target pengujian, belum diverifikasi) |
| Fitur utama | Daftar catatan, tambah dan validasi, detail berdasarkan ID, edit, hapus dengan konfirmasi, pencarian |
| Perbaikan pada versi ini | Normalisasi spasi judul/isi sebelum validasi; tema terpusat; layout responsif dasar; state kosong dan hasil pencarian kosong |
| Batasan pengujian | Belum ada bukti `flutter analyze`, `flutter test`, build web/APK, pemasangan APK, atau uji emulator pada paket ini |
| Cara menjalankan | `flutter pub get`, lalu `flutter run -d chrome` atau `flutter run` untuk perangkat yang tersedia |
| Versi Flutter dan Dart | Belum diketahui; catat output `flutter --version` saat build |

## Perintah kandidat build

```bash
flutter pub get
flutter --version
flutter analyze
flutter test
flutter run -d chrome
flutter build web --release
flutter build apk --release
```

Setelah berhasil, simpan log terminal dan screenshot aplikasi di `bukti-build/`. Jangan menambahkan klaim sukses jika perintah gagal atau belum dijalankan.
