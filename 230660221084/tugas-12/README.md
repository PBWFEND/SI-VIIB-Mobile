# Tugas 12 — Validasi dan Keamanan Praktis (Kumo Mentai)

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Mata Kuliah** | USA-WP2360241 — Pemrograman Aplikasi Bergerak |
| **Domain Sistem Informasi** | Usaha Mikro Dimsum Mentai (**Kumo Mentai**) |

---

## 1. Dependency dan Struktur Kode

Aplikasi menggunakan Flutter SDK standar dengan arsitektur terpisah antara lapisan antarmuka, validator input, dan kebijakan keamanan sesi:

* `lib/validators/pesanan_validator.dart` — Berisi 6 fungsi validator statis (`validasiNamaPemesan`, `validasiNomorWhatsApp`, `validasiEmail`, `validasiJumlahPorsi`, `validasiTanggalPengantaran`, dan `validasiLampiranFoto`).
* `lib/services/keamanan_sesi_service.dart` — Berisi abstraksi `TokenStorage`, implementasi simulasi penyimpanan sesi (`SimulasiSecureTokenStorage`), verifikasi skema HTTPS (`KebijakanKeamananApi.adalahEndpointHttps`), serta sanitasi pesan error (`sanitasiPesanError`).
* `lib/main.dart` — Antarmuka pemesanan **Kumo Mentai** yang menerapkan seluruh validator, permintaan izin kamera berbasis *least privilege*, dan penghapusan token saat logout.

```yaml
dependencies:
  flutter:
    sdk: flutter
```

---

## 2. Cara Menjalankan dan Menguji Aplikasi

1. Salin folder `lib/` dan `pubspec.yaml` dari `tugas-12/` ke dalam direktori project Flutter Anda.
2. Unduh dependensi dan jalankan analisis statis:
   ```bash
   flutter pub get
   flutter analyze
   ```
3. Jalankan aplikasi pada target web Google Chrome:
   ```bash
   flutter run -d chrome
   ```
4. **Skenario Pengujian Kondisi Gagal Validator:**
   * Biarkan *Nama Pemesan* kosong atau isi `< 3` karakter, lalu tekan **Kirim Pesanan Tervalidasi** untuk memverifikasi pesan penolakan.
   * Masukkan nomor telepon tanpa awalan `08`/`628` pada *Nomor WhatsApp* dan teks tanpa `@` pada *Email* untuk menguji validator format.
   * Masukkan angka `0` atau `99` pada *Jumlah Porsi* dan tanggal lampau (`2025-01-01`) pada *Tanggal Pengantaran* untuk menguji batas rentang nilai.
   * Pilih opsi simulasi lampiran `.pdf` atau file `> 5 MB` pada dropdown lampiran untuk menguji penolakan format dan ukuran berkas.

---

## 3. Dokumentasi Keputusan Token dan Permission

* **Kebijakan HTTPS & Token Sesi:**
  * Seluruh komunikasi transaksi wajib diarahkan ke endpoint berawalan `https://` (`KebijakanKeamananApi.adalahEndpointHttps`) agar payload pesanan dan header `Authorization` terenkripsi menggunakan TLS selama perjalanan di jaringan.
  * Token sesi tidak pernah ditulis sebagai konstanta di dalam source code maupun dicetak melalui `print()`. Ketika pengguna menekan tombol **Logout & Hapus Token**, metode `_tokenStorage.hapus()` segera membersihkan token aktif dari penyimpanan.
* **Kebijakan Permission (*Least Privilege*):**
  * Aplikasi **Kumo Mentai** hanya membutuhkan akses kamera/galeri untuk melampirkan foto bukti transfer pembayaran atau patokan rumah pelanggan, sehingga izin lokasi GPS, kontak, atau mikrofon tidak pernah diminta.
  * Izin kamera tidak diminta saat aplikasi baru dibuka (`initState`), melainkan baru diminta saat pengguna menekan tombol **Gunakan Kamera (Minta Izin Saat Perlu)**, dan penolakan izin ditangani tanpa menghentikan alur pemesanan.

---

## 4. Batasan Keamanan

1. Backend simulasi pada tahap pengembangan (JSONPlaceholder) belum menyediakan mekanisme autentikasi JWT dan validasi aturan bisnis sisi server secara nyata, sehingga validasi server pada `validasi-input.md` didokumentasikan sebagai kontrak spesifikasi untuk backend production.
2. Penyimpanan token pada demo ini menggunakan `SimulasiSecureTokenStorage` di memori runtime agar dapat dijalankan langsung pada target Flutter Web (`chrome`); pada rilis mobile Android/iOS production, antarmuka `TokenStorage` wajib diimplementasikan menggunakan package `flutter_secure_storage` (Android Keystore / iOS Keychain).

---

Deklarasi penggunaan AI: Gemini — membantu menyusun pola ekspresi reguler (regex) validator input dan abstraksi kelas TokenStorage; aturan batas domain Kumo Mentai, pengujian skenario gagal validator, dan pengisian bukti security checklist dilakukan serta diverifikasi oleh penulis.