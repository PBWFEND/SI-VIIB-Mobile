# Validasi Input — SIPUSKAM

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Proyek:** SIPUSKAM (Sistem Informasi Perpustakaan Kampus)  
**Pertemuan:** 12 — Validasi dan Keamanan Praktis  
**Kelas:** SI-VIIB

## 1. Tujuan Validasi Input

Validasi input diterapkan untuk memastikan data yang dimasukkan pengguna sesuai dengan ketentuan sebelum diproses atau disimpan. Pada aplikasi SIPUSKAM, validasi digunakan terutama pada fitur penambahan data buku agar informasi yang dimasukkan tidak kosong dan memiliki format dasar yang sesuai.

## 2. Daftar Input dan Aturan Validasi

| No. | Input | Validasi Client-Side | Pemeriksaan Server-Side | Pesan Kesalahan |
|---|---|---|---|---|
| 1 | Judul Buku | Wajib diisi dan minimal 2 karakter setelah spasi di awal/akhir dihapus. | Belum diterapkan karena menggunakan API simulasi JSONPlaceholder. | Judul Buku wajib diisi / Judul Buku minimal 2 karakter. |
| 2 | Nama Penulis | Wajib diisi dan minimal 2 karakter setelah spasi di awal/akhir dihapus. | Belum diterapkan karena menggunakan API simulasi JSONPlaceholder. | Nama Penulis wajib diisi / Nama Penulis minimal 2 karakter. |
| 3 | Kategori | Wajib diisi dan minimal 2 karakter setelah spasi di awal/akhir dihapus. | Belum diterapkan karena menggunakan API simulasi JSONPlaceholder. | Kategori wajib diisi / Kategori minimal 2 karakter. |
| 4 | Status Buku | Dipilih melalui Dropdown dengan pilihan Tersedia atau Dipinjam. | Belum diterapkan karena menggunakan API simulasi JSONPlaceholder. | Status buku harus dipilih melalui pilihan yang tersedia. |
| 5 | Data Buku pada CRUD Lokal | Judul, penulis, dan kategori wajib diisi sebelum penyimpanan. | Tidak menggunakan server karena data dikelola secara lokal. | Judul wajib diisi / Penulis wajib diisi / Kategori wajib diisi. |

## 3. Implementasi Validasi Client-Side

Validasi dilakukan pada sisi aplikasi menggunakan komponen `Form` dan `TextFormField` dari Flutter.

File utama yang menerapkan validasi:

- `lib/form-interaksi.dart`
- `lib/crud-lokal.dart`

Contoh implementasi fungsi validasi:

```dart
String? _wajibDiisi(String? value, String namaField) {
  if (value == null || value.trim().isEmpty) {
    return '$namaField wajib diisi.';
  }

  if (value.trim().length < 2) {
    return '$namaField minimal 2 karakter.';
  }

  return null;
}
```

Validasi dijalankan sebelum proses penyimpanan menggunakan:

```dart
if (!_formKey.currentState!.validate()) {
  return;
}
```

Penggunaan `.trim()` dilakukan untuk menghilangkan spasi di awal dan akhir input sebelum data diproses.

Pada fitur CRUD lokal, validasi juga diterapkan untuk memastikan judul buku, nama penulis, dan kategori tidak kosong.

## 4. Validasi Server-Side

Saat ini SIPUSKAM menggunakan JSONPlaceholder sebagai API simulasi untuk proses pengiriman dan pengambilan data.

Pemeriksaan yang sudah dilakukan pada komunikasi API meliputi:

1. Menggunakan metode HTTP POST untuk mengirim data.
2. Menggunakan format JSON melalui `jsonEncode()`.
3. Memeriksa status respons HTTP dari server.
4. Memberikan batas waktu permintaan selama 10 detik.
5. Menangani kesalahan timeout, format JSON, dan koneksi HTTP.

**Catatan:** Validasi server-side terhadap isi data buku belum diterapkan karena JSONPlaceholder merupakan API simulasi dan bukan backend produksi SIPUSKAM. Oleh karena itu, validasi input yang dibahas pada aplikasi saat ini merupakan validasi client-side.

## 5. Pengujian Validasi Input

Pengujian dilakukan menggunakan file:

`test/validasi_input_test.dart`

Skenario pengujian meliputi:

| No. | Skenario Pengujian | Input | Hasil yang Diharapkan | Hasil |
|---|---|---|---|---|
| 1 | Judul buku kosong | `""` | Ditolak karena wajib diisi. | Berhasil |
| 2 | Nama penulis kurang dari 2 karakter | `"A"` | Ditolak karena minimal 2 karakter. | Berhasil |
| 3 | Kategori hanya berisi spasi | `"   "` | Ditolak karena wajib diisi. | Berhasil |
| 4 | Judul buku valid | `"Pemrograman Flutter"` | Diterima karena memenuhi aturan validasi. | Berhasil |

Pengujian tambahan dilakukan secara manual melalui aplikasi di browser Chrome:

- Mengirim formulir dalam kondisi seluruh input kosong.
- Memasukkan karakter yang kurang dari batas minimal.
- Memasukkan data buku yang valid.
- Memastikan data berhasil disimpan setelah validasi terpenuhi.

Hasil pengujian otomatis:

```text
00:01 +6: All tests passed!
```

Enam pengujian mencakup seluruh pengujian yang tersedia dalam proyek, termasuk pengujian model dan validasi input.

## 6. Kesimpulan

Validasi input pada SIPUSKAM telah diterapkan untuk mencegah pengguna menyimpan data buku yang kosong atau tidak memenuhi ketentuan dasar. Pengujian otomatis dan manual menunjukkan bahwa validasi berjalan sesuai skenario yang diuji. Pengembangan berikutnya dapat mencakup validasi server-side, pembatasan panjang input yang lebih lengkap, serta pemeriksaan format data sesuai kebutuhan sistem.