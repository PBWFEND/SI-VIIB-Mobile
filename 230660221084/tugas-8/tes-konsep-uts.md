# Tes Konsep UTS — Aisyah Triwulandari 230660221084

## Soal 1 — Konsep Aplikasi Bergerak dalam SI

1. **Karakteristik:** Mobilitas dan Konteks Bergerak (*Always-With-User Access*)
   **Contoh penerapan:** Perangkat ponsel selalu dibawa oleh mahasiswa ke mana saja dan terhubung dengan jaringan seluler, sehingga mahasiswa dapat mengajukan surat keterangan aktif kuliah serta memantau progres verifikasinya langsung dari ruang kelas, kos, atau perjalanan tanpa harus datang dan mengantre di loket administrasi kampus.

2. **Karakteristik:** Sesi Penggunaan Singkat (*Short Sessions / Micro-Moments*)
   **Contoh penerapan:** Antarmuka aplikasi mobile dirancang ringkas untuk satu tugas spesifik dengan pemilihan menu cepat, sehingga mahasiswa dapat memilih jenis surat keterangan, mengisi keperluan pengajuan, dan menekan tombol kirim dalam durasi 1–2 menit di sela pergantian jam kuliah dibandingkan membuka portal web desktop yang berlapis.

3. **Karakteristik:** Pemberitahuan Seketika dan Interaksi Sentuh (*Push Notification & Touch Interaction*)
   **Contoh penerapan:** Aplikasi mobile mendukung notifikasi langsung ke layar perangkat serta pengisian input berbasis ketukan komponen layar, sehingga mahasiswa dapat langsung menerima pemberitahuan saat surat keterangan selesai ditandatangani petugas tanpa harus berulang kali menyegarkan (*refresh*) halaman peramban secara manual.

---

## Soal 2 — Dasar Pemrograman Dart

- `List<String> daftarSurat = []`: Mendeklarasikan variabel `daftarSurat` bertipe koleksi `List` yang hanya dapat menyimpan elemen bertipe `String`, serta menginisialisasinya sebagai daftar kosong (`[]`) untuk menampung nama-nama jenis surat yang ditambahkan.
- Parameter `String jenis`: Mendefinisikan masukan wajib bertipe `String` pada fungsi `tambahSurat` yang menerima teks nama jenis surat dari pemanggil fungsi.
- `jenis.isEmpty`: Memeriksa kondisi logika apakah teks pada parameter `jenis` memiliki panjang karakter nol (string kosong) sebagai validasi sebelum data disimpan.
- `return` pada kondisi error: Menghentikan eksekusi fungsi `tambahSurat` seketika setelah mencetak pesan peringatan apabila `jenis` kosong, sehingga baris kode penyimpanan di bawahnya tidak dijalankan.
- `daftarSurat.add(jenis)`: Menambahkan nilai `jenis` yang sudah lolos validasi ke posisi paling akhir di dalam koleksi `daftarSurat`.
- Perulangan `for`: Melakukan iterasi berurutan dari indeks `0` sampai `daftarSurat.length - 1` untuk membaca setiap elemen `daftarSurat[i]` dan mencetaknya beserta nomor urut `${i + 1}`.

Kesalahan umum bila validasi `isEmpty` dihapus:
Apabila pemeriksaan `if (jenis.isEmpty)` dihapus, pemanggilan `tambahSurat('')` akan tetap memasukkan string kosong (`""`) ke dalam `daftarSurat`. Akibatnya, saat `tampilkanSurat()` dijalankan, layar akan mencetak nomor urut tanpa isi teks (misalnya `1. `) sehingga merusak kevalidan dan keterbacaan daftar surat.

---

## Soal 3 — Struktur Flutter dan Widget

- `MaterialApp`: Widget akar (*root*) aplikasi yang menyediakan konfigurasi global Material Design seperti tema warna (`ThemeData`), judul aplikasi, sistem navigasi, dan halaman awal (`home`).
- `Scaffold`: Kerangka struktur tata letak dasar satu halaman standar Material Design yang menyediakan area terstruktur untuk bilah atas (`appBar`), konten utama (`body`), dan tombol aksi mengambang.
- `AppBar`: Bilah navigasi pada bagian teratas layar yang menampilkan judul halaman (`Daftar Surat`) agar pengguna langsung mengetahui konteks layar yang dibuka.
- `Column`: Widget tata letak (*layout*) yang menyusun sekumpulan widget anaknya (`children`) secara vertikal dari atas ke bawah.
- `Text`: Widget dasar untuk menampilkan string atau label keterangan (`Pilih jenis surat`) pada layar antarmuka.
- `ListView.builder`: Widget daftar bergulir (*scrollable list*) yang membangun item daftar secara dinamis sesuai jumlah data dan hanya merender item yang terlihat di layar agar efisien memori.

Masalah bila `ListView.builder` di dalam `Column` tanpa `Expanded`:
Aplikasi mengalami error tata letak *runtime* berupa **`Vertical viewport was given unbounded height`** (atau *RenderBox was not laid out*).

Penyebab:
Widget `Column` memberikan batasan tinggi yang tidak terbatas (*unbounded height*) kepada anak-anaknya, sedangkan `ListView.builder` secara bawaan mencoba mengambil seluruh ruang vertikal yang tersedia tanpa mengetahui batas tinggi akhirnya.

Perbaikan:
Membungkus `ListView.builder` menggunakan widget **`Expanded`** di dalam `Column` agar `ListView.builder` memperoleh batasan tinggi pasti berupa sisa ruang layar yang tersisa di bawah widget `Text`.

---

## Soal 4 — Analisis Kebutuhan dan User Flow

Klasifikasi dan prioritas:

| No. | Permintaan | Fungsional/Nonfungsional | Prioritas MoSCoW | Alasan |
| :-: | :--- | :--- | :-: | :--- |
| 1 | "Saya ingin mengajukan surat keterangan aktif kuliah." | Fungsional | Must have | Merupakan proses bisnis inti utama aplikasi; tanpa fitur pengajuan surat, layanan digitalisasi loket administrasi tidak dapat berjalan. |
| 2 | "Saya ingin melihat status pengajuan saya." | Fungsional | Must have | Menyelesaikan masalah ketidakpastian antrean setelah pengajuan dikirim sehingga mahasiswa mengetahui progres pemrosesan suratnya. |
| 3 | "Saya ingin menerima notifikasi saat surat siap diambil." | Fungsional | Could have | Memberikan kenyamanan tambahan agar mahasiswa tidak perlu membuka aplikasi berulang kali, namun fungsi utama pengajuan dan cek status tetap berjalan tanpa notifikasi otomatis pada rilis awal. |

*(Catatan: Ketiga permintaan di atas seluruhnya merupakan **kebutuhan fungsional** karena mendeskripsikan aksi dan layanan sistem; **kebutuhan nonfungsional** belum tercantum dalam permintaan mentah tersebut dan dirumuskan sebagai batasan kualitas sistem, misalnya halaman daftar dan status pengajuan harus dimuat dalam waktu kurang dari 3 detik pada jaringan 4G).*

User flow untuk kebutuhan *Must* (mengajukan surat keterangan aktif kuliah dan melihat status pengajuan):
1. Mahasiswa membuka aplikasi layanan surat kampus dan masuk ke **Halaman Utama (Daftar Jenis Surat & Ringkasan Status)**.
2. Mahasiswa memilih menu **"Surat Keterangan Aktif Kuliah"** dari daftar jenis surat yang tersedia.
3. Sistem membuka **Halaman Form Pengajuan Surat** yang menampilkan kolom input NIM, semester aktif, dan keperluan surat.
4. Mahasiswa mengisi seluruh kolom form pengajuan lalu menekan tombol **"Kirim Pengajuan"**.
5. Sistem melakukan validasi kelengkapan form; apabila terdapat kolom kosong atau tidak valid, sistem menampilkan pesan kesalahan pada kolom terkait dan mengembalikan mahasiswa ke Langkah 4 untuk memperbaiki isian.
6. Apabila seluruh data valid, sistem menyimpan pengajuan dengan status awal **"Menunggu Verifikasi"** dan menampilkan pesan konfirmasi (`SnackBar`).
7. Sistem mengarahkan mahasiswa kembali ke halaman utama sehingga mahasiswa dapat melihat pengajuan barunya beserta status terkini pada **Daftar Riwayat & Status Pengajuan**.

---

## Soal 5 — UI/UX Mobile

1. **Prinsip:** Hierarki Visual (*Visual Hierarchy* — pertimbangan ukuran layar)
   **Keputusan desain:** Menampilkan **nama jenis surat** dengan ukuran huruf lebih besar dan tebal (`titleMedium`), menempatkan **status** sebagai label berwarna (`Chip`) yang kontras, serta meredupkan keterangan tambahan menggunakan warna sekunder berukuran kecil (`bodySmall`).
   **Alasan:** Pada layar ponsel yang sempit dengan 20 item daftar, pembedaan ukuran dan ketebalan teks mengarahkan fokus mata pengguna langsung ke nama jenis surat yang dicari tanpa terganggu oleh kepadatan teks yang seragam.

2. **Prinsip:** Target Sentuh Memadai (*Adequate Touch Target* — pertimbangan interaksi sentuh)
   **Keputusan desain:** Menyusun setiap item jenis surat di dalam kartu (`Card` + `ListTile`) dengan jarak vertikal antar-kartu minimal `8–10 dp` serta menggunakan tombol standar **`FilledButton`** (area sentuh minimal `48×48 dp`) untuk tombol **"Ajukan"**, bukan tautan teks kecil.
   **Alasan:** Aplikasi mobile dioperasikan menggunakan jari yang memiliki bidang sentuh lebih lebar dibanding kursor mouse, sehingga tombol yang besar dan berjarak mencegah kesalahan tekan (*mis-tap*) saat memilih salah satu dari 20 jenis surat.

3. **Prinsip:** Efisiensi Sesi Singkat dan Pemindaian Cepat (*Scannability* — pertimbangan sesi penggunaan singkat)
   **Keputusan desain:** Menyediakan bilah pencarian (*search bar*) di bagian atas daftar sebelum `ListView.builder` dan membatasi informasi tiap kartu maksimal tiga baris ringkas (nama surat, status, dan tombol aksi).
   **Alasan:** Mahasiswa mengakses aplikasi dalam durasi singkat (2–5 menit) di sela jadwal kuliah; bilah pencarian dan kartu ringkas memungkinkan pengguna menemukan jenis surat tertentu dalam hitungan detik tanpa harus menggulir seluruh 20 item secara manual.

---

## Soal 6 — Navigasi dan Interaksi

Metode navigasi dan kapan digunakan:
- `push`: Mendorong (*push*) rute halaman baru secara langsung menggunakan `MaterialPageRoute` ke puncak tumpukan (*stack*) navigasi. Digunakan apabila perpindahan layar bersifat insidental dan tidak didaftarkan dalam peta rute global.
- `pushNamed`: Berpindah ke layar tujuan menggunakan nama rute `String` (seperti `'/form-pengajuan'` dan `'/detail-status'`) yang terdaftar secara terpusat pada properti `routes` di `MaterialApp`. Digunakan saat membuka halaman form dari tombol "Ajukan" maupun membuka halaman detail status saat kartu diketuk agar seluruh rute terkelola pada satu sumber kebenaran.
- `pop`: Menghapus layar teratas dari tumpukan `Navigator` untuk kembali ke layar sebelumnya. Digunakan pada tombol kembali di layar dalam (`'/form-pengajuan'` dan `'/detail-status'`) serta otomatis setelah form valid berhasil dikirim agar pengguna kembali ke halaman daftar tanpa menumpuk layar ganda.

Pengiriman data jenis surat ke halaman form:
Saat tombol **"Ajukan"** pada salah satu item daftar surat ditekan, data jenis surat dikirimkan melalui parameter `arguments` pada pemanggilan `Navigator.pushNamed(context, '/form-pengajuan', arguments: jenisSurat)`. Pada halaman form tujuan, data diambil menggunakan `ModalRoute.of(context)?.settings.arguments`, diperiksa tipe datanya (`args is String`), lalu diisikan otomatis ke `TextEditingController` pada field jenis surat sehingga pengguna tidak perlu mengetik ulang.

Feedback setelah form dikirim:
Apabila form dikirim dalam keadaan tidak valid (ada kolom kosong), `_formKey.currentState!.validate()` mengembalikan `false` dan memunculkan pesan validator berwarna merah di bawah kolom terkait. Apabila seluruh kolom valid, aplikasi memanggil `ScaffoldMessenger.of(context).showSnackBar(...)` untuk menampilkan bilah pesan **`SnackBar`** di bagian bawah layar (misalnya *"Pengajuan Surat Keterangan Aktif Kuliah berhasil dikirim"*) sebelum `Navigator.pop(context)`, sehingga pengguna mendapatkan kepastian visual bahwa aksinya berhasil diproses.

---

## Soal 7 — Model Data dan State

Mengapa setiap field bersifat `final`:
Menjadikan objek `PengajuanSurat` bersifat imutabel (*immutable*), sehingga nilai atribut di dalam suatu objek tidak dapat diubah secara langsung tanpa kontrol `setState`; setiap pembaruan data (seperti perubahan status surat) wajib menghasilkan objek `PengajuanSurat` baru yang jelas siklus perubahannya.

Mengapa `id` wajib ada:
Field `id` berfungsi sebagai identitas unik yang membedakan setiap transaksi pengajuan meskipun jenis surat dan tanggalnya sama, sekaligus menjadi kunci pencarian yang tetap dan aman saat melakukan operasi pembaruan status maupun penghapusan data.

Perbedaan `StatelessWidget` dan `StatefulWidget`:
`StatelessWidget` adalah widget statis yang tidak memiliki objek `State` internal sehingga tampilannya tetap selama konfigurasi awalnya tidak berubah, sedangkan `StatefulWidget` memiliki pasangan kelas `State` untuk menyimpan data dinamis yang dapat berubah saat aplikasi berjalan dan membangun ulang tampilan ketika data diperbarui.

Halaman daftar menggunakan: `StatefulWidget`
Alasan:
Daftar pengajuan surat bersifat dinamis—jumlah item dan status tiap pengajuan terus bertambah, berubah statusnya, atau dihapus sesuai aksi pengguna sehingga membutuhkan `State` dan `setState` untuk memperbarui tampilan layar.

Fungsi `setState`:
Memberi tahu framework Flutter bahwa terdapat perubahan nilai pada data di dalam `State`, sehingga Flutter menjadwalkan pemanggilan ulang metode `build()` untuk merender tampilan antarmuka terbaru sesuai data terkini.

Apa yang terjadi bila data ditambah tanpa `setState`:
Objek `PengajuanSurat` baru tetap masuk ke dalam koleksi `List` di memori, tetapi Flutter tidak membangun ulang widget layar daftar sehingga item pengajuan baru tersebut **tidak muncul** pada tampilan pengguna.

---

## Soal 8 — CRUD Lokal

| Operasi | Method `List` / mekanisme |
| :--- | :--- |
| Create | Membuat objek model baru dari input form yang valid lalu menambahkannya ke dalam state menggunakan `_daftarPengajuan.add(dataBaru)` di dalam `setState(() { ... })`. |
| Read | Membaca jumlah item melalui `_daftarPengajuan.length` dan mengakses tiap elemen menggunakan `_daftarPengajuan[index]` di dalam `ListView.builder` pada metode `build()`. |
| Update | Mencari posisi indeks elemen berdasarkan `id` dengan `_daftarPengajuan.indexWhere((item) => item.id == idTarget)`, lalu mengganti objek lama pada posisi tersebut dengan objek baru (`_daftarPengajuan[index] = objekBaru`) di dalam `setState(() { ... })`. |
| Delete | Menghapus elemen yang memiliki `id` yang cocok menggunakan `_daftarPengajuan.removeWhere((item) => item.id == idTarget)` di dalam `setState(() { ... })` setelah konfirmasi `AlertDialog`. |

Mengapa `id` digunakan sebagai kunci update dan delete:
Nilai `id` melekat secara permanen pada masing-masing objek sejak dibuat dan tidak pernah berubah meskipun ada penambahan atau penghapusan elemen lain di dalam daftar.

Konsekuensi bila index digunakan sebagai kunci:
Posisi indeks pada `List` selalu bergeser setiap kali elemen di posisi sebelumnya dihapus (misalnya setelah indeks `0` dihapus, elemen yang semula di indeks `1` berpindah ke indeks `0`). Apabila operasi update atau delete tetap merujuk pada indeks lama, aplikasi akan mengubah atau menghapus **data pengajuan lain yang salah** atau memicu error **`RangeError (index)`**.

---

## Soal 9 — Persistensi Data Lokal

Perbedaan in-memory dan persistensi:
Penyimpanan *in-memory* (`List<PengajuanSurat>` pada `State`) hanya menyimpan data di memori sementara (RAM) selama aplikasi aktif berjalan sehingga seluruh data hilang saat aplikasi ditutup sepenuhnya, sedangkan persistensi dengan `shared_preferences` mengonversi data menjadi string JSON (`jsonEncode`) dan menyimpannya ke penyimpanan permanen (*local storage*) perangkat dalam bentuk pasangan kunci-nilai (*key-value*) sehingga data tetap ada dan dapat dimuat kembali (`jsonDecode`) saat aplikasi dibuka ulang.

Mengapa operasi `shared_preferences` asinkron (`Future`):
Operasi baca dan tulis ke penyimpanan fisik perangkat memerlukan waktu akses I/O perangkat keras, sehingga dijalankan secara asinkron agar tidak memblokir *UI thread* utama dan mencegah aplikasi mengalami *freeze* (macet).

Apa yang terjadi bila `await` diabaikan:
Baris perintah berikutnya (seperti menutup layar atau aplikasi) akan dieksekusi sebelum proses penulisan ke penyimpanan selesai, sehingga data berisiko **gagal tersimpan (*data loss*)** atau hasil pembacaan mengembalikan data lama/`null`.

Contoh situasi in-memory sudah cukup:
Menyimpan daftar filter pencarian aktif atau daftar item keranjang sementara sebelum checkout yang memang diharapkan kembali bersih setiap kali sesi aplikasi dimulai ulang.

Contoh situasi persistensi mutlak diperlukan:
Menyimpan riwayat pengajuan surat mahasiswa, draf formulir yang belum dikirim, atau token autentikasi sesi login agar data tidak hilang ketika aplikasi ditutup atau perangkat dimatikan.

---

## Soal 10 — Integrasi Konsep Lintas Pertemuan

1. **Arsitektur:**
   **Hubungan aplikasi mobile, penyimpanan lokal, dan backend Sistem Informasi:**
   Aplikasi mobile berperan sebagai *client* yang berinteraksi langsung dengan mahasiswa melalui antarmuka sentuh, menyimpan state antarmuka sementara serta cache/preferensi pengguna pada **penyimpanan lokal perangkat**, dan berkomunikasi melalui protokol HTTP/REST API (format JSON) dengan **backend Sistem Informasi Perpustakaan** sebagai pusat basis data koleksi buku, pengecekan stok eksemplar secara waktu nyata, dan pencatatan riwayat transaksi peminjaman lintas pengguna.

2. **Kebutuhan & Alur:**
   **Dua kebutuhan *Must have*:**
   - `F-01` (Peminjaman Buku): Mahasiswa dapat melihat daftar katalog buku beserta sisa stok eksemplar dan mengajukan peminjaman buku melalui form peminjaman.
   - `F-02` (Riwayat Peminjaman): Mahasiswa dapat melihat daftar riwayat buku yang sedang dipinjam beserta status peminjamannya.
   **Alur pengguna dari membuka aplikasi hingga tugas selesai:**
   1. Mahasiswa membuka aplikasi perpustakaan dan masuk ke **Halaman Utama (Katalog Buku & Riwayat Peminjaman)** (`F-01`, `F-02`).
   2. Mahasiswa memilih salah satu buku yang berstatus tersedia lalu menekan tombol **"Pinjam Buku"**.
   3. Aplikasi membuka **Halaman Form Peminjaman** dengan judul buku yang sudah terisi otomatis, kemudian mahasiswa mengisi NIM, nama peminjam, dan durasi pinjam.
   4. Mahasiswa menekan tombol **"Konfirmasi Pinjam"**; sistem memvalidasi kelengkapan input (jika kosong, pesan error tampil di bawah kolom terkait).
   5. Jika valid, data peminjaman ditambahkan ke state daftar riwayat, `SnackBar` konfirmasi muncul, dan aplikasi kembali ke halaman utama sehingga mahasiswa melihat transaksi peminjaman barunya pada daftar riwayat.

3. **Struktur Komponen:**
   **Halaman katalog dan form peminjaman, serta navigasi antarhalaman:**
   - **Halaman Katalog & Riwayat (`'/'`):** Menggunakan `Scaffold` + `AppBar`, ringkasan informasi atas, serta `Expanded` yang membungkus `ListView.builder` berisi kartu `Card` + `ListTile` dengan label status berwarna dan tombol aksi utama `FloatingActionButton.extended`.
   - **Halaman Form Peminjaman (`'/form-pinjam'`):** Menggunakan `StatefulWidget` dengan `Scaffold` + `AppBar`, `Form` (`GlobalKey<FormState>`), beberapa `TextFormField` bervalidator, dan `FilledButton` untuk mengirim form.
   - **Navigasi antarhalaman:** Menggunakan peta route bernama terpusat pada `MaterialApp` (`initialRoute: '/'` dan `routes`). Perpindahan dari katalog ke form menggunakan `Navigator.pushNamed(context, '/form-pinjam', arguments: dataBuku)` dan kembali setelah validasi berhasil menggunakan `Navigator.pop(context, dataPeminjamanBaru)`.

4. **Data & State:**
   **Definisi model data `Buku` (minimal 4 field):**
   ```dart
   class Buku {
     const Buku({
       required this.id,
       required this.judul,
       required this.penulis,
       required this.stok,
       required this.statusPinjam,
     });

     final String id;
     final String judul;
     final String penulis;
     final int stok;
     final String statusPinjam;

     @override
     String toString() => '$judul ($penulis) - Stok: $stok [$statusPinjam]';
   }
   ```
   **Cara operasi Create (meminjam) dan Read (melihat riwayat) dikelola dalam state:**
   Halaman utama dibangun sebagai `StatefulWidget` yang menyimpan koleksi `final List<Buku> _riwayatPeminjaman = [];` di dalam kelas `State`. Pada operasi **Create**, ketika form peminjaman mengembalikan objek `Buku` hasil peminjaman yang valid melalui `Navigator.pop`, halaman utama menjalankan `setState(() { _riwayatPeminjaman.add(peminjamanBaru); });` untuk menambah data ke state. Pemanggilan `setState` tersebut memicu metode `build()` berjalan ulang dan menjalankan operasi **Read** melalui `ListView.builder` yang membaca `_riwayatPeminjaman.length` serta `_riwayatPeminjaman[index]` untuk merender daftar riwayat peminjaman terbaru ke layar.