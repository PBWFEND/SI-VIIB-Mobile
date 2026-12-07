# Catatan Pengujian

## 1. Informasi Pengujian
| Bagian | Isi |
|:-------|:----|
| Nama aplikasi | Aplikasi Pesanan Beras BSM |
| Versi yang diuji | `1.0.0-rc.1` |
| Tanggal pengujian | 7 Desember 2026 |
| Target pengujian | Web Chrome (Desktop & Mobile View) |
| Versi Flutter dan Dart | Flutter 3.x, Dart 3.x |

## 2. Test Case
| ID | Kebutuhan atau fitur | Langkah pengujian | Hasil yang diharapkan | Hasil aktual | Status |
|:---|:---------------------|:------------------|:---------------------|:-------------|:------:|
| TC-01 | Melihat daftar pesanan | Buka aplikasi | 4 pesanan muncul | 4 pesanan muncul | Lulus |
| TC-02 | Filter status | Klik filter "Diproses" | Hanya menampilkan pesanan berstatus Diproses | Menampilkan 2 pesanan (Rani & Ibu Siti) | Lulus |
| TC-03 | Ubah status pesanan | Klik pesanan, klik "Tandai Selesai" | Status pesanan berubah di halaman daftar | Status berubah menjadi Selesai | Lulus |
| TC-04 | Tampilan responsif (Mobile) | Perkecil jendela browser < 720px | Tata letak menjadi 1 kolom vertikal | Tata letak berubah 1 kolom | Lulus |

## 3. Bukti Pengujian
| ID test case | Nama berkas bukti | Informasi yang dibuktikan |
|:-------------|:------------------|:--------------------------|
| TC-01 | `bukti-pengujian/tc-01-desktop.png` | Tampilan 2 kolom (Desktop) dengan daftar pesanan |
| TC-04 | `bukti-pengujian/tc-02-mobile.png` | Tampilan 1 kolom (Mobile) yang responsif |

## 4. Pemeriksaan Project
| Perintah | Hasil aktual | Catatan |
|:---------|:-------------|:--------|
| `flutter pub get` | Berhasil | Semua dependency terunduh |
| `flutter analyze` | No issues found | Tidak ada error kode |
| Menjalankan alur utama | Berhasil | Berjalan lancar di Chrome |

## 5. Batasan Pengujian
- Pengujian belum dilakukan pada perangkat fisik Android atau iOS (hanya Web).
- Belum ada pengujian otomatis (unit test) yang mencakup kalkulasi harga pesanan.
