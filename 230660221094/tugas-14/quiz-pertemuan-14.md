# Quiz Pertemuan 14 --- Integrasi Project dan Penyempurnaan UI/UX

**Mata Kuliah:** Pemrograman Aplikasi Bergerak\
**Pertemuan:** 14\
**CPMK:** CPMK-5

------------------------------------------------------------------------

## Soal 1 --- Integrasi Fitur

Integrasi fitur memerlukan satu model data yang dipakai bersama agar
seluruh halaman aplikasi menggunakan struktur dan format data yang
konsisten.

Jika setiap halaman memiliki model sendiri, beberapa risiko yang dapat
muncul adalah:

1.  Terjadi perbedaan nama atau tipe atribut data.
2.  Data harus dikonversi berulang kali ketika berpindah halaman.
3.  Perubahan struktur data harus dilakukan pada banyak halaman.
4.  Meningkatkan risiko kesalahan ketika fitur diintegrasikan.

**Contoh penerapan pada SIPUSKAM:**

Aplikasi menggunakan satu model `DataBuku` yang berisi atribut seperti
`id`, `judul`, `penulis`, `kategori`, dan `status`. Model tersebut
digunakan oleh halaman daftar buku, halaman detail buku, dan layanan
API.

## Soal 2 --- Sumber Data

Satu sumber data (*single source of truth*) adalah konsep ketika data
utama aplikasi dikelola melalui satu sumber sehingga seluruh komponen
memperoleh informasi yang konsisten.

Hubungan antara service, state halaman, dan widget adalah:

1.  **Service:** Bertugas mengambil, mengirim, atau mengelola data dari
    sumber tertentu, seperti API.
2.  **State halaman:** Menyimpan kondisi dan data yang digunakan halaman
    serta memperbarui tampilan ketika data berubah.
3.  **Widget:** Menampilkan data berdasarkan state yang diterima.

**Contoh penerapan pada SIPUSKAM:**

Service mengambil data buku dari API, state halaman menyimpan daftar
buku yang diperoleh, kemudian widget menampilkan daftar buku tersebut.
Ketika data berubah, tampilan diperbarui melalui `setState()` atau
mekanisme pengelolaan state lainnya.

## Soal 3 --- Tata Letak Responsif

`LayoutBuilder` lebih tepat digunakan ketika tata letak perlu
menyesuaikan ukuran ruang yang tersedia pada widget atau komponennya.

Sementara itu, `MediaQuery.sizeOf(context)` lebih tepat digunakan ketika
membutuhkan informasi ukuran keseluruhan layar perangkat.

**Contoh penerapan:**

-   **Halaman daftar:** Menggunakan `LayoutBuilder` untuk mengatur
    jumlah kolom buku. Pada layar sempit, buku ditampilkan satu kolom,
    sedangkan pada layar lebar dapat ditampilkan dua kolom.
-   **Halaman detail:** Menggunakan `LayoutBuilder` untuk mengatur lebar
    konten agar tidak terlalu melebar pada tablet atau desktop.

Dengan demikian, tampilan aplikasi dapat menyesuaikan ruang yang
tersedia dan tetap nyaman digunakan pada berbagai ukuran perangkat.

## Soal 4 --- Keadaan Antarmuka

Keadaan kosong, gagal, dan memuat perlu dibedakan karena masing-masing
menunjukkan kondisi aplikasi yang berbeda.

1.  **Keadaan kosong (*Empty State*):** Data berhasil diperoleh, tetapi
    tidak ada data yang tersedia. Contohnya, daftar buku belum memiliki
    data.
2.  **Keadaan gagal (*Error State*):** Aplikasi mengalami masalah ketika
    mengambil atau memproses data. Contohnya, koneksi internet terputus.
3.  **Keadaan memuat (*Loading State*):** Aplikasi sedang melakukan
    proses pengambilan atau pengolahan data.

Jika ketiganya ditampilkan menggunakan pesan yang sama, pengguna akan
kesulitan memahami kondisi aplikasi dan menentukan tindakan yang harus
dilakukan.

**Contoh penerapan pada SIPUSKAM:**

-   Kosong: "Belum ada buku tersedia."
-   Gagal: "Gagal memuat data. Silakan coba lagi."
-   Memuat: Menampilkan indikator loading.

Pembedaan tersebut membuat aplikasi lebih informatif dan meningkatkan
pengalaman pengguna.

## Soal 5 --- Aksesibilitas

Tiga pemeriksaan aksesibilitas dasar pada aplikasi mobile adalah:

### 1. Kontras warna

-   **Target praktis:** Rasio kontras minimal 4,5:1 untuk teks normal.
-   **Penerapan:** Menggunakan kombinasi warna teks dan latar belakang
    yang mudah dibaca, misalnya teks gelap pada latar belakang terang.

### 2. Ukuran area sentuh

-   **Target praktis:** Area sentuh minimal sekitar 48 × 48 dp.
-   **Penerapan:** Memberikan ukuran yang cukup pada tombol tambah,
    hapus, navigasi, dan ikon lainnya agar mudah ditekan.

### 3. Label aksesibilitas

-   **Target praktis:** Setiap tombol atau ikon interaktif memiliki
    keterangan yang jelas.
-   **Penerapan:** Menggunakan `Semantics` atau `tooltip` pada ikon,
    misalnya tombol hapus buku diberi keterangan "Hapus buku".

Pemeriksaan tersebut membantu aplikasi digunakan oleh lebih banyak
pengguna, termasuk pengguna yang memiliki keterbatasan penglihatan atau
kesulitan dalam menggunakan layar sentuh.

## Soal 6 --- Candidate Release

Candidate release adalah versi aplikasi yang sudah mendekati versi final
dan disiapkan untuk menjalani pengujian sebelum dirilis secara resmi.

Komponen catatan rilis *candidate release* meliputi:

1.  **Identitas aplikasi:** Nama aplikasi dan nomor versi.
2.  **Informasi rilis:** Tanggal pembuatan dan status candidate release.
3.  **Fitur yang tersedia:** Daftar fitur yang sudah diintegrasikan.
4.  **Perubahan:** Perbaikan dan penyempurnaan dari versi sebelumnya.
5.  **Hasil pengujian:** Ringkasan pengujian yang telah dilakukan.
6.  **Masalah yang diketahui:** Bug atau keterbatasan yang masih
    ditemukan.
7.  **Catatan instalasi:** Informasi perangkat atau persyaratan untuk
    menjalankan aplikasi.

Versi bertanda `rc` (*Release Candidate*) perlu dicatat dan diuji oleh
pihak lain karena versi tersebut belum dinyatakan sebagai versi final.
Pengujian oleh pihak lain dapat membantu menemukan kesalahan yang
mungkin tidak ditemukan oleh pengembang.

Jika ditemukan masalah, pengembang dapat melakukan perbaikan sebelum
menetapkan versi final. Dengan demikian, kualitas, stabilitas, dan
kesiapan aplikasi dapat dipastikan sebelum digunakan secara lebih luas.

------------------------------------------------------------------------

## Kesimpulan

Integrasi project dan penyempurnaan UI/UX bertujuan menghasilkan
aplikasi yang memiliki struktur data konsisten, pengelolaan state yang
baik, tampilan responsif, antarmuka yang mudah dipahami, aksesibilitas
yang memadai, serta kualitas yang teruji sebelum dirilis.

**Contoh penerapan:** Pada SIPUSKAM, prinsip tersebut diterapkan melalui
penggunaan model data buku bersama, pengelolaan daftar buku, penggunaan
`LayoutBuilder`, penanganan kondisi tampilan, serta pengujian sebelum
candidate release.
