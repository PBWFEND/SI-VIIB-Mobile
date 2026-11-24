# Jawaban Quiz Pertemuan 13 — Testing, Debugging, dan Perbaikan

- **Nama**: Cecilia Erisca
- **NIM**: 230660221092
- **Kelas**: SI-VIIB
- **Mata Kuliah**: Pemrograman Aplikasi Bergerak (CPMK-4)

---

## Soal 1 — Test Case

- **Komponen utama test case**: Sebuah test case yang lengkap terdiri atas **ID test case**, **skenario pengujian**, **kondisi awal**, **langkah-langkah pengujian**, **data input**, **expected result**, **actual result**, serta **status kelulusan**[cite: 25, 26].
- **Perbedaan expected result dan actual result**:
  - **Expected result** adalah keluaran atau perilaku sistem yang seharusnya terjadi berdasarkan spesifikasi kebutuhan bisnis, yang wajib dituliskan **sebelum** pengujian dijalankan[cite: 26].
  - **Actual result** adalah keluaran atau perilaku nyata yang diamati pada aplikasi **setelah** langkah pengujian benar-benar dieksekusi[cite: 26]. Apabila kedua hasil tersebut berbeda, maka kondisi tersebut dicatat sebagai temuan bug[cite: 26].

---

## Soal 2 — Jenis Testing

1. **Static analysis**: Pemeriksaan kode sumber secara otomatis tanpa menjalankan aplikasi (menggunakan perintah `flutter analyze`) untuk mendeteksi kesalahan sintaks, ketidakcocokan tipe data, import yang tidak terpakai, serta pelanggaran aturan lint[cite: 26].
2. **Unit test**: Pengujian terisolasi terhadap satu fungsi, method, atau class logika bisnis terkecil tanpa melibatkan antarmuka pengguna, misalnya menguji apakah fungsi `PengajuanValidator.validasiEmail()` mengembalikan pesan error saat format email salah[cite: 26].
3. **Widget test**: Pengujian komponen antarmuka Flutter pada lingkungan simulasi tanpa menjalankan peramban atau emulator penuh untuk memverifikasi rendering widget, interaksi pengguna seperti mengetik teks atau mengetuk tombol, serta perubahan tampilan layar[cite: 26].
4. **Integration test**: Pengujian alur kerja menyeluruh antarhalaman dan antarlapisan aplikasi pada target perangkat atau peramban nyata untuk memastikan seluruh fitur bekerja selaras dari awal hingga akhir proses[cite: 26].
5. **Manual functional test**: Pengujian yang dilakukan langsung oleh penguji dengan menjalankan aplikasi sebagai pengguna akhir, terutama untuk skenario yang bergantung pada interaksi perangkat keras atau izin sistem seperti penolakan permission kamera[cite: 26].

---

## Soal 3 — Widget Test

- **`pumpWidget`**: Memasang dan merender widget target ke dalam lingkungan pengujian `flutter_test` agar siap diinteraksikan[cite: 26].
- **`find`**: Objek pencari untuk menemukan komponen widget tertentu di dalam pohon widget pengujian berdasarkan teks (`find.text`), kunci unik (`find.byKey`), tipe widget (`find.byType`), atau ikon[cite: 26].
- **`tap`**: Mensimulasikan aksi ketukan jari pengguna pada widget yang telah ditemukan oleh `find`, misalnya menekan tombol simpan[cite: 26].
- **`pump`**: Memicu pembangunan ulang bingkai antarmuka setelah terjadi perubahan state atau jeda waktu tertentu agar tampilan terbaru dapat diperiksa[cite: 26].
- **`expect`**: Melakukan verifikasi dengan membandingkan hasil aktual yang ditemukan pada widget dengan kondisi yang diharapkan menggunakan matcher seperti `findsOneWidget` atau `isNull`[cite: 26].

---

## Soal 4 — Debugging

Langkah debugging berbasis bukti untuk menemukan penyebab tombol simpan menghasilkan dua data saat ditekan dua kali[cite: 26, 27]:

1. **Reproduksi bug secara konsisten**: Jalankan skenario pengisian formulir dengan data valid lalu tekan tombol simpan dua kali secara cepat, kemudian catat hasil aktual berupa munculnya dua item ganda pada daftar[cite: 26].
2. **Periksa pesan analyzer dan log**: Jalankan `flutter analyze` dan amati konsol log untuk memastikan apakah terjadi pengecualian atau pemanggilan method penyimpanan sebanyak dua kali[cite: 26].
3. **Telusuri method dan state terkait**: Periksa kode tombol pada method `build` dan fungsi handler `_simpanPengajuan()` untuk melihat bagaimana status proses penyimpanan dikelola[cite: 26].
4. **Susun hipotesis penyebab**: Ditemukan bahwa properti `onPressed` pada tombol tetap aktif selama proses penyimpanan asinkron berjalan, sehingga ketukan kedua memicu pemanggilan fungsi simpan ulang sebelum proses pertama selesai[cite: 26].
5. **Perbaiki satu penyebab secara terfokus**: Tambahkan state boolean `_sedangMenyimpan`, atur menjadi `true` saat proses dimulai, dan ubah `onPressed` menjadi `_sedangMenyimpan ? null : _simpanPengajuan`[cite: 26].
6. **Jalankan pengujian ulang dan catat hasil**: Ulangi skenario ketukan ganda melalui widget test dan uji manual untuk memastikan hanya satu data yang tersimpan[cite: 26].

---

## Soal 5 — Regresi

- **Mengapa test yang sudah lulus perlu dijalankan kembali**: Perbaikan pada satu bagian kode berpotensi menimbulkan efek samping yang tanpa sengaja merusak fitur lain yang sebelumnya sudah berjalan benar[cite: 26]. Menjalankan kembali seluruh test yang pernah lulus berfungsi sebagai **test regresi** untuk memastikan perbaikan bug tidak menciptakan bug baru pada bagian aplikasi lainnya[cite: 26].
- **Contoh pada form pengajuan LabKit Mobile**: Ketika memperbaiki bug tombol **Simpan Pengajuan** dengan menambahkan kondisi `_sedangMenyimpan` dan menonaktifkan field input saat proses berlangsung, penguji tetap harus menjalankan ulang test case validasi input kosong (`TC-02`) dan format email salah (`TC-03`)[cite: 26]. Hal ini memastikan bahwa apabila pengguna menekan tombol simpan dalam keadaan form kosong, state `_sedangMenyimpan` tidak terkunci menjadi `true` sehingga tombol tetap dapat ditekan kembali setelah pengguna memperbaiki isi formulir[cite: 26].

---

## Soal 6 — Integritas Testing

Menghapus assertion atau mengubah expected result agar test lulus adalah praktik yang salah karena tindakan tersebut **menyembunyikan bug tanpa memperbaiki akar masalahnya** pada kode aplikasi[cite: 26]. Tujuan utama pengujian adalah memverifikasi bahwa aplikasi benar-benar memenuhi kebutuhan pengguna dan aturan bisnis, bukan sekadar menghasilkan laporan hijau palsu[cite: 26]. Jika expected result diubah mengikuti perilaku aplikasi yang keliru, maka cacat fungsional seperti duplikasi transaksi atau lolosnya data tidak valid akan tetap terbawa hingga digunakan oleh pengguna akhir[cite: 26].