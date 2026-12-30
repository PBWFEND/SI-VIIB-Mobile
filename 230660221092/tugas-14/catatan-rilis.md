# Catatan Rilis Candidate Release — LabKit Mobile

- **Nama**: Cecilia Erisca
- **NIM**: 230660221092
- **Kelas**: SI-VIIB

---

| Bagian | Isi |
|:-------|:----|
| **Versi** | `1.0.0-rc.1` |
| **Tanggal build** | 16 Desember 2026 |
| **Target** | Web (Google Chrome) dan Emulator Android *(sesuai kesiapan SDK lokal)* |
| **Fitur utama** | 1. Daftar pengajuan alat laboratorium dengan filter `StatusPengajuan` (`Menunggu`, `Disetujui`, `Ditolak`)<br>2. Halaman detail pengajuan berbasis `id` unik dan pembaruan status<br>3. Formulir tambah pengajuan dengan 5 validator input dan pencegahan submit ganda<br>4. Lampiran foto kondisi fisik alat dengan penanganan pembatalan & penolakan izin |
| **Perbaikan pada versi ini** | 1. Penyatuan model data `PengajuanAlat` dan `enum StatusPengajuan` pada seluruh halaman<br>2. Sinkronisasi langsung daftar setelah tambah/ubah status melalui `PengajuanRepository`<br>3. Penerapan tema terpusat Material 3 (`ColorScheme` teal) dan `LayoutBuilder` dua kolom (`>= 720px`)<br>4. Peningkatan target sentuh minimal 48px dan penambahan `tooltip` pada seluruh `IconButton` |
| **Batasan pengujian** | Pengujian utama dan build rilis diverifikasi pada **Flutter Web (`flutter build web --release`)**. Pengujian pada emulator Android dan perangkat fisik belum dapat diselesaikan apabila Android SDK/emulator belum terpasang pada komputer lokal (sesuai catatan aktual pada `bukti-build/catatan-build.txt`). Penyimpanan data masih berupa simulasi lokal tanpa koneksi database backend HTTPS production. |
| **Cara menjalankan** | 1. `flutter pub get`<br>2. `flutter analyze`<br>3. `flutter test`<br>4. `flutter run -d chrome`<br>5. Build web release: `flutter build web --release`<br>6. Build Android release (jika Android SDK tersedia): `flutter build apk --release` |
| **Versi Flutter dan Dart** | Flutter 3.x / Dart >=3.0.0 <4.0.0 *(lihat output aktual `flutter --version` pada `bukti-build/catatan-build.txt`)* |
