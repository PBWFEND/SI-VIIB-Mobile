# Quiz Pertemuan 13 — Testing, Debugging, dan Perbaikan

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Mata Kuliah** | Pemrograman Aplikasi Bergerak (Pertemuan 13 — CPMK-4) |
| **Domain Project** | Usaha Mikro Dimsum Mentai (**Kumo Mentai**) |

---

## Soal 1 — Test Case

**Komponen Utama Test Case:**
1. **ID Test Case:** Kode identitas unik skenario pengujian (misalnya `TC-01`, `TC-02`) untuk memudahkan pelacakan dan referensi pada laporan bug.
2. **Nama / Skenario Uji:** Ringkasan kondisi atau fitur yang sedang diuji (baik alur berhasil maupun kondisi gagal).
3. **Kondisi Awal (*Precondition*):** Keadaan sistem atau data sebelum langkah pengujian dimulai (misalnya form dalam keadaan kosong atau terdapat dua pesanan di daftar).
4. **Langkah Pengujian (*Test Steps*) & Data Input:** Urutan tindakan spesifik yang dilakukan penguji beserta nilai masukan yang digunakan.
5. **Expected Result (Hasil yang Diharapkan):** Keluaran atau perubahan state sistem yang seharusnya terjadi berdasarkan spesifikasi kebutuhan, ditulis **sebelum** pengujian dijalankan.
6. **Actual Result (Hasil Aktual):** Perilaku nyata yang terjadi pada aplikasi **setelah** langkah pengujian benar-benar dieksekusi.
7. **Status:** Penilaian akhir (`Lulus` atau `Gagal`) berdasarkan kesesuaian antara *expected result* dan *actual result*.

**Perbedaan Expected Result dengan Actual Result:**
* **Expected Result** bersifat normatif dan dirumuskan terlebih dahulu sebelum pengujian dijalankan sebagai tolok ukur kebenaran aplikasi.
* **Actual Result** bersifat empiris dan dicatat setelah pengujian dieksekusi sebagai bukti perilaku nyata program; apabila *actual result* menyimpang dari *expected result*, maka penyimpangan tersebut dicatat sebagai bug.

---

## Soal 2 — Jenis Testing

1. **Static Analysis (`flutter analyze`):** Pemeriksaan kode sumber tanpa menjalankan aplikasi untuk mendeteksi kesalahan sintaks, ketidakcocokan tipe data, variabel tidak terpakai, dan pelanggaran aturan lint sejak dini.
2. **Unit Test:** Pengujian otomatis terhadap satu unit logika terkecil secara terisolasi (seperti satu fungsi validator atau kelas model) tanpa melibatkan komponen UI, jaringan, atau perangkat keras. Contoh: menguji fungsi `PesananValidator.validasiJumlahPorsi('0')` agar mengembalikan pesan batas porsi.
3. **Widget Test (`testWidgets`):** Pengujian otomatis terhadap satu komponen widget atau satu halaman UI Flutter di lingkungan simulasi (*headless test environment*) untuk memeriksa tampilan teks, pengisian input, dan respons tombol tanpa harus menjalankan emulator atau perangkat fisik.
4. **Integration Test:** Pengujian menyeluruh terhadap alur kerja lengkap lintas beberapa halaman dan layanan (termasuk komunikasi API atau penyimpanan lokal) pada perangkat target atau emulator untuk memastikan seluruh bagian aplikasi bekerja harmonis.
5. **Manual Functional Test:** Pengujian yang dilakukan langsung oleh penguji manusia mengikuti daftar *test case* pada browser atau perangkat nyata, terutama untuk memverifikasi alur pengalaman pengguna serta fitur perangkat keras dan *runtime permission* (seperti penolakan izin kamera).

---

## Soal 3 — Widget Test

Fungsi lima komponen utama dalam `flutter_test`:
1. **`pumpWidget()`:** Merender dan memasang pohon widget yang akan diuji ke dalam lingkungan pengujian virtual (biasanya dibungkus `MaterialApp`) sebagai titik awal skenario test.
2. **`find`:** Objek pencari (*finder*) yang digunakan untuk menemukan elemen widget tertentu di dalam pohon widget aktif berdasarkan teks (`find.text`), kunci unik (`find.byKey`), tipe widget (`find.byType`), atau ikon (`find.byIcon`).
3. **`tap()`:** Mensimulasikan sentuhan atau klik pengguna pada widget yang telah ditemukan oleh `find` (seperti tombol simpan atau ikon hapus).
4. **`pump()`:** Memicu pembangunan ulang (*rebuild*) frame UI setelah terjadi interaksi atau perubahan state (`setState`), atau memajukan waktu simulasi dengan durasi tertentu (`pump(Duration(...))`) agar perubahan tampilan dapat diperiksa.
5. **`expect()`:** Melakukan verifikasi (*assertion*) dengan membandingkan hasil aktual pada pohon widget terhadap kondisi yang diharapkan menggunakan *matcher* (misalnya `findsOneWidget` atau `findsNothing`); jika tidak cocok, test otomatis dinyatakan gagal.

---

## Soal 4 — Debugging

Berikut adalah langkah debugging berbasis bukti untuk menemukan dan memperbaiki penyebab tombol simpan yang menghasilkan dua data ketika ditekan dua kali:
1. **Reproduksi Bug Secara Konsisten:** Jalankan aplikasi, isi form dengan data valid, lalu tekan tombol **Simpan** dua kali secara cepat untuk memastikan gejala duplikasi data muncul kembali.
2. **Catat Input dan Actual Result:** Dokumentasikan data masukan yang digunakan serta fakta bahwa dua entri identik masuk ke daftar pesanan dan log pemanggilan fungsi simpan tercatat dua kali.
3. **Telusuri Method Handler dan State Tombol:** Periksa kode tombol pada widget (`onPressed`) dan method penyimpanannya (`_simpanPesanan`), lalu amati apakah tombol dinonaktifkan saat proses asinkron berjalan.
4. **Susun Hipotesis Penyebab:** Karena proses penyimpanan membutuhkan jeda waktu asinkron (`await`), tombol tetap dalam keadaan aktif sehingga ketukan kedua memicu pemanggilan `_simpanPesanan()` untuk kedua kalinya sebelum pemanggilan pertama selesai.
5. **Perbaiki Satu Penyebab Secara Terarah:** Tambahkan state boolean `_sedangMenyimpan`, nonaktifkan tombol saat proses berjalan (`onPressed: _sedangMenyimpan ? null : _simpanPesanan`), dan pasang penjaga `if (_sedangMenyimpan) return;` di awal fungsi simpan.
6. **Uji Ulang dan Catat Regresi:** Jalankan kembali skenario penekanan tombol dua kali cepat (baik secara manual maupun melalui `testWidgets`) untuk membuktikan hanya satu data yang tersimpan.

---

## Soal 5 — Regresi

**Mengapa Test yang Sudah Lulus Perlu Dijalankan Kembali Setelah Bug Diperbaiki:**
Perubahan kode pada satu bagian aplikasi sering kali menimbulkan efek samping yang tidak disengaja pada fitur lain yang saling terhubung (*regresi*). Menjalankan kembali seluruh rangkaian test yang sebelumnya sudah lulus (*regression testing*) memberikan jaminan berbasis bukti bahwa perbaikan bug baru tidak merusak fungsionalitas lama yang sebelumnya sudah berjalan benar.

**Contoh Perubahan pada Form Pemesanan / Pengajuan:**
Pada form pemesanan **Kumo Mentai**, saat memperbaiki `BUG-01` dengan menambahkan kondisi `onPressed: _sedangMenyimpan ? null : _simpanPesanan` dan mengosongkan controller setelah penyimpanan berhasil, perubahan pada state tombol atau form tersebut berpotensi memengaruhi alur penyimpanan normal (`TC-01`) atau validasi input kosong (`TC-02`). Dengan menjalankan kembali `WT-01` (`TC-02`) dan `WT-03` (`TC-01`), kita dapat memastikan bahwa setelah bug double-tap diperbaiki, validasi kolom wajib tetap muncul saat form kosong dan tombol simpan kembali aktif setelah satu transaksi selesai disimpan.

---

## Soal 6 — Integritas Testing

Menghapus *assertion* (`expect`) atau mengubah *expected result* agar test yang gagal menjadi lulus merupakan praktik yang salah karena:
1. **Menghilangkan Fungsi Deteksi Cacat:** Tujuan pengujian adalah menemukan ketidaksesuaian antara perilaku aplikasi dan kebutuhan sistem, bukan sekadar mengejar status hijau. Mengubah *expected result* menyembunyikan bug nyata sehingga cacat tersebut tetap lolos ke pengguna akhir.
2. **Merusak Kepercayaan terhadap Test Suite:** Jika *expected result* disesuaikan dengan perilaku program yang keliru, rangkaian pengujian tidak lagi mencerminkan aturan bisnis yang benar dan kehilangan nilainya sebagai jaring pengaman regresi di masa mendatang.
3. **Menunda Penyelesaian Masalah hingga Tahap Produksi:** Bug yang ditutup-tutupi pada tahap pengujian akan jauh lebih mahal dan berisiko dampaknya ketika ditemukan saat aplikasi sudah digunakan dalam operasional bisnis sehari-hari.