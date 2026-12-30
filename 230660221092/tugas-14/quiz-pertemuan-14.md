# Jawaban Quiz Pertemuan 14 — Integrasi Project dan Penyempurnaan UI/UX

- **Nama**: Cecilia Erisca
- **NIM**: 230660221092
- **Kelas**: SI-VIIB
- **Mata Kuliah**: Pemrograman Aplikasi Bergerak (CPMK-5)

---

## Soal 1 — Integrasi Fitur

- **Mengapa integrasi fitur memerlukan satu model data bersama**: Satu model data bersama (misalnya `PengajuanAlat` dengan `enum StatusPengajuan`) bertindak sebagai **kontrak data tunggal** antara halaman daftar, halaman detail, halaman form, dan layanan data. Dengan begitu, seluruh halaman membaca nama field, tipe data, dan `id` unik yang sama sehingga perpindahan data dan pembaruan status berjalan mulus.
- **Risiko apabila setiap halaman memiliki model sendiri**:
  1. Terjadi ketidaksesuaian nama field atau tipe data (misalnya satu halaman memakai `String status` dan halaman lain memakai `int statusCode`), yang memicu percabangan konversi rawan bug dan sulit dirawat.
  2. Perubahan struktur data di satu halaman tidak otomatis diikuti halaman lain sehingga informasi yang tampil pada daftar dan detail menjadi tidak sinkron.
  3. Risiko duplikasi logika validasi dan kesulitan dalam melakukan pemeliharaan kode.

---

## Soal 2 — Sumber Data

- **Arti satu sumber data (*single source of truth*)**: Seluruh proses pengambilan, penyimpanan, pembaruan, dan penghapusan data hanya dilakukan melalui satu layanan terpusat (seperti `PengajuanRepository`), bukan dibaca atau dimodifikasi langsung dari tempat berbeda oleh masing-masing halaman.
- **Hubungan antara service, state halaman, dan widget**:
  1. **Service / Repository** bertanggung jawab mengambil, menyimpan, dan mengubah data sumber.
  2. **State halaman** menyimpan salinan data terbaru hasil pemanggilan service beserta status antarmuka (memuat, berhasil, kosong, gagal) untuk ditampilkan.
  3. **Widget** hanya bertugas menampilkan data yang diberikan oleh state halaman dan meneruskan aksi pengguna (seperti klik simpan atau ubah status) kembali ke state/service. Setelah service berhasil memproses aksi, state halaman diperbarui sehingga widget langsung menampilkan data terbaru.

---

## Soal 3 — Tata Letak Responsif

- **Kapan `LayoutBuilder` lebih tepat daripada `MediaQuery.sizeOf`**: `LayoutBuilder` lebih tepat digunakan ketika keputusan tata letak bergantung pada **ruang yang tersedia dari widget induk (`constraints.maxWidth`)**, bukan ukuran keseluruhan layar perangkat. Hal ini sangat penting karena jendela web atau panel terbagi (*split-screen*) dapat berubah ukuran tanpa mengubah jenis perangkat maupun orientasi.
- **Contoh kasus pada halaman daftar dan detail**: Pada **LabKit Mobile**, halaman utama menggunakan `LayoutBuilder` dengan titik henti `constraints.maxWidth >= 720`. Jika ruang induk sempit (misalnya 400 piksel pada ponsel atau jendela web kecil), daftar dan panel filter disusun vertikal satu kolom agar dapat digulir tanpa overflow. Jika ruang induk lebar (misalnya 900 piksel), halaman otomatis berubah menjadi dua kolom yang menampilkan daftar pengajuan di sisi kiri (`width: 320`) dan halaman detail di sisi kanan (`Expanded`).

---

## Soal 4 — Keadaan Antarmuka

- **Mengapa ketiga keadaan perlu dibedakan**:
  - **Keadaan memuat (*loading*)**: Memberi tahu pengguna bahwa aplikasi sedang memproses permintaan data sehingga pengguna perlu menunggu sebentar.
  - **Keadaan kosong (*empty*)**: Menandakan permintaan berhasil, tetapi memang belum ada data yang tersimpan atau tidak ada data yang cocok dengan filter yang dipilih.
  - **Keadaan gagal (*error*)**: Menandakan permintaan tidak berhasil karena gangguan koneksi, server, atau validasi sehingga perlu tindakan pemulihan seperti tombol **Coba Lagi**.
- **Akibat bagi pengguna jika ketiganya menampilkan pesan yang sama**: Pengguna tidak dapat membedakan apakah aplikasi masih bekerja, memang belum memiliki data pengajuan, atau sedang mengalami gangguan jaringan. Akibatnya, pengguna dapat mengira data pengajuannya hilang padahal koneksi sedang terputus, atau terus menunggu tanpa mengetahui bahwa mereka seharusnya menekan tombol coba lagi atau menambahkan data baru.

---

## Soal 5 — Aksesibilitas

1. **Target sentuh yang memadai**:
   - *Target praktis*: Minimal **48 × 48 piksel**.
   - *Cara menerapkan*: Mengatur properti `minimumSize: const Size.fromHeight(48)` pada `FilledButton`/`OutlinedButton` serta menggunakan ukuran standar `IconButton` agar tombol mudah ditekan dengan nyaman.
2. **Label aksi pada ikon (*tooltip*) dan teks status**:
   - *Target praktis*: Setiap ikon interaktif memiliki label terbaca pembaca layar dan informasi status tidak hanya mengandalkan warna saja.
   - *Cara menerapkan*: Menambahkan properti `tooltip` pada setiap `IconButton` (mis. `tooltip: 'Hapus pengajuan'`) serta selalu menyertakan teks label status (`Menunggu`, `Disetujui`, `Ditolak`) di samping warna indikator.
3. **Kontras teks yang baik**:
   - *Target praktis*: Rasio kontras minimal **4.5:1** untuk teks normal.
   - *Cara menerapkan*: Mengambil pasangan warna teks dan latar belakang secara konsisten dari `ColorScheme` (misalnya `onPrimary` di atas `primary` atau `onSurface` di atas `surface`), serta menghindari teks abu-abu muda di atas latar putih.

---

## Soal 6 — Candidate Release

- **Komponen catatan rilis candidate release**: Meliputi **nomor versi** (contoh `1.0.0-rc.1`), **tanggal build**, **target platform** (web/Android), **daftar fitur utama**, **perbaikan pada versi ini**, **batasan pengujian**, **cara menjalankan aplikasi**, serta **versi Flutter dan Dart** yang digunakan saat build.
- **Alasan versi `rc` perlu dicatat dan diuji pihak lain sebelum final**: Akhiran `rc` (*release candidate*) menandakan bahwa versi tersebut sudah terintegrasi dan cukup stabil untuk diuji, tetapi belum dinyatakan final. Mencatat versi `rc` memudahkan pelacakan perbaikan dari satu iterasi ke iterasi berikutnya (misalnya dari `1.0.0-rc.1` ke `1.0.0-rc.2`), sementara pengujian oleh pihak lain diperlukan untuk menemukan kendala alur, tata letak, maupun kebingungan antarmuka yang mungkin terlewat oleh pengembang sendiri sebelum aplikasi dirilis secara resmi.