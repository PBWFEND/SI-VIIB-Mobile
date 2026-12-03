# LAPORAN PROJECT AKHIR INDIVIDU

**Nama:** Intan Kartika  
**NIM:** 230660221018  
**Program Studi:** Sistem Informasi  
**Mata Kuliah:** Pemrograman Web Frontend / Pengembangan Aplikasi Mobile

# 1. Judul

**SIPORA: Sistem Informasi Pengajuan Surat Observasi dan Riset Akademik**

SIPORA merupakan aplikasi berbasis mobile yang dikembangkan untuk membantu mahasiswa dalam mengajukan keperluan surat observasi dan riset akademik. Aplikasi menyediakan fasilitas pengelolaan pengajuan, mulai dari penambahan data, melihat detail, memperbarui, hingga menghapus pengajuan.

# 2. Pendahuluan

Mahasiswa yang akan melaksanakan kegiatan observasi dan riset akademik memerlukan proses pengajuan surat sebagai bagian dari persiapan kegiatan tersebut. Proses pengajuan membutuhkan pengelolaan informasi yang terstruktur agar data pengajuan dapat dicatat dan diperiksa dengan lebih mudah.

Berdasarkan kebutuhan tersebut, dikembangkan SIPORA (Sistem Informasi Pengajuan Surat Observasi dan Riset Akademik), yaitu aplikasi yang ditujukan bagi mahasiswa sebagai pengguna utama. Aplikasi ini bertujuan menyediakan sarana pengelolaan data pengajuan surat melalui perangkat mobile.

SIPORA memiliki beberapa fitur utama, yaitu menampilkan informasi pada halaman Beranda, mengelola data pengajuan melalui halaman Pengajuan, serta menyediakan informasi akun melalui halaman Akun. Pada fitur Pengajuan, pengguna dapat menambahkan pengajuan, melihat detail, mengubah, dan menghapus data. Aplikasi juga menggunakan REST API untuk mendukung proses pengelolaan data pengajuan.

# 3. Metodologi

## 3.1 Kebutuhan

Kebutuhan aplikasi ditentukan berdasarkan tujuan pengembangan SIPORA dan proses pengerjaan project pada tugas-tugas sebelumnya. Kebutuhan tersebut mencakup penyediaan halaman utama, navigasi, serta pengelolaan data pengajuan.

Berikut kebutuhan utama yang menjadi dasar pengembangan aplikasi.

| ID Kebutuhan | Kebutuhan | Prioritas | Sumber |
|---|---|---|---|
| K-01 | Menampilkan halaman Beranda sebagai halaman utama aplikasi. | Utama | Perancangan project |
| K-02 | Menyediakan navigasi antara Beranda, Pengajuan, dan Akun. | Utama | Perancangan project |
| K-03 | Menampilkan daftar data pengajuan dari REST API. | Utama | Kebutuhan pengelolaan pengajuan |
| K-04 | Menambahkan data pengajuan. | Utama | Kebutuhan pengelolaan pengajuan |
| K-05 | Menampilkan detail data pengajuan. | Utama | Kebutuhan pengelolaan pengajuan |
| K-06 | Memperbarui data pengajuan. | Utama | Kebutuhan pengelolaan pengajuan |
| K-07 | Menghapus data pengajuan. | Utama | Kebutuhan pengelolaan pengajuan |
| K-08 | Menggunakan model data dan status pengajuan yang terstruktur. | Pendukung | Kebutuhan implementasi aplikasi |
| K-09 | Menampilkan informasi statistik pengajuan pada Beranda. | Pendukung | Perancangan antarmuka |
| K-10 | Menyediakan pemilihan dokumen pendukung. | Pendukung | Kebutuhan formulir pengajuan |
| K-11 | Menyesuaikan navigasi berdasarkan ukuran layar. | Pendukung | Kebutuhan responsivitas |

Prioritas kebutuhan ditentukan berdasarkan fungsi utama aplikasi. Pengelolaan data pengajuan menjadi prioritas utama karena merupakan tujuan inti SIPORA, sedangkan statistik, pemilihan dokumen, dan penyesuaian navigasi menjadi kebutuhan pendukung.

## 3.2 Rancangan dan Keputusan Teknis

SIPORA dikembangkan menggunakan Flutter dengan bahasa pemrograman Dart. Pemilihan Flutter didasarkan pada kebutuhan pengembangan aplikasi dengan satu basis kode yang dapat mendukung lebih dari satu platform.

Beberapa keputusan teknis yang diterapkan dalam pengembangan SIPORA adalah sebagai berikut.

**1. Penggunaan Flutter dan Dart**

Flutter digunakan sebagai framework antarmuka aplikasi, sedangkan Dart digunakan sebagai bahasa pemrogramannya. Kombinasi ini memungkinkan pengembangan halaman dan komponen aplikasi dalam satu project.

**2. Integrasi REST API**

Untuk pengelolaan data pengajuan, aplikasi menggunakan package `http` untuk melakukan komunikasi dengan REST API dari RESTful API Dev. Operasi yang digunakan meliputi GET untuk mengambil data, POST untuk menambahkan data, PUT untuk memperbarui data, dan DELETE untuk menghapus data.

Konsekuensi dari penggunaan layanan API eksternal adalah proses pengelolaan data bergantung pada ketersediaan layanan tersebut dan konfigurasi akses API.

**3. Pemisahan Model dan Layanan API**

Data pengajuan menggunakan model `Pengajuan`, sedangkan komunikasi dengan layanan API ditangani melalui `PengajuanApiService`. Pemisahan ini diterapkan agar pengelolaan struktur data dan proses komunikasi API memiliki tanggung jawab yang berbeda.

**4. Penggunaan Navigasi Responsif**

Aplikasi menggunakan `NavigationBar` pada layar dengan lebar kurang dari 720 piksel dan `NavigationRail` pada layar dengan lebar 720 piksel atau lebih. Keputusan ini bertujuan menyesuaikan tampilan navigasi dengan ukuran layar perangkat.

**5. Pengelolaan Konfigurasi API Key**

API key diakses melalui `String.fromEnvironment('SIPORA_API_KEY')` sehingga nilainya dapat diberikan melalui konfigurasi saat aplikasi dijalankan, bukan dituliskan langsung pada source code.

## 3.3 Implementasi

Implementasi SIPORA terdiri atas tiga halaman utama, yaitu Beranda, Pengajuan, dan Akun.

**1. Halaman Beranda**

Halaman Beranda berfungsi sebagai halaman utama yang menampilkan informasi ringkas mengenai aplikasi dan data pengajuan. Namun, statistik yang ditampilkan masih menggunakan data lokal atau contoh dan belum sepenuhnya terhubung dengan REST API.

**2. Halaman Pengajuan**

Halaman Pengajuan merupakan bagian utama aplikasi yang digunakan untuk mengelola data pengajuan. Fitur yang diimplementasikan meliputi:

- Menampilkan daftar pengajuan menggunakan operasi GET.
- Menambahkan data pengajuan menggunakan operasi POST.
- Menampilkan detail pengajuan.
- Memperbarui data pengajuan menggunakan operasi PUT.
- Menghapus data pengajuan menggunakan operasi DELETE.
- Melakukan validasi pada formulir pengajuan.

**3. Halaman Akun**

Halaman Akun menyediakan informasi akun pengguna dalam aplikasi.

**4. Pengelolaan Dokumen Pendukung**

Aplikasi menyediakan fitur pemilihan dokumen menggunakan package `file_picker`. Namun, implementasi saat ini baru menyimpan nama file yang dipilih dan belum mencakup proses pengunggahan file ke server.

**5. Pengujian dan Kualitas Kode**

Project dilengkapi dengan pengujian menggunakan `flutter_test` serta pemeriksaan kode menggunakan `flutter analyze` untuk membantu memastikan kualitas implementasi aplikasi.

# 4. Hasil

## Pemetaan Kebutuhan ke Implementasi

Berikut pemetaan kebutuhan dengan fitur yang telah dikembangkan.

| ID Kebutuhan | Kebutuhan | Fitur atau Halaman | Status | Bukti |
|---|---|---|---|---|
| K-01 | Menampilkan halaman utama. | Beranda | Selesai | `beranda.jpeg` |
| K-02 | Menyediakan navigasi utama. | Beranda, Pengajuan, dan Akun | Selesai | `TC-01-daftar-pengajuan.jpeg`, `akun.jpeg` |
| K-03 | Menampilkan daftar pengajuan dari API. | Daftar Pengajuan | Selesai | `TC-01-daftar-pengajuan.jpeg` |
| K-04 | Menambahkan data pengajuan. | Form Tambah Pengajuan | Selesai | `TC-02-tambah-pengajuan.jpeg` |
| K-05 | Menampilkan detail pengajuan. | Detail Pengajuan | Selesai | `TC-04-detail-pengajuan.jpeg` |
| K-06 | Memperbarui data pengajuan. | Edit Pengajuan | Selesai | `TC-05-edit-pengajuan.jpeg` |
| K-07 | Menghapus data pengajuan. | Hapus Pengajuan | Selesai | `TC-06-hapus-pengajuan.jpeg` |
| K-08 | Menggunakan model data terstruktur. | Model `Pengajuan` dan status pengajuan | Selesai | Implementasi source code |
| K-09 | Menampilkan statistik pengajuan. | Beranda | Sebagian | `beranda.jpeg` |
| K-10 | Menyediakan pemilihan dokumen. | Form Pengajuan | Sebagian | Implementasi source code |
| K-11 | Menyesuaikan navigasi berdasarkan ukuran layar. | NavigationBar dan NavigationRail | Selesai | Implementasi source code |

Kebutuhan K-09 berstatus sebagian karena statistik pada Beranda masih menggunakan data lokal atau contoh. Kebutuhan K-10 juga berstatus sebagian karena pemilihan file sudah tersedia, tetapi proses unggah dokumen belum diimplementasikan.

## Implementasi Fitur

Hasil implementasi menunjukkan bahwa fitur utama SIPORA berfokus pada pengelolaan data pengajuan. Pengguna dapat melihat daftar pengajuan, menambahkan data, membuka detail, melakukan perubahan, dan menghapus data melalui halaman Pengajuan.

Penggunaan REST API memungkinkan proses pengelolaan data dilakukan melalui komunikasi HTTP. Selain itu, pemisahan model data dan layanan API membantu menjaga struktur implementasi agar lebih terorganisasi.

Dari sisi antarmuka, aplikasi menyediakan tiga halaman utama dengan sistem navigasi yang menyesuaikan ukuran layar. Meskipun demikian, beberapa fungsi pendukung masih memiliki keterbatasan, khususnya integrasi statistik Beranda dan pengunggahan dokumen.

## Hasil Pengujian

Pengujian dilakukan untuk memeriksa fungsi utama aplikasi dan memastikan fitur yang dikembangkan berjalan sesuai dengan skenario yang ditentukan.

### A. Pengujian Fungsional Manual

Berdasarkan catatan pengujian Tugas 15, enam skenario pengujian manual telah dinyatakan lulus.

| ID Test | Skenario | Hasil yang Diharapkan | Hasil Aktual | Status | Bukti |
|---|---|---|---|---|---|
| TC-01 | Menampilkan daftar pengajuan. | Daftar pengajuan dapat ditampilkan. | Daftar pengajuan berhasil ditampilkan. | Lulus | `TC-01-daftar-pengajuan.jpeg` |
| TC-02 | Menambahkan pengajuan. | Data pengajuan dapat ditambahkan. | Pengajuan berhasil ditambahkan. | Lulus | `TC-02-tambah-pengajuan.jpeg` |
| TC-03 | Memeriksa validasi formulir. | Formulir memeriksa input sesuai ketentuan validasi. | Validasi formulir berjalan sesuai skenario pengujian. | Lulus | `TC-03-validasi-form.jpeg` |
| TC-04 | Melihat detail pengajuan. | Detail pengajuan dapat ditampilkan. | Detail pengajuan berhasil ditampilkan. | Lulus | `TC-04-detail-pengajuan.jpeg` |
| TC-05 | Mengubah data pengajuan. | Perubahan data dapat disimpan. | Data pengajuan berhasil diperbarui. | Lulus | `TC-05-edit-pengajuan.jpeg` |
| TC-06 | Menghapus pengajuan. | Data pengajuan dapat dihapus. | Pengajuan berhasil dihapus. | Lulus | `TC-06-hapus-pengajuan.jpeg` |

### B. Pemeriksaan Kualitas Kode dan Pengujian Otomatis

Selain pengujian manual, dilakukan pemeriksaan menggunakan perintah Flutter.

| Pemeriksaan | Perintah | Hasil | Status |
|---|---|---|---|
| Pengambilan dependency | `flutter pub get` | Berhasil menyelesaikan pengambilan dependency. | Berhasil |
| Analisis kode | `flutter analyze` | No issues found! | Berhasil |
| Pengujian otomatis | `flutter test` | 4 pengujian berhasil dijalankan. | Berhasil |

Hasil `flutter pub get` menunjukkan bahwa dependency project berhasil diproses, meskipun terdapat informasi mengenai beberapa versi package yang lebih baru tetapi tidak sesuai dengan batasan versi yang digunakan.

Pemeriksaan `flutter analyze` menghasilkan keterangan `No issues found!`, yang menunjukkan tidak ditemukan masalah berdasarkan analisis statis pada saat pemeriksaan dilakukan.

Sementara itu, `flutter test` menghasilkan `00:06 +4: All tests passed!`. Artinya, empat pengujian otomatis yang tersedia berhasil dijalankan.

# 5. Pembahasan

Berdasarkan hasil implementasi dan pengujian, sebagian besar kebutuhan utama SIPORA telah berhasil direalisasikan. Fitur pengelolaan pengajuan, mulai dari menampilkan daftar, menambahkan, melihat detail, memperbarui, hingga menghapus data, telah melalui pengujian manual dengan hasil lulus.

Hasil tersebut menunjukkan bahwa fungsi utama aplikasi telah berjalan sesuai dengan skenario pengujian yang dilakukan. Pemeriksaan menggunakan `flutter analyze` juga tidak menemukan masalah, sedangkan empat pengujian otomatis berhasil dijalankan melalui `flutter test`.

Meskipun demikian, masih terdapat beberapa perbedaan antara fungsi yang diharapkan dengan implementasi saat ini.

Pertama, statistik pada halaman Beranda belum sepenuhnya terintegrasi dengan REST API sehingga informasi yang ditampilkan masih menggunakan data lokal atau contoh. Kedua, fitur pemilihan dokumen pendukung belum mencakup proses unggah file ke server. Dengan demikian, kedua fungsi tersebut belum dapat dikatakan selesai sepenuhnya.

Selain itu, penggunaan REST API eksternal membuat pengelolaan data bergantung pada ketersediaan layanan dan konfigurasi akses API. Pengembangan berikutnya perlu memperhatikan pengelolaan API key dan penggunaan backend yang lebih sesuai untuk penerapan aplikasi secara nyata.

Berdasarkan keterbatasan tersebut, tindak lanjut pengembangan yang perlu diprioritaskan meliputi integrasi statistik Beranda dengan sumber data API, implementasi unggah dokumen ke server, serta evaluasi penggunaan backend untuk kebutuhan penerapan lebih lanjut.

# 6. Kesimpulan

## Ketercapaian CPMK-5

Pengembangan SIPORA telah menghasilkan aplikasi berbasis Flutter yang menyediakan fungsi pengelolaan pengajuan surat observasi dan riset akademik. Aplikasi memiliki halaman Beranda, Pengajuan, dan Akun, serta fitur utama pengelolaan data pengajuan yang terhubung dengan REST API.

Ketercapaian project didukung oleh implementasi fitur CRUD, dokumentasi penggunaan, pemetaan kebutuhan, serta hasil pengujian manual dan otomatis. Enam skenario pengujian manual dinyatakan lulus, pemeriksaan `flutter analyze` tidak menemukan masalah, dan empat pengujian otomatis berhasil dijalankan.

Hasil tersebut menjadi bukti bahwa sebagian besar fungsi utama project telah diimplementasikan dan diperiksa sesuai dengan kebutuhan yang ditetapkan.

## Batasan Project

SIPORA masih memiliki beberapa batasan, yaitu:

1. Statistik pada halaman Beranda masih menggunakan data lokal atau contoh dan belum sepenuhnya terhubung dengan REST API.
2. Fitur pemilihan dokumen pendukung belum mencakup proses unggah file ke server.
3. Pengelolaan data masih menggunakan layanan REST API eksternal sehingga bergantung pada ketersediaan layanan dan konfigurasi aksesnya.
4. Pengujian pada perangkat fisik dan hasil build aplikasi untuk distribusi belum dapat dinyatakan sebagai bagian dari hasil pengujian yang telah dilakukan.

## Refleksi dan Kontribusi

Dalam project ini, saya berkontribusi secara individu dalam proses pengembangan aplikasi SIPORA, mulai dari penyusunan antarmuka, implementasi fitur pengajuan, integrasi REST API, pengelolaan data, hingga pengujian dan dokumentasi aplikasi.

Melalui pengerjaan project ini, saya memperoleh pengalaman dalam mengembangkan aplikasi menggunakan Flutter dan Dart, menerapkan komunikasi REST API, mengelola data menggunakan operasi CRUD, serta melakukan pemeriksaan kualitas kode dan pengujian aplikasi.

Dari hasil pengembangan dan pengujian, saya memahami bahwa keberhasilan aplikasi tidak hanya ditentukan oleh fitur yang dapat dijalankan, tetapi juga oleh kesesuaian antara kebutuhan, implementasi, dokumentasi, dan bukti pengujian. Pengembangan berikutnya perlu memprioritaskan integrasi statistik Beranda, implementasi unggah dokumen, dan peningkatan kesiapan aplikasi untuk digunakan secara lebih luas.