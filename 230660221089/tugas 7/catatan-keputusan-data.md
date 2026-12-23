# Catatan Keputusan Data — LabKit Mobile

- **Nama**: Intan Nurdewi Sekarnasih
- **NIM**: 230660221089
- **Kelas**: SI-VIIB

---

| Keputusan | Pilihan Anda | Alasan (Merujuk Kebutuhan) |
|:----------|:-------------|:---------------------------|
| **Field model** | Menggunakan 6 field `final` pada class `DataPengajuan` (`id`, `namaAlat`, `tanggalPinjam`, `durasiJam`, `keperluan`, `status`) | Seluruh field diturunkan langsung dari kebutuhan **F-01**, **F-03**, **F-04**, dan **F-05** pada Tugas 4 tanpa atribut berlebih, sehingga struktur data ringkas dan konsisten antarlayar[cite: 17, 18]. |
| **Kunci data (`id`)** | Menggunakan stempel waktu `DateTime.now().millisecondsSinceEpoch.toString()` sebagai `id` unik bertipe `String` | Menjamin setiap transaksi pengajuan memiliki identitas unik yang tetap meskipun urutan item dalam `List` berubah akibat operasi penambahan atau penghapusan data[cite: 17, 18]. |
| **Operasi CRUD per kebutuhan** | **Create** (`add`) untuk **F-03**, **Read** (`ListView.builder`) untuk **F-04**, **Update** (`indexWhere` + penggantian objek) untuk **F-05**, dan **Delete** (`removeWhere` + `AlertDialog`) untuk pembatalan pengajuan | Memenuhi seluruh siklus pengelolaan data pengajuan peminjaman alat secara lokal dari antarmuka pengguna dengan sinkronisasi tampilan otomatis melalui `setState`[cite: 17, 18]. |
| **Keputusan persistensi** | Menggunakan penyimpanan lokal **in-memory** (`List` pada `State`) pada tahap MVP awal tanpa package eksternal | Memastikan aplikasi ringan, dapat diuji lintas lingkungan (DartPad maupun Flutter SDK Web) sesuai cakupan MVP Pertemuan 7, sementara sinkronisasi permanen antar-perangkat (mahasiswa dan laboran) dicatat sebagai kandidat integrasi backend REST API pada pertemuan berikutnya[cite: 17, 18]. |