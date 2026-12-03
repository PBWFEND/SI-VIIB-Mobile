# Catatan Pengujian SIPORA

## 1. Informasi Pengujian

| Bagian | Isi |
|:-------|:----|
| Nama aplikasi | SIPORA (Sistem Informasi Pengajuan Surat Observasi dan Riset Akademik) |
| Versi aplikasi | `1.0.0+1` (sesuai deklarasi versi pada `pubspec.yaml`) |
| Tanggal pengujian | 3 Desember 2026 |
| Target pengujian | Lingkungan pengembangan aplikasi. Perangkat dan platform spesifik belum tercatat dalam dokumentasi pengujian. |
| Versi Flutter dan Dart | Belum tercatat. Versi SDK dapat diperiksa menggunakan perintah `flutter --version` dan `dart --version`. |

Pengujian dilakukan untuk mengetahui apakah fitur-fitur utama aplikasi SIPORA telah berjalan sesuai dengan kebutuhan yang ditetapkan. Pengujian mencakup pengelolaan data pengajuan, validasi formulir, serta pemeriksaan project menggunakan perintah Flutter.

Pengujian dilakukan melalui dua pendekatan, yaitu pengujian manual terhadap fungsi aplikasi dan pemeriksaan teknis menggunakan Flutter Analyzer serta pengujian otomatis.

## 2. Test Case

Pengujian manual dilakukan terhadap enam skenario utama yang mencakup proses pengelolaan data pengajuan dan validasi formulir.

| ID | Kebutuhan atau fitur | Prasyarat dan data uji | Langkah pengujian | Hasil yang diharapkan | Hasil aktual | Status |
|:---|:--------------------|:----------------------|:-----------------|:---------------------|:-------------|:------:|
| TC-01 | Menampilkan daftar pengajuan | Aplikasi dapat dijalankan, koneksi internet tersedia, dan layanan API dapat diakses. | 1. Buka aplikasi SIPORA. 2. Pilih menu Pengajuan. 3. Periksa daftar data yang ditampilkan. | Daftar pengajuan berhasil ditampilkan pada halaman Pengajuan. | Daftar pengajuan berhasil ditampilkan sesuai data yang tersedia dari layanan API. | Lulus |
| TC-02 | Menambahkan data pengajuan | Halaman Pengajuan dapat dibuka dan formulir penambahan data tersedia. | 1. Buka halaman Pengajuan. 2. Pilih tombol tambah. 3. Isi formulir. 4. Simpan data. | Data pengajuan berhasil disimpan dan muncul pada daftar pengajuan. | Data pengajuan berhasil ditambahkan dan ditampilkan pada daftar. | Lulus |
| TC-03 | Validasi formulir pengajuan | Formulir pengajuan dapat dibuka. Data pengujian berupa kolom wajib yang dikosongkan. | 1. Buka formulir pengajuan. 2. Kosongkan kolom wajib. 3. Tekan tombol simpan. | Aplikasi menampilkan pesan validasi dan data tidak disimpan apabila persyaratan belum terpenuhi. | Validasi formulir berjalan dan pesan validasi ditampilkan sesuai kondisi input. | Lulus |
| TC-04 | Melihat detail pengajuan | Tersedia data pengajuan pada daftar. | 1. Buka halaman Pengajuan. 2. Pilih salah satu data. 3. Periksa informasi detail. | Informasi detail ditampilkan sesuai data yang dipilih. | Detail pengajuan berhasil ditampilkan. | Lulus |
| TC-05 | Mengubah data pengajuan | Tersedia data pengajuan yang dapat diubah. | 1. Pilih salah satu data. 2. Buka fitur edit. 3. Ubah informasi pengajuan. 4. Simpan perubahan. | Perubahan data berhasil disimpan dan ditampilkan kembali. | Data pengajuan berhasil diperbarui sesuai perubahan yang dilakukan. | Lulus |
| TC-06 | Menghapus data pengajuan | Tersedia data pengajuan yang akan dihapus. | 1. Pilih data pengajuan. 2. Jalankan fitur hapus. 3. Periksa kembali daftar pengajuan. | Data yang dipilih berhasil dihapus dan tidak lagi muncul pada daftar. | Data pengajuan berhasil dihapus dari daftar. | Lulus |

Berdasarkan hasil tersebut, seluruh enam skenario pengujian manual memperoleh status **Lulus**.

## 3. Bukti Pengujian

Bukti pengujian berupa tangkapan layar disimpan pada folder `bukti-pengujian/`. Setiap gambar digunakan untuk mendukung hasil dari skenario pengujian yang telah dilakukan.

| ID test case | Nama berkas bukti | Informasi yang dibuktikan |
|:-------------|:------------------|:--------------------------|
| TC-01 | `TC-01-daftar-pengajuan.jpeg` | Daftar data pengajuan berhasil ditampilkan. |
| TC-02 | `TC-02-tambah-pengajuan.jpeg` | Proses penambahan data pengajuan berhasil dilakukan. |
| TC-03 | `TC-03-validasi-form.jpeg` | Validasi formulir ditampilkan ketika kolom wajib belum diisi. |
| TC-04 | `TC-04-detail-pengajuan.jpeg` | Detail pengajuan berhasil ditampilkan. |
| TC-05 | `TC-05-edit-pengajuan.jpeg` | Perubahan data pengajuan berhasil disimpan. |
| TC-06 | `TC-06-hapus-pengajuan.jpeg` | Data pengajuan berhasil dihapus dari daftar. |

Screenshot tambahan yang mendokumentasikan halaman aplikasi:

| Nama berkas | Informasi yang dibuktikan |
|:------------|:--------------------------|
| `beranda.jpeg` | Tampilan halaman Beranda SIPORA. |
| `akun.jpeg` | Tampilan halaman Akun SIPORA. |

Seluruh bukti pengujian ditempatkan pada folder `bukti-pengujian/`. Screenshot yang dilampirkan harus berasal dari pengujian sebenarnya dan tidak menampilkan API key, kata sandi, maupun informasi pribadi yang bersifat sensitif.

## 4. Pemeriksaan Project

Pemeriksaan project dilakukan untuk memastikan dependency dapat disiapkan, kode program tidak memiliki masalah yang terdeteksi oleh analyzer, dan pengujian otomatis dapat dijalankan.

| Perintah atau pemeriksaan | Hasil aktual | Catatan |
|:--------------------------|:-------------|:--------|
| `flutter pub get` | Berhasil | Dependency project berhasil disiapkan. Terdapat informasi mengenai beberapa package yang memiliki versi lebih baru, tetapi versi tersebut tidak kompatibel dengan batasan dependency yang digunakan. |
| `flutter analyze` | Berhasil | Analyzer menampilkan pesan `No issues found! (ran in 5.4s)`. Tidak ditemukan masalah pada kode yang diperiksa. |
| `flutter test` | Berhasil | Pengujian otomatis selesai dengan hasil `00:06 +4: All tests passed!`. Seluruh empat pengujian yang tersedia berhasil dijalankan. |
| Pengujian alur utama | Berhasil | Pengujian manual terhadap fitur menampilkan daftar, menambahkan, melihat detail, mengubah, dan menghapus data pengajuan serta validasi formulir berhasil dilakukan. |

Berdasarkan pemeriksaan tersebut, dependency project berhasil disiapkan, tidak ditemukan masalah oleh Flutter Analyzer, dan seluruh pengujian otomatis yang tersedia berhasil dijalankan.

## 5. Batasan Pengujian

Meskipun fitur utama aplikasi telah berhasil diuji, masih terdapat beberapa bagian yang belum tercakup sepenuhnya dalam pengujian.

1. **Integrasi statistik Beranda**

   Data statistik pada halaman Beranda masih menggunakan data lokal atau contoh. Oleh karena itu, integrasi dan pengujian statistik yang mengambil data secara langsung dari API belum dilakukan.

2. **Unggah dokumen**

   Fitur pemilihan dokumen baru menyimpan nama file yang dipilih. Proses unggah berkas secara aktual ke server belum diimplementasikan.

3. **Backend produksi**

   Pengujian pengelolaan data masih menggunakan RESTful API Dev sebagai layanan API. Dengan demikian, pengujian pada backend produksi belum dilakukan.

4. **Kompatibilitas perangkat**

   Pengujian kompatibilitas pada berbagai perangkat, sistem operasi, dan ukuran layar belum terdokumentasikan secara menyeluruh. Pengujian lanjutan diperlukan untuk memastikan tampilan dan fungsi aplikasi tetap berjalan dengan baik pada lingkungan yang berbeda.

5. **Keamanan konfigurasi API**

   Penggunaan API key perlu diperhatikan sebelum aplikasi diterapkan pada lingkungan produksi. Informasi rahasia tidak boleh ditanamkan secara terbuka pada source code atau dibagikan melalui repositori publik.

Batasan tersebut menjadi bahan evaluasi untuk pengembangan dan pengujian SIPORA selanjutnya.

## 6. Kesimpulan Pengujian

Berdasarkan pengujian yang telah dilakukan, fitur utama aplikasi SIPORA dapat berjalan sesuai dengan fungsi yang diharapkan. Enam skenario pengujian manual memperoleh status Lulus, meliputi menampilkan daftar pengajuan, menambahkan data, validasi formulir, melihat detail, mengubah data, dan menghapus data.

Pemeriksaan teknis juga menunjukkan hasil yang baik. Perintah `flutter pub get` berhasil dijalankan, `flutter analyze` tidak menemukan masalah pada kode yang diperiksa, dan `flutter test` berhasil menjalankan seluruh empat pengujian otomatis yang tersedia.

Meskipun demikian, masih terdapat beberapa keterbatasan, terutama pada integrasi statistik Beranda, proses unggah dokumen, penggunaan backend produksi, dan pengujian kompatibilitas perangkat. Hal tersebut perlu menjadi perhatian dalam pengembangan selanjutnya.

Dokumentasi ini disusun berdasarkan hasil pengujian yang telah dilakukan pada 3 Desember 2026. Screenshot hasil pengujian dilampirkan sebagai bukti pendukung pada folder `bukti-pengujian/`.