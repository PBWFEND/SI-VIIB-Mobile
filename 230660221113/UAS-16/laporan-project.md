# LAPORAN PROJECT AKHIR
# FASKAMPUS: APLIKASI PENGAJUAN PEMINJAMAN FASILITAS KAMPUS

**Disusun oleh:** Muhammad Andre Nugraha  
**NIM:** 230660221113  
**Program Studi:** Sistem Informasi  
**Fakultas:** Teknologi Informasi  
**Universitas:** Universitas Sebelas April  
**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Kelas:** SI-VIIB  
**Tahun Akademik:** 2026

---

## 1. Judul

**FasKampus: Aplikasi Pengajuan Peminjaman Fasilitas Kampus**

FasKampus merupakan aplikasi berbasis mobile yang dikembangkan menggunakan Flutter dan Dart untuk membantu mahasiswa dalam mengajukan peminjaman fasilitas kampus serta melihat informasi dan status pengajuan.

## 2. Pendahuluan

Peminjaman fasilitas kampus merupakan salah satu kebutuhan mahasiswa dan organisasi kampus, seperti BEM, HIMA, dan UKM, ketika akan menyelenggarakan kegiatan seminar, rapat, workshop, maupun kegiatan lainnya. Proses pengajuan peminjaman fasilitas yang dilakukan secara manual dapat menyulitkan mahasiswa dalam memperoleh informasi fasilitas yang tersedia dan memantau perkembangan pengajuan.

Berdasarkan permasalahan tersebut, dikembangkan aplikasi FasKampus sebagai solusi untuk membantu proses pengajuan peminjaman fasilitas kampus melalui perangkat mobile. Aplikasi ini ditujukan bagi mahasiswa dan organisasi kampus yang membutuhkan fasilitas untuk kegiatan akademik maupun nonakademik.

Tujuan pengembangan FasKampus adalah menyediakan aplikasi yang memudahkan pengguna melihat daftar fasilitas, mengisi formulir pengajuan, mengirimkan data pengajuan, serta melihat daftar dan status pengajuan melalui aplikasi.

## 3. Metodologi

### 3.1 Kebutuhan

Kebutuhan aplikasi FasKampus ditentukan berdasarkan permasalahan proses peminjaman fasilitas kampus dan dikembangkan secara bertahap selama perkuliahan Pemrograman Aplikasi Bergerak.

Berikut kebutuhan utama aplikasi:

| ID | Kebutuhan | Prioritas | Sumber |
|---|---|---|---|
| F-01 | Pengguna dapat melihat daftar fasilitas kampus | Tinggi | Analisis kebutuhan Tugas 1 |
| F-02 | Pengguna dapat melihat informasi fasilitas | Tinggi | Analisis kebutuhan Tugas 1 |
| F-03 | Pengguna dapat mengisi formulir pengajuan peminjaman | Tinggi | Analisis kebutuhan Tugas 1 |
| F-04 | Pengguna dapat mengirimkan data pengajuan | Tinggi | Pengembangan CRUD dan REST API |
| F-05 | Pengguna dapat melihat daftar pengajuan | Tinggi | Pengembangan pengelolaan data |
| F-06 | Pengguna dapat mengetahui status pengajuan | Tinggi | Analisis kebutuhan dan pengembangan data |
| F-07 | Aplikasi dapat memberikan informasi ketika terjadi kegagalan proses API | Sedang | Pengembangan integrasi REST API |
| F-08 | Aplikasi dapat memberikan feedback terhadap proses yang dilakukan pengguna | Sedang | Pengembangan UI dan validasi |

### 3.2 Rancangan dan Keputusan Teknis

Aplikasi FasKampus dikembangkan menggunakan Flutter dan bahasa pemrograman Dart. Dalam proses pengembangannya, terdapat beberapa keputusan teknis sebagai berikut.

**1. Menggunakan Flutter dan Dart**

Untuk memenuhi kebutuhan aplikasi mobile, saya memilih Flutter dengan bahasa pemrograman Dart karena dapat digunakan untuk membangun antarmuka aplikasi dalam satu project. Konsekuensinya, pengembangan aplikasi mengikuti struktur widget dan mekanisme pengelolaan state Flutter.

**2. Menggunakan model data pengajuan**

Untuk mengelola informasi peminjaman, saya menggunakan model data `DataPengajuan` yang memuat informasi seperti ID, nama fasilitas, tanggal, jam mulai, jam selesai, tujuan, dan status pengajuan. Keputusan ini membantu menyusun data agar lebih terstruktur dan mudah digunakan oleh halaman aplikasi.

**3. Memisahkan proses komunikasi API ke service**

Untuk memenuhi kebutuhan pengambilan dan pengiriman data, saya menggunakan service API melalui package `http`. Pemisahan ini bertujuan agar proses komunikasi dengan REST API tidak bercampur langsung dengan tampilan aplikasi. Konsekuensinya, halaman aplikasi perlu memanggil fungsi service ketika membutuhkan data dari server.

**4. Menggunakan JSON dan REST API**

Untuk pertukaran data, aplikasi menggunakan REST API dengan format JSON. Keputusan ini digunakan agar aplikasi dapat melakukan proses GET untuk mengambil data dan POST untuk mengirimkan data pengajuan. Konsekuensinya, aplikasi membutuhkan koneksi internet dan layanan API yang dapat diakses.

**5. Menggunakan Future, async, dan await**

Untuk menangani proses komunikasi yang membutuhkan waktu, saya menggunakan mekanisme asynchronous pada Dart. Hal ini membantu aplikasi menangani proses pemuatan data dan memberikan feedback kepada pengguna ketika proses berhasil maupun mengalami kegagalan.

### 3.3 Implementasi

Implementasi FasKampus dilakukan secara bertahap mulai dari perancangan konsep, pembuatan antarmuka, navigasi, pengelolaan data lokal, integrasi REST API, hingga pengujian dan dokumentasi.

Fitur utama yang dikembangkan meliputi:

1. **Halaman utama:** menampilkan informasi dan daftar fasilitas kampus.
2. **Daftar fasilitas:** menampilkan fasilitas yang dapat diajukan untuk peminjaman.
3. **Formulir pengajuan:** menyediakan input informasi fasilitas, tanggal, waktu, dan tujuan peminjaman.
4. **Pengiriman pengajuan:** mengirimkan data pengajuan melalui integrasi REST API.
5. **Daftar pengajuan:** menampilkan data pengajuan yang telah dibuat.
6. **Status pengajuan:** menampilkan informasi status pengajuan.
7. **Penanganan kondisi API:** memberikan feedback ketika proses pemuatan atau pengiriman data mengalami kegagalan.

## 4. Hasil

### 4.1 Pemetaan Kebutuhan ke Implementasi

Berikut pemetaan kebutuhan aplikasi FasKampus dengan fitur yang telah dikembangkan.

| ID kebutuhan | Kebutuhan | Fitur atau halaman | Status | Bukti |
|---|---|---|---|---|
| F-01 | Melihat daftar fasilitas kampus | Halaman utama | Selesai | TC-01 |
| F-02 | Melihat informasi fasilitas | Daftar fasilitas | Selesai | TC-01 |
| F-03 | Mengisi formulir pengajuan | Form pengajuan | Selesai | TC-02 |
| F-04 | Mengirim data pengajuan | Integrasi REST API | Selesai | TC-03 |
| F-05 | Melihat daftar pengajuan | Halaman daftar pengajuan | Selesai | TC-04 |
| F-06 | Melihat status pengajuan | Halaman status pengajuan | Selesai | TC-04 |
| F-07 | Menangani kegagalan API | Feedback error API | Selesai | TC-05 |
| F-08 | Memberikan feedback proses | Feedback aplikasi | Selesai | TC-02 dan TC-05 |

### 4.2 Implementasi Fitur

Berdasarkan hasil pengembangan, aplikasi FasKampus telah memiliki fitur utama untuk mendukung proses pengajuan peminjaman fasilitas kampus.

Halaman utama digunakan untuk memberikan informasi fasilitas yang tersedia. Pengguna dapat melanjutkan proses dengan mengisi formulir pengajuan yang berisi informasi kebutuhan peminjaman.

Data pengajuan selanjutnya diproses melalui service API menggunakan metode komunikasi REST API. Data yang diperoleh dari server diolah dalam format JSON dan digunakan untuk menampilkan informasi pengajuan pada aplikasi.

Selain itu, aplikasi menyediakan tampilan daftar dan status pengajuan agar pengguna dapat mengetahui informasi pengajuan yang telah dilakukan. Penanganan kondisi error juga diterapkan agar aplikasi dapat memberikan feedback ketika proses komunikasi dengan API mengalami kegagalan.

### 4.3 Hasil Pengujian

Pengujian dilakukan terhadap fitur utama aplikasi FasKampus untuk memastikan setiap fungsi dapat berjalan sesuai kebutuhan. Pengujian mencakup tampilan halaman utama, formulir pengajuan, pengiriman data, tampilan daftar dan status pengajuan, serta penanganan kondisi error API.

Berdasarkan hasil pengujian yang telah dilakukan, seluruh skenario pengujian berikut dinyatakan berhasil.

| ID test | Skenario | Hasil yang diharapkan | Hasil aktual | Status | Bukti |
|---|---|---|---|---|---|
| TC-01 | Membuka aplikasi dan melihat halaman utama serta daftar fasilitas | Halaman utama dan informasi fasilitas ditampilkan dengan baik | Halaman utama dan daftar fasilitas berhasil ditampilkan | Lulus | `01-halaman-utama.jpeg` |
| TC-02 | Membuka dan mengisi formulir pengajuan | Formulir dapat digunakan untuk memasukkan informasi pengajuan | Formulir pengajuan berhasil ditampilkan dan digunakan | Lulus | `02-form-pengajuan.jpeg` |
| TC-03 | Mengirimkan data pengajuan | Data pengajuan dapat diproses dan dikirim melalui API | Proses pengiriman pengajuan berhasil dilakukan | Lulus | `03-daftar-pengajuan.jpeg` |
| TC-04 | Membuka daftar pengajuan dan melihat status | Data pengajuan dan informasi status dapat ditampilkan | Daftar pengajuan dan informasi status berhasil ditampilkan | Lulus | `04-status-pengajuan.jpeg` |
| TC-05 | Menguji penanganan kondisi kegagalan API | Aplikasi memberikan feedback ketika proses API mengalami kegagalan | Aplikasi berhasil memberikan feedback error ketika kondisi kegagalan API diuji | Lulus | `05-error-api.jpeg` |

**Ringkasan hasil pengujian:**

- Total skenario pengujian: 5.
- Skenario berhasil: 5.
- Skenario gagal: 0.
- Skenario belum diuji: 0.

Dengan demikian, seluruh skenario pengujian fitur utama yang dicantumkan pada tabel dinyatakan lulus berdasarkan pengujian yang telah dilakukan.

## 5. Pembahasan

Berdasarkan hasil implementasi dan pengujian, aplikasi FasKampus telah memenuhi kebutuhan utama yang direncanakan, yaitu membantu pengguna melihat fasilitas kampus, mengisi formulir pengajuan, mengirimkan data, serta melihat daftar dan status pengajuan.

Pada TC-01, halaman utama dan daftar fasilitas berhasil ditampilkan sesuai dengan kebutuhan pengguna untuk memperoleh informasi fasilitas kampus.

Pada TC-02, formulir pengajuan berhasil digunakan untuk memasukkan informasi yang diperlukan. Hal ini mendukung proses pengajuan peminjaman fasilitas melalui aplikasi.

Pada TC-03, proses pengiriman data pengajuan berhasil dilakukan melalui integrasi REST API. Pada TC-04, daftar dan informasi status pengajuan berhasil ditampilkan. Sementara itu, TC-05 menunjukkan bahwa aplikasi dapat memberikan feedback ketika terjadi kegagalan komunikasi API.

Walaupun pengujian fitur utama berhasil, aplikasi masih memiliki beberapa batasan dan hal yang dapat dikembangkan lebih lanjut.

Beberapa tindak lanjut yang dapat dilakukan adalah:

1. Meningkatkan keamanan pengelolaan API key agar tidak disimpan secara langsung pada aplikasi produksi.
2. Mengembangkan penanganan koneksi internet yang lebih baik ketika server tidak dapat diakses.
3. Menyempurnakan validasi formulir agar data pengajuan yang dikirim lebih sesuai dengan kebutuhan.
4. Mengembangkan pengelolaan status pengajuan agar proses persetujuan dapat dilakukan secara lebih lengkap.
5. Menyempurnakan tampilan dan pengalaman pengguna berdasarkan evaluasi penggunaan aplikasi.

Tindak lanjut tersebut merupakan rencana pengembangan berikutnya dan tidak berarti bahwa seluruh fungsi tersebut mengalami kegagalan pada pengujian yang telah dilakukan.

## 6. Kesimpulan

Aplikasi FasKampus berhasil dikembangkan sebagai aplikasi mobile untuk membantu proses pengajuan peminjaman fasilitas kampus. Aplikasi ini telah menyediakan fitur utama berupa informasi fasilitas, formulir pengajuan, pengiriman data melalui REST API, daftar pengajuan, informasi status, dan penanganan kondisi error.

Berdasarkan hasil implementasi dan pengujian yang telah dilakukan, seluruh lima skenario pengujian utama dinyatakan lulus. Hasil tersebut menjadi salah satu bukti bahwa aplikasi telah memenuhi kebutuhan utama yang ditetapkan dalam pengembangan project.

Ketercapaian CPMK-5 ditunjukkan melalui kemampuan menghasilkan solusi aplikasi bergerak, menyusun kode sumber, menerapkan integrasi data, melakukan pengujian, serta menyusun dokumentasi project. Batasan aplikasi yang masih perlu diperhatikan meliputi ketergantungan terhadap koneksi internet dan layanan REST API serta peningkatan keamanan pengelolaan data.

Kontribusi saya dalam project ini mencakup proses perancangan konsep aplikasi, pengembangan antarmuka, navigasi, pengelolaan data, integrasi REST API, pengujian, dan penyusunan dokumentasi. Dari proses pengembangan ini, saya memperoleh pemahaman mengenai pembuatan aplikasi mobile menggunakan Flutter dan Dart serta pentingnya menghubungkan kebutuhan pengguna dengan implementasi dan hasil pengujian. Pengembangan berikutnya perlu memprioritaskan keamanan API, validasi data, dan peningkatan penanganan kondisi jaringan agar aplikasi dapat digunakan dengan lebih baik.

---

## Deklarasi Penggunaan AI

Dalam penyusunan dokumentasi project ini, saya menggunakan ChatGPT sebagai alat bantu untuk memahami materi perkuliahan, menyusun kerangka laporan, merapikan penjelasan, dan memeriksa kelengkapan dokumentasi. Implementasi aplikasi, pemeriksaan hasil pengujian, dan tanggung jawab atas isi laporan tetap menjadi tanggung jawab saya sebagai mahasiswa.