# Validasi Input — LabKit Mobile (Tugas 12)

- **Nama:** Intan Nurdewi Sekarnasih
- **NIM:** 230660221089
- **Kelas:** SI-VIIB

---

| Input | Aturan Client (`Flutter`) | Pemeriksaan Server (`Backend SI`) | Pesan Error |
|:------|:--------------------------|:----------------------------------|:------------|
| **Nama Pemohon** | Wajib diisi (`trim().isNotEmpty`), panjang 3–60 karakter. | Tipe string, sanitasi karakter berbahaya, kecocokan dengan akun mahasiswa yang login. | `"Nama pemohon wajib diisi."` / `"Nama pemohon harus 3–60 karakter."` |
| **Email Kampus** | Wajib diisi, cocok dengan pola email dasar (`@` dan domain valid). | Verifikasi format RFC, keunikan akun, dan status akun aktif di database. | `"Email wajib diisi."` / `"Masukkan format email yang valid (contoh: nama@kampus.ac.id)."` |
| **Nama Alat** | Wajib diisi (`trim().isNotEmpty`), maksimal 80 karakter. | Validasi `alatId` terdaftar di inventaris dan status alat saat ini masih `Tersedia`. | `"Nama alat wajib diisi."` / `"Nama alat maksimal 80 karakter."` |
| **Durasi Pinjam (Jam)** | Wajib diisi, hanya angka bulat positif, rentang 1–24 jam. | Validasi tipe integer, batas kuota durasi per mata kuliah/role, dan cek bentrok jadwal lab. | `"Durasi wajib diisi."` / `"Durasi harus berupa angka antara 1 sampai 24 jam."` |
| **Keperluan** | Wajib diisi (`trim().isNotEmpty`), panjang 5–200 karakter. | Validasi panjang teks dan sanitasi sebelum disimpan ke log transaksi. | `"Keperluan wajib diisi."` / `"Keperluan minimal 5 karakter dan maksimal 200 karakter."` |