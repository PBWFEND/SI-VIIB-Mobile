# Quiz Pertemuan 13 — Testing, Debugging, dan Perbaikan

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Pertemuan:** 13 | **CPMK:** CPMK-4

## Soal 1 — Test Case

**Sebutkan komponen utama test case dan jelaskan perbedaan expected result dengan actual result.**

**Jawaban:**

Komponen utama test case terdiri dari:

1. **Test Case ID:** Identitas unik untuk setiap pengujian.
2. **Test Scenario:** Skenario atau fitur yang akan diuji.
3. **Initial Condition:** Kondisi awal sebelum pengujian dilakukan.
4. **Test Steps:** Langkah-langkah untuk menjalankan pengujian.
5. **Expected Result:** Hasil yang diharapkan sesuai kebutuhan sistem.
6. **Actual Result:** Hasil nyata yang diperoleh setelah pengujian.
7. **Status:** Keterangan apakah pengujian berhasil (Pass) atau gagal (Fail).

Expected result adalah hasil yang seharusnya terjadi, sedangkan actual result adalah hasil yang benar-benar terjadi ketika pengujian dilakukan.

Contohnya, ketika pengguna mengosongkan kolom judul buku, expected result adalah sistem menampilkan pesan validasi. Jika pesan tersebut benar-benar muncul, actual result sesuai dengan expected result sehingga pengujian dinyatakan berhasil.

## Soal 2 — Jenis Testing

**Jelaskan perbedaan static analysis, unit test, widget test, integration test, dan manual functional test.**

**Jawaban:**

1. **Static Analysis:** Pemeriksaan kode program tanpa menjalankan aplikasi untuk menemukan kesalahan penulisan, penggunaan API deprecated, dan masalah kualitas kode. Pada Flutter dapat dilakukan menggunakan perintah `flutter analyze`.

2. **Unit Test:** Pengujian bagian kecil dari program, seperti fungsi atau method, secara terpisah untuk memastikan hasilnya sesuai harapan. Contohnya menguji fungsi validasi agar menolak input kosong.

3. **Widget Test:** Pengujian widget Flutter untuk memastikan tampilan dan interaksi komponen berjalan sesuai kebutuhan. Contohnya menguji apakah tombol simpan dapat ditekan dan pesan validasi muncul.

4. **Integration Test:** Pengujian beberapa bagian aplikasi yang saling terhubung untuk memastikan keseluruhan alur berjalan dengan benar. Contohnya menguji proses pengisian form, penyimpanan buku, hingga data ditampilkan pada halaman utama.

5. **Manual Functional Test:** Pengujian fitur aplikasi secara langsung oleh penguji berdasarkan skenario tertentu. Contohnya mencoba fitur pencarian buku dan memastikan hasil yang ditampilkan sesuai kata kunci.

## Soal 3 — Widget Test

**Jelaskan fungsi `pumpWidget`, `find`, `tap`, `pump`, dan `expect` dalam widget test Flutter.**

**Jawaban:**

1. `pumpWidget`: Digunakan untuk menampilkan widget atau aplikasi Flutter ke dalam lingkungan pengujian.
2. `find`: Digunakan untuk mencari widget tertentu berdasarkan teks, tipe widget, atau propertinya.
3. `tap`: Digunakan untuk mensimulasikan tindakan menekan atau mengklik widget, seperti tombol.
4. `pump`: Digunakan untuk memperbarui tampilan setelah terjadi perubahan state atau interaksi.
5. `expect`: Digunakan untuk membandingkan hasil aktual dengan hasil yang diharapkan.

Contohnya, ketika menguji tombol simpan, `pumpWidget` menampilkan halaman form, `find` mencari tombol simpan, `tap` menekan tombol, `pump` memperbarui tampilan, dan `expect` memeriksa apakah pesan keberhasilan muncul.

## Soal 4 — Debugging

**Sebuah tombol simpan menghasilkan dua data ketika ditekan dua kali. Tuliskan langkah debugging berbasis bukti untuk menemukan penyebab masalah tersebut.**

**Jawaban:**

Langkah debugging yang dapat dilakukan adalah:

1. Mereproduksi masalah dengan mengisi form dan menekan tombol simpan dua kali secara berurutan.
2. Memeriksa apakah benar terdapat dua data yang tersimpan dengan isi yang sama.
3. Memeriksa kode pada fungsi penyimpanan, terutama bagian `onPressed`, pemanggilan API, dan pengelolaan state.
4. Menggunakan log atau breakpoint untuk mengetahui apakah fungsi penyimpanan dipanggil lebih dari satu kali.
5. Memeriksa apakah tombol masih aktif ketika proses penyimpanan pertama belum selesai.
6. Memperbaiki masalah dengan menonaktifkan tombol selama proses penyimpanan berlangsung menggunakan state seperti `isLoading`.
7. Melakukan pengujian ulang dengan menekan tombol beberapa kali secara cepat.

**Expected Result:** Satu kali proses penyimpanan hanya menghasilkan satu data dan tidak terjadi duplikasi meskipun tombol ditekan berulang kali selama proses berlangsung.

Alasan teknisnya adalah aplikasi harus mencegah pemanggilan proses penyimpanan secara bersamaan agar tidak terjadi duplikasi data.

## Soal 5 — Regresi

**Mengapa test yang sudah lulus perlu dijalankan kembali setelah bug diperbaiki? Jelaskan dengan contoh perubahan pada form pengajuan.**

**Jawaban:**

Test yang sudah lulus perlu dijalankan kembali setelah perbaikan bug untuk memastikan perubahan kode tidak menimbulkan kesalahan baru pada fitur yang sebelumnya sudah berjalan. Proses ini disebut regression testing.

Contohnya, ketika memperbaiki validasi pada form pengajuan agar kolom wajib diisi, pengujian perlu dilakukan kembali untuk memastikan form tetap menolak data kosong, data valid tetap dapat disimpan, pesan validasi muncul sesuai kondisi, dan tombol simpan tetap berfungsi dengan benar.

**Expected Result:** Perbaikan validasi berhasil dilakukan tanpa merusak fungsi pengajuan yang sebelumnya sudah berjalan.

## Soal 6 — Integritas Testing

**Mengapa menghapus assertion atau mengubah expected result agar test lulus merupakan praktik yang salah?**

**Jawaban:**

Menghapus assertion atau mengubah expected result hanya agar test lulus merupakan praktik yang salah karena dapat menyembunyikan kesalahan sebenarnya pada aplikasi. Assertion berfungsi untuk memastikan hasil aktual sesuai dengan kebutuhan sistem.

Jika assertion dihapus, pengujian tidak lagi memeriksa apakah fitur bekerja dengan benar. Sementara itu, mengubah expected result tanpa alasan yang sesuai dengan kebutuhan sistem dapat membuat kesalahan aplikasi dianggap sebagai hasil yang benar.

Contohnya, jika sistem seharusnya menolak form kosong tetapi expected result diubah agar menerima form kosong, test mungkin menjadi lulus, tetapi validasi aplikasi sebenarnya tetap salah.

Oleh karena itu, jika test gagal, penyebabnya harus dianalisis dan kode program diperbaiki, bukan memanipulasi hasil pengujian. Hal ini penting untuk menjaga integritas dan kualitas aplikasi.