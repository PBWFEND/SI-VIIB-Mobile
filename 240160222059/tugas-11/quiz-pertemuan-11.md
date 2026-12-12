# Quiz Pertemuan 11 — Fitur Perangkat Sesuai Kebutuhan

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | Gilang Nugraha Priyadi |
| **NPM** | 240160222059 |
| **Kelas** | SI-VIIB |
| **Mata Kuliah** | Pemrograman Aplikasi Bergerak |
| **Pertemuan** | 11 (CPMK-3) |

---

## Soal 1 — Pemilihan Fitur

**Cara Memilih Fitur Perangkat Berdasarkan Tujuan Pengguna dan Proses Bisnis:**
Pemilihan fitur perangkat harus diawali dengan memetakan **aktor pengguna**, **masalah nyata dalam proses bisnis**, **data keluaran (*output*) yang dihasilkan**, serta **konsekuensi permission dan target platform**—bukan sekadar menambahkan fitur perangkat keras sebagai hiasan antarmuka. Sebuah fitur perangkat hanya layak diintegrasikan apabila data keluarannya mempercepat penyelesaian tugas utama pengguna atau menjaga validitas transaksi Sistem Informasi.

**Contoh pada Project (Generasi Coffee Mobile):**
* **Fitur Terpilih:** **Kamera dan Galeri (`image_picker`)** pada halaman Konfirmasi Pembayaran Pesanan.
* **Alasan Pemilihan:** Pada proses bisnis *self-order* Generasi Coffee, pelanggan yang membayar menggunakan QRIS atau transfer bank memerlukan cara cepat untuk membuktikan pembayaran tanpa harus antre di kasir. Fitur kamera/galeri menghasilkan data keluaran berkas gambar (`XFile` / `Uint8List`) yang langsung dilampirkan pada pesanan `#ORD-2026` sebagai bukti validasi bagi kasir dan barista.

---

## Soal 2 — Permission

**Mengapa Fitur Perangkat Memerlukan Permission:**
Fitur perangkat seperti kamera, galeri, lokasi, dan mikrofon mengakses perangkat keras serta data pribadi pengguna yang sensitif. Sistem operasi modern (Android, iOS, maupun peramban Web) menerapkan model keamanan berbasis izin (*runtime permission*) untuk melindungi privasi pengguna, mencegah penyalahgunaan akses di latar belakang, dan memastikan pengguna memberikan persetujuan eksplisit sebelum aplikasi mengakses sumber daya perangkat.

**Kondisi yang Harus Ditangani Aplikasi:**
1. **Permission Diminta (*Requested*):** Aplikasi menjelaskan alasan kebutuhan izin secara kontekstual sebelum atau saat sistem memunculkan dialog izin kepada pengguna.
2. **Permission Ditolak (*Denied* / *Permanently Denied*):** Aplikasi menangkap `PlatformException` terkait izin, tidak mengalami *crash*, menampilkan pesan informatif mengapa fitur tidak dapat berjalan (misalnya *"Izin akses kamera/galeri ditolak"*), memberikan panduan mengaktifkan izin di pengaturan, serta menyediakan tombol **"Minta Izin & Coba Lagi"**.
3. **Fitur/Permission Tidak Tersedia (*Unavailable*):** Pada target platform tertentu (misalnya perangkat tanpa modul kamera fisik atau pembatasan izin pada peramban Web), aplikasi menyediakan jalur alternatif (seperti memilih gambar dari galeri/file) atau pesan pemberitahuan bahwa perangkat keras tidak tersedia.

---

## Soal 3 — Pembatalan Pemilihan

**Arti Nilai `XFile?` yang Bernilai `null`:**
Pada package `image_picker`, tipe kembalian metode `pickImage()` adalah `Future<XFile?>` (*nullable*). Ketika nilai yang dikembalikan adalah **`null`**, artinya **pengguna secara sadar membatalkan proses pengambilan foto atau menutup layar pemilihan galeri** tanpa memilih gambar apa pun. Kondisi ini merupakan bagian normal dari alur interaksi pengguna, **bukan kesalahan sistem atau error package**.

**Cara Aplikasi Merespons Kondisi `null`:**
1. **Tidak Menampilkan Pesan Error:** Aplikasi tidak boleh memunculkan kartu peringatan error merah seolah-olah aplikasi gagal bekerja.
2. **Mempertahankan State Sebelumnya:** Jika sebelumnya pengguna sudah memilih sebuah foto bukti pembayaran (`_lampiranAktif != null`), aplikasi wajib mempertahankan foto tersebut di layar dan tidak menimpanya menjadi kosong.
3. **Memberikan Umpan Balik Ringan:** Menghentikan indikator loading (`_sedangMemuat = false`) dan menampilkan informasi singkat menggunakan `SnackBar` (misalnya *"Pemilihan gambar dibatalkan. Data sebelumnya tetap dipertahankan."*).

---

## Soal 4 — Service Layer

**Tanggung Jawab Service Layer pada Penggunaan Fitur Perangkat:**
Service layer (seperti `LampiranBuktiService` pada project Generasi Coffee) bertanggung jawab untuk:
* Menginisialisasi dan memanggil API package perangkat keras (`ImagePicker().pickImage(...)`).
* Melakukan pra-pemrosesan dan validasi teknis data keluaran (memeriksa ekstensi berkas `.jpg`/`.png`, memvalidasi batas ukuran maksimal 5 MB, serta membaca `Uint8List` melalui `readAsBytes()`).
* Menangkap pengecualian spesifik platform (`PlatformException`) dan menerjemahkannya menjadi pengecualian domain yang jelas (`PermissionDitolakException` atau `Exception` pesan ramah pengguna), serta mengembalikan `null` bila pengguna membatalkan aksi.

**Mengapa Pemanggilan Package dan Permission Sebaiknya Tidak Ditulis Langsung di Widget:**
1. **Pemisahan Kepentingan (*Separation of Concerns*):** Widget antarmuka seharusnya hanya berfokus pada merender tampilan berdasarkan state (`loading`, `berhasil`, `batal`, `permission ditolak`, `error`). Jika kode `ImagePicker`, pembacaan byte file, dan `try-catch` `PlatformException` dicampur di dalam widget, kode UI menjadi gemuk, sulit dibaca, dan rentan memicu bug siklus hidup (*lifecycle*).
2. **Kemudahan Pengujian dan Pemeliharaan (*Testability & Maintainability*):** Dengan mengisolasi package di dalam service layer, kita dapat menguji logika validasi berkas maupun mengganti implementasi package perangkat di masa depan tanpa harus mengubah struktur widget tampilan.

---

## Soal 5 — State Fitur Perangkat

**State Minimal yang Perlu Ditangani Saat Menggunakan Fitur Perangkat:**
1. **State Awal / Kosong (*Initial*):** Belum ada berkas yang dipilih; menampilkan tombol aksi dan panduan singkat.
2. **State Loading (`_sedangMemuat == true`):** Ditampilkan saat aplikasi sedang menunggu respons dari kamera atau galeri (`CircularProgressIndicator`) sekaligus menonaktifkan tombol aksi agar tidak terjadi klik ganda.
3. **State Berhasil (`_lampiranAktif != null`):** Berkas berhasil dipilih dan lolos validasi; menampilkan pratinjau gambar (`Image.memory`) beserta metadata nama dan ukuran berkas.
4. **State Dibatalkan (`hasil == null`):** Pengguna menutup kamera/galeri tanpa memilih gambar.
5. **State Permission Ditolak (`_pesanPermissionDitolak != null`):** Sistem operasi atau pengguna menolak hak akses perangkat.
6. **State Error (`_pesanError != null`):** Terjadi kegagalan perangkat keras, format file tidak sesuai, atau ukuran berkas melebihi batas.

**Perbedaan Perlakuan untuk Kondisi Berhasil, Dibatalkan, dan Permission Ditolak:**
* **Kondisi Berhasil:** Memperbarui variabel state dengan data baru (`_lampiranAktif = hasil`), menampilkan pratinjau visual hasil tangkapan kamera/galeri di layar, dan mengaktifkan tombol proses bisnis berikutnya (**Kirim Konfirmasi Pembayaran**).
* **Kondisi Dibatalkan:** Tidak mengubah data lampiran yang sudah tersimpan sebelumnya (mempertahankan state lama), tidak menampilkan ikon error, dan cukup memberi informasi singkat via `SnackBar` bahwa aksi dibatalkan.
* **Kondisi Permission Ditolak:** Menampilkan blok informasi peringatan khusus (berbeda dari error sistem biasa) yang menjelaskan **mengapa izin tersebut dibutuhkan**, memberikan instruksi cara mengaktifkan izin pada pengaturan perangkat/peramban, serta menyediakan tombol **Minta Izin & Coba Lagi**.