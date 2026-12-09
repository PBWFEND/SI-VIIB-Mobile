# Laporan Debugging dan Perbaikan Bug — Tugas 13

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Domain Sistem Informasi** | Usaha Mikro Dimsum Mentai (**Kumo Mentai**) |

---

## Laporan Bug 1 — Duplikasi Pesanan Saat Tombol Simpan Ditekan Dua Kali

| Bagian | Penjelasan Detail |
| :--- | :--- |
| **ID Bug** | `BUG-01` |
| **Skenario Reproduksi** | 1. Buka halaman form pemesanan Kumo Mentai.<br>2. Isi seluruh kolom wajib dengan data valid (`Nabila Putri`, `081234567890`, `3` porsi).<br>3. Tekan tombol **Simpan Pesanan** dua kali secara cepat sebelum proses penyimpanan asinkron selesai. |
| **Expected Result** | Sistem hanya memproses satu kali penyimpanan, menonaktifkan tombol selama proses berjalan, dan menambahkan tepat **1** pesanan ke daftar. |
| **Actual Result** | Dua kartu pesanan yang identik masuk sekaligus ke dalam `Daftar Pesanan` sehingga menimbulkan pesanan ganda bagi dapur. |
| **Dugaan Penyebab** | Callback `onPressed: _simpanPesanan` pada `FilledButton` tetap aktif selama jeda proses asinkron (`Future.delayed` / request jaringan), dan fungsi `_simpanPesanan()` tidak memiliki variabel penjaga (*state guard*) untuk menolak pemanggilan ulang saat penyimpanan sedang berlangsung. |
| **Perbaikan** | Menambahkan state boolean `_sedangMenyimpan` pada `_HalamanPemesananTestingPageState`, menambahkan guard `if (_sedangMenyimpan) return;` di awal `_simpanPesanan()`, serta mengubah tombol simpan menjadi `onPressed: _sedangMenyimpan ? null : _simpanPesanan` dengan label `'Menyimpan...'`. |
| **Test Regresi** | **`TC-04` & `WT-03` (`pesanan_widget_test.dart`):** Menguji tap ganda cepat pada `button_simpan_pesanan`; hasil terverifikasi `Daftar Pesanan (1)` dan `flutter test` lulus (`All tests passed!`). |

### Cuplikan Perubahan Kode (`BUG-01`)

```dart
// SEBELUM PERBAIKAN (Tombol tetap aktif selama proses penyimpanan):
FilledButton.icon(
  onPressed: _simpanPesanan,
  icon: const Icon(Icons.save_outlined),
  label: const Text('Simpan Pesanan'),
)

// SESUDAH PERBAIKAN (Tombol dinonaktifkan & dijaga state _sedangMenyimpan):
FilledButton.icon(
  key: const Key('button_simpan_pesanan'),
  onPressed: _sedangMenyimpan ? null : _simpanPesanan,
  icon: _sedangMenyimpan
      ? const SizedBox(
          width: 16,
          height: 16,
          child: CircularProgressIndicator(strokeWidth: 2),
        )
      : const Icon(Icons.save_outlined),
  label: Text(_sedangMenyimpan ? 'Menyimpan...' : 'Simpan Pesanan'),
)
```

---

## Laporan Bug 2 — Penghapusan Item Keliru Setelah Urutan Daftar Diubah

| Bagian | Penjelasan Detail |
| :--- | :--- |
| **ID Bug** | `BUG-02` |
| **Skenario Reproduksi** | 1. Tambahkan dua pesanan berbeda (`#1 Rani` dan `#2 Dina`).<br>2. Tekan tombol **Balik Urutan Daftar** sehingga posisi tampilan daftar menjadi `#2 Dina` di atas dan `#1 Rani` di bawah.<br>3. Tekan tombol hapus pada baris pesanan `#1 Rani`. |
| **Expected Result** | Pesanan `#1 Rani` terhapus dari daftar dan pesanan `#2 Dina` tetap tampil. |
| **Actual Result** | Ketika penghapusan masih menggunakan indeks posisi tampilan (`_daftarPesanan.removeAt(index)`) tanpa `Key` unik pada widget `Card`, elemen yang terhapus tidak sesuai dengan item yang diklik setelah daftar dibalik. |
| **Dugaan Penyebab** | Perbedaan antara indeks pada daftar tampilan terbalik (`daftarTampil`) dengan indeks pada daftar sumber (`_daftarPesanan`), ditambah ketiadaan `ValueKey` unik per item sehingga Flutter mencocokkan elemen pohon widget berdasarkan posisi urutan lama. |
| **Perbaikan** | Menyematkan `key: ValueKey('item_pesanan_${pesanan.id}')` pada setiap `Card` pesanan dan mengganti metode hapus menjadi `_daftarPesanan.removeWhere((item) => item.id == idPesanan)` berdasarkan ID unik pesanan. |
| **Test Regresi** | **`TC-06` & `WT-04` (`pesanan_widget_test.dart`):** Menambahkan dua pesanan, membalik urutan daftar, menghapus `#1 Rani`, dan memastikan `#2 Dina` tetap ada (`All tests passed!`). |