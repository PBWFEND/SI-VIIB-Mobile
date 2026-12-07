# Dokumentasi Penggunaan Aplikasi

## 1. Ringkasan Aplikasi
| Bagian | Isi |
|:-------|:----|
| Nama aplikasi | Aplikasi Pesanan Beras BSM |
| Masalah yang diselesaikan | Mempermudah pemantauan pesanan beras dan pembaruan status secara terpusat |
| Pengguna utama | Karyawan Pabrik BSM |
| Fungsi utama | Melihat daftar pesanan, memfilter status, dan memperbarui status pesanan |
| Versi yang didokumentasikan | `1.0.0-rc.1` |

## 2. Prasyarat
| Kebutuhan | Versi atau ketentuan | Cara memeriksa |
|:----------|:---------------------|:---------------|
| Flutter SDK | Versi 3.10 ke atas | `flutter --version` |
| Dart | Versi 3.0 ke atas | `dart --version` |

## 3. Cara Menjalankan
```bash
git clone https://github.com/230660221001/SI-VIIB-Mobile.git
cd SI-VIIB-Mobile/230660221001/pab_tugas14
flutter pub get
flutter analyze
flutter run -d chrome
```

## 4. Akun dan Data Uji
| Jenis | Nilai | Keterangan |
|---|---|---|
| Akun uji | Tidak ada | Aplikasi belum menerapkan sistem login |
| Data awal | 4 Pesanan (Rani, Budi, Toko Makmur, Ibu Siti) | Data bawaan (*mock data*) untuk keperluan demo |

## 5. Alur Penggunaan
| Langkah | Tindakan | Hasil yang terlihat | Tangkapan layar |
|---|---|---|---|
| 1 | Buka aplikasi | Muncul daftar 4 pesanan | [`tc-01-desktop.png`](bukti-pengujian/tc-01-desktop.png) |
| 2 | Klik filter "Diproses" | Daftar tersaring hanya menampilkan pesanan berstatus Diproses | *(Sama seperti di atas)* |
| 3 | Klik pesanan "Rani" | Masuk ke halaman detail pesanan | - |
| 4 | Klik "Tandai Selesai" | Kembali ke daftar, status Rani berubah menjadi Selesai | - |

## 6. Konfigurasi
| Konfigurasi | Lokasi | Nilai contoh | Keterangan |
|---|---|---|---|
| Alamat API | `lib/main.dart` | (Belum ada) | Saat ini data masih menggunakan mock lokal |

## 7. Batasan
| Batasan | Penjelasan | Target yang sudah diuji | Target yang belum diuji |
|---|---|---|---|
| Koneksi Database | Data belum tersimpan permanen (hilang saat di-refresh) | Web (Chrome) | Android (Butuh konfigurasi API) |

## 8. Pemecahan Masalah
| Gejala | Kemungkinan penyebab | Tindakan |
|---|---|---|
| Layar putih saat dijalankan | Package belum diunduh | Jalankan `flutter pub get` |
| Tampilan terpotong | Layar terlalu kecil | Kecilkan zoom browser atau gunakan mode responsif |

## 9. Versi
| Komponen | Versi |
|---|---|
| Aplikasi | 1.0.0-rc.1 |
| Flutter | 3.x |
| Dart | 3.x |
| Tanggal dokumentasi | 7 Desember 2026 |