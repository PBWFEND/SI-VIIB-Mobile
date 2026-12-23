# LabKit Mobile — Aplikasi Peminjaman Alat Laboratorium Komputer

- **Nama:** Intan Nurdewi Sekarnasih
- **NIM:** 230660221089
- **Kelas:** SI-VIIB
- **Mata Kuliah:** Pemrograman Aplikasi Bergerak (UAS / Pertemuan 16)
- **Versi:** `1.0.0` (Final Release)
- **Repository:** [SI-VIIB-Mobile](https://github.com/PBWFEND/SI-VIIB-Mobile) (branch `230660221089`)

---

## 1. Deskripsi Project

**LabKit Mobile** adalah aplikasi mobile berbasis Flutter untuk mempermudah proses pengajuan peminjaman alat laboratorium komputer (seperti laptop, proyektor, dan perangkat praktikum) bagi mahasiswa praktikan serta mempercepat peninjauan status oleh laboran.

## 2. Fitur Utama

1. **Daftar & Filter Status Pengajuan** — Menampilkan daftar pengajuan dari satu sumber data dengan filter status (`Menunggu`, `Disetujui`, `Ditolak`) menggunakan `enum StatusPengajuan`.
2. **Detail Pengajuan Berbasis `id` Unik** — Membuka rincian pengajuan secara akurat dan memperbarui status yang langsung tercermin di halaman daftar.
3. **Form Pengajuan dengan 5 Validator Aman** — Validasi sisi client untuk Nama Pemohon, Email Kampus, Nama Alat, Durasi Pinjam (1–24 jam), dan Keperluan, dilengkapi pencegahan *double submit* (`_sedangMengirim`).
4. **Lampiran Foto Bukti Kondisi Alat (`image_picker`)** — Pengambilan foto melalui kamera atau galeri dengan batas ukuran 5 MB, penanganan pembatalan (`null`), dan penanganan penolakan permission.
5. **Integrasi REST API Simulasi (`http`)** — Pemisahan *service layer* (`LabKitApiService` & `IntegrasiService`) menggunakan `https://`, timeout 10 detik, serta state *loading*, *sukses*, *kosong*, dan *error* + tombol **Coba Lagi**.
6. **Tata Letak Responsif & Tema Material 3** — Menggunakan `ThemeData` (`ColorScheme.fromSeed` teal), target sentuh ≥ 48 px, dan `LayoutBuilder` (titik henti 720 px).

## 3. Prasyarat & Dependency

* **Flutter SDK:** `>=3.0.0` (channel stable)
* **Dart SDK:** `>=3.0.0 <4.0.0`
* **Dependency utama (`pubspec.yaml`):**
  * `http: ^1.2.0`
  * `image_picker: ^1.1.2`
  * `flutter_test` (dev dependency)

## 4. Cara Menjalankan

```bash
git clone https://github.com/PBWFEND/SI-VIIB-Mobile.git
cd SI-VIIB-Mobile
git checkout 230660221089
cd UAS-16/final-app

flutter pub get
flutter analyze
flutter test
flutter run -d chrome
```

Untuk build rilis:
```bash
flutter build web --release
flutter build apk --release   # jika Android SDK tersedia
```

## 5. Daftar Berkas di `UAS-16/`

* `README.md` — Dokumentasi utama project final.
* `laporan-project.md` — Laporan akhir lengkap (pemetaan kebutuhan, keputusan teknis, pengujian, pembahasan, dan ketercapaian CPMK-5).
* `final-app/` — Project Flutter final (`lib/`, `test/`, `pubspec.yaml`, konfigurasi platform) tanpa folder `build/` atau `.dart_tool/`.
* `bukti-pengujian/` — Tangkapan layar aplikasi, hasil `flutter analyze`, dan output `flutter test`.

## 6. Batasan yang Diketahui

* Backend masih menggunakan API publik simulasi (`https://jsonplaceholder.typicode.com`) sehingga operasi `POST` belum tersimpan permanen di database kampus.
* Pengujian dialog *permission* kamera OS secara penuh memerlukan perangkat fisik atau emulator Android; target web Chrome berfokus pada pemilihan galeri dan validasi form.
* Autentikasi token aman (`flutter_secure_storage`) dirancang sebagai kontrak `TokenStorage` dan menjadi rekomendasi pengembangan lanjutan.

## 7. Deklarasi Penggunaan AI

```text
Deklarasi penggunaan AI: Gemini — membantu menyusun struktur laporan akhir,
merapikan README, serta mengecek kelengkapan pemetaan kebutuhan terhadap CPMK-5;
kode sumber final, hasil pengujian, tangkapan layar bukti, dan verifikasi akhir
dilakukan serta dipertanggungjawabkan oleh penulis.
```