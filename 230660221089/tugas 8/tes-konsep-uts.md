# Tes Konsep UTS — Intan Nurdewi Sekarnasih 230660221089

## Soal 1 — Konsep Aplikasi Bergerak dalam SI (CPMK-1)
1. Karakteristik: Mobilitas dan aksesibilitas di mana saja
   Contoh penerapan: [Jelaskan bagaimana mahasiswa dapat mengajukan surat dari koridor kampus tanpa harus datang ke loket tata usaha]

2. Karakteristik: Sesi penggunaan singkat dan interaksi layar sentuh
   Contoh penerapan: [Jelaskan pengisian formulir singkat dan pengecekan status surat secara instan dalam hitungan detik]

3. Karakteristik: Notifikasi perangkat secara langsung
   Contoh penerapan: [Jelaskan pemanfaatan notifikasi push saat surat selesai diproses sehingga mahasiswa tidak perlu bolak-balik mengecek ke loket]

## Soal 2 — Dasar Pemrograman Dart (CPMK-1)
- List<String> daftarSurat = []: [Jelaskan bahwa ini adalah struktur koleksi bertipe String untuk menampung daftar nama surat yang diinisialisasi kosong]
- Parameter String jenis: [Jelaskan fungsi parameter masukan bertipe String untuk menerima jenis surat yang akan ditambahkan ke fungsi]
- jenis.isEmpty: [Jelaskan pengecekan kondisi boolean apakah string yang dikirim bernilai kosong atau tidak memiliki karakter]
- return pada kondisi error: [Jelaskan bahwa return menghentikan eksekusi fungsi lebih awal agar baris kode add di bawahnya tidak dijalankan saat input kosong]
- daftarSurat.add(jenis): [Jelaskan method koleksi List untuk menambahkan elemen baru ke posisi akhir daftar]
- Perulangan for: [Jelaskan iterasi indeks dari 0 hingga panjang daftar dikurangi 1 untuk mencetak seluruh elemen beserta nomor urutnya]

Kesalahan umum bila validasi isEmpty dihapus:
[Jelaskan bahwa string kosong tetap masuk ke dalam daftar melalui add(), sehingga saat ditampilkan muncul baris bernomor tanpa teks jenis surat dan merusak integritas data]

## Soal 3 — Struktur Flutter dan Widget (CPMK-1)
- MaterialApp: [Jelaskan sebagai widget akar aplikasi yang mengatur tema Material Design, judul, dan navigasi awal]
- Scaffold: [Jelaskan sebagai kerangka tata letak dasar satu halaman yang menyediakan slot appBar, body, dan tombol aksi]
- AppBar: [Jelaskan sebagai bilah header di bagian atas layar untuk menampilkan judul halaman]
- Column: [Jelaskan sebagai widget tata letak yang menyusun widget anak secara vertikal dari atas ke bawah]
- Text: [Jelaskan sebagai widget untuk menampilkan string instruksi atau label pada layar]
- ListView.builder: [Jelaskan sebagai widget daftar yang dapat digulir dan merender item secara dinamis sesuai jumlah data]

Masalah bila ListView.builder di dalam Column tanpa Expanded:
Penyebab: [Jelaskan bahwa Column memberikan batasan tinggi tak terbatas kepada anaknya, sedangkan ListView.builder juga mencoba mengambil ruang vertikal tak terbatas sehingga terjadi konflik ukuran layout / unbounded height error]
Perbaikan: [Jelaskan pembungkusan ListView.builder di dalam widget Expanded agar daftar mengambil sisa ruang layar yang tersedia di dalam Column]

## Soal 4 — Analisis Kebutuhan dan User Flow (CPMK-2)
Klasifikasi dan prioritas:

| No. | Permintaan | Fungsional/Nonfungsional | Prioritas MoSCoW | Alasan |
|:---:|:-----------|:-------------------------|:----------------:|:-------|
| 1   | Mengajukan surat keterangan aktif kuliah | Kebutuhan Fungsional | Must | [Jelaskan bahwa ini merupakan fungsi inti proses bisnis pengajuan surat agar aplikasi dapat digunakan] |
| 2   | Melihat status pengajuan saya | Kebutuhan Fungsional | Must | [Jelaskan bahwa pemantauan status wajib ada agar mahasiswa mengetahui hasil proses pengajuan tanpa datang ke loket] |
| 3   | Menerima notifikasi saat surat siap diambil | Kebutuhan Fungsional | Could | [Jelaskan bahwa fitur ini memberikan nilai tambah kenyamanan, tetapi mahasiswa tetap dapat memantau status melalui halaman daftar pada tahap awal MVP] |

User flow untuk kebutuhan Must:
1. [Mulai: Mahasiswa membuka aplikasi mobile pengajuan surat]
2. [Membuka halaman utama dan memilih menu ajukan surat baru]
3. [Mengisi formulir pengajuan surat keterangan aktif kuliah]
4. [Menekan tombol kirim pengajuan]
5. [Keputusan: Apakah data formulir valid? Jika tidak valid, tampilkan pesan kesalahan pada kolom dan kembali ke langkah 3]
6. [Jika valid, sistem menyimpan pengajuan dengan status Menunggu]
7. [Tujuan tercapai: Sistem menampilkan konfirmasi dan pengajuan tampil pada daftar status]

## Soal 5 — UI/UX Mobile (CPMK-2)
1. Prinsip: Hierarki visual dan keterbacaan
   Keputusan desain: [Jelaskan penggunaan Card dan ListTile dengan judul surat bertulisan tebal dan status berupa label Chip berwarna kontras]
   Alasan: [Jelaskan agar 20 jenis surat mudah dipindai secara cepat pada layar ponsel yang berukuran kecil]

2. Prinsip: Ukuran target sentuh yang memadai
   Keputusan desain: [Jelaskan pemberian jarak antar-kartu serta tombol ajukan dengan tinggi minimal 48 dp atau area tekan kartu yang luas]
   Alasan: [Jelaskan untuk mencegah kesalahan ketuk jari saat pengguna mengoperasikan aplikasi dengan satu tangan]

3. Prinsip: Efisiensi sesi penggunaan singkat
   Keputusan desain: [Jelaskan penambahan kolom pencarian cepat di bagian atas daftar]
   Alasan: [Jelaskan agar mahasiswa dapat langsung menemukan 1 dari 20 jenis surat dalam beberapa detik tanpa menggulir seluruh daftar]

## Soal 6 — Navigasi dan Interaksi (CPMK-2)
Metode navigasi dan kapan digunakan:
- push: [Jelaskan penggunaan Navigator.push untuk berpindah maju ke layar baru dengan meletakkan route secara langsung ke atas tumpukan stack]
- pushNamed: [Jelaskan penggunaan Navigator.pushNamed untuk berpindah maju ke layar tujuan menggunakan nama route yang sudah terdaftar terpusat pada MaterialApp]
- pop: [Jelaskan penggunaan Navigator.pop untuk menutup layar aktif paling atas pada stack dan kembali ke layar sebelumnya]

Pengiriman data jenis surat ke halaman form:
[Jelaskan pengiriman objek atau string jenis surat melalui parameter arguments pada pushNamed, lalu membacanya di layar tujuan menggunakan ModalRoute.of(context)?.settings.arguments disertai pemeriksaan tipe data dengan operator is]

Feedback setelah form dikirim:
[Jelaskan urutan validasi form dengan _formKey.currentState!.validate(), kemudian menampilkan pesan konfirmasi melalui ScaffoldMessenger.of(context).showSnackBar(...) sebelum menutup layar form dengan Navigator.pop]

## Soal 7 — Model Data dan State (CPMK-3)
Mengapa setiap field bersifat final:
[Jelaskan prinsip immutability agar data objek tidak berubah secara tidak sengaja setelah dibuat; perubahan status dilakukan dengan membentuk objek baru]
Mengapa id wajib ada:
[Jelaskan bahwa id menjadi pengenal unik permanen setiap transaksi agar operasi pembaruan dan penghapusan selalu tepat sasaran meski isi atau urutan daftar berubah]

Perbedaan StatelessWidget dan StatefulWidget:
[Jelaskan bahwa StatelessWidget bersifat statis dan tidak menyimpan state yang berubah selama widget hidup, sedangkan StatefulWidget memiliki objek State yang dapat menyimpan data dinamis dan membangun ulang tampilan]
Halaman daftar menggunakan: StatefulWidget
Alasan: [Jelaskan bahwa daftar pengajuan surat mengalami perubahan data secara dinamis saat pengguna menambah, mengubah status, atau menghapus pengajuan]

Fungsi setState:
[Jelaskan bahwa setState memberi tahu framework Flutter bahwa state internal telah berubah sehingga metode build() perlu dijalankan ulang]
Apa yang terjadi bila data ditambah tanpa setState:
[Jelaskan bahwa item baru sebenarnya masuk ke dalam variabel List di memori, tetapi antarmuka layar tidak diperbarui sehingga pengguna tidak melihat data baru tersebut]

## Soal 8 — CRUD Lokal (CPMK-3)
| Operasi | Method List / mekanisme |
|:--------|:------------------------|
| Create  | [Sebutkan method add() pada List di dalam setState untuk menyisipkan objek baru] |
| Read    | [Sebutkan pembacaan panjang data dengan length dan akses indeks pada ListView.builder] |
| Update  | [Sebutkan pencarian posisi menggunakan indexWhere((item) => item.id == id) lalu mengganti elemen pada indeks tersebut dengan objek baru di dalam setState] |
| Delete  | [Sebutkan penghapusan elemen menggunakan removeWhere((item) => item.id == id) di dalam setState setelah konfirmasi dialog] |

Mengapa id digunakan sebagai kunci update dan delete:
[Jelaskan bahwa id bersifat unik dan tetap melekat pada satu data tertentu]
Konsekuensi bila index digunakan sebagai kunci:
[Jelaskan bahwa ketika satu elemen dihapus, indeks seluruh elemen setelahnya bergeser maju, sehingga operasi update atau delete berikutnya berisiko mengubah atau menghapus data milik pengguna lain]

## Soal 9 — Persistensi Data Lokal (CPMK-3)
Perbedaan in-memory dan persistensi:
[Jelaskan bahwa penyimpanan in-memory hanya menyimpan data di RAM selama aplikasi berjalan dan hilang saat aplikasi ditutup, sedangkan persistensi dengan shared_preferences menulis data ke penyimpanan lokal perangkat sehingga tetap bertahan saat aplikasi dibuka kembali]

Mengapa operasi shared_preferences asinkron (Future):
[Jelaskan bahwa membaca dan menulis ke penyimpanan perangkat melibatkan proses input-output disk yang membutuhkan waktu, sehingga berjalan secara asinkron agar tidak memblokir thread utama antarmuka pengguna]
Apa yang terjadi bila await diabaikan:
[Jelaskan bahwa eksekusi kode akan langsung lanjut ke baris berikutnya sebelum proses penulisan ke penyimpanan selesai, sehingga data berisiko gagal tersimpan apabila layar atau aplikasi segera ditutup]

Contoh situasi in-memory sudah cukup:
[Berikan contoh seperti penyaringan kata kunci pencarian sementara atau penyimpanan data saat mengisi langkah formulir]
Contoh situasi persistensi mutlak diperlukan:
[Berikan contoh seperti menyimpan riwayat pengajuan surat atau token sesi login agar tidak hilang saat aplikasi ditutup]

## Soal 10 — Integrasi Konsep Lintas Pertemuan (CPMK-1 s.d. CPMK-3)
1. Arsitektur:
   Hubungan aplikasi mobile, penyimpanan lokal, dan backend Sistem Informasi:
   [Jelaskan bagaimana aplikasi Flutter bertindak sebagai antarmuka klien di ponsel mahasiswa, penyimpanan lokal menyimpan cache/preferensi di perangkat, dan backend SI mengelola basis data pusat katalog buku serta transaksi peminjaman melalui pertukaran data API]

2. Kebutuhan & Alur:
   Dua kebutuhan Must have:
   [Tuliskan F-01: Mahasiswa dapat melihat daftar ketersediaan buku perpustakaan; dan F-02: Mahasiswa dapat mengajukan peminjaman buku yang tersedia]
   Alur pengguna dari membuka aplikasi hingga tugas selesai:
   [Jelaskan langkah mulai dari membuka layar katalog buku -> memilih buku -> mengecek status ketersediaan -> mengisi form peminjaman -> validasi input -> data tersimpan dan muncul di riwayat peminjaman]

3. Struktur Komponen:
   Halaman katalog dan form peminjaman, serta navigasi antarhalaman:
   [Jelaskan penggunaan MaterialApp dengan routes '/' untuk halaman katalog yang memakai Scaffold, AppBar, dan ListView.builder, serta route '/form' untuk halaman peminjaman yang memakai Form dan TextFormField; perpindahan maju memakai Navigator.pushNamed dengan arguments data buku dan kembali memakai Navigator.pop]

4. Data & State:
   Definisi model data Buku (minimal 4 field):
   [Tuliskan class Buku dengan field final String id, final String judul, final String penulis, dan final String status beserta konstruktor required]
   Cara operasi Create (meminjam) dan Read (melihat riwayat) dikelola dalam state:
   [Jelaskan penyimpanan List<Buku> atau List<Peminjaman> pada State di StatefulWidget; saat form valid dikirim, objek baru ditambahkan dengan add() di dalam setState (Create), dan ListView.builder membaca state tersebut untuk menampilkan riwayat terbaru (Read)]