# Quiz Pertemuan 13 — Testing, Debugging, dan Perbaikan

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | Gilang Nugraha Priyadi |
| **NPM** | 240160222059 |
| **Kelas** | SI-VIIB |
| **Mata Kuliah** | Pemrograman Aplikasi Bergerak |
| **Pertemuan** | 13 (CPMK-4) |

---

## Soal 1 — Test Case

**Komponen Utama Test Case:**
1. **ID Test Case:** Kode pengenal unik (misalnya `TC-01`) untuk memudahkan pelacakan dan referensi regresi.
2. **Nama / Skenario Pengujian:** Ringkasan fitur atau kondisi yang diuji (jalur normal, input kosong, atau kondisi gagal).
3. **Kondisi Awal (*Preconditions*):** Keadaan aplikasi sebelum pengujian dimulai (misalnya form pemesanan terbuka dan daftar antrean kosong).
4. **Langkah Pengujian (*Test Steps*):** Urutan tindakan konkret yang dilakukan penguji pada antarmuka.
5. **Data Masukan (*Input*):** Nilai spesifik yang dimasukkan ke dalam kolom form atau parameter.
6. **Expected Result:** Keluaran atau perilaku sistem yang seharusnya terjadi berdasarkan spesifikasi kebutuhan.
7. **Actual Result:** Keluaran nyata yang diamati setelah langkah pengujian benar-benar dijalankan.
8. **Status:** Penilaian akhir (`Lulus / Pass` jika Actual Result sesuai Expected Result, atau `Gagal / Fail` jika berbeda).

**Perbedaan Expected Result dan Actual Result:**
* **Expected Result** dirumuskan **sebelum** pengujian dijalankan sebagai acuan kebenaran berdasarkan aturan proses bisnis (contoh: *"Menampilkan pesan 'Nama pelanggan wajib diisi' dan tidak menyimpan data"*).
* **Actual Result** dicatat **setelah** pengujian dieksekusi sebagai bukti faktual perilaku kode saat ini. Apabila keduanya berbeda, berarti telah ditemukan bug yang perlu diinvestigasi.

---

## Soal 2 — Jenis Testing

1. **Static Analysis (`flutter analyze`):** Pemeriksaan kode sumber secara statis tanpa menjalankan aplikasi untuk mendeteksi kesalahan sintaks, ketidakcocokan tipe data, variabel tidak terpakai, dan pelanggaran aturan *lint*.
2. **Unit Test:** Pengujian otomatis pada satu fungsi, method, atau kelas logika secara terisolasi tanpa merender komponen UI (contoh: menguji `PesananValidator.validasiEmailStruk('gilang@')` mengembalikan pesan error yang tepat).
3. **Widget Test (`flutter_test`):** Pengujian otomatis pada satu widget atau halaman Flutter di lingkungan simulasi memori tanpa perangkat fisik untuk memverifikasi rendering tampilan, interaksi pengguna (`tap`, `enterText`), dan perubahan state.
4. **Integration Test:** Pengujian otomatis menyeluruh (*end-to-end*) pada perangkat nyata atau emulator yang memeriksa keterhubungan antar-halaman, service jaringan, penyimpanan lokal, serta fitur perangkat secara utuh.
5. **Manual Functional Test:** Pengujian yang dilakukan langsung oleh penguji manusia mengikuti skenario `test-case.md` untuk memverifikasi alur penggunaan nyata, responsivitas visual, serta kondisi permission perangkat yang sulit disimulasikan penuh.

---

## Soal 3 — Widget Test

Berikut fungsi lima elemen utama dalam widget test Flutter (`package:flutter_test`):
1. **`pumpWidget()`:** Memasang (*mount*) dan merender pohon widget root yang akan diuji ke dalam lingkungan pengujian virtual `WidgetTester` (contoh: `await tester.pumpWidget(const GenerasiCoffeeTestingApp());`).
2. **`find`:** Objek pencari (*Finder*) yang digunakan untuk menemukan elemen widget tertentu di layar berdasarkan teks (`find.text`), kunci unik (`find.byKey`), tipe widget (`find.byType`), atau ikon (`find.byIcon`).
3. **`tap()`:** Mensimulasikan sentuhan atau klik pengguna pada widget target yang telah ditemukan oleh `Finder` (contoh: `await tester.tap(find.byKey(const Key('btn_simpan')));`).
4. **`pump()`:** Memicu pembangunan ulang (*rebuild*) frame widget setelah terjadi interaksi atau perubahan state—dapat diberi parameter durasi seperti `pump(const Duration(milliseconds: 350))` untuk memajukan waktu simulasi proses asynchronous.
5. **`expect()`:** Fungsi asersi (*assertion*) yang membandingkan hasil aktual di pohon widget dengan kondisi yang diharapkan menggunakan *Matcher* (contoh: `expect(find.text('Nama pelanggan wajib diisi.'), findsOneWidget);`).

---

## Soal 4 — Debugging

**Langkah Debugging Berbasis Bukti untuk Masalah Tombol Simpan Menghasilkan Data Ganda:**
1. **Reproduksi Bug Secara Konsisten:** Jalankan aplikasi, isi form dengan data valid, lalu tekan tombol **Simpan** dua kali dengan jeda sangat singkat (< 100 ms) dan konfirmasi bahwa dua baris data identik benar-benar muncul di daftar.
2. **Catat Input dan Actual Result:** Dokumentasikan skenario reproduksi pada `bug-report.md` (data masukan, waktu klik, dan jumlah baris data yang tercipta).
3. **Periksa Analyzer dan Log Eksekusi:** Jalankan `flutter analyze` dan tambahkan penanda sementara pada handler tombol simpan untuk memastikan apakah method `_simpanPesanan()` dipanggil dua kali saat tombol diklik ganda.
4. **Telusuri Method dan State Terkait:** Periksa kode tombol pada `build()` dan method asynchronous `_simpanPesanan()`. Ditemukan bahwa selama `await Future.delayed(...)` atau `await http.post(...)` berjalan, tombol tidak memiliki variabel pengunci state (`_sedangMenyimpan`) sehingga properti `onPressed` tetap aktif menerima klik kedua.
5. **Susun Hipotesis Penyebab & Terapkan Perbaikan Tunggal:** Tambahkan state `bool _sedangMenyimpan = false`, beri penjaga awal `if (_sedangMenyimpan) return;`, dan nonaktifkan tombol (`onPressed: _sedangMenyimpan ? null : _simpanPesanan`) selama proses penyimpanan berlangsung.
6. **Verifikasi Ulang & Uji Regresi:** Jalankan kembali skenario klik ganda secara manual maupun lewat widget test (`WT-03`) untuk membuktikan hanya satu data yang tersimpan.

---

## Soal 5 — Regresi

**Mengapa Test yang Sudah Lulus Perlu Dijalankan Kembali Setelah Bug Diperbaiki:**
Perbaikan kode pada satu bagian aplikasi berpotensi menimbulkan efek samping yang tidak disengaja (*regression*) pada fitur lain yang sebelumnya sudah berjalan benar—misalnya mengubah siklus hidup state atau cara form di-reset setelah disimpan. Menjalankan kembali seluruh rangkaian test yang sudah lulus memastikan bahwa perbaikan bug baru tidak merusak fungsionalitas lama.

**Contoh Perubahan pada Form Pengajuan / Pemesanan:**
Misalnya, untuk memperbaiki bug tombol simpan ganda (`BUG-01`), pengembang menambahkan pengubahan state `_sedangMenyimpan = true` dan mereset teks input (`_namaController.clear()`) setelah proses penyimpanan selesai. Apabila pengembang keliru meletakkan `_sedangMenyimpan = false` hanya di jalur sukses dan lupa meresetnya di jalur error, maka skenario validasi gagal (`TC-02`) atau pengiriman berikutnya bisa macet. Dengan menjalankan ulang seluruh test case (`TC-01` s.d. `TC-08` dan `flutter test`), kita memastikan baik skenario validasi kosong, penyimpanan normal, maupun anti-double-submit semuanya tetap lulus.

---

## Soal 6 — Integritas Testing

Menghapus *assertion* (`expect(...)`) atau mengubah *expected result* agar test yang gagal tampak lulus merupakan praktik yang salah secara teknis maupun etika rekayasa perangkat lunak karena:
1. **Menyembunyikan Cacat Nyata (*False Positive*):** Tujuan utama pengujian adalah menemukan ketidaksesuaian antara perilaku kode dengan kebutuhan sistem bisnis. Mengubah *expected result* mengikuti perilaku kode yang salah berarti melegalkan bug agar lolos ke pengguna akhir.
2. **Merusak Fungsi Pengaman Regresi:** Rangkaian test berfungsi sebagai jaring pengaman (*safety net*) jangka panjang. Jika asersi dihapus, perubahan kode di masa depan tidak akan lagi terdeteksi ketika merusak aturan bisnis aplikasi.
3. **Menurunkan Keandalan Sistem Informasi:** Aplikasi dapat mengalami kegagalan data di produksi (seperti transaksi ganda atau input korup) meskipun laporan status pengujian terlihat hijau semua. Yang wajib diperbaiki adalah **kode sumber penyebab bug**, bukan standar pengujiannya.