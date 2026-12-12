# Model Data — Generasi Coffee Mobile

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | Gilang Nugraha Priyadi |
| **NPM** | 240160222059 |
| **Kelas** | SI-VIIB |
| **Domain Pilihan** | Usaha Mikro — Generasi Coffee |

---

## 1. Daftar Entitas Data Utama (`DataPesananKopi`)

Entitas utama yang dikelola pada tahap MVP awal adalah **`DataPesananKopi`**, yang merepresentasikan satu transaksi pesanan minuman pelanggan yang masuk ke antrean barista (merujuk kebutuhan `F-01` hingga `F-06` pada Tugas 4):

| Entitas | Nama Field | Tipe Data | Kebutuhan Terpenuhi | Sumber Nilai |
| :--- | :--- | :---: | :---: | :--- |
| `DataPesananKopi` | `id` | `String` | F-03, F-04, F-05, F-06 | **Sistem** (dibangkitkan otomatis menggunakan timestamp `ORD-${DateTime.now().millisecondsSinceEpoch}` agar unik untuk kunci Update/Delete). |
| `DataPesananKopi` | `namaPemesan` | `String` | F-03, F-05 | **Form Input** (diisi pelanggan/kasir berupa nama pelanggan dan nomor meja). |
| `DataPesananKopi` | `namaMenu` | `String` | F-01, F-03, F-05 | **Form Input** (dipilih/diisi pelanggan berdasarkan katalog menu Generasi Coffee). |
| `DataPesananKopi` | `varian` | `String` | F-02, F-05 | **Form Input** (kustomisasi suhu `Hot`/`Ice` dan tingkat gula `Normal`/`Less Sugar`). |
| `DataPesananKopi` | `jumlah` | `int` | F-02, F-03 | **Form Input** (angka jumlah cup pesanan yang dikonversi dari input teks tervalidasi). |
| `DataPesananKopi` | `status` | `String` | F-04, F-06 | **Sistem & Aksi Barista** (nilai awal `'Menunggu Konfirmasi'`, kemudian diperbarui menjadi `'Sedang Diracik'` dan `'Siap Diambil'`). |

---

## 2. Penjelasan Struktur Model dan Sumber Nilai

1. **Immutability (`final`) dan `required`:** Seluruh field pada class `DataPesananKopi` dideklarasikan sebagai `final` dengan parameter konstruktor `required` untuk menjamin tidak ada entitas pesanan yang tercipta dalam kondisi data tidak lengkap. Saat status pesanan diperbarui oleh barista (`F-06`), sistem membuat instance `DataPesananKopi` baru dengan `id` yang tetap sama untuk menggantikan objek lama di dalam `List`.
2. **Representasi Teks (`toString`):** Method `toString()` di-*override* untuk mengembalikan ringkasan pesanan terformat (`Pesanan #id: namaPemesan — jumlahx namaMenu (varian) [status]`), sehingga memudahkan inspeksi data saat debugging maupun pencatatan log.
3. **Keterkaitan dengan Backend Lanjutan:** Pada tahap Pertemuan 7, penyimpanan entitas `DataPesananKopi` dikelola secara lokal di perangkat (*in-memory state*). Kebutuhan sinkronisasi antrean secara *real-time* antara perangkat pelanggan dan tablet barista (`F-05` & `F-06` lintas perangkat) dicatat sebagai kandidat integrasi REST API pada Pertemuan 9–10.