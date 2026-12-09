# Quiz Pertemuan 11 — Fitur Perangkat Sesuai Kebutuhan

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Mata Kuliah** | Pemrograman Aplikasi Bergerak (Pertemuan 11 — CPMK-3) |
| **Domain Project** | Usaha Mikro Dimsum Mentai (**Kumo Mentai**) |

---

## Soal 1 — Pemilihan Fitur

**Cara Memilih Fitur Perangkat Berdasarkan Tujuan Pengguna dan Proses Bisnis:**
Pemilihan fitur perangkat harus diawali dengan memetakan masalah nyata pada alur proses bisnis (*pain points*), aktor yang terlibat, jenis data keluaran yang dibutuhkan sistem, serta kesiapan platform target—bukan sekadar menambahkan fitur perangkat keras sebagai hiasan antarmuka. Setiap fitur perangkat hanya ditambahkan apabila data keluarannya menjadi masukan penting bagi tahapan proses bisnis berikutnya.

**Contoh Fitur dan Alasan Pemilihannya (Project Kumo Mentai):**
* **Fitur yang dipilih:** **Kamera dan Galeri (`image_picker`)** untuk fitur **Unggah Foto Bukti Pembayaran / Patokan Lokasi Antar**.
* **Alasan pemilihan:** Pada proses bisnis pemesanan dimsum mentai di **Kumo Mentai**, pelanggan yang memilih pembayaran transfer/QRIS atau layanan pesan antar sebelumnya harus mengirim bukti transfer secara terpisah lewat pesan WhatsApp, sehingga admin dapur kesulitan mencocokkan bukti bayar dengan pesanan. Dengan mengintegrasikan fitur kamera dan galeri langsung di halaman konfirmasi pesanan, pelanggan dapat memotret struk transfer atau memilih tangkapan layar pembayaran QRIS dari galeri dalam satu alur aplikasi, sehingga admin dapur dapat langsung memverifikasi pesanan secara akurat.

---

## Soal 2 — Permission

**Mengapa Fitur Perangkat Memerlukan Permission:**
Fitur perangkat seperti kamera, galeri foto, lokasi GPS, dan mikrofon mengakses perangkat keras serta data pribadi sensitif milik pengguna. Sistem operasi modern (Android, iOS, dan peramban web) menerapkan mekanisme *runtime permission* sebagai perlindungan privasi dan keamanan agar aplikasi tidak dapat mengambil gambar, membaca file pribadi, atau melacak lokasi pengguna secara diam-diam tanpa persetujuan eksplisit dari pemilik perangkat.

**Kondisi yang Harus Ditangani Aplikasi:**
1. **Saat Permission Diminta (*Requested*):** Aplikasi menampilkan dialog permintaan izin bawaan sistem saat fitur pertama kali dipicu dan menampilkan indikator loading sementara menunggu keputusan pengguna.
2. **Saat Permission Ditolak (*Denied / Permanently Denied*):** Aplikasi menangkap pengecualian penolakan izin (`PlatformException`), tidak mengalami *crash*, dan menampilkan pesan informatif yang menjelaskan alasan mengapa izin tersebut dibutuhkan dalam proses bisnis beserta langkah mengaktifkannya kembali pada menu Pengaturan perangkat/browser.
3. **Saat Fitur atau Permission Tidak Tersedia (*Unavailable*):** Misalnya pada perangkat atau browser desktop yang tidak memiliki kamera fisik atau layanan lokasi dimatikan; aplikasi harus menampilkan pesan kendala perangkat secara ramah dan menyediakan jalur alternatif (seperti memilih file gambar dari galeri/penyimpanan lokal).

---

## Soal 3 — Pembatalan Pemilihan

**Arti Nilai `XFile?` yang Bernilai `null`:**
Pada package `image_picker`, metode `pickImage()` mengembalikan tipe nullable `Future<XFile?>`. Apabila nilai kembaliannya adalah **`null`**, hal tersebut **bukanlah error sistem atau kerusakan perangkat**, melainkan menandakan bahwa **pengguna secara sadar membatalkan proses pemilihan gambar** (misalnya menekan tombol kembali saat kamera terbuka atau menekan tombol *Cancel* pada jendela galeri/pemilih berkas).

**Cara Aplikasi Merespons Kondisi `null`:**
1. **Tidak Menampilkan Pesan Error:** Aplikasi tidak boleh memunculkan layar error berwarna merah seolah-olah terjadi kegagalan teknis.
2. **Mempertahankan State Sebelumnya:** Jika sebelum membuka galeri pengguna sudah memiliki foto yang terpilih (`_fotoTerpilih != null`), aplikasi harus tetap mempertahankan foto dan data form tersebut tanpa menghapusnya.
3. **Menghentikan Loading & Memberi Umpan Balik Netral:** Aplikasi mengubah status `_sedangMemuatFoto` kembali menjadi `false` melalui `setState` dan dapat menampilkan pesan singkat yang netral melalui `SnackBar` (misalnya *"Pemilihan foto dibatalkan. Data sebelumnya tetap dipertahankan."*).

---

## Soal 4 — Service Layer

**Tanggung Jawab Service Layer pada Penggunaan Fitur Perangkat:**
Pada project **Kumo Mentai**, service layer (`LampiranFotoService`) bertanggung jawab untuk:
1. Membungkus pemanggilan package eksternal (`ImagePicker`) beserta konfigurasi teknisnya (`source`, `maxWidth`, `imageQuality`).
2. Membaca data mentah berkas (`XFile.readAsBytes()`) dan memvalidasi aturan bisnis berkas (seperti memeriksa ekstensi format `jpg/png/webp` dan batas ukuran maksimal `5 MB`).
3. Menerjemahkan error teknis tingkat platform (`PlatformException`) menjadi pengecualian domain yang terstruktur (membedakan izin ditolak, validasi berkas gagal, dan error perangkat) serta mengembalikan `null` saat pengguna membatalkan aksi.

**Mengapa Pemanggilan Package dan Pengelolaan Permission Tidak Boleh Ditulis Langsung di Widget:**
1. **Menjaga Pemisahan Tanggung Jawab (*Separation of Concerns*):** Widget seharusnya hanya berfokus mengatur tampilan UI (`loading`, `preview`, `error`) berdasarkan state. Jika kode `ImagePicker`, pembacaan bytes, validasi ukuran file, dan pengecekan `PlatformException` ditulis di dalam widget, kode tampilan menjadi sangat panjang, kotor, dan sulit dirawat.
2. **Kemudahan Pengujian dan Penggantian Implementasi:** Dengan memisahkan service layer, logika pemilihan dan validasi foto dapat diuji secara terpisah maupun digunakan ulang di halaman lain (misalnya halaman profil admin atau katalog menu) tanpa menduplikasi kode penanganan error dan permission.

---

## Soal 5 — State Fitur Perangkat

**State Minimal yang Perlu Ditangani Saat Menggunakan Fitur Perangkat:**
1. **State Awal / Kosong (*Initial / Idle*):** Belum ada berkas atau data perangkat yang dipilih; menampilkan tombol pemicu fitur.
2. **State Loading (`_sedangMemuatFoto == true`):** Ditampilkan saat kamera/galeri terbuka atau berkas sedang dibaca ke memori (`CircularProgressIndicator`).
3. **State Berhasil (`_fotoTerpilih != null`):** Berkas berhasil diperoleh dan lolos validasi; menampilkan pratinjau visual (`Image.memory`) serta metadata berkas.
4. **State Dibatalkan (`hasil == null`):** Pengguna menutup kamera/galeri tanpa memilih berkas; mengembalikan tampilan ke state sebelumnya.
5. **State Permission Ditolak (`_jenisGangguan == izinDitolak`):** Akses ditolak oleh pengguna atau pengaturan sistem.
6. **State Error Perangkat / Validasi (`_jenisGangguan == errorPerangkat`):** Terjadi kegagalan perangkat keras atau berkas melebihi batas ukuran/format.

**Perbedaan Perlakuan Kondisi Berhasil, Dibatalkan, dan Permission Ditolak:**
* **Kondisi Berhasil:** Aplikasi menyimpan objek `DataLampiranFoto` terbaru ke dalam state melalui `setState`, merender pratinjau gambar di layar, serta mengaktifkan integrasi data tersebut ke proses bisnis berikutnya (mengirim konfirmasi pesanan beserta lampiran).
* **Kondisi Dibatalkan:** Aplikasi **tidak mengubah** data lampiran yang sudah tersimpan di state sebelumnya (jika sudah ada foto lama, foto lama tetap tampil; jika belum ada, kembali ke tampilan awal) dan tidak memunculkan peringatan error.
* **Kondisi Permission Ditolak:** Aplikasi menampilkan kotak peringatan khusus yang menjelaskan **alasan mengapa izin diperlukan**, memberikan **instruksi cara mengaktifkan izin** pada pengaturan browser/perangkat, serta menyediakan tombol alternatif (misalnya memilih dari galeri atau mencoba ulang) agar pengguna tidak terjebak di layar buntu.