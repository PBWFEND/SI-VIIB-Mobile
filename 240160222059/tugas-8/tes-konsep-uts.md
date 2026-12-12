# Tes Konsep UTS — Gilang Nugraha Priyadi (240160222059)

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | Gilang Nugraha Priyadi |
| **NPM** | 240160222059 |
| **Kelas** | SI-VIIB |
| **Mata Kuliah** | Pemrograman Aplikasi Bergerak (USA-WP2360241) |

---

## Soal 1 — Konsep Aplikasi Bergerak dalam SI (CPMK-1)

1. **Karakteristik: Mobilitas dan Akses Kontekstual (*Anywhere & Anytime*)**
   * **Alasan:** Perangkat bergerak selalu dibawa oleh pengguna sehingga proses bisnis tidak terikat pada lokasi fisik loket maupun waktu operasional antrean tatap muka.
   * **Contoh penerapan:** Mahasiswa dapat membuka aplikasi kampus dan mengisi formulir pengajuan surat keterangan aktif kuliah langsung dari ruang kelas, kantin, atau rumah tanpa harus datang mengambil kertas formulir ke loket administrasi akademik.

2. **Karakteristik: Pemberitahuan Proaktif (*Push Notification*)**
   * **Alasan:** Aplikasi mobile terhubung langsung dengan sistem notifikasi perangkat yang mampu memberi sinyal instan ketika terjadi perubahan status pada backend, berbeda dengan web desktop yang menuntut pengguna membuka peramban dan memeriksa halaman secara manual.
   * **Contoh penerapan:** Ketika staf akademik selesai memverifikasi dan menandatangani surat keterangan secara digital, sistem langsung mengirimkan notifikasi ke ponsel mahasiswa bahwa surat berstatus *Siap Diambil* atau *Siap Diunduh*.

3. **Karakteristik: Interaksi Sesi Singkat (*Micro-interactions*) & Kapabilitas Perangkat**
   * **Alasan:** Antarmuka aplikasi mobile dirancang untuk layar sentuh berukuran ringkas dengan alur tugas singkat serta memanfaatkan perangkat keras bawaan (seperti kamera dan penyimpanan lokal).
   * **Contoh penerapan:** Mahasiswa dapat mengunggah foto Kartu Tanda Mahasiswa (KTM) sebagai syarat pengajuan langsung menggunakan kamera ponsel dalam hitungan detik serta menyimpan salinan PDF surat yang telah terbit secara lokal di perangkat agar dapat dibuka saat tidak ada koneksi internet.

---

## Soal 2 — Dasar Pemrograman Dart (CPMK-1)

* **`List<String> daftarSurat = [];`**
  Mendeklarasikan variabel koleksi bertipe `List` yang hanya dapat menampung elemen bertipe `String` (*type-safe*) dan menginisialisasinya sebagai daftar kosong (`[]`) untuk menyimpan riwayat jenis surat yang diajukan.
* **Parameter `String jenis`**
  Menerima masukan data bertipe `String` dari pemanggil fungsi `tambahSurat` yang merepresentasikan nama atau jenis surat keterangan yang ingin ditambahkan ke dalam daftar.
* **`jenis.isEmpty`**
  Properti bawaan tipe data `String` yang mengembalikan nilai boolean `true` apabila teks `jenis` tidak memiliki karakter sama sekali (`""`), digunakan sebagai pemeriksaan validasi awal sebelum data diproses.
* **`return` pada kondisi error**
  Menghentikan eksekusi fungsi `tambahSurat` lebih awal (*early return*) segera setelah pesan peringatan dicetak, sehingga baris kode `daftarSurat.add(jenis)` di bawahnya tidak dijalankan.
* **`daftarSurat.add(jenis)`**
  Metode bawaan koleksi `List` untuk menambahkan nilai `jenis` yang sudah lolos validasi ke posisi paling akhir pada daftar `daftarSurat`.
* **Perulangan `for (int i = 0; i < daftarSurat.length; i++)`**
  Struktur kontrol iterasi berbasis indeks yang berjalan mulai dari indeks `0` hingga `daftarSurat.length - 1` untuk membaca setiap elemen `daftarSurat[i]` dan mencetaknya dengan nomor urut `${i + 1}`.

**Kesalahan umum bila validasi `isEmpty` dihapus:**
Jika validasi `isEmpty` dihapus, string kosong (`""`) akan tetap diterima oleh fungsi dan dimasukkan ke dalam `daftarSurat` melalui `daftarSurat.add(jenis)`. Akibatnya, panjang daftar (`daftarSurat.length`) bertambah meskipun datanya kosong, dan saat `tampilkanSurat()` dijalankan akan muncul baris nomor urut tanpa isi teks (misalnya `1. `), yang merusak integritas data serta tampilan antarmuka pengguna.

---

## Soal 3 — Struktur Flutter dan Widget (CPMK-1)

* **`MaterialApp`**: Widget akar (*root*) aplikasi yang menyediakan konfigurasi global desain Material Design, tema warna, tipografi, navigasi rute, serta halaman awal (`home`).
* **`Scaffold`**: Kerangka struktur tata letak dasar satu layar Material yang menyediakan slot standar seperti bilah atas (`appBar`), area konten utama (`body`), serta tombol aksi mengambang.
* **`AppBar`**: Bilah navigasi di bagian paling atas `Scaffold` yang menampilkan judul halaman (`Daftar Surat`) sebagai penanda hierarki visual utama layar.
* **`Column`**: Widget tata letak yang menyusun daftar widget anaknya (`children`) secara vertikal dari atas ke bawah.
* **`Text`**: Widget dasar untuk merender rangkaian karakter teks (`Pilih jenis surat`) ke layar.
* **`ListView.builder`**: Widget daftar gulir (*scrollable list*) yang membangun item-item tampilan secara dinamis dan efisien (*lazy loading*) hanya untuk item yang terlihat di layar.

**Masalah bila `ListView.builder` di dalam `Column` tanpa `Expanded`:**
* **Masalah:** Terjadi *runtime layout error* (`Vertical viewport was given unbounded height` / `RenderBox was not laid out`) sehingga daftar tidak dapat dirender dan layar gagal tampil.
* **Penyebab:** `Column` memberikan batasan tinggi tak terbatas (*unbounded height*) kepada anak-anaknya, sedangkan `ListView.builder` secara bawaan mencoba mengambil seluruh ruang vertikal yang tersedia tanpa batas tinggi eksplisit.
* **Perbaikan:** Membungkus `ListView.builder` dengan widget **`Expanded`** di dalam `Column` agar `ListView.builder` memperoleh batasan tinggi pasti sebesar sisa ruang layar yang tersisa di bawah widget `Text`.

---

## Soal 4 — Analisis Kebutuhan dan User Flow (CPMK-2)

**Klasifikasi dan Prioritas MoSCoW:**

| No. | Permintaan | Fungsional / Nonfungsional | Prioritas MoSCoW | Alasan |
| :---: | :--- | :--- | :---: | :--- |
| 1 | "Saya ingin mengajukan surat keterangan aktif kuliah." | **Kebutuhan Fungsional** (`F-01`: Mahasiswa dapat mengajukan permohonan surat keterangan aktif kuliah dengan mengisi form keperluan hingga data tercatat). | **Must have** | Merupakan fungsi inti utama aplikasi; tanpa fitur pengajuan surat, tujuan digitalisasi layanan loket tidak tercapai. |
| 2 | "Saya ingin melihat status pengajuan saya." | **Kebutuhan Fungsional** (`F-02`: Mahasiswa dapat melihat daftar dan status terkini dari setiap pengajuan surat yang telah dikirim). | **Must have** | Menyelesaikan masalah utama mahasiswa yang tidak mengetahui progres pemrosesan surat setelah mengajukan permohonan. |
| 3 | "Saya ingin menerima notifikasi saat surat siap diambil." | **Kebutuhan Fungsional** (`F-03`: Sistem dapat mengirimkan notifikasi dorong kepada mahasiswa ketika status surat berubah menjadi siap diambil). *Catatan: Jika dirumuskan sebagai batasan kecepatan pengiriman, misal "notifikasi terkirim maksimal 5 detik setelah status diubah", maka masuk kategori **Nonfungsional (Kinerja)**.* | **Should have** | Sangat meningkatkan kenyamanan pengguna, tetapi pada tahap MVP awal mahasiswa masih dapat memeriksa status secara mandiri melalui halaman daftar pengajuan (`F-02`). |

**User Flow untuk Kebutuhan *Must* (`F-01` — Mengajukan Surat Keterangan Aktif Kuliah):**
1. **Mulai:** Mahasiswa membuka aplikasi pengajuan surat dan masuk ke Halaman Utama (Daftar Pengajuan).
2. Mahasiswa menekan tombol aksi utama **"Ajukan Surat Baru"**.
3. Aplikasi menampilkan Halaman Form Pengajuan Surat (pilihan jenis surat, semester, dan keperluan surat).
4. Mahasiswa mengisi seluruh kolom form dan menekan tombol **"Kirim Pengajuan"**.
5. **Keputusan (Validasi Input):** Sistem memeriksa apakah seluruh kolom wajib telah terisi dengan benar.
   * **Jika Tidak Valid:** Aplikasi menampilkan pesan error validasi di bawah kolom yang kosong/salah, lalu mengembalikan fokus pengguna ke Langkah 4 untuk perbaikan.
   * **Jika Valid:** Sistem menyimpan data pengajuan dengan status awal *"Menunggu Verifikasi"*.
6. Aplikasi menampilkan umpan balik konfirmasi (`SnackBar`: *"Pengajuan surat berhasil dikirim"*) dan kembali ke Halaman Utama.
7. **Tujuan Tercapai:** Pengajuan surat baru tampil pada daftar riwayat pengajuan mahasiswa dengan status *"Menunggu Verifikasi"*.

---

## Soal 5 — UI/UX Mobile (CPMK-2)

1. **Prinsip: Ukuran Target Sentuh Memadai (*Touch Target Size*)**
   * **Keputusan desain:** Menampilkan setiap jenis surat di dalam komponen `Card` dan `ListTile` dengan tinggi baris yang lega serta menggunakan tombol aksi berbentuk `FilledButton` atau `OutlinedButton` berukuran minimal `48x48 dp` dan jarak antar-kartu yang cukup.
   * **Alasan:** Layar ponsel berukuran kecil dan dioperasikan menggunakan jari; tombol atau tautan teks yang terlalu kecil dan berdempetan di antara 20 item berisiko memicu salah tekan (*mis-tap*) oleh pengguna.

2. **Prinsip: Hierarki Visual (*Visual Hierarchy*)**
   * **Keputusan desain:** Menggunakan skala tipografi `textTheme` yang kontras—nama jenis surat ditulis tebal (`titleSmall`/`titleMedium` dengan `FontWeight.bold`), keterangan pendukung menggunakan ukuran lebih kecil dan warna redup (`bodySmall` dengan `onSurfaceVariant`), serta status ditampilkan menggunakan `Chip` berwarna di sisi kanan.
   * **Alasan:** Saat pengguna memindai daftar berisi 20 jenis surat dalam sesi penggunaan yang singkat, hierarki visual membantu mata langsung menangkap nama surat dan status ketersediaannya tanpa harus membaca seluruh teks secara mendetail.

3. **Prinsip: Efisiensi Sesi Singkat & Pencegahan Kepadatan Layar (*Progressive Disclosure*)**
   * **Keputusan desain:** Tidak menampilkan seluruh rincian syarat dan formulir pada kartu daftar utama, melainkan hanya menampilkan nama surat, status singkat, dan satu aksi utama menuju halaman detail/form melalui `ListView.builder` yang dapat digulir vertikal.
   * **Alasan:** Membatasi elemen pada setiap kartu menjaga keterbacaan layar tetap bersih dan meminimalkan beban kognitif pengguna agar proses pemilihan dari 20 jenis surat dapat selesai dalam hitungan detik.

---

## Soal 6 — Navigasi dan Interaksi (CPMK-2)

**Metode Navigasi dan Kapan Digunakan:**
* **`Navigator.pushNamed(context, '/form')` & `Navigator.pushNamed(context, '/detail', arguments: data)`**: Digunakan untuk berpindah maju dari halaman daftar surat ke halaman form pengajuan atau halaman detail status. `pushNamed` dipilih dibandingkan `push` langsung (`MaterialPageRoute`) karena seluruh nama rute terdaftar secara terpusat pada properti `routes` di `MaterialApp`, sehingga alur navigasi lebih terstruktur, mudah dilacak terhadap *Information Architecture*, dan konsisten.
* **`Navigator.push`**: Bentuk navigasi imperatif langsung menggunakan `MaterialPageRoute` apabila ingin membangun rute secara dinamis tanpa mendaftarkannya terlebih dahulu di peta `routes`.
* **`Navigator.pop(context)`**: Digunakan pada halaman dalam (form pengajuan dan detail status) saat pengguna menekan tombol kembali, batal, atau setelah proses pengiriman form berhasil untuk menghapus layar teratas dari tumpukan (*stack*) `Navigator` dan kembali ke halaman daftar tanpa menutup aplikasi.

**Pengiriman Data Jenis Surat dari Halaman Daftar ke Halaman Form:**
Data dikirim melalui parameter `arguments` saat memanggil `Navigator.pushNamed(context, '/form', arguments: namaJenisSurat)`. Pada halaman tujuan (form pengajuan), data dibaca menggunakan `final args = ModalRoute.of(context)?.settings.arguments;` disertai pemeriksaan tipe aman (`if (args is String)`) dan penanganan cabang *null* agar tidak terjadi *runtime error* apabila rute dibuka tanpa argumen.

**Feedback Setelah Form Dikirim:**
Sebelum form dikirim, `FormState.validate()` dijalankan untuk menampilkan pesan kesalahan langsung di bawah kolom yang belum valid. Setelah seluruh input dinyatakan valid, aplikasi menampilkan umpan balik visual berupa **`SnackBar`** melalui `ScaffoldMessenger.of(context).showSnackBar(...)` (misalnya *"Pengajuan Surat Keterangan Aktif Kuliah berhasil dikirim"*) sebelum memanggil `Navigator.pop(context)` agar pengguna memperoleh kepastian bahwa aksinya telah diproses.

---

## Soal 7 — Model Data dan State (CPMK-3)

**Mengapa setiap field bersifat `final`:**
Field yang bersifat `final` menjadikan objek model bersifat *immutable* (tidak dapat diubah secara langsung setelah dibuat). Hal ini mencegah perubahan data secara tidak sengaja di tengah siklus hidup widget dan memastikan setiap pembaruan status pengajuan dilakukan secara terkendali dengan membuat objek baru dan memperbaruinya melalui `setState`.

**Mengapa `id` wajib ada:**
Field `id` berfungsi sebagai identitas unik yang membedakan satu transaksi pengajuan dengan pengajuan lainnya meskipun jenis surat dan tanggalnya sama, sehingga operasi pencarian, pembaruan status (*Update*), maupun penghapusan (*Delete*) selalu merujuk pada entitas yang tepat.

**Perbedaan `StatelessWidget` dan `StatefulWidget` serta Pilihan untuk Halaman Daftar:**
* `StatelessWidget` adalah widget yang konfigurasinya tetap dan tidak memiliki data internal (*state*) yang berubah selama widget tampil, sedangkan `StatefulWidget` memiliki objek `State` terpisah yang menyimpan data dinamis dan dapat membangun ulang tampilan ketika data berubah.
* Halaman daftar pengajuan wajib menggunakan **`StatefulWidget`** karena daftar data pengajuan bersifat dinamis (bertambah saat ada pengajuan baru, berubah statusnya, atau berkurang saat dihapus).

**Fungsi `setState` dan Dampak Jika Diabaikan:**
`setState` berfungsi memberi tahu *framework* Flutter bahwa ada perubahan nilai pada variabel `State`, sehingga Flutter menjadwalkan pemanggilan ulang metode `build()` untuk merender tampilan terbaru. Jika data ditambahkan ke dalam `List` tanpa membungkusnya di dalam `setState`, data di memori memang bertambah tetapi layar tidak akan diperbarui sehingga pengguna tidak melihat item baru tersebut di layar.

---

## Soal 8 — CRUD Lokal (CPMK-3)

**Empat Operasi CRUD dan Mekanisme `List` pada Flutter:**

| Operasi | Method `List` / Mekanisme | Penjelasan |
| :--- | :--- | :--- |
| **Create** | `list.add(itemBaru)` atau `list.insert(0, itemBaru)` | Menambahkan objek model baru hasil validasi form ke dalam koleksi `List` di dalam blok `setState()`. |
| **Read** | `ListView.builder(itemCount: list.length, itemBuilder: ...)` | Membaca panjang dan setiap elemen `list[index]` pada saat metode `build()` dijalankan untuk ditampilkan ke antarmuka. |
| **Update** | `list.indexWhere((e) => e.id == id)` + penggantian objek | Mencari posisi indeks elemen berdasarkan `id` unik, lalu mengganti `list[index]` dengan objek baru yang memuat nilai terbaru di dalam `setState()`. |
| **Delete** | `list.removeWhere((e) => e.id == id)` | Menghapus elemen yang memiliki `id` sesuai target dari `List` di dalam `setState()` setelah dikonfirmasi melalui `AlertDialog`. |

**Mengapa `id` digunakan sebagai kunci operasi Update dan Delete (bukan index daftar):**
`id` bersifat tetap melekat pada entitas data sejak dibuat, sedangkan `index` daftar bersifat relatif terhadap urutan posisi di dalam `List`. Jika `index` digunakan sebagai kunci, penghapusan atau penyisipan item baru di posisi atas akan menggeser nomor indeks seluruh elemen di bawahnya (*index shift*), sehingga operasi Update atau Delete pada proses asinkron (seperti setelah menutup `AlertDialog`) berisiko mengubah atau menghapus data milik pengajuan lain yang keliru.

---

## Soal 9 — Persistensi Data Lokal (CPMK-3)

**Perbedaan Penyimpanan In-Memory dan Persistensi (`shared_preferences`):**
Penyimpanan *in-memory* menyimpan data di dalam variabel RAM (`List<PengajuanSurat>` pada `State`) selama aplikasi aktif berjalan, sehingga seluruh data langsung hilang ketika aplikasi ditutup atau dimuat ulang (*restart*). Sebaliknya, persistensi menggunakan `shared_preferences` menulis data dalam format pasangan kunci-nilai (*key-value* / string JSON) ke penyimpanan lokal non-volatil perangkat sehingga data tetap bertahan meskipun aplikasi ditutup.

**Mengapa Operasi `shared_preferences` Asinkron (`Future`) dan Dampak Mengabaikan `await`:**
Operasi baca dan tulis ke penyimpanan fisik perangkat membutuhkan waktu I/O yang bergantung pada kecepatan perangkat keras sehingga dijalankan secara asinkron (`Future`) agar tidak memblokir *UI thread* (mencegah layar membeku). Jika kata kunci `await` diabaikan saat menyimpan data, baris kode berikutnya (misalnya `Navigator.pop()` atau penutupan layar) akan langsung dieksekusi sebelum proses penulisan ke penyimpanan selesai, yang berisiko menyebabkan data gagal tersimpan atau terjadi ketidaksinkronan data saat dimuat kembali.

**Contoh Situasi Penggunaan:**
* **In-memory sudah cukup:** Menyimpan state sementara seperti kata kunci pencarian di kolom *search*, pilihan filter kategori menu yang sedang aktif, atau draf item keranjang sebelum checkout dalam satu sesi aktif.
* **Persistensi mutlak diperlukan:** Menyimpan token autentikasi pengguna agar tidak perlu login ulang, preferensi tema/bahasa aplikasi, serta daftar riwayat pengajuan surat atau riwayat pesanan offline yang harus tetap dapat dilihat kembali setelah aplikasi ditutup.

---

## Soal 10 — Integrasi Konsep Lintas Pertemuan (CPMK-1 s.d. CPMK-3)

### 1. Arsitektur Sistem
Aplikasi mobile perpustakaan berperan sebagai **client (antarmuka pengguna)** yang berinteraksi langsung dengan mahasiswa untuk menampilkan katalog buku dan mengirim transaksi peminjaman. Data katalog dan transaksi disinkronkan dengan **backend Sistem Informasi Perpustakaan** (server/database pusat kampus) melalui protokol HTTP/REST API agar stok buku akurat secara real-time, sementara **penyimpanan lokal** di perangkat digunakan untuk mengelola state daftar aktif secara reaktif dan menyimpan riwayat peminjaman terakhir agar tetap dapat dilihat saat koneksi jaringan kampus terputus.

### 2. Kebutuhan *Must Have* dan Alur Pengguna (*User Flow*)
* **Kebutuhan Must Have:**
  1. `F-01`: Mahasiswa dapat melihat daftar katalog buku perpustakaan beserta judul, penulis, dan status ketersediaan stok.
  2. `F-02`: Mahasiswa dapat mengajukan peminjaman buku yang tersedia dan melihat catatan riwayat peminjaman aktifnya.
* **Alur Pengguna (User Flow):**
  1. Mahasiswa membuka aplikasi dan masuk ke Halaman Katalog Buku (`/`).
  2. Mahasiswa memilih buku yang berstatus *Tersedia* dan menekan tombol **"Pinjam Buku"**.
  3. Aplikasi berpindah ke Halaman Form Peminjaman (`/form-pinjam`) dengan membawa data judul buku.
  4. Mahasiswa mengisi NIM, Nama Peminjam, dan Durasi Pinjam (hari), lalu menekan **"Konfirmasi Pinjam"**.
  5. Sistem memvalidasi kelengkapan input form; jika valid, data peminjaman ditambahkan ke state riwayat, menampilkan `SnackBar` konfirmasi, dan kembali ke halaman utama untuk menampilkan riwayat peminjaman terbaru.

### 3. Struktur Komponen Widget dan Navigasi
* **Halaman Katalog (`/`)**: Menggunakan `Scaffold` + `AppBar`, kolom ringkasan atas (`Card` + `Row`), serta `Expanded` berisi `ListView.builder` yang merender setiap buku dalam `Card` + `ListTile` dengan `Chip` status ketersediaan dan `FloatingActionButton.extended` menuju riwayat.
* **Halaman Form Peminjaman (`/form-pinjam`)**: Menggunakan `StatefulWidget` dengan `Scaffold`, `AppBar`, dan `Form` (`GlobalKey<FormState>`) berisi `TextFormField` bervalidator serta `FilledButton` untuk mengirim data.
* **Navigasi Antarhalaman**: Dikonfigurasi menggunakan peta route bernama pada `MaterialApp` (`initialRoute: '/'`, `routes: {'/': ..., '/form-pinjam': ..., '/riwayat': ...}`). Perpindahan maju menggunakan `Navigator.pushNamed(context, '/form-pinjam', arguments: buku)` dan kembali menggunakan `Navigator.pop(context)`.

### 4. Model Data `Buku` dan Pengelolaan State CRUD
```dart
class Buku {
  const Buku({
    required this.id,
    required this.judul,
    required this.penulis,
    required this.tersedia,
  });

  final String id;
  final String judul;
  final String penulis;
  final bool tersedia;

  @override
  String toString() => 'Buku #$id: $judul ($penulis)';
}
```
* **Pengelolaan Create & Read dalam State:** Daftar buku dan daftar transaksi peminjaman disimpan di dalam `State` milik `StatefulWidget` (misalnya `final List<Buku> _daftarPinjaman = [];`). Saat form peminjaman valid dikirim (**Create**), objek `Buku` yang dipinjam ditambahkan ke `_daftarPinjaman` di dalam blok `setState(() { _daftarPinjaman.add(bukuDipinjam); });`. Pemanggilan `setState` otomatis memicu metode `build()` menjalankan ulang `ListView.builder` (**Read**) sehingga daftar riwayat peminjaman langsung menampilkan buku yang baru saja dipinjam secara real-time.