
# Model Data – APK Catatan

## 1. Deskripsi Model

Model data aplikasi APK Catatan menggunakan satu entitas utama, yaitu `Catatan`. Entitas ini digunakan untuk menyimpan informasi catatan pengguna, termasuk identitas, judul, isi, kategori, dan status penyelesaian.

## 2. Daftar Entitas dan Field

| Entitas | Field | Tipe Data | Kebutuhan Tugas 4 |
|---|---|---|---|
| Catatan | id | String | F-01, F-03, F-04, F-05 |
| Catatan | judul | String | F-01, F-02, F-03, F-04, F-06 |
| Catatan | isi | String | F-01, F-03, F-04 |
| Catatan | kategori | String | F-07 |
| Catatan | status | String | F-02, F-03, F-04 |

## 3. Sumber Nilai Field

| Field | Sumber Nilai | Penjelasan |
|---|---|---|
| id | Sistem | Dibuat otomatis menggunakan waktu dalam mikrodetik ketika catatan baru dibuat. |
| judul | Form pengguna | Diisi pengguna melalui kolom judul catatan. |
| isi | Form pengguna | Diisi pengguna melalui kolom isi catatan. |
| kategori | Form pengguna | Dipilih pengguna melalui pilihan kategori, seperti Kuliah, Akademik, Ide, dan Pribadi. |
| status | Form pengguna | Dipilih pengguna, yaitu Selesai atau Belum selesai. |

## 4. Hubungan dengan Kebutuhan Fungsional

- F-01: Pengguna dapat menambahkan catatan baru melalui form.
- F-02: Pengguna dapat melihat daftar catatan yang tersimpan.
- F-03: Pengguna dapat melihat detail catatan.
- F-04: Pengguna dapat mengubah informasi catatan.
- F-05: Pengguna dapat menghapus catatan.
- F-06: Pengguna dapat mencari catatan berdasarkan judul.
- F-07: Pengguna dapat mengelompokkan catatan berdasarkan kategori.

## 5. Kesimpulan

Entitas Catatan menjadi dasar pengelolaan data lokal pada aplikasi APK Catatan. Setiap field memiliki fungsi dan sumber nilai yang jelas serta berhubungan dengan kebutuhan fungsional yang telah ditentukan pada Tugas 4.
