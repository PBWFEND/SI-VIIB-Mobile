# Bug Report — LabKit Mobile (Tugas 13)

- **Nama:** Intan Nurdewi Sekarnasih
- **NIM:** 230660221089
- **Kelas:** SI-VIIB

---

## Bug 1 — Syntax Error pada File Tugas 9

| Bagian | Isi |
|:-------|:----|
| **ID bug** | **BUG-01** |
| **Skenario reproduksi** | Menjalankan `flutter analyze` pada berkas `tugas-9/halaman-api.dart`. |
| **Expected result** | Seluruh direktif `import` valid dan `flutter analyze` tidak melaporkan error sintaks. |
| **Actual result** | Baris 1 `import 'package:flutter/material.dart'` tidak diakhiri titik koma (`;`), sehingga memicu error kompilasi. |
| **Dugaan penyebab** | Kelalaian penulisan tanda titik koma saat penyuntingan akhir berkas. |
| **Perbaikan** | Menambahkan tanda titik koma menjadi `import 'package:flutter/material.dart';` pada baris 1. |
| **Test regresi** | Menjalankan ulang `flutter analyze` dan memastikan error sintaks hilang serta halaman API dapat dibangun (`TC-08`). |

---

## Bug 2 — Pencegahan Pengiriman Ganda (*Double Submit*)

| Bagian | Isi |
|:-------|:----|
| **ID bug** | **BUG-02** |
| **Skenario reproduksi** | Mengisi seluruh kolom form pengajuan dengan data valid, lalu menekan tombol kirim dua kali secara cepat. |
| **Expected result** | Hanya satu proses pengiriman yang berjalan; tombol dinonaktifkan sementara selama proses asinkron berlangsung. |
| **Actual result** | Jika `onPressed` tidak dijaga oleh flag state loading, handler pengiriman dapat terpanggil dua kali berturut-turut dan berisiko membuat data ganda. |
| **Dugaan penyebab** | Tombol tetap aktif selama proses pengiriman asynchronous berlangsung. |
| **Perbaikan** | Menambahkan flag `_sedangMengirim` di `State`, lalu mengatur `onPressed: _sedangMengirim ? null : _kirimPengajuan` dan menampilkan indikator `CircularProgressIndicator`. |
| **Test regresi** | **TC-05** (menekan tombol dua kali cepat hanya memicu satu kali proses validasi/kirim). |