# Validasi Input — APK Catatan

| Input | Aturan client | Pemeriksaan server | Pesan error |
|:------|:--------------|:-------------------|:------------|
| Judul | Wajib, trim spasi, 3–80 karakter | Belum ada; backend wajib memeriksa ulang | Judul wajib; minimal 3; maksimal 80 karakter |
| Isi catatan | Wajib, trim spasi, 5–2000 karakter | Belum ada; backend wajib memeriksa ulang | Isi wajib; minimal 5; maksimal 2000 karakter |
| Email kontak | Opsional; jika diisi harus sesuai pola email | Belum ada; server memeriksa format/kebijakan | Format email tidak valid |
| Kategori | Wajib; hanya Kuliah, Akademik, Pribadi, Ide | Belum ada; server membatasi ke daftar yang diizinkan | Pilih salah satu kategori |
| Lampiran | Opsional; JPG/JPEG/PNG, maksimal 5 MB | Belum ada; server periksa MIME/content dan ukuran aktual | Format harus JPG/JPEG/PNG; maksimal 5 MB |

## Lokasi Validator dan Cara Menguji

Semua validator berada di `lib/main.dart` dalam `_FormCatatanPageState`:
1. `_validasiJudul`: kosong, kurang dari 3, lebih dari 80 karakter.
2. `_validasiIsi`: kosong, kurang dari 5, lebih dari 2000 karakter.
3. `_validasiEmail`: format email; kosong diperbolehkan.
4. `_validasiKategori`: kategori kosong/tidak diizinkan.
5. `_validasiFile`: ekstensi dan ukuran lampiran.

## Skenario Uji Manual

| Uji | Langkah | Expected result |
|---|---|---|
| Judul kosong | Kosongkan judul, tekan tombol | Pesan judul wajib |
| Judul pendek | Isi `ab` | Pesan minimal 3 karakter |
| Isi pendek | Isi `halo` | Pesan minimal 5 karakter |
| Email salah | Isi `contoh@` | Pesan format email |
| Kategori kosong | Jangan pilih kategori | Pesan kategori wajib |
| Format file salah | Pilih file bukan JPG/JPEG/PNG | File ditolak |
| File terlalu besar | Pilih gambar di atas 5 MB | File ditolak |

Tabel ini adalah rencana pengujian, bukan klaim hasil pengujian yang telah dilakukan.
