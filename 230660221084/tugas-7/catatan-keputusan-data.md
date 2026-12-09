# Catatan Keputusan Data — Kumo Mentai

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Domain Sistem Informasi** | Usaha Mikro Dimsum Mentai (**Kumo Mentai**) |

---

## Tabel Keputusan Pengelolaan Data Lokal

| Keputusan | Pilihan Anda | Alasan (Merujuk Kebutuhan dan Prinsip Pengelolaan Data) |
| :--- | :--- | :--- |
| **Field model (`DataPesananMentai`)** | Mendefinisikan 9 field bertipe `final` dengan konstruktor `required` (`id`, `namaPemesan`, `namaMenu`, `varianSausPedas`, `jumlahPorsi`, `hargaSatuan`, `totalHarga`, `metodeDanAlamat`, `statusPesanan`) serta metode `toString()` | Setiap field diturunkan langsung dari kebutuhan fungsional *Must have* pada Tugas 4 (`F-01` s.d. `F-05`) sehingga seluruh informasi transaksi dan produksi dapur tersimpan lengkap dalam satu objek tanpa ada data pesanan yang tertinggal. |
| **Kunci data (`id`)** | Menggunakan *timestamp* milidetik unik (`DateTime.now().millisecondsSinceEpoch.toString()`) sebagai `id` pada setiap objek `DataPesananMentai` | Penggunaan `id` unik mencegah kesalahan sasaran saat operasi Update (`indexWhere`) dan Delete (`removeWhere`) dijalankan, karena posisi *index* dalam `List` dapat bergeser setiap kali ada pesanan yang dihapus. |
| **Operasi CRUD per kebutuhan** | **Create** (`_daftarPesanan.add` dari form checkout untuk `F-02`, `F-03`), **Read** (`ListView.builder` membaca state `_daftarPesanan` untuk `F-04`), **Update** (`indexWhere` + penggantian objek baru saat mengubah tahapan status untuk `F-05`), dan **Delete** (`removeWhere` + konfirmasi `AlertDialog` untuk pembatalan pesanan) | Memenuhi seluruh siklus pengelolaan pesanan harian pada usaha mikro Kumo Mentai sekaligus menjaga keamanan aksi penghapusan melalui dialog konfirmasi dan menjaga sinkronisasi tampilan menggunakan `setState`. |
| **Keputusan persistensi** | Menggunakan penyimpanan lokal *in-memory* berbasis `List` pada `State` untuk tahap MVP awal Pertemuan 7 (tanpa package eksternal agar kompatibel dengan DartPad dan target web), sementara sinkronisasi data lintas perangkat antara pelanggan dan admin dapur dicatat sebagai kandidat integrasi backend REST API (Pertemuan 9–10) | Memastikan MVP awal dapat diuji cepat pada dua jalur verifikasi tanpa ketergantungan paket tambahan, sekaligus mengidentifikasi batas data lokal bahwa status pesanan yang diperbarui admin dapur nantinya memerlukan penyimpanan terpusat agar terbaca di perangkat pelanggan. |