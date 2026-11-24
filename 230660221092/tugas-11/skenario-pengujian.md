# Skenario Pengujian Fitur Perangkat — Tugas 11

- **Nama**: Cecilia Erisca
- **NIM**: 230660221092
- **Kelas**: SI-VIIB
- **Target Pengujian**: Google Chrome (`flutter run -d chrome`)

---

| No. | Skenario | Expected Result | Actual Result |
|:---:|:---------|:----------------|:--------------|
| 1 | **Fitur berhasil digunakan** — Pengguna menekan tombol **Pilih Galeri**, memilih berkas gambar `.jpg`/`.png` berukuran di bawah 5 MB, lalu menekan **Simpan Pengajuan & Lampiran**[cite: 19, 20]. | Indikator loading muncul sesaat, kemudian pratinjau foto, nama berkas, dan ukuran berkas tampil di kartu pratinjau; pengajuan dapat disimpan[cite: 19, 20]. | Berjalan sesuai harapan: pratinjau foto tampil jelas beserta informasi ukuran berkas dan notifikasi penyimpanan berhasil muncul. |
| 2 | **Pengguna membatalkan aksi** — Setelah foto pertama tampil, pengguna kembali menekan **Pilih Galeri** lalu menutup dialog pemilihan berkas tanpa memilih gambar[cite: 19, 20]. | Aplikasi tidak menampilkan pesan error, mempertahankan pratinjau foto pertama pada layar, dan menampilkan pesan pembatalan[cite: 19, 20]. | Berjalan sesuai harapan: foto pertama tetap tampil utuh dan muncul notifikasi bahwa pemilihan foto dibatalkan. |
| 3 | **Permission ditolak** — Akses kamera atau media diblokir pada pengaturan peramban/perangkat saat pengguna menekan tombol pengambilan foto[cite: 19, 20]. | Aplikasi menampilkan kartu informasi **Izin Akses Diperlukan** beserta instruksi mengaktifkan izin dan tombol **Minta Izin Ulang**[cite: 19, 20]. | Berjalan sesuai harapan: pesan panduan izin tampil dengan jelas tanpa menyebabkan aplikasi berhenti mendadak. |
| 4 | **Package atau perangkat menghasilkan error** — Pengguna memilih berkas gambar berukuran lebih dari 5 MB atau terjadi kegagalan pembacaan berkas[cite: 19, 20]. | Aplikasi menampilkan kartu merah **Gagal Mengambil Foto** dengan alasan penyebab error dan tombol **Coba Lagi**[cite: 19, 20]. | Berjalan sesuai harapan: validasi ukuran menolak berkas berlebih dan tombol **Coba Lagi** dapat memicu pemilihan ulang. |