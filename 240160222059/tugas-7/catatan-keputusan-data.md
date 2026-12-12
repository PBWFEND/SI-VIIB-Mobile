# Catatan Keputusan Pengelolaan Data — Generasi Coffee Mobile

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | Gilang Nugraha Priyadi |
| **NPM** | 240160222059 |
| **Kelas** | SI-VIIB |
| **Domain Pilihan** | Usaha Mikro — Generasi Coffee |

---

## Tabel Keputusan Pengelolaan Data Lokal

| Keputusan | Pilihan Rancangan | Alasan (Merujuk Dokumen Kebutuhan Tugas 4 & Prinsip State) |
| :--- | :--- | :--- |
| **Field model (`DataPesananKopi`)** | Mendefinisikan enam field `final`: `id`, `namaPemesan`, `namaMenu`, `varian`, `jumlah`, dan `status`. | Setiap field diturunkan langsung dari alur transaksi pemesanan (`F-02`, `F-03`) dan pemantauan antrean barista (`F-04`, `F-05`, `F-06`), tanpa menyertakan atribut yang tidak relevan dengan proses bisnis kedai. |
| **Kunci data (`id`)** | Menggunakan string unik berbasis waktu (`ORD-${DateTime.now().millisecondsSinceEpoch}`) serta pencarian menggunakan `indexWhere` dan `removeWhere` berbasis `id`. | Mencegah kesalahan pergeseran posisi (*index shift*) saat item di tengah daftar dihapus atau diperbarui, sehingga operasi Update dan Delete selalu tepat sasaran. |
| **Operasi CRUD per kebutuhan** | **Create** via form tambah pesanan (`F-02`, `F-03`), **Read** via `ListView.builder` (`F-04`, `F-05`), **Update** status racikan (`F-06`), dan **Delete** dengan konfirmasi `AlertDialog`. | Memenuhi seluruh siklus hidup data transaksi *Must have* di antarmuka pengguna sekaligus mencegah penghapusan data pesanan secara tidak sengaja melalui dialog konfirmasi. |
| **Keputusan persistensi & state** | Menggunakan `StatefulWidget` + `setState` pada `List<DataPesananKopi>` (*in-memory*) agar kompatibel lintas jalur verifikasi (Chrome & DartPad), dengan catatan persistensi `shared_preferences` untuk penyimpanan riwayat lokal (`F-07`). | Menjamin antarmuka selalu sinkron setiap kali data ditambah, diubah, atau dihapus, serta menjaga kode tetap berjalan bersih tanpa ketergantungan *package* eksternal pada tahap pengujian MVP awal. |