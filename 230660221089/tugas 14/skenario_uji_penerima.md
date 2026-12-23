# Skenario Uji Penerima — LabKit Mobile (`1.0.0-rc.1`)

- **Nama:** Intan Nurdewi Sekarnasih
- **NIM:** 230660221089
- **Kelas:** SI-VIIB

---

| Langkah | Tindakan | Hasil yang Diharapkan | Hasil Aktual | Status |
|:-------:|:---------|:----------------------|:-------------|:------:|
| 1 | Buka aplikasi | Halaman awal tampil rapi tanpa error atau layar putih. | *(Isi setelah diuji)* | Siap Uji |
| 2 | Buka daftar pengajuan | Data pengajuan tampil atau *empty state* dijelaskan dengan jelas. | *(Isi setelah diuji)* | Siap Uji |
| 3 | Pilih satu item dari daftar | Halaman detail menampilkan data yang sama berdasarkan `id` unik. | *(Isi setelah diuji)* | Siap Uji |
| 4 | Tambah pengajuan baru melalui form (uji input kosong dulu, lalu valid) | Input kosong ditolak dengan pesan jelas; data valid muncul di daftar tanpa *reload* manual. | *(Isi setelah diuji)* | Siap Uji |
| 5 | Ubah status pengajuan menjadi `Disetujui` atau `Ditolak` | Status terbaru langsung tercermin pada halaman daftar. | *(Isi setelah diuji)* | Siap Uji |
| 6 | Gunakan filter status | Daftar tersaring sesuai status yang dipilih tanpa menghapus data asli. | *(Isi setelah diuji)* | Siap Uji |
| 7 | Ubah ukuran jendela (400 px ke 900 px) / putar layar emulator | Tata letak beralih mulus dari satu kolom ke dua kolom tanpa `RenderFlex overflowed`. | *(Isi setelah diuji)* | Siap Uji |