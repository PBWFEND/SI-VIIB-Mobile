# Catatan Bukti Pengujian — TitipBeli (`v1.0.0`)

## 1. Hasil Pemeriksaan Perintah Terminal

* **`flutter pub get`:** Berhasil mengunduh seluruh dependency (`Got dependencies!`).
* **`flutter analyze`:** `No issues found!` (0 error, 0 warning).
* **`flutter test`:** `All tests passed!` (6 skenario pengujian pada `test/titip_beli_test.dart` lulus seluruhnya).

## 2. Daftar Berkas Bukti Tangkapan Layar

| ID Test | Nama Berkas | Keterangan Bukti |
|:--------|:------------|:-----------------|
| `TC-01` | `01-halaman-utama.png` | Tampilan halaman utama **TitipBeli**, kartu ringkasan modal & estimasi laba, serta 4 pesanan awal. |
| `TC-02` | `02-filter-pencarian.png` | Hasil penyaringan daftar pesanan menggunakan `ChoiceChip` status barang dan kolom pencarian. |
| `TC-03`, `TC-04` | `03-form-validasi.png` | Formulir pencatatan pesanan jastip dengan kalkulasi otomatis dan pesan validasi harga jual vs modal. |
| `TC-05` | `04-detail-status.png` | Rincian pesanan, tombol pembaruan status pembayaran/barang, dan konfirmasi penghapusan pesanan. |
| `TC-06` | `06-analyze-test.png` | Keluaran terminal `flutter analyze` (`No issues found!`) dan `flutter test` (`All tests passed!`). |