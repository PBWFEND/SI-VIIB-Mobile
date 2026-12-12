# Quiz Pertemuan 14 — Integrasi Project dan Penyempurnaan UI/UX

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | Gilang Nugraha Priyadi |
| **NPM** | 240160222059 |
| **Kelas** | SI-VIIB |
| **Mata Kuliah** | Pemrograman Aplikasi Bergerak |
| **Pertemuan** | 14 (CPMK-5) |

---

## Soal 1 — Integrasi Fitur

**Mengapa Integrasi Fitur Memerlukan Satu Model Data yang Dipakai Bersama:**
Dalam aplikasi mobile yang terdiri atas beberapa layar (misalnya halaman daftar antrean, halaman detail pesanan, dan halaman form tambah pesanan), setiap halaman memproses entitas bisnis yang sama. Penggunaan satu model data bersama (seperti `PesananCoffee` dan `enum StatusPesananCoffee`) menjamin adanya kontrak struktur data, tipe atribut, serta pengenal unik (`id`) yang seragam di seluruh bagian aplikasi sehingga data dapat berpindah antarhalaman tanpa konversi berulang yang rawan salah.

**Risiko Apabila Setiap Halaman Memiliki Model Sendiri:**
1. **Ketidakcocokan Tipe dan Nama Field:** Halaman daftar misalnya menggunakan `String status`, sementara halaman detail menggunakan `int statusKode`, sehingga memicu banyak kode percabangan konversi dan potensi *runtime type error*.
2. **Inkonsistensi Status Antarhalaman:** Perubahan status pada halaman detail tidak otomatis dikenali oleh halaman daftar karena struktur objeknya berbeda.
3. **Duplikasi Kode dan Sulit Dirawat:** Ketika ada penambahan satu atribut baru pada proses bisnis (misalnya `catatanBarista`), pengembang harus mengubah banyak kelas model di berbagai berkas dan berisiko melewatkan salah satunya.

---

## Soal 2 — Sumber Data

**Pengertian Satu Sumber Data (*Single Source of Truth*) pada Aplikasi Flutter:**
Satu sumber data berarti seluruh data entitas aplikasi disimpan, dikelola, dan diperbarui pada **satu lapisan pusat** (seperti `PesananRepository`), bukan disalin secara terpisah-pisah ke dalam state lokal masing-masing halaman.

**Hubungan antara Service/Repository, State Halaman, dan Widget:**
1. **Service / Repository:** Bertanggung jawab mengambil data dari API/penyimpanan, melakukan operasi tambah/ubah/hapus berdasarkan `id`, menyimpan daftar data otoritatif, serta memberi notifikasi (`notifyListeners()`) saat data berubah.
2. **State Halaman:** Mendengarkan perubahan dari repository (misalnya melalui `AnimatedBuilder` atau state management) dan mengelola state lokal antarmuka seperti pilihan filter aktif atau status loading.
3. **Widget:** Bersifat deklaratif—hanya merender tampilan berdasarkan state terkini dan meneruskan aksi pengguna (seperti menekan tombol simpan atau ubah status) kembali ke service/repository tanpa memanipulasi data mentah secara langsung.

---

## Soal 3 — Tata Letak Responsif

**Kapan `LayoutBuilder` Lebih Tepat Digunakan Daripada `MediaQuery.sizeOf`:**
`LayoutBuilder` lebih tepat digunakan ketika keputusan tata letak bergantung pada **ruang lebar/tinggi yang benar-benar tersedia dari widget induknya (`BoxConstraints`)**, bukan ukuran seluruh jendela layar perangkat. Misalnya, sebuah panel bisa berada di dalam area konten yang sudah terpotong oleh sidebar navigasi atau dialog, sehingga `MediaQuery.sizeOf(context).width` masih melaporkan lebar layar penuh (misal `1000 px`), padahal ruang tersisa untuk widget tersebut hanya `550 px`.

**Contoh Kasus pada Halaman Daftar dan Detail:**
Pada aplikasi **Generasi Coffee**, `HalamanUtamaAntrean` dan `HalamanDetailPesanan` menggunakan `LayoutBuilder` dengan titik henti `constraints.maxWidth >= 720`:
* Ketika lebar area konten `< 720 px` (ponsel tegak atau jendela peramban sempit), `LayoutBuilder` menyusun kartu info pesanan di atas dan kartu tombol aksi di bawah dalam satu kolom `ListView` agar tidak terjadi `RenderFlex overflowed`.
* Ketika lebar area konten `>= 720 px` (tablet atau desktop lebar), `LayoutBuilder` otomatis beralih menyusun kartu informasi di kolom kiri (`flex: 3`) berdampingan dengan kartu tombol pembaruan status di kolom kanan (`flex: 2`).

---

## Soal 4 — Keadaan Antarmuka

**Mengapa Keadaan Kosong, Keadaan Gagal, dan Keadaan Memuat Perlu Dibedakan:**
Ketiga keadaan tersebut memiliki penyebab teknis dan tindakan pemulihan yang sangat berbeda bagi pengguna:
1. **Keadaan Memuat (*Loading*):** Sistem sedang memproses permintaan jaringan/data; pengguna cukup diminta menunggu sejenak (`CircularProgressIndicator`).
2. **Keadaan Kosong (*Empty*):** Permintaan berhasil dijalankan dan sistem normal, tetapi memang belum ada data yang cocok (misalnya belum ada pesanan masuk atau hasil filter nihil); tindakan pemulihannya adalah menambah data baru atau mereset filter.
3. **Keadaan Gagal (*Error*):** Terjadi gangguan koneksi, timeout, atau kesalahan server; tindakan pemulihannya adalah memeriksa koneksi dan menekan tombol **Coba Lagi**.

**Akibatnya Bagi Pengguna Apabila Ketiganya Ditampilkan dengan Pesan yang Sama:**
Jika ketiganya ditampilkan dengan pesan seragam (misalnya hanya teks *"Data tidak tersedia"*), pengguna akan kebingungan: saat jaringan terputus pengguna mengira datanya hilang atau belum ada pesanan masuk sehingga tidak mencoba memuat ulang, atau sebaliknya saat daftar memang kosong pengguna mengira aplikasi sedang mengalami gangguan teknis.

---

## Soal 5 — Aksesibilitas

Berikut tiga pemeriksaan aksesibilitas dasar beserta target praktis dan penerapannya pada Flutter:

1. **Ukuran Target Sentuh (*Touch Target Size*):**
   * **Target Praktis:** Minimal `48 x 48` piksel logis untuk setiap elemen interaktif.
   * **Cara Menerapkan:** Mengatur `minimumSize: const Size.fromHeight(48)` pada `FilledButton` / `OutlinedButton` serta menggunakan `IconButton` standar dengan jarak antar-tombol yang memadai agar tidak salah tekan.
2. **Label Semantik dan Teks Pendamping Ikon:**
   * **Target Praktis:** Setiap tombol ikon memiliki deskripsi aksi yang dapat dibaca oleh pembaca layar (*screen reader* / TalkBack / VoiceOver), dan status tidak hanya dibedakan lewat warna.
   * **Cara Menerapkan:** Menambahkan properti `tooltip: 'Muat Ulang Data Antrean'` pada setiap `IconButton` serta menyertakan label teks eksplisit (`Menunggu`, `Sedang Diracik`, `Siap Diambil`) di samping ikon dan warna pada `Chip`.
3. **Kontras Warna Teks dan Fleksibilitas Pembesaran Teks:**
   * **Target Praktis:** Rasio kontras minimal `4.5:1` untuk teks normal dan tata letak tidak terpotong ketika pengguna memperbesar ukuran font sistem.
   * **Cara Menerapkan:** Menggunakan pasangan warna resmi dari `Theme.of(context).colorScheme` (misalnya `primaryContainer` dengan `onPrimaryContainer`) serta menghindari pembatasan tinggi kartu tetap (`height` statis) dan menggantinya dengan `Padding` atau `Wrap`.

---

## Soal 6 — Candidate Release

**Komponen Catatan Rilis (*Release Notes*) Candidate Release:**
1. **Nomor Versi dan Tanggal Build:** Penanda versi menggunakan penomoran semantik berakhiran kandidat rilis (contoh: `1.0.0-rc.1`) beserta tanggal kompilasi.
2. **Target Platform & Versi SDK:** Platform yang didukung dan diuji (misalnya Web Chrome dan Android APK) serta versi Flutter/Dart SDK yang digunakan.
3. **Daftar Fitur Utama & Perbaikan:** Ringkasan fungsionalitas yang telah terintegrasi dan bug yang baru saja diperbaiki.
4. **Batasan Pengujian (*Known Limitations*):** Cakupan yang belum diuji atau masih bersifat simulasi (misalnya penyimpanan lokal memori atau pengujian baru dilakukan pada emulator).
5. **Cara Menjalankan / Memasang Build:** Perintah CLI (`flutter run`, `flutter build apk --release`) dan lokasi berkas hasil build.

**Mengapa Versi Bertanda `rc` Perlu Dicatat dan Diuji oleh Pihak Lain Sebelum Dinyatakan Final:**
Label `rc` (*Release Candidate*) menandakan bahwa aplikasi sudah lengkap secara fitur utama dan layak menjadi kandidat rilis final, namun masih berpotensi memiliki masalah tersembunyi di luar skenario pengembang. Pencatatan versi `rc` memudahkan pelacakan apabila ditemukan bug baru (sehingga perbaikan berikutnya dapat dinaikkan menjadi `1.0.0-rc.2`), sedangkan pengujian oleh pihak lain (*peer review* / *user acceptance test* menggunakan `skenario-uji-penerima.md`) memastikan alur aplikasi mudah dipahami, bebas *overflow* di ukuran layar berbeda, dan berjalan lancar di lingkungan pengguna nyata sebelum dikunci menjadi rilis final `1.0.0`.