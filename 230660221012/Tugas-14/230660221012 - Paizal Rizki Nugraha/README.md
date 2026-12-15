# Tugas 14 — Integrasi Project dan Candidate Release

**Nama:** Paizal Rizki Nugraha  
**NIM:** 230660221012  
**Aplikasi:** APK Catatan

## Ringkasan

Paket ini menyiapkan kandidat integrasi APK Catatan dengan satu alur pengelolaan catatan: daftar/pencarian, tambah dengan validasi, detail, edit, dan hapus. Model `Catatan` digunakan lintas halaman dan `id` dipakai sebagai identitas ketika membuka detail serta memperbarui data.

## Struktur berkas

```text
tugas-14/
├── ringkasan-integrasi.md
├── checklist-uiux.md
├── catatan-rilis.md
├── skenario-uji-penerima.md
├── bukti-build/
│   └── README.md
├── lib/
│   └── main.dart
├── pubspec.yaml
├── analysis_options.yaml
├── README.md
├── refleksi.md
└── deklarasi-ai.md
```

## Menjalankan

```bash
flutter pub get
flutter analyze
flutter test
flutter run -d chrome
```

Untuk Android, jalankan pada emulator/perangkat yang sudah dikonfigurasi:

```bash
flutter run
flutter build apk --release
```

## Batasan

Paket ini merupakan kandidat integrasi mandiri berdasarkan domain dan fitur APK Catatan yang telah dikerjakan sebelumnya. Karena source project Tugas 1–13 tidak disertakan pada percakapan ini, file kode di sini adalah implementasi kandidat yang konsisten dengan domain tersebut, bukan hasil merge langsung ke repository mahasiswa. Data masih disimpan di memori; belum ada database/API, autentikasi, sinkronisasi, atau lampiran foto. Belum ada build/test yang diklaim berhasil.

## Persiapan Pull Request

1. Pindahkan folder `tugas-14/` ke repository tugas utama.
2. Checkout branch bernama NIM `230660221012` sesuai aturan kelas.
3. Jalankan seluruh pemeriksaan dan lengkapi bukti build.
4. Isi kolom hasil aktual pada skenario uji dan checklist UI/UX.
5. Buat Pull Request ke `main`.
