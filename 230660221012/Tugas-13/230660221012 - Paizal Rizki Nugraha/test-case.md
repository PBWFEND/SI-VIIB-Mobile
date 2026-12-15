# Test Case — APK Catatan

**Nama:** Paizal Rizki Nugraha  
**NIM:** 230660221012  
**Domain SI:** APK Catatan

Kolom hasil aktual sengaja diberi status belum diuji. Setelah menjalankan `flutter test`, perbarui kolom tersebut berdasarkan hasil nyata.

| ID | Skenario | Kondisi awal | Langkah | Expected result | Actual result | Status |
|:---|:---|:---|:---|:---|:---|:---:|
| TC-01 | Daftar kosong | Aplikasi baru dibuka | Buka halaman utama | Pesan “Belum ada catatan” tampil | Belum dijalankan | Belum diuji |
| TC-02 | Simpan data valid | Form terbuka | Isi judul dan isi valid, email kosong, tekan Simpan | Catatan masuk daftar dan pesan sukses tampil | Belum dijalankan | Belum diuji |
| TC-03 | Judul kosong | Form terbuka | Kosongkan judul, isi field lain valid, tekan Simpan | Pesan “Judul wajib diisi”; data tidak tersimpan | Belum dijalankan | Belum diuji |
| TC-04 | Judul hanya spasi | Form terbuka | Isi judul dengan spasi saja, isi field lain valid, tekan Simpan | Judul ditolak setelah spasi dipangkas | Belum dijalankan | Belum diuji |
| TC-05 | Isi terlalu pendek | Form terbuka | Isi isi kurang dari 5 karakter, tekan Simpan | Pesan “Isi minimal 5 karakter” tampil | Belum dijalankan | Belum diuji |
| TC-06 | Email salah | Form terbuka | Isi email dengan format salah, tekan Simpan | Pesan “Format email tidak valid” tampil | Belum dijalankan | Belum diuji |
| TC-07 | Email kosong | Form terbuka | Isi judul dan isi valid, biarkan email kosong, simpan | Data berhasil disimpan | Belum dijalankan | Belum diuji |
| TC-08 | Penyimpanan gagal | Form terbuka | Gunakan judul “GAGAL SIMPAN”, field lain valid, simpan | Pesan gagal tampil dan form tetap terbuka | Belum dijalankan | Belum diuji |
| TC-09 | Hapus catatan | Ada minimal satu catatan | Tekan ikon hapus catatan | Catatan hilang dari daftar; kondisi kosong tampil bila daftar habis | Belum dijalankan | Belum diuji |

## Menjalankan pengujian

```bash
flutter pub get
flutter test
```
