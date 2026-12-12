# Tugas 3 — Halaman Aplikasi Sederhana (Struktur Flutter & Widget)

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | Gilang Nugraha Priyadi |
| **NPM** | 240160222059 |
| **Kelas** | SI-VIIB |
| **Mata Kuliah** | Pemrograman Aplikasi Bergerak (USA-WP2360241) |
| **Domain Pilihan** | Usaha Mikro — Generasi Coffee |

---

## 1. Deskripsi Halaman Aplikasi

Halaman utama **Generasi Coffee — Katalog Menu** dirancang sebagai antarmuka awal bagi pelanggan untuk melihat daftar minuman kopi, non-kopi, dan *pastry* beserta harga serta status ketersediaannya secara ringkas. Struktur aplikasi dibangun menggunakan `MaterialApp` dan `Scaffold` yang terdiri atas `AppBar` di bagian atas, area konten utama (`body`) yang dibungkus `Padding`, serta tombol aksi mengambang (`FloatingActionButton.extended`) di pojok kanan bawah untuk menuju ringkasan pesanan. Pada bagian konten utama, tata letak menggabungkan `Column` sebagai kerangka vertikal utama, `Stack` untuk menampilkan kartu sapaan pelanggan dengan lencana status kedai (`BUKA`) di sudut kanan atas, serta `Expanded` yang membungkus `ListView.builder` untuk menampilkan 6 item menu di mana setiap barisnya disusun secara horizontal menggunakan `Row`.

---

## 2. Diagram Widget Tree

*(File sumber diagram `widget-tree.mmd` dan hasil ekspor `widget-tree.png` terlampir pada direktori yang sama)*

```mermaid
flowchart TD
    A["runApp(GenerasiCoffeeApp)"] --> B["GenerasiCoffeeApp : StatelessWidget"]
    B --> C["MaterialApp<br>(title: Generasi Coffee — Katalog Menu)"]
    C --> D["KatalogMenuHalaman : StatelessWidget"]
    D --> E["Scaffold"]
    E --> F1["AppBar<br>(Text: Generasi Coffee — Menu)"]
    E --> F2["body: Padding"]
    E --> F3["FloatingActionButton.extended<br>(Icon + Text: Pesanan)"]
    F2 --> G["Column"]
    G --> H1["Stack (Banner Sapaan)"]
    G --> H2["Text (Daftar Katalog Menu Hari Ini)"]
    G --> H3["Expanded → ListView.builder"]
    H1 --> I1["Container → Column → Text"]
    H1 --> I2["Positioned → Container (Badge BUKA)"]
    H3 --> J["MenuItemCard (Card → Padding → Row)"]
    J --> K1["CircleAvatar (Icon local_cafe)"]
    J --> K2["Expanded → Column (Nama & Kategori)"]
    J --> K3["Column (Harga & Status Tersedia/Habis)"]
```

---

## 3. Tangkapan Layar Hasil Halaman Aplikasi

![Screenshot Halaman Aplikasi Generasi Coffee](screenshot-halaman.png)

---

## 4. Refleksi

Widget layout yang paling sulit saya rangkai adalah kombinasi `ListView.builder` di dalam `Column` serta penggunaan `Row` untuk menyusun baris kartu menu. Pada awalnya, menempatkan `ListView.builder` secara langsung sebagai anak `Column` memicu error `RenderFlex overflow` karena tinggi daftar tidak dibatasi, sehingga harus dibungkus menggunakan widget `Expanded` agar ruang layar terbagi secara proporsional. Selain itu, pada widget `Row` di dalam kartu menu, teks nama minuman yang panjang sempat mendesak kolom harga di sisi kanan hingga akhirnya saya membungkus kolom teks tengah dengan `Expanded`.