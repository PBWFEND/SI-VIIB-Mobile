# Tugas 14 — Integrasi Project dan Candidate Release `1.0.0-rc.1` (Kumo Mentai)

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Mata Kuliah** | USA-WP2360241 — Pemrograman Aplikasi Bergerak |
| **Domain Sistem Informasi** | Usaha Mikro Dimsum Mentai (**Kumo Mentai**) |
| **Versi Kandidat Rilis** | `1.0.0-rc.1` |

---

## 1. Deskripsi Integrasi Project

Aplikasi **Kumo Mentai** versi `1.0.0-rc.1` mengintegrasikan alur manajemen pesanan dimsum mentai ke dalam satu kesatuan alur kerja yang saling tersinkronisasi:

1. **Satu Model Data (`lib/models/pesanan_kumo.dart`):** Menggunakan kelas `PesananKumo` dan `enum StatusPesanan` di seluruh halaman agar tidak terjadi perbedaan tipe data maupun nama field.
2. **Satu Sumber Data (`lib/services/pesanan_repository.dart`):** `PesananRepository` bertindak sebagai *Single Source of Truth* sehingga penambahan pesanan baru dari Form maupun pembaruan status pada halaman Detail langsung memperbarui tampilan Daftar Pesanan secara otomatis.
3. **Tata Letak Responsif (`LayoutBuilder`):** Menggunakan titik henti `720 px` pada halaman Daftar, Detail, dan Form sehingga nyaman digunakan baik pada layar sempit (`400 px`) maupun layar lebar (`900 px`).
4. **Keadaan Antarmuka & Aksesibilitas:** Membedakan tampilan *Memuat*, *Kosong*, *Gagal*, dan *Berhasil*, serta memastikan target sentuh tombol minimal `48 x 48` piksel dan ketersediaan `tooltip` pada setiap tombol ikon.

---

## 2. Cara Menjalankan dan Memverifikasi Build

1. Masuk ke folder `tugas-14/` dan unduh dependensi:
   ```bash
   flutter pub get
   ```
2. Jalankan analisis statis dan seluruh pengujian otomatis:
   ```bash
   flutter analyze
   flutter test
   ```
3. Jalankan aplikasi di Google Chrome atau buat build Web release:
   ```bash
   flutter run -d chrome
   flutter build web --release
   ```
4. **Langkah Build Android APK (apabila Android SDK & Emulator siap):**
   ```bash
   flutter doctor
   flutter emulators
   flutter build apk --release
   ```

---

## 3. Batasan Pengujian

1. Build dan pengujian fungsional pada versi `1.0.0-rc.1` diverifikasi sepenuhnya pada target **Flutter Web (`build/web` dan Google Chrome)** serta pengujian otomatis `flutter test`.
2. Pemasangan dan pengujian APK pada emulator Android belum dijalankan karena Android SDK belum terpasang pada lingkungan pengembangan saat ini.
3. Penyimpanan data masih menggunakan *in-memory state* pada `PesananRepository` untuk simulasi candidate release sebelum dihubungkan ke backend API permanen.

---

Deklarasi penggunaan AI: Gemini — membantu merancang struktur LayoutBuilder dua kolom pada halaman Daftar dan Detail serta pengujian otomatis widget test; penyatuan model data, implementasi alur integrasi, eksekusi flutter analyze/test/build web, dan penyusunan catatan rilis dilakukan serta diverifikasi oleh penulis.