# SIPUSKAM — Sistem Informasi Perpustakaan Kampus

## 1. Identitas Proyek

- **Nama Aplikasi:** SIPUSKAM
- **Kepanjangan:** Sistem Informasi Perpustakaan Kampus
- **Mata Kuliah:** Pemrograman Aplikasi Bergerak
- **Kelas:** SI-VIIB
- **Pertemuan:** 12 — Validasi dan Keamanan Praktis
- **Framework:** Flutter
- **Bahasa Pemrograman:** Dart

## 2. Deskripsi Aplikasi

SIPUSKAM merupakan aplikasi mobile berbasis Flutter yang dikembangkan untuk membantu pengelolaan informasi buku pada perpustakaan kampus.

Aplikasi menyediakan fitur daftar buku, pencarian buku, penambahan data, perubahan status buku, penghapusan data, serta integrasi REST API untuk mengambil dan mengirim data.

Pada Pertemuan 12, pengembangan difokuskan pada penerapan validasi input dan pemeriksaan keamanan dasar untuk meningkatkan keandalan aplikasi.

## 3. Fitur Aplikasi

1. Menampilkan daftar buku.
2. Mencari buku berdasarkan informasi yang tersedia.
3. Menambahkan data buku.
4. Mengubah status ketersediaan buku.
5. Menghapus data buku dengan konfirmasi.
6. Mengambil data melalui REST API.
7. Mengirim data menggunakan metode HTTP POST.
8. Menampilkan status loading, data, dan pesan kesalahan.
9. Menerapkan validasi input pada formulir penambahan buku.

## 4. Teknologi dan Dependensi

| Teknologi | Kegunaan |
|---|---|
| Flutter | Framework pengembangan aplikasi |
| Dart | Bahasa pemrograman |
| Material Design | Komponen antarmuka aplikasi |
| HTTP | Komunikasi dengan REST API |
| JSON | Format pertukaran data |
| JSONPlaceholder | API simulasi untuk pengujian integrasi |

Dependensi utama dapat dilihat pada file `pubspec.yaml`.

Dependensi yang digunakan antara lain:

```yaml
dependencies:
  flutter:
    sdk: flutter
  http: ^1.6.0
  cupertino_icons: ^1.0.9
```

## 5. Struktur Proyek

```text
sipuskam/
├── android/
│   └── app/
│       └── src/
│           └── main/
│               └── AndroidManifest.xml
├── lib/
│   ├── main.dart
│   ├── halaman-utama.dart
│   ├── form-interaksi.dart
│   ├── crud-lokal.dart
│   ├── halaman-api.dart
│   ├── halaman-integrasi.dart
│   ├── service-api.dart
│   ├── models/
│   │   ├── data-buku.dart
│   │   └── data-pengguna.dart
│   └── services/
│       ├── layanan-gambar.dart
│       └── service-integrasi.dart
├── test/
│   ├── widget_test.dart
│   └── validasi_input_test.dart
├── pubspec.yaml
└── README.md
```

## 6. Cara Menjalankan Aplikasi

Pastikan Flutter SDK dan Google Chrome sudah terpasang.

### Langkah 1 — Mengunduh dependensi

```bash
flutter pub get
```

### Langkah 2 — Menjalankan aplikasi

```bash
flutter run -d chrome
```

Aplikasi akan dijalankan melalui browser Google Chrome.

## 7. Pengujian Aplikasi

Pengujian dilakukan menggunakan beberapa perintah berikut:

### Pengujian otomatis

```bash
flutter test
```

Hasil pengujian terakhir:

```text
00:01 +6: All tests passed!
```

Seluruh 6 pengujian yang tersedia berhasil dijalankan.

### Analisis kode

```bash
flutter analyze
```

Hasil analisis menunjukkan tidak terdapat error. Masih terdapat 15 informasi (info), yang terdiri dari rekomendasi penamaan file dan penggunaan `withOpacity()` yang sudah deprecated.

### Pengujian manual

Pengujian manual dilakukan melalui browser Chrome dengan skenario:

1. Mengirim formulir dalam keadaan kosong.
2. Memasukkan karakter kurang dari batas minimal.
3. Memasukkan data buku yang valid.
4. Memastikan data berhasil ditambahkan setelah validasi terpenuhi.

## 8. Target Platform Pengujian

| Platform | Keterangan |
|---|---|
| Web — Google Chrome | Telah diuji |
| Android | Memiliki konfigurasi izin internet, tetapi belum dinyatakan lulus pengujian perangkat |

## 9. Penerapan Validasi dan Keamanan

Beberapa pemeriksaan yang telah dilakukan pada aplikasi:

- Validasi judul buku, nama penulis, dan kategori.
- Pemeriksaan input sebelum proses penyimpanan.
- Penggunaan `.trim()` untuk menghapus spasi di awal dan akhir input.
- Komunikasi API menggunakan HTTPS.
- Pengiriman data menggunakan format JSON.
- Pemeriksaan status respons API.
- Penanganan timeout dan kesalahan komunikasi API.
- Penambahan izin internet pada `AndroidManifest.xml`.
- Pemeriksaan pola penyimpanan password, secret, API key, dan token pada folder `lib`.

Dokumentasi pemeriksaan keamanan lebih lengkap tersedia pada `security-checklist.md` dan `validasi-input.md`.

## 10. Keterbatasan Keamanan

1. Aplikasi belum menerapkan autentikasi pengguna dan pengelolaan token.
2. JSONPlaceholder digunakan sebagai API simulasi, bukan backend produksi.
3. Validasi server-side terhadap data buku belum diterapkan.
4. Data CRUD lokal masih disimpan dalam memori aplikasi sehingga tidak permanen setelah aplikasi ditutup.
5. Pemeriksaan kredensial yang dilakukan pada folder `lib` belum mencakup seluruh file proyek.

## 11. Refleksi Pengembangan

Penerapan validasi input dan penanganan kesalahan membantu meningkatkan keandalan aplikasi SIPUSKAM. Namun, aplikasi masih memerlukan pengembangan pada sisi autentikasi, validasi server-side, dan penyimpanan data permanen. Pengembangan selanjutnya akan difokuskan pada peningkatan keamanan dan kesiapan aplikasi untuk digunakan secara nyata.

## 12. Penggunaan AI

Dalam proses pengerjaan tugas ini, AI digunakan sebagai alat bantu untuk memahami materi, membantu pemeriksaan kode, menyusun pengujian validasi, dan merapikan dokumentasi.

Implementasi dan pengujian tetap dilakukan pada proyek Flutter SIPUSKAM, kemudian hasilnya diperiksa kembali melalui `flutter test`, `flutter analyze`, dan pengujian aplikasi di Chrome.