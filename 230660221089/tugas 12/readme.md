# Tugas 12: Validasi dan Keamanan Praktis — LabKit Mobile

- **Nama:** Intan Nurdewi Sekarnasih
- **NIM:** 230660221089
- **Kelas:** SI-VIIB
- **Aplikasi:** LabKit Mobile (Sistem Peminjaman Alat Laboratorium Komputer)

---

## 1. Dependency yang Digunakan

* **Flutter SDK** (`material.dart`) — form, `GlobalKey<FormState>`, dan validator input.
* **`http: ^1.2.0`** (Tugas 9–10) — komunikasi REST API menggunakan HTTPS.
* **`image_picker: ^1.1.2`** (Tugas 11) — pemilihan foto bukti kondisi alat dengan prinsip *least privilege*.
* **Rencana lanjutan (`flutter_secure_storage`):** belum ditambahkan pada proyek simulasi ini karena backend autentikasi kampus belum tersedia; kontrak penyimpanan aman (`TokenStorage`) disiapkan untuk integrasi token di masa mendatang.

## 2. Dokumentasi Token dan Permission

* **Token Autentikasi:** Aplikasi saat ini menggunakan endpoint publik simulasi (`jsonplaceholder.typicode.com`) sehingga belum menyimpan token login nyata. Jika autentikasi diaktifkan, token wajib disimpan di *secure storage* platform (bukan `shared_preferences`, source code, atau log) dan dihapus saat pengguna logout.
* **Permission Perangkat:** Permission kamera/galeri hanya diminta ketika pengguna menekan tombol **Kamera** atau **Galeri** pada halaman lampiran foto (Tugas 11), bukan saat aplikasi pertama kali dibuka.

## 3. Target Pengujian & Cara Menjalankan

```bash
flutter pub get
flutter analyze
flutter run -d chrome
```

## 4. Batasan Keamanan

* Validasi di sisi client (`tugas-12/lib/main.dart`) hanya mencegah kesalahan input awal dan mempercepat *feedback*; backend SI tetap wajib melakukan validasi otoritatif, otentikasi, dan otorisasi peran (mahasiswa vs laboran).
* Tidak ada kredensial, token, atau data pribadi nyata di dalam repositori ini.