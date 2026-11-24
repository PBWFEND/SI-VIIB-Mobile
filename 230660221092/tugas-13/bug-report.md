# Laporan Bug dan Perbaikan — LabKit Mobile

- **Nama**: Cecilia Erisca
- **NIM**: 230660221092
- **Kelas**: SI-VIIB

---

## Detail Bug yang Ditemukan dan Diperbaiki

| Bagian | Isi |
|:-------|:----|
| **ID bug** | `BUG-01` |
| **Skenario reproduksi** | 1. Buka halaman formulir pengajuan alat pada **LabKit Mobile**.<br>2. Isi seluruh kolom (Nama Pemohon, Email, Nama Alat, dan Durasi) dengan data valid.<br>3. Ketuk tombol **Simpan Pengajuan** dua kali secara beruntun dengan jeda kurang dari 500 ms. |
| **Expected result** | Aplikasi hanya memproses satu permintaan penyimpanan dan menambahkan tepat satu item pengajuan ke dalam daftar. |
| **Actual result** | Sebelum perbaikan, aplikasi menjalankan fungsi `_simpanPengajuan()` sebanyak dua kali sehingga muncul dua data pengajuan yang identik di dalam daftar (`Daftar Pengajuan (2)`). |
| **Dugaan penyebab** | Tombol **Simpan Pengajuan** tetap berada dalam keadaan aktif (`onPressed` tidak bernilai `null`) selama proses asinkron penyimpanan berlangsung 500 ms, serta tidak ada penjagaan flag state pada awal method `_simpanPengajuan()`[cite: 25, 26]. |
| **Perbaikan** | Menambahkan variabel state `bool _sedangMenyimpan = false`, menambahkan pemeriksaan `if (_sedangMenyimpan) return;` di awal `_simpanPengajuan()`, dan menonaktifkan tombol serta kolom input selama `_sedangMenyimpan` bernilai `true` pada `lib/main.dart`[cite: 25, 26]. |
| **Test regresi** | Dijalankan kembali melalui `TC-07` manual dan widget test otomatis pada `test/widget_test.dart` (`menyimpan satu data dan mencegah duplikasi saat tombol ditekan dua kali cepat`) serta diperiksa menggunakan `flutter analyze` dan `flutter test` — seluruh pengujian lulus tanpa error[cite: 25, 26]. |

---

## Ringkasan Perubahan Kode

**Sebelum Perbaikan:**
```dart
FilledButton(
  onPressed: _simpanPengajuan,
  child: const Text('Simpan Pengajuan'),
)