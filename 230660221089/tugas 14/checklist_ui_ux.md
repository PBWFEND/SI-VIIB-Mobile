# Checklist UI/UX dan Aksesibilitas — LabKit Mobile (Tugas 14)

- **Nama:** Intan Nurdewi Sekarnasih
- **NIM:** 230660221089
- **Kelas:** SI-VIIB

---

| No. | Pemeriksaan | Sebelum | Sesudah | Bukti |
|:---:|:------------|:--------|:--------|:------|
| 1 | **Warna dan tipografi dari tema** | Sebagian warna dan gaya teks ditulis langsung (*hardcoded*) pada widget terpisah. | Menggunakan `ThemeData` dengan `ColorScheme.fromSeed(seedColor: Colors.teal)` dan `useMaterial3: true` melalui `Theme.of(context)`. | `lib/main.dart` (Tugas 11–12 & integrasi) |
| 2 | **Hierarki judul, informasi, dan aksi** | Beberapa tombol aksi memiliki gaya visual yang hampir sama. | Aksi utama memakai `FilledButton`, aksi sekunder memakai `OutlinedButton` / `TextButton`, dengan urutan judul -> status -> detail -> aksi. | `HalamanLampiranFoto` & `HalamanFormValidasiAman` |
| 3 | **Tata letak pada lebar 400 piksel** | Form dan kartu disusun lebar tetap sehingga berisiko terpotong pada layar sempit. | Konten disusun satu kolom vertikal yang dapat digulir (`ListView`) tanpa `RenderFlex overflowed`. | Pengujian web window 400 px / emulator |
| 4 | **Tata letak pada lebar 900 piksel** | Tampilan memanjang penuh dari kiri ke kanan sehingga sulit dipindai. | Menggunakan `LayoutBuilder` dengan titik henti `720` px untuk tata letak dua kolom (panel filter/ringkasan di kiri, daftar/isi di kanan). | Implementasi `LayoutBuilder` |
| 5 | **Keadaan memuat, kosong, dan gagal** | Sebagian halaman hanya menampilkan daftar atau indikator loading saja. | Membedakan 4 state secara eksplisit: `CircularProgressIndicator` (memuat), tampilan empty state (kosong), pesan aman + tombol **Coba Lagi** (gagal), dan data utama (berhasil). | `tugas-9/halaman-api.dart` & `tugas-11/lib/main.dart` |
| 6 | **Target sentuh minimal 48 piksel** | Beberapa tombol teks/ikon berukuran kecil dan berdekatan. | Seluruh tombol utama memakai `minimumSize: const Size.fromHeight(48)` atau tinggi standar Material 3 (≥ 48 px). | `FilledButton` pada form dan halaman foto |
| 7 | **Label ikon dan kontras teks** | Ikon tanpa penjelasan tambahan dan status hanya dibedakan warna. | Menambahkan `tooltip` pada `IconButton`, kontras teks mengikuti pasangan `ColorScheme` (`onPrimary`/`onErrorContainer`), serta status disertai teks label (`Menunggu`, `Disetujui`, `Ditolak`). | Kode halaman terintegrasi |