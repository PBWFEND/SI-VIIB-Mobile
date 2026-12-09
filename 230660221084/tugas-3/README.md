# Tugas 3 — Halaman Aplikasi Sederhana

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Mata Kuliah** | USA-WP2360241 — Pemrograman Aplikasi Bergerak |
| **Domain Sistem Informasi** | Usaha Mikro Dimsum Mentai |
| **Nama Aplikasi** | **Kumo Mentai** |

---

## 1. Deskripsi Halaman

Halaman utama aplikasi **Kumo Mentai** dirancang sebagai halaman katalog menu harian usaha mikro dimsum mentai yang memudahkan pelanggan melihat daftar paket menu, varian saus mentai, harga, serta sisa stok porsi yang tersedia secara ringkas. Struktur halaman dibangun menggunakan `MaterialApp` dan `Scaffold` dengan bilah judul `AppBar` di bagian atas, konten utama di dalam `Padding` dan `Column`, serta tombol aksi mengambang `FloatingActionButton.extended` di pojok kanan bawah untuk memulai pemesanan. Pada area konten utama, kombinasi layout `Stack` dan `Positioned` digunakan untuk menampilkan kartu banner promosi toko beserta lencana status *Open PO*, diikuti oleh `Row` sebagai header daftar menu dan `ListView.builder` di dalam `Expanded` untuk merender 6 entri menu dimsum mentai secara efisien dan dapat digulir.

---

## 2. Diagram Widget Tree

Struktur hierarki widget dari titik masuk `runApp` hingga komponen terdalam pada halaman utama **Kumo Mentai** ditunjukkan pada diagram berikut (file sumber: `widget-tree.mmd`):

![Widget Tree Kumo Mentai](widget-tree.png)

---

## 3. Tangkapan Layar Halaman Aplikasi

Berikut adalah hasil tampilan halaman utama aplikasi **Kumo Mentai** saat dijalankan:

![Tangkapan Layar Halaman Kumo Mentai](screenshot-halaman.png)

---

## 4. Refleksi

Widget layout yang paling sulit saya rangkai pada halaman utama **Kumo Mentai** adalah kombinasi `ListView.builder` di dalam `Column` serta pengaturan lapisan `Stack` dengan `Positioned`. Kesulitan tersebut muncul karena penempatan `ListView.builder` secara langsung di dalam `Column` sempat memicu error `RenderFlex overflow` akibat tinggi daftar yang tidak terbatas, sehingga harus dibungkus menggunakan `Expanded` agar ruang vertikal terbagi dengan benar. Selain itu, saat menyusun `Row` untuk setiap kartu menu, saya perlu membungkus `Column` detail nama dan varian dimsum menggunakan `Expanded` agar teks yang panjang otomatis turun ke baris berikutnya dan tidak melebar keluar batas layar.