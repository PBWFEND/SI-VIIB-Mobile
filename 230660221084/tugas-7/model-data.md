# Model Data — Kumo Mentai

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Domain Sistem Informasi** | Usaha Mikro Dimsum Mentai (**Kumo Mentai**) |

---

## 1. Daftar Entitas Data Utama (`DataPesananMentai`)

Entitas utama yang dikelola secara lokal pada MVP aplikasi **Kumo Mentai** adalah **`DataPesananMentai`**, yang merepresentasikan satu transaksi pesanan dimsum mentai pelanggan sesuai kebutuhan fungsional *Must have* (`F-01` hingga `F-05`) pada Tugas 4:

| Entitas | Nama Field | Tipe Data | Kebutuhan yang Dipenuhi (Tugas 4) | Sumber Nilai |
| :--- | :--- | :--- | :--- | :--- |
| `DataPesananMentai` | `id` | `String` | `F-03`, `F-04`, `F-05` | **Sistem** (`DateTime.now().millisecondsSinceEpoch.toString()`) |
| `DataPesananMentai` | `namaPemesan` | `String` | `F-03` | **Form** (input pengguna pada form pemesanan) |
| `DataPesananMentai` | `namaMenu` | `String` | `F-01`, `F-02` | **Form** (pilihan item menu dimsum mentai) |
| `DataPesananMentai` | `varianSausPedas` | `String` | `F-02` | **Form** (pilihan varian saus mentai & level pedas) |
| `DataPesananMentai` | `jumlahPorsi` | `int` | `F-02` | **Form** (input jumlah porsi yang dipesan) |
| `DataPesananMentai` | `hargaSatuan` | `int` | `F-01`, `F-02` | **Sistem** (harga standar per porsi pada katalog menu) |
| `DataPesananMentai` | `totalHarga` | `int` | `F-02` | **Perhitungan** (`jumlahPorsi * hargaSatuan`) |
| `DataPesananMentai` | `metodeDanAlamat` | `String` | `F-03` | **Form** (pilihan ambil di tempat atau alamat antar) |
| `DataPesananMentai` | `statusPesanan` | `String` | `F-03`, `F-04`, `F-05` | **Sistem** (awal: `"Menunggu Konfirmasi"`, diubah via aksi Update) |

---

## 2. Penjelasan Kebutuhan dan Asal Nilai Setiap Field

1. **`id` (`String` — dari Sistem):** Dihasilkan otomatis oleh sistem menggunakan *timestamp* milidetik saat pesanan dibuat agar setiap objek pesanan memiliki kunci unik yang tidak berubah meskipun urutan daftar berubah akibat penghapusan data (`F-03`, `F-05`).
2. **`namaPemesan` (`String` — dari Form):** Diisi langsung oleh pelanggan pada form pemesanan untuk mengidentifikasi pemilik pesanan saat pengambilan di tempat maupun pengantaran (`F-03`).
3. **`namaMenu` (`String` — dari Form):** Diisi berdasarkan menu dimsum mentai yang dipilih pelanggan dari katalog (`F-01`, `F-02`).
4. **`varianSausPedas` (`String` — dari Form):** Mencatat kombinasi saus mentai dan tingkat kepedasan secara terstruktur agar tidak terjadi kesalahan produksi di dapur (`F-02`).
5. **`jumlahPorsi` (`int` — dari Form):** Menyimpan banyaknya porsi yang dipesan pelanggan untuk kebutuhan produksi dapur dan perhitungan biaya (`F-02`).
6. **`hargaSatuan` (`int` — dari Sistem):** Menetapkan harga dasar per porsi (`Rp25.000`) sebagai acuan nilai satuan pesanan (`F-01`, `F-02`).
7. **`totalHarga` (`int` — dari Perhitungan):** Dihitung otomatis oleh sistem melalui perkalian `jumlahPorsi * hargaSatuan` sehingga total tagihan pelanggan akurat tanpa perhitungan manual (`F-02`).
8. **`metodeDanAlamat` (`String` — dari Form):** Menyimpan pilihan layanan (ambil di tempat atau antar ke alamat tujuan) untuk keperluan distribusi pesanan (`F-03`).
9. **`statusPesanan` (`String` — dari Sistem & Aksi Update):** Ditetapkan oleh sistem bernilai awal `"Menunggu Konfirmasi"` saat pesanan dibuat (`F-03`), lalu diperbarui secara berurutan (`"Dikukus & Di-torch"`, `"Siap Diambil / Diantar"`, `"Selesai"`) untuk memantau progres dapur (`F-04`, `F-05`).