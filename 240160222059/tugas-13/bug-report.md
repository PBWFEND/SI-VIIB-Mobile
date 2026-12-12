# Laporan Debugging, Perbaikan Bug, dan Uji Regresi — Tugas 13

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | Gilang Nugraha Priyadi |
| **NPM** | 240160222059 |
| **Kelas** | SI-VIIB |
| **Domain Pilihan** | Usaha Mikro — Generasi Coffee |

---

## Bug 1 — Duplikasi Pesanan Akibat Double Tap pada Tombol Simpan (`BUG-01`)

| Bagian | Isi |
| :--- | :--- |
| **ID Bug** | `BUG-01` |
| **Skenario Reproduksi** | 1. Buka halaman pemesanan Generasi Coffee.<br>2. Isi seluruh kolom form dengan data valid.<br>3. Tekan tombol **Simpan Pesanan** dua kali secara cepat saat proses asynchronous (`Future.delayed` / HTTP request) sedang berjalan. |
| **Expected Result** | Tombol simpan dinonaktifkan selama proses penyimpanan berlangsung sehingga hanya **satu** item pesanan yang masuk ke daftar antrean. |
| **Actual Result** | Sebelum perbaikan, kedua klik memicu eksekusi `_simpanPesanan()` secara bersamaan sehingga tercipta **dua** item pesanan identik di dalam daftar antrean. |
| **Dugaan Penyebab** | Properti `onPressed` pada `FilledButton` tetap terhubung ke `_simpanPesanan` tanpa variabel status kunci (*loading guard*) selama operasi asynchronous berlangsung. |
| **Perbaikan** | Menambahkan variabel state `bool _sedangMenyimpan = false`, menambahkan penjaga awal `if (_sedangMenyimpan) return;`, serta mengatur `onPressed: _sedangMenyimpan ? null : _simpanPesanan` dengan label tombol `'Menyimpan...'` pada `lib/main.dart`. |
| **Test Regresi** | • **Widget Test Otomatis:** `WT-03 (Regresi BUG-01)` pada `test/widget_test.dart` → **Lulus (PASS)**.<br>• **Manual Test:** `TC-07` → **Lulus**.<br>• **Seluruh Test Lain (`UT-01` s.d. `WT-04`):** Dijalankan ulang melalui `flutter test` dan seluruhnya lulus tanpa regresi. |

---

## Bug 2 — Penghapusan Pesanan Berdasarkan Posisi Indeks List (`BUG-02`)

| Bagian | Isi |
| :--- | :--- |
| **ID Bug** | `BUG-02` |
| **Skenario Reproduksi** | 1. Tambahkan dua pesanan (`#1` dan `#2`).<br>2. Lakukan penghapusan item pertama ketika urutan daftar berubah atau difilter. |
| **Expected Result** | Item yang dihapus adalah item yang memiliki nomor ID pesanan sesuai tombol hapus yang ditekan. |
| **Actual Result** | Penghapusan berbasis `removeAt(index)` berisiko menghapus item yang keliru apabila urutan tampilan daftar tidak sama dengan urutan list sumber. |
| **Dugaan Penyebab** | Method hapus menerima parameter indeks tampilan (`index`) alih-alih pengenal unik entitas (`item.id`). |
| **Perbaikan** | Mengubah method penghapusan menjadi `_hapusPesananById(int idPesanan)` menggunakan `_daftarPesanan.removeWhere((item) => item.id == idPesanan)` pada `lib/main.dart`. |
| **Test Regresi** | • **Widget Test Otomatis:** `WT-04 (Regresi BUG-02)` pada `test/widget_test.dart` → **Lulus (PASS)**.<br>• **Manual Test:** `TC-08` → **Lulus**. |