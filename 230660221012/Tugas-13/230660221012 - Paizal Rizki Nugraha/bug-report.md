# Bug Report — APK Catatan

| Bagian | Isi |
|:---|:---|
| ID bug | BUG-13-01 |
| Skenario reproduksi | Buka form tambah. Isi judul dengan beberapa spasi, isi catatan dengan teks valid, lalu tekan Simpan. |
| Expected result | Judul ditolak karena tidak memiliki karakter setelah spasi dipangkas; pesan “Judul wajib diisi” tampil. |
| Actual result sebelum perbaikan | Pada validasi yang hanya memeriksa `value.isEmpty`, string berisi spasi tidak dianggap kosong dan dapat lolos validasi wajib isi. |
| Dugaan penyebab | Pemeriksaan dilakukan terhadap string mentah tanpa `trim()`. |
| Perbaikan | Gunakan `final v = value?.trim() ?? '';`, kemudian periksa `v.isEmpty` dan panjang `v`. Diterapkan pada `_validasiJudul` di `lib/main.dart`. |
| Test regresi | TC-04 di `test-case.md` dan test widget `judul hanya spasi ditolak (regresi)` di `test/widget_test.dart`. |

## Status

Perbaikan kode dan test regresi telah disiapkan. Eksekusi test harus dilakukan di lingkungan Flutter; hasilnya belum diklaim lulus.
