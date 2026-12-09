# Daftar Tindak Lanjut Perbaikan Project — Tugas 15

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Domain Sistem Informasi** | Usaha Mikro Dimsum Mentai (**Kumo Mentai**) |

---

## 1. Kriteria Prioritas Tindak Lanjut

* **Tinggi:** Memengaruhi kelengkapan target rilis utama, integritas data permanen, atau verifikasi platform wajib sebelum pengumpulan akhir UAS.
* **Sedang:** Meningkatkan kelengkapan fungsionalitas antar-modul sehingga pengalaman pengguna lebih utuh.
* **Rendah:** Penyempurnaan kenyamanan antarmuka dan fitur tambahan yang tidak menghambat alur transaksi utama.

---

## 2. Tabel Temuan dan Rencana Tindak Lanjut (5 Item)

| No. | Temuan dan Bukti | Prioritas | Tindakan Perbaikan | Status |
| :-: | :--- | :---: | :--- | :---: |
| **1** | **Pengujian Build APK & Emulator Android Belum Dijalankan**<br>*Bukti:* `catatan-pengujian.md` (`TC-09`) dan `bukti-pengujian/log-verifikasi-dan-pengujian.md` menunjukkan Android SDK belum terpasang pada lingkungan pengembangan. | **Tinggi** | Melengkapi instalasi Android SDK & Android Emulator sesuai panduan mata kuliah (`flutter doctor`), menjalankan `flutter build apk --release`, memasang APK pada emulator, dan mencatat bukti pengujian Android sebelum UAS. | **Belum** |
| **2** | **Penyimpanan Data Masih Bersifat *In-Memory* (Hilang Saat Refresh)**<br>*Bukti:* `catatan-pengujian.md` (`TC-10`) dan `dokumentasi-penggunaan.md` Bagian 7 menunjukkan `PesananRepository` belum terhubung ke penyimpanan persisten atau backend API produksi. | **Tinggi** | Menghubungkan `PesananRepository` ke layanan REST API backend terenkripsi (`https://`) atau penyimpanan lokal persisten serta mengimplementasikan `flutter_secure_storage` untuk sesi admin. | **Belum** |
| **3** | **Integrasi Langsung Pemilih Foto Bukti Bayar ke Form Utama**<br>*Bukti:* `pemetaan-kebutuhan.md` (`K-05`) mencatat bahwa modul `LampiranFotoService` (`tugas-11`) belum digabungkan secara langsung ke dalam widget `HalamanFormPesananPage` (`tugas-14`). | **Sedang** | Menyematkan tombol unggah foto bukti transfer/QRIS (`image_picker`) beserta pratinjau `Image.memory` langsung di dalam `HalamanFormPesananPage` dan menampilkannya pada `HalamanDetailPesananPage`. | **Belum** |
| **4** | **Fitur Pencarian Pesanan Berdasarkan Nama atau Kode `id`**<br>*Bukti:* Peninjauan alur `HalamanDaftarPesananPage` saat jumlah pesanan bertambah banyak hanya memiliki filter berdasarkan status (`FilterChip`). | **Rendah** | Menambahkan kolom pencarian (*search bar*) di atas daftar pesanan pada `HalamanDaftarPesananPage` agar admin dapur dapat mencari pesanan berdasarkan nama pemesan atau kode `KM-xxx`. | **Belum** |
| **5** | **Konfirmasi Dialog Sebelum Mengubah Status ke `Selesai`**<br>*Bukti:* Peninjauan interaksi pada `HalamanDetailPesananPage` menunjukkan tombol ubah status langsung mengganti status dengan satu ketukan. | **Rendah** | Menambahkan dialog konfirmasi singkat ketika admin memilih status akhir `Selesai` untuk mencegah perubahan status final secara tidak sengaja. | **Belum** |