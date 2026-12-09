# Quiz Pertemuan 14 — Integrasi Project dan Penyempurnaan UI/UX

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Mata Kuliah** | Pemrograman Aplikasi Bergerak (Pertemuan 14 — CPMK-5) |
| **Domain Project** | Usaha Mikro Dimsum Mentai (**Kumo Mentai**) |

---

## Soal 1 — Integrasi Fitur

**Mengapa Integrasi Fitur Memerlukan Satu Model Data yang Dipakai Bersama:**
Integrasi fitur menggabungkan beberapa halaman (seperti halaman Daftar, Detail, dan Form) ke dalam satu alur kerja yang saling bertukar informasi. Dengan menetapkan satu kontrak model data bersama (misalnya kelas `PesananKumo` dan `enum StatusPesanan`), seluruh bagian aplikasi memiliki kesepakatan yang sama mengenai nama atribut, tipe data, kunci unik (`id`), dan aturan perubahan objek (`copyWith`), sehingga data dapat berpindah antarhalaman tanpa perlu konversi manual yang rawan salah.

**Risiko yang Muncul Apabila Setiap Halaman Memiliki Model Sendiri:**
1. **Ketidakcocokan Nama dan Tipe Data (*Type Mismatch*):** Misalnya halaman Daftar menyimpan status sebagai `String` (`"Menunggu"`), sedangkan halaman Detail menggunakan `int` (`0`), sehingga memicu percabangan kode yang rumit dan rawan error saat kompilasi maupun runtime.
2. **Duplikasi Kode dan Sulit Dirawat:** Ketika ada penambahan field baru (seperti `catatan` atau `totalHarga`), pengembang harus mengubah banyak kelas model di berbagai berkas, yang berisiko terlewat pada salah satu halaman.
3. **Kegagalan Sinkronisasi Data:** Perubahan data pada satu halaman tidak dapat langsung dikenali oleh halaman lain karena struktur objeknya berbeda.

---

## Soal 2 — Sumber Data

**Apa yang Dimaksud Satu Sumber Data (*Single Source of Truth*) pada Aplikasi Flutter:**
Satu sumber data berarti seluruh data entitas utama disimpan dan dikelola di satu tempat terpusat (seperti kelas repository atau service), sehingga setiap halaman membaca dan mengubah data dari sumber yang sama, bukan menyimpan salinan data terpisah yang tidak saling terhubung.

**Hubungan antara Service/Repository, State Halaman, dan Widget:**
1. **Service atau Repository (`PesananRepository`):** Bertanggung jawab mengambil, menyimpan, menyaring, dan memperbarui data utama secara terpusat, serta memberi notifikasi (`notifyListeners()`) setiap kali data berubah.
2. **State Halaman:** Menyimpan kondisi sementara antarmuka yang sedang berlangsung pada halaman tersebut (seperti indikator `_sedangMenyimpan` pada form, pilihan filter aktif, atau status memuat/error) dan mendengarkan pembaruan dari repository.
3. **Widget:** Berfokus menampilkan data dan keadaan antarmuka kepada pengguna berdasarkan state terbaru, serta meneruskan interaksi pengguna (seperti klik tombol simpan atau ubah status) kembali ke state halaman atau repository.

---

## Soal 3 — Tata Letak Responsif

**Kapan `LayoutBuilder` Lebih Tepat Digunakan Daripada `MediaQuery.sizeOf`:**
`LayoutBuilder` lebih tepat digunakan ketika keputusan susunan tata letak bergantung pada **ruang lebar (`constraints.maxWidth`) yang benar-benar tersedia bagi widget induk tersebut**, bukan ukuran seluruh layar perangkat. Sebaliknya, `MediaQuery.sizeOf(context)` mengukur ukuran keseluruhan jendela aplikasi sehingga tidak mengetahui apakah widget tersebut sedang berada di dalam panel samping, dialog, atau tampilan layar terbelah (*split screen*).

**Contoh Kasus pada Halaman Daftar dan Detail (Project Kumo Mentai):**
Pada `HalamanDaftarPesananPage` dan `HalamanDetailPesananPage`, kita membungkus isi halaman dengan `LayoutBuilder` dan memeriksa `constraints.maxWidth >= 720`. Ketika jendela browser diperkecil menjadi `400 px` (atau dibuka di ponsel), `LayoutBuilder` menyusun kartu filter dan daftar pesanan secara vertikal 1 kolom agar tidak terjadi *overflow*. Ketika jendela diperlebar menjadi `900 px` (tablet/desktop), `LayoutBuilder` otomatis membaginya menjadi 2 kolom berdampingan (panel ringkasan & filter di kiri selebar `310 px`, dan daftar pesanan di kanan menggunakan `Expanded`).

---

## Soal 4 — Keadaan Antarmuka

**Mengapa Keadaan Kosong, Keadaan Gagal, dan Keadaan Memuat Perlu Dibedakan:**
Ketiga keadaan tersebut mewakili kondisi sistem yang berbeda dan membutuhkan tindakan pengguna yang berlainan:
1. **Keadaan Memuat (*Loading*):** Sistem sedang mengambil atau memproses data; pengguna cukup menunggu sejenak (`CircularProgressIndicator`).
2. **Keadaan Kosong (*Empty*):** Permintaan berhasil dijalankan, tetapi memang belum ada data yang tersimpan atau tidak ada data yang cocok dengan filter yang dipilih; pengguna perlu diarahkan untuk menambah data baru atau mengubah filter.
3. **Keadaan Gagal (*Error*):** Terjadi gangguan koneksi atau kegagalan layanan sehingga data tidak dapat diambil; pengguna membutuhkan informasi bahwa terjadi gangguan serta tombol **Coba Lagi** untuk mengulang permintaan.

**Akibatnya Bagi Pengguna Apabila Ketiganya Ditampilkan dengan Pesan yang Sama:**
Pengguna akan kebingungan mengambil keputusan dan kehilangan kepercayaan terhadap aplikasi. Misalnya, jika kegagalan koneksi ditampilkan sebagai *"Belum ada pesanan"*, pengguna akan mengira seluruh data transaksi tokonya hilang dan berpotensi memasukkan pesanan ulang secara ganda; sebaliknya, jika daftar yang memang belum memiliki data ditampilkan dengan pesan error merah, pengguna akan terus menekan tombol muat ulang secara sia-sia.

---

## Soal 5 — Aksesibilitas

Tiga pemeriksaan aksesibilitas dasar pada aplikasi mobile beserta target praktis dan cara menerapkannya:

1. **Ukuran Target Sentuh (*Touch Target Size*):**
   * **Target praktis:** Minimal **`48 x 48` piksel** untuk setiap elemen interaktif.
   * **Cara menerapkan:** Mengatur properti `minimumSize: const Size.fromHeight(48)` (atau `Size(48, 48)`) pada `FilledButton`, `OutlinedButton`, dan menggunakan `IconButton` standar dengan jarak antar-tombol yang memadai agar mudah ditekan tanpa salah sentuh.
2. **Label Semantik pada Ikon dan Tombol (*Screen Reader Labels*):**
   * **Target praktis:** Setiap tombol ikon memiliki deskripsi teks yang dapat dibaca oleh pembaca layar (*screen reader*).
   * **Cara menerapkan:** Menambahkan properti `tooltip` yang jelas pada setiap `IconButton` (misalnya `tooltip: 'Muat ulang daftar pesanan'`) dan menggunakan teks label yang deskriptif pada setiap tombol aksi.
3. **Kontras Warna dan Makna Non-Warna (*Color Contrast & Non-Color Indicators*):**
   * **Target praktis:** Rasio kontras minimal **`4.5 : 1`** untuk teks normal, serta informasi status tidak hanya bergantung pada warna.
   * **Cara menerapkan:** Menggunakan pasangan warna kontras bawaan Material 3 (`primaryContainer` dengan `onPrimaryContainer`, `errorContainer` dengan `onErrorContainer`) serta menyertakan ikon dan teks label status secara eksplisit di dalam lencana status (`LencanaStatusPesanan`).

---

## Soal 6 — Candidate Release

**Komponen Catatan Rilis (*Release Notes*) Candidate Release:**
1. **Nomor Versi dan Penanda Kandidat:** Penomoran versi semantik dengan akhiran `rc` (misalnya `1.0.0-rc.1`).
2. **Tanggal Build dan Target Platform:** Tanggal pembuatan build serta platform yang didukung (misalnya Web dan Emulator Android).
3. **Ringkasan Fitur Utama dan Perbaikan:** Daftar fitur yang sudah terintegrasi dan perbaikan bug/UI yang disertakan pada versi tersebut.
4. **Batasan Pengujian (*Known Limitations*):** Hal-hal yang belum diuji atau masih memiliki keterbatasan (misalnya penyimpanan masih *in-memory* atau perangkat fisik belum diuji).
5. **Cara Menjalankan dan Versi SDK:** Perintah menjalankan/memasang aplikasi beserta versi Flutter dan Dart yang digunakan.

**Mengapa Versi Bertanda `rc` Perlu Dicatat dan Diuji oleh Pihak Lain Sebelum Dinyatakan Final:**
1. **Memastikan Ketertelusuran (*Traceability*):** Pencatatan nomor versi (`1.0.0-rc.1`, `1.0.0-rc.2`) memudahkan tim dan penguji membedakan build mana yang sedang diuji serta melacak apakah bug yang ditemukan pada kandidat rilis pertama sudah benar-benar diperbaiki pada kandidat rilis berikutnya.
2. **Menemukan Cacat dari Sudut Pandang Pengguna Baru (*Fresh Eyes*):** Pengembang sering kali hanya menguji alur yang sudah hafal; pengujian oleh pihak lain menggunakan skrip uji penerima dapat mengungkap kebingungan antarmuka, pesan yang kurang jelas, atau skenario kesalahan yang terlewat sebelum versi dinyatakan final.