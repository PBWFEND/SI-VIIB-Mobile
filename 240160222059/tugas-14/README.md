# Tugas 14 — Integrasi Project dan Candidate Release (Generasi Coffee Mobile)

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | Gilang Nugraha Priyadi |
| **NPM** | 240160222059 |
| **Kelas** | SI-VIIB |
| **Mata Kuliah** | Pemrograman Aplikasi Bergerak (USA-WP2360241) |
| **Versi Rilis** | `1.0.0-rc.1` (Milestone M8 — Candidate Release) |

---

## 1. Deskripsi Candidate Release

**Generasi Coffee Mobile (`v1.0.0-rc.1`)** menggabungkan fitur daftar antrean pesanan, filter status, detail pesanan, dan form tambah pesanan ke dalam satu alur terintegrasi berbasis satu model (`PesananCoffee`) dan satu sumber data (`PesananRepository`). Antarmuka disempurnakan dengan tema Material 3 konsisten, tata letak responsif `LayoutBuilder` (1 kolom `< 720 px` dan 2 kolom `>= 720 px`), penanganan 4 keadaan antarmuka (*memuat*, *berhasil*, *kosong*, *gagal*), serta aksesibilitas dasar (target sentuh minimum `48 px` dan `tooltip` ikon).

---

## 2. Perintah Verifikasi & Build

```bash
flutter pub get
flutter analyze
flutter test
flutter run -d chrome
flutter build web --release
flutter build apk --release
```

---

## 3. Batasan Pengujian

1. Data pesanan disimpan pada `PesananRepository` berbasis memori lokal selama sesi aplikasi aktif; integrasi backend database produksi berada di luar cakupan Candidate Release `v1.0.0-rc.1`.
2. Pengujian dilakukan pada target Web Chrome dan emulator Android; pengujian langsung pada perangkat fisik Android/iOS dengan berbagai rasio layar belum dilakukan.

---

## 4. Deklarasi Penggunaan AI

Deklarasi penggunaan AI: Gemini — membantu merancang struktur tata letak responsif `LayoutBuilder` dua kolom, sinkronisasi `ChangeNotifier` pada `PesananRepository`, dan skrip `widget_test.dart`; seluruh kode, hasil analisis, dan pengujian build diverifikasi langsung oleh penulis.