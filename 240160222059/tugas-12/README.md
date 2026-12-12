# Tugas 12 — Security Checklist dan Validasi Project (Generasi Coffee Mobile)

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | Gilang Nugraha Priyadi |
| **NPM** | 240160222059 |
| **Kelas** | SI-VIIB |
| **Mata Kuliah** | Pemrograman Aplikasi Bergerak (USA-WP2360241) |
| **Domain Pilihan** | Usaha Mikro — Generasi Coffee |

---

## 1. Ringkasan Implementasi Validasi & Keamanan

Pada tahap **Milestone M7**, aplikasi **Generasi Coffee Mobile** diperkuat dengan lapisan validasi input terpusat (`lib/validators/pesanan_validator.dart`) dan pengelolaan keamanan sesi (`lib/services/keamanan_sesi_service.dart`). Seluruh masukan pengguna pada form pemesanan disanitasi menggunakan `trim()`, diperiksa batas panjang dan rentang nilainya sebelum permintaan dikirim, serta dilindungi dengan penegakan protokol `https://`, penghapusan token saat *logout*, dan prinsip *least privilege* pada permintaan izin kamera.

---

## 2. Dependency & Target Pengujian

* **Dependency (`pubspec.yaml`):** Menggunakan Flutter SDK (`material.dart`) tanpa menyimpan kredensial atau token nyata di dalam kode sumber.
* **Target Pengujian:** Flutter SDK Target Web (`flutter run -d chrome`) dan pemeriksaan statis `flutter analyze`.

---

## 3. Batasan Keamanan Implementasi Saat Ini

1. Penyimpanan token sesi pada aplikasi demo ini menggunakan abstraksi `InMemorySecureTokenStorage` agar dapat dijalankan langsung pada target Web Chrome tanpa error plugin native; untuk rilis produksi pada perangkat Android/iOS, implementasi antarmuka `TokenStorage` wajib diarahkan ke package **`flutter_secure_storage`** (Android Keystore / iOS Keychain) serta dilengkapi token JWT berjangka waktu (*expiration*) dari backend API.
2. Validasi pada sisi aplikasi Flutter berfungsi meningkatkan pengalaman pengguna (*UX*) dan mencegah pengiriman data sampah, namun tidak menggantikan validasi otoritatif dan pemeriksaan hak akses (`401`/`403`) di sisi server backend.

---

## 4. Cara Menjalankan Aplikasi

```bash
flutter pub get
flutter analyze
flutter run -d chrome
```

---

## 5. Deklarasi Penggunaan AI

Deklarasi penggunaan AI: Gemini — membantu menyusun struktur abstraksi `TokenStorage`, ekspresi reguler (`RegExp`) untuk validasi format email dan karakter nama pada `PesananValidator`, serta peninjauan item `security-checklist.md`; seluruh kode diuji langsung pada Flutter SDK dan diverifikasi oleh penulis.