# Ringkasan Integrasi — APK Catatan

**Nama alur:** Kelola catatan dari daftar hingga detail (tambah, lihat, cari, edit, hapus).

| Bagian | Isi |
|:---|:---|
| Nama alur | Pengelolaan catatan |
| Halaman yang terlibat | Daftar Catatan, Form Tambah/Edit, Detail Catatan |
| Model data yang dipakai | `Catatan`: `id`, `judul`, `isi`, `kategori`, `dibuatPada` |
| Status yang dipakai | `DataStatus`: `idle`, `loading`, `success`, `empty`, `error`; daftar memakai `empty` dan `success`, status lain disediakan untuk integrasi sumber data asynchronous |
| Fitur yang terintegrasi | Daftar dan pencarian; tambah dengan validasi; detail berdasarkan `id`; edit; hapus dengan konfirmasi |
| Batasan yang masih ada | Penyimpanan masih di memori; data hilang saat aplikasi ditutup; belum terhubung ke API/database; status loading/error belum terhubung ke layanan nyata; lampiran foto belum menjadi bagian model pada kandidat ringkas ini |

## Diagram alur

```mermaid
flowchart TD
  A[Daftar Catatan] -->|Tambah| B[Form Catatan]
  B -->|validasi berhasil: Catatan baru + id| A
  A -->|pilih item berdasarkan id| C[Detail Catatan]
  C -->|Edit: Catatan dengan id sama| D[Form Edit]
  D -->|hasil edit, id dipertahankan| A
  C -->|Hapus + konfirmasi| A
  A -->|kata kunci| E[Pencarian judul/isi/kategori]
```

Data `Catatan` dikirim dari form kembali ke halaman daftar melalui hasil `Navigator.pop`. Halaman detail menerima satu objek `Catatan`; identitas catatan ditentukan oleh `id`, bukan posisi item di daftar. Saat edit, `id` lama dipertahankan.

## Integrasi fitur

1. **CRUD catatan:** daftar, tambah, detail, edit, dan hapus berada dalam satu alur navigasi.
2. **Validasi form:** judul dan isi diperiksa sebelum model dikirim kembali ke daftar.
3. **Pencarian dan kategori:** pencarian memfilter judul, isi, serta kategori pada koleksi model yang sama.
