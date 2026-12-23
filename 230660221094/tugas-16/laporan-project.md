# LAPORAN PROJECT AKHIR

## 1. Judul

**SIPUSKAM: Aplikasi Pengelolaan Informasi Koleksi Buku Perpustakaan Kampus**

SIPUSKAM (Sistem Informasi Perpustakaan Kampus) merupakan aplikasi mobile berbasis Flutter yang dikembangkan untuk membantu petugas perpustakaan dalam melihat, mencari, dan menambahkan informasi koleksi buku.

## 2. Pendahuluan

Perpustakaan kampus memiliki koleksi buku yang perlu dikelola agar informasi mengenai judul, penulis, kategori, dan ketersediaan buku dapat diketahui dengan mudah. Pengelolaan informasi koleksi buku membutuhkan sarana yang membantu petugas dalam melihat data buku, mencari koleksi, dan menambahkan informasi buku.

Project ini ditujukan bagi **petugas perpustakaan kampus** yang membutuhkan sarana untuk mengelola dan memperoleh informasi koleksi buku. Aplikasi SIPUSKAM membantu petugas melakukan pengelolaan informasi buku melalui fitur daftar buku, pencarian, detail buku, dan penambahan data buku.

Selain fitur pengelolaan buku, project ini juga menerapkan komunikasi REST API, integrasi data dari dua endpoint, pemilihan gambar, serta pengujian aplikasi sebagai penerapan materi Pemrograman Aplikasi Bergerak.

Tujuan pengembangan SIPUSKAM adalah:
1. Membantu petugas melihat informasi koleksi buku.
2. Mempermudah pencarian buku berdasarkan judul, penulis, atau kategori.
3. Menampilkan informasi detail buku.
4. Menyediakan formulir penambahan data buku.
5. Menerapkan komunikasi REST API menggunakan Flutter.
6. Mengintegrasikan data dari dua endpoint API.
7. Menerapkan pemilihan gambar melalui perangkat.
8. Melakukan pengujian untuk memeriksa fungsi aplikasi.

## 3. Metodologi

### 3.1 Kebutuhan

Analisis kebutuhan mengacu pada dokumen kebutuhan project SIPUSKAM yang telah disusun sebelumnya. Pengguna utama yang menjadi fokus pengembangan adalah petugas perpustakaan.

Kebutuhan fungsional aplikasi adalah sebagai berikut:

| ID | Kebutuhan | Prioritas |
|---|---|---|
| F-01 | Petugas dapat melihat daftar buku. | Must Have |
| F-02 | Petugas dapat melihat detail buku. | Must Have |
| F-03 | Petugas dapat mencari buku berdasarkan judul atau kata kunci. | Must Have |
| F-04 | Petugas dapat menambahkan data buku. | Must Have |
| F-05 | Petugas dapat mengubah informasi buku. | Should Have |
| F-06 | Petugas dapat mengubah status ketersediaan buku. | Should Have |

Kebutuhan nonfungsional:

- NF-01: Aplikasi dirancang agar informasi dapat ditemukan dengan alur yang sederhana.
- NF-02: Aplikasi diharapkan dapat menampilkan informasi dengan baik ketika menggunakan koneksi internet yang stabil.

Sumber kebutuhan berasal dari dokumen kebutuhan project SIPUSKAM dan analisis fungsi yang diperlukan oleh petugas perpustakaan.

Berdasarkan pemeriksaan implementasi, kebutuhan F-05 dan F-06 belum tersedia pada aplikasi utama. Fitur perubahan status yang terdapat pada file CRUD lokal terpisah tidak dihitung sebagai fitur aplikasi utama.

### 3.2 Rancangan dan Keputusan Teknis

Aplikasi SIPUSKAM dikembangkan menggunakan Flutter dan bahasa pemrograman Dart. Beberapa keputusan teknis yang digunakan adalah:

1. **Flutter dan Dart**

   Untuk memenuhi kebutuhan pengembangan aplikasi mobile, saya memilih Flutter dan Dart karena memungkinkan pembuatan antarmuka dan pengelolaan fungsi aplikasi dalam satu basis kode. Konsekuensinya, pengembangan membutuhkan konfigurasi Flutter SDK dan perangkat pendukung.

2. **Material Design 3**

   Untuk menghasilkan tampilan antarmuka yang konsisten, saya menggunakan Material Design 3 sebagai dasar komponen UI. Konsekuensinya, tampilan aplikasi mengikuti pola komponen yang disediakan oleh sistem desain tersebut.

3. **LayoutBuilder dan ConstrainedBox**

   Untuk menyesuaikan tata letak pada ukuran layar yang berbeda, saya menggunakan LayoutBuilder dan ConstrainedBox pada halaman utama dan detail buku. Konsekuensinya, penyesuaian lebar konten diterapkan pada halaman tersebut dan belum membuktikan seluruh halaman telah diuji pada semua ukuran layar.

4. **REST API JSONPlaceholder**

   Untuk menerapkan komunikasi HTTP, saya memilih JSONPlaceholder sebagai layanan REST API simulasi. Konsekuensinya, data yang digunakan pada fitur API dan integrasi bukan data koleksi perpustakaan sebenarnya.

5. **FutureBuilder dan Future.wait**

   Untuk menangani proses pengambilan data asynchronous, saya menggunakan FutureBuilder dan Future.wait. Pendekatan ini digunakan untuk mengambil dan menggabungkan data dari dua endpoint. Konsekuensinya, proses integrasi membutuhkan koneksi internet dan penanganan ketika permintaan gagal.

6. **Package image_picker**

   Untuk memenuhi kebutuhan pemilihan gambar, saya menggunakan package image_picker yang memungkinkan pemilihan gambar melalui sumber perangkat yang didukung aplikasi. Konsekuensinya, gambar yang dipilih belum disimpan secara permanen sebagai bagian dari data buku.

7. **Flutter Test**

   Untuk memeriksa fungsi aplikasi, saya menggunakan Flutter Test yang mencakup validasi input dan pemetaan model data. Konsekuensinya, pengujian otomatis hanya mencakup fungsi yang telah dibuatkan skenario pengujiannya.

### 3.3 Implementasi

Implementasi aplikasi dilakukan berdasarkan kebutuhan yang telah ditentukan.

| Kebutuhan | Implementasi |
|---|---|
| F-01 | Halaman utama menampilkan daftar koleksi buku beserta informasi ketersediaannya. |
| F-02 | Halaman detail menampilkan informasi buku yang dipilih. |
| F-03 | Fitur pencarian menyaring koleksi berdasarkan kata kunci. |
| F-04 | Formulir tambah buku menyediakan input dan validasi data. |
| NF-01 | Antarmuka menyediakan navigasi dan pencarian untuk mempermudah akses informasi. |
| NF-02 | Komunikasi REST API dilengkapi penanganan loading, error, dan timeout. |

Selain kebutuhan utama tersebut, aplikasi juga mengimplementasikan fitur REST API, integrasi data dari dua endpoint, pemilihan gambar, dan pengujian otomatis.

## 4. Hasil

### Pemetaan Kebutuhan ke Implementasi

| ID kebutuhan | Kebutuhan | Fitur atau halaman | Status | Bukti |
|---|---|---|---|---|
| F-01 | Melihat daftar buku | Halaman utama dan daftar buku | Selesai | TC-01, TC-02 |
| F-02 | Melihat detail buku | Halaman detail buku | Selesai | TC-04 |
| F-03 | Mencari buku | Kolom pencarian | Selesai | TC-03 |
| F-04 | Menambahkan data buku | Form tambah buku | Selesai | TC-05, TC-06 |
| F-05 | Mengubah informasi buku | Belum tersedia pada aplikasi utama | Belum | Belum tersedia |
| F-06 | Mengubah status buku | Belum tersedia pada aplikasi utama | Belum | Belum tersedia |
| NF-01 | Kemudahan penggunaan | Navigasi dan fitur pencarian | Diterapkan | TC-01, TC-03 |
| NF-02 | Koneksi dan respons aplikasi | REST API dan penanganan timeout | Diterapkan, target waktu belum diukur | TC-08, TC-09 |

### Implementasi Fitur

**1. Halaman Utama dan Daftar Buku**

Halaman utama menampilkan ringkasan jumlah buku, jumlah buku tersedia, jumlah buku dipinjam, kolom pencarian, dan daftar koleksi. Implementasi ini memenuhi kebutuhan F-01 karena petugas dapat melihat informasi koleksi melalui satu halaman.

**2. Pencarian Buku**

Fitur pencarian digunakan untuk menyaring koleksi berdasarkan judul, penulis, atau kategori. Fitur ini memenuhi kebutuhan F-03 agar petugas dapat menemukan informasi buku berdasarkan kata kunci.

**3. Detail Buku**

Halaman detail menampilkan informasi buku yang dipilih, meliputi judul, penulis, kategori, dan status ketersediaan. Fitur ini memenuhi kebutuhan F-02.

**4. Tambah Buku**

Formulir tambah buku menyediakan kolom untuk memasukkan informasi buku dan menerapkan validasi input. Fitur ini memenuhi kebutuhan F-04.

**5. REST API**

Halaman REST API menggunakan JSONPlaceholder untuk mengambil data melalui metode GET dan mengirim data melalui metode POST. Implementasi ini menerapkan komunikasi HTTP pada aplikasi Flutter.

**6. Integrasi Data**

Halaman integrasi mengambil data dari endpoint `/posts` dan `/users`, kemudian menghubungkan data tersebut berdasarkan ID pengguna. Implementasi ini menerapkan pemrosesan data asynchronous dan penggabungan data dari dua endpoint.

**7. Pemilihan Foto**

Halaman pemilihan foto menggunakan package image_picker untuk memilih gambar dari perangkat dan menampilkan pratinjau gambar.

**8. Tampilan Responsif**

LayoutBuilder dan ConstrainedBox diterapkan untuk menyesuaikan batas lebar konten pada halaman utama dan detail buku.

### Hasil Pengujian

Pengujian aplikasi dilakukan melalui pengujian fungsional secara manual dan pengujian otomatis. Pengujian mengacu pada dokumen `bukti-pengujian/test-case.md`.

#### A. Pengujian Fungsional

| ID test | Skenario | Hasil yang diharapkan | Hasil aktual | Status | Bukti |
|---|---|---|---|---|---|
| TC-01 | Membuka halaman beranda | Halaman utama tampil dengan baik. | Halaman beranda berhasil ditampilkan. | Lulus | `TC-01-beranda.png` |
| TC-02 | Melihat daftar buku | Daftar buku beserta informasi koleksi ditampilkan. | Daftar buku berhasil ditampilkan. | Lulus | `TC-02-daftar-buku.png` |
| TC-03 | Melakukan pencarian buku | Hasil pencarian menyesuaikan kata kunci. | Pencarian berjalan dan pesan "Buku tidak ditemukan" tampil ketika tidak ada kecocokan. | Lulus | `TC-03-pencarian-buku.png` |
| TC-04 | Membuka detail buku | Informasi buku yang dipilih ditampilkan. | Detail buku berhasil ditampilkan. | Lulus | `TC-04-detail-buku.png` |
| TC-05 | Membuka form tambah buku | Form tambah buku ditampilkan. | Form tambah buku berhasil ditampilkan. | Lulus | `TC-05-tambah-buku.png` |
| TC-06 | Menambahkan buku | Data buku berhasil disimpan dan muncul pada daftar. | Data buku berhasil ditambahkan dan ditampilkan. | Lulus | `TC-06-hasil-tambah-buku.png` |
| TC-07 | Menguji validasi input | Input tidak valid mendapatkan pemberitahuan. | Validasi input berjalan sesuai ketentuan. | Lulus | `TC-07-validasi-input.png` |
| TC-08 | Mengakses REST API | Data dari REST API berhasil ditampilkan. | Aplikasi berhasil mengambil dan menampilkan data API. | Lulus | `TC-08-api.png` |
| TC-09 | Mengakses integrasi data | Data hasil integrasi ditampilkan. | Fitur integrasi berhasil dijalankan dan menampilkan data. | Lulus | `TC-09-integrasi-data.png` |
| TC-10 | Memilih foto sampul | Gambar berhasil dipilih dan ditampilkan. | Gambar berhasil dipilih dan ditampilkan sebagai pratinjau. | Lulus | `TC-10-foto-sampul.png` |
| TC-11 | Menghapus buku | Buku yang dipilih berhasil dihapus. | Buku berhasil dihapus dari daftar. | Lulus | `TC-11-hapus-buku.png` |

#### B. Pengujian Otomatis

Pengujian otomatis dilakukan menggunakan perintah `flutter test`. Pengujian mencakup enam pemeriksaan sebagai berikut:

| No. | Skenario | Hasil yang diharapkan | Hasil aktual | Status | Bukti |
|---|---|---|---|---|---|
| 1 | Validasi judul buku kosong | Menampilkan pesan bahwa judul wajib diisi. | Validasi berjalan sesuai harapan. | Lulus | `TC-12-unit-test.png` |
| 2 | Validasi nama penulis kurang dari 2 karakter | Menampilkan pesan validasi minimal 2 karakter. | Validasi berjalan sesuai harapan. | Lulus | `TC-12-unit-test.png` |
| 3 | Validasi kategori yang hanya berisi spasi | Menampilkan pesan bahwa kategori wajib diisi. | Validasi berjalan sesuai harapan. | Lulus | `TC-12-unit-test.png` |
| 4 | Validasi input yang benar | Tidak menghasilkan pesan kesalahan. | Validasi berjalan sesuai harapan. | Lulus | `TC-12-unit-test.png` |
| 5 | Pemetaan model DataBuku dari JSON | Data buku berhasil dipetakan. | Pemetaan model berhasil. | Lulus | `TC-12-unit-test.png` |
| 6 | Pemetaan model DataPengguna dari JSON | Data pengguna berhasil dipetakan. | Pemetaan model berhasil. | Lulus | `TC-12-unit-test.png` |

Hasil perintah `flutter test` menunjukkan enam pengujian otomatis berhasil dijalankan tanpa kegagalan.

#### C. Rekapitulasi Pengujian

| Jenis Pengujian | Jumlah Skenario | Lulus | Gagal |
|---|---:|---:|---:|
| Pengujian fungsional | 11 | 11 | 0 |
| Pengujian otomatis | 1 rangkaian (6 pemeriksaan) | 1 | 0 |
| **Total test case** | **12** | **12** | **0** |

Seluruh 12 test case memperoleh status Lulus. Bukti tangkapan layar disimpan pada folder `bukti-pengujian/screenshot/` dengan nama berkas yang disesuaikan dengan ID test case.

## 5. Pembahasan

Berdasarkan hasil implementasi dan pengujian, fitur utama SIPUSKAM telah berjalan sesuai dengan skenario yang ditentukan.

Pada TC-01 dan TC-02, halaman beranda dan daftar buku berhasil ditampilkan. Hasil aktual tersebut sesuai dengan hasil yang diharapkan karena informasi koleksi dapat ditampilkan melalui halaman utama. Hal ini mendukung terpenuhinya kebutuhan F-01.

Pada TC-03, fitur pencarian berjalan dan memberikan pesan "Buku tidak ditemukan" ketika tidak terdapat buku yang sesuai dengan kata kunci. Hasil tersebut menunjukkan bahwa aplikasi dapat memberikan informasi kepada pengguna ketika pencarian tidak menghasilkan data.

Pada TC-04, detail buku berhasil ditampilkan sesuai buku yang dipilih. Pada TC-05 dan TC-06, formulir tambah buku dapat digunakan dan data berhasil ditambahkan ke daftar. Hasil ini mendukung terpenuhinya kebutuhan F-02 dan F-04.

Pada TC-07, validasi input berjalan sesuai ketentuan. Pada TC-08 dan TC-09, fitur REST API dan integrasi data berhasil dijalankan. Sementara itu, TC-10 menunjukkan bahwa gambar dapat dipilih dan ditampilkan sebagai pratinjau, serta TC-11 menunjukkan bahwa data buku dapat dihapus dari daftar.

Pada TC-12, enam pemeriksaan otomatis berhasil dijalankan tanpa kegagalan. Pengujian ini mendukung pemeriksaan terhadap validasi input dan pemetaan model data.

Meskipun seluruh skenario pengujian yang dilakukan memperoleh status Lulus, masih terdapat kebutuhan yang belum terpenuhi. Fitur edit informasi buku dan perubahan status ketersediaan belum tersedia pada aplikasi utama. Selain itu, aplikasi belum menggunakan database permanen dan layanan REST API masih menggunakan data simulasi.

Dengan demikian, hasil aktual pada fitur yang diuji telah sesuai dengan hasil yang diharapkan. Pengembangan selanjutnya perlu difokuskan pada penyimpanan data permanen, integrasi backend perpustakaan, dan penambahan fitur pengelolaan buku yang belum tersedia.

## 6. Kesimpulan

### Ketercapaian CPMK-5

Project SIPUSKAM menunjukkan penerapan kemampuan pengembangan aplikasi mobile menggunakan Flutter dan Dart. Kemampuan tersebut ditunjukkan melalui implementasi antarmuka, pengelolaan data buku, validasi input, komunikasi REST API, integrasi data, pemilihan gambar, dan pengujian aplikasi.

Bukti ketercapaian project dapat diperiksa melalui source code pada folder `final-app/`, dokumen kebutuhan, dokumen pengujian, dan bukti tangkapan layar yang disertakan dalam pengumpulan.

### Batasan

Beberapa batasan aplikasi yang masih perlu dikembangkan adalah:

1. Belum menggunakan database permanen.
2. Belum terhubung dengan backend perpustakaan sebenarnya.
3. Data API masih menggunakan layanan simulasi JSONPlaceholder.
4. Foto yang dipilih belum disimpan secara permanen sebagai bagian dari data buku.
5. Fitur edit informasi buku dan perubahan status ketersediaan belum tersedia pada aplikasi utama.
6. Pengujian aksesibilitas dan responsivitas belum dilakukan secara menyeluruh.
7. Target waktu respons aplikasi belum diukur secara khusus.

### Refleksi dan Kontribusi Individu

Kontribusi saya dalam pengerjaan project SIPUSKAM mencakup analisis kebutuhan, perancangan antarmuka, implementasi fitur, penyesuaian kode, pengujian aplikasi, pemeriksaan hasil, serta penyusunan dokumentasi project.

Dari proses pengembangan dan pengujian, saya mempelajari penerapan Flutter dan Dart, pengelolaan data, validasi input, komunikasi REST API, integrasi data asynchronous, serta pengujian perangkat lunak.

Dari hasil pengujian, saya mengetahui bahwa fitur yang telah diimplementasikan dapat berjalan sesuai dengan skenario pengujian. Namun, aplikasi masih membutuhkan pengembangan lebih lanjut, terutama dalam penggunaan database permanen, penyimpanan gambar, dan penambahan fitur edit serta perubahan status buku.

Pengembangan berikutnya yang perlu diprioritaskan adalah integrasi backend dan database agar pengelolaan informasi buku dapat dilakukan secara lebih lengkap dan data dapat tersimpan secara permanen.

### Pernyataan Penggunaan AI

ChatGPT digunakan sebagai alat bantu dalam memahami instruksi tugas, memperoleh panduan pemrograman, meninjau kode, dan menyusun dokumentasi. Pelaksanaan perintah, pemeriksaan aplikasi, dan pengujian dilakukan oleh pengembang.