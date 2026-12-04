# Tindak Lanjut dan Evaluasi Project FasKampus

## 1. Pendahuluan

Dokumen tindak lanjut ini dibuat berdasarkan hasil pengembangan dan pengujian aplikasi FasKampus pada Tugas 15.

Berdasarkan pengujian yang telah dilakukan, fitur utama aplikasi FasKampus berhasil dijalankan sesuai dengan skenario pengujian. Meskipun demikian, masih terdapat beberapa aspek yang dapat ditingkatkan agar aplikasi menjadi lebih baik dari segi keamanan, kenyamanan penggunaan, dan kestabilan sistem.

Tindak lanjut ini digunakan sebagai catatan evaluasi dan rencana pengembangan selanjutnya sebelum project memasuki tahap akhir.

## 2. Daftar Tindak Lanjut

| ID | Temuan atau Aspek yang Perlu Ditingkatkan | Prioritas | Rencana Tindakan | Status |
|:---|:---|:---|:---|:---|
| TL-01 | Keamanan konfigurasi API Key | Tinggi | Meninjau kembali pengelolaan API Key agar informasi rahasia tidak tersimpan di repository publik | Perlu ditingkatkan |
| TL-02 | Penanganan kondisi jaringan | Sedang | Menyempurnakan informasi kepada pengguna ketika koneksi internet terputus atau layanan API tidak tersedia | Perlu ditingkatkan |
| TL-03 | Validasi data pengajuan | Sedang | Memastikan seluruh masukan formulir diperiksa sebelum data dikirim ke REST API | Perlu diperiksa kembali |
| TL-04 | Tampilan informasi status | Sedang | Memastikan informasi status pengajuan mudah dibaca dan dipahami pengguna | Perlu ditingkatkan |
| TL-05 | Dokumentasi penggunaan | Sedang | Memperbarui dokumentasi agar sesuai dengan versi aplikasi dan langkah penggunaan sebenarnya | Dalam proses dokumentasi |

## 3. Penjelasan Tindak Lanjut

### 3.1 Peningkatan Keamanan API Key

FasKampus menggunakan REST API untuk melakukan pengambilan dan pengiriman data pengajuan.

Konfigurasi API Key perlu diperhatikan agar tidak tersebar melalui source code, screenshot, maupun repository GitHub. Pengelolaan konfigurasi juga perlu dievaluasi kembali untuk pengembangan aplikasi berikutnya.

**Rencana tindakan:**
- Memastikan API Key tidak ditulis langsung pada source code.
- Tidak memasukkan API Key ke dalam repository publik.
- Menghindari tampilan API Key pada screenshot dan dokumentasi.
- Mempertimbangkan penggunaan backend perantara untuk pengelolaan kredensial pada pengembangan berikutnya.

### 3.2 Peningkatan Penanganan Koneksi Internet

Fitur pengajuan FasKampus membutuhkan koneksi internet untuk berkomunikasi dengan REST API.

Oleh karena itu, aplikasi perlu memberikan informasi yang jelas ketika terjadi gangguan koneksi atau layanan API tidak dapat diakses.

**Rencana tindakan:**
- Memastikan pesan error mudah dipahami pengguna.
- Memeriksa kembali penanganan timeout permintaan API.
- Memastikan aplikasi tetap dapat digunakan setelah terjadi kegagalan permintaan.
- Menyediakan mekanisme mencoba kembali permintaan apabila diperlukan.

### 3.3 Penyempurnaan Validasi Formulir

Validasi formulir diperlukan agar data yang dikirim oleh pengguna sesuai dengan kebutuhan pengajuan peminjaman fasilitas.

**Rencana tindakan:**
- Memastikan fasilitas sudah dipilih.
- Memastikan tanggal pengajuan sudah diisi.
- Memastikan waktu mulai dan selesai sesuai ketentuan.
- Memastikan tujuan pengajuan tidak kosong.
- Menampilkan pesan validasi yang mudah dimengerti.

### 3.4 Peningkatan Informasi Status Pengajuan

Informasi status pengajuan merupakan bagian penting karena pengguna perlu mengetahui perkembangan permohonan peminjaman fasilitas.

**Rencana tindakan:**
- Memastikan status menunggu, disetujui, dan ditolak ditampilkan dengan jelas.
- Menjaga konsistensi informasi status pada daftar pengajuan.
- Memastikan informasi yang ditampilkan sesuai dengan data yang diterima dari REST API.

### 3.5 Penyempurnaan Dokumentasi

Dokumentasi perlu disesuaikan dengan kondisi aplikasi yang sebenarnya agar dapat digunakan oleh pengguna maupun pengembang lain.

**Rencana tindakan:**
- Melengkapi petunjuk instalasi dan menjalankan aplikasi.
- Menyesuaikan informasi versi Flutter dan Dart.
- Melengkapi bukti pengujian.
- Memastikan seluruh nama file dan folder sesuai dengan repository.

## 4. Prioritas Pengerjaan

Berikut urutan prioritas tindak lanjut berdasarkan tingkat kepentingannya.

| Prioritas | ID | Fokus Pengerjaan |
|:---|:---|:---|
| Tinggi | TL-01 | Keamanan konfigurasi API Key |
| Sedang | TL-02 | Penanganan kondisi jaringan |
| Sedang | TL-03 | Validasi data pengajuan |
| Sedang | TL-04 | Informasi status pengajuan |
| Sedang | TL-05 | Kelengkapan dokumentasi |

Prioritas tinggi diberikan kepada keamanan konfigurasi API Key karena berkaitan dengan perlindungan akses layanan. Aspek lainnya menjadi penyempurnaan agar kualitas aplikasi semakin baik.

## 5. Evaluasi Hasil Pengujian

Berdasarkan hasil pengujian yang telah dicatat pada `catatan-pengujian.md`, fitur utama FasKampus berhasil dijalankan sesuai skenario yang diuji.

Beberapa bagian yang telah diperiksa meliputi:

1. Halaman utama berhasil ditampilkan.
2. Formulir pengajuan dapat digunakan.
3. Data pengajuan berhasil diproses dan ditampilkan.
4. Informasi status pengajuan berhasil ditampilkan.
5. Penanganan kesalahan API berhasil menampilkan pesan error.

Hasil tersebut menunjukkan bahwa fungsi utama aplikasi telah berjalan dengan baik pada lingkungan pengujian yang digunakan. Tindak lanjut yang dicatat dalam dokumen ini merupakan rencana penyempurnaan, bukan pernyataan bahwa seluruh aspek tersebut mengalami kegagalan.

## 6. Target Sebelum UAS

Sebelum project FasKampus dikumpulkan pada tahap akhir, beberapa hal yang perlu diperhatikan adalah:

- [x] Memeriksa kembali keamanan konfigurasi API Key.
- [x] Memastikan validasi formulir berjalan sesuai kebutuhan.
- [x] Memastikan pesan error mudah dipahami.
- [x] Memeriksa kembali tampilan status pengajuan.
- [x] Melengkapi dokumentasi penggunaan.
- [x] Memastikan seluruh bukti pengujian tersedia.
- [x] Memeriksa kembali struktur folder dan berkas pengumpulan.

Checklist tersebut digunakan sebagai target evaluasi dan dapat diperbarui sesuai perkembangan pengerjaan.

## 7. Kesimpulan

Berdasarkan hasil pengujian, aplikasi FasKampus telah berhasil menjalankan fungsi utamanya sesuai dengan skenario yang diperiksa. Namun, beberapa aspek seperti keamanan konfigurasi API Key, penanganan kondisi jaringan, validasi formulir, dan penyempurnaan dokumentasi masih dapat ditingkatkan.

Melalui tindak lanjut ini, diharapkan aplikasi FasKampus menjadi lebih aman, stabil, mudah digunakan, dan siap untuk tahap pengumpulan project akhir.