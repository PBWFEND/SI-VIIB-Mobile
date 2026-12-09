# Catatan Pengujian Project — Kumo Mentai (`1.0.0-rc.1`)

## 1. Informasi Pengujian

| Bagian | Isi |
| :--- | :--- |
| **Nama aplikasi** | Kumo Mentai — Sistem Pemesanan & Pemantauan Pesanan Dimsum Mentai |
| **Versi atau commit yang diuji** | `1.0.0-rc.1` (branch `230660221084`, folder `tugas-14/`) |
| **Tanggal pengujian** | 23 Desember 2026 |
| **Target pengujian** | Google Chrome (Flutter Web) dan Lingkungan Pengujian Otomatis `flutter_test` |
| **Versi Flutter dan Dart** | Flutter `3.24+` / Dart SDK `^3.5.0` |

---

## 2. Test Case

| ID | Kebutuhan atau Fitur | Prasyarat dan Data Uji | Langkah Pengujian | Hasil yang Diharapkan | Hasil Aktual | Status |
| :-: | :--- | :--- | :--- | :--- | :--- | :-: |
| **TC-01** | **K-01:** Menampilkan daftar pesanan awal | Aplikasi baru dibuka di Chrome; terdapat 3 data awal (`KM-101`, `KM-102`, `KM-103`). | Buka aplikasi dan periksa kartu daftar pesanan serta panel ringkasan. | Ketiga pesanan awal tampil lengkap dengan kode `id`, nama pemesan, menu, total harga (`Rp`), dan lencana status. | **Sesuai:** Seluruh 3 pesanan awal tampil rapi tanpa error dan ringkasan menunjukkan `3 transaksi`. | **Lulus** |
| **TC-02** | **K-03:** Validasi input wajib kosong & format salah pada form | Halaman **Buat Pesanan Baru** terbuka dalam keadaan kosong. | 1. Tekan **Simpan & Tampilkan di Daftar** saat form kosong.<br>2. Isi Nama `Aisyah`, isi WA `12345`, lalu tekan simpan. | Pesan validasi tampil di bawah kolom kosong dan pesan *"Format nomor WhatsApp tidak valid."* muncul; data tidak disimpan. | **Sesuai:** Form menolak penyimpanan dan menampilkan pesan kesalahan spesifik pada kolom terkait. | **Lulus** |
| **TC-03** | **K-03:** Tambah pesanan baru valid & sinkronisasi ke daftar | Halaman **Buat Pesanan Baru** terbuka; data uji: Nama `Aisyah Triwulandari`, WA `081234567890`, Porsi `4`, Alamat `Jl. Kartini No. 8`. | Isi seluruh kolom dengan data uji valid lalu tekan **Simpan & Tampilkan di Daftar**. | Form kembali ke halaman Daftar, muncul `SnackBar` konfirmasi, dan pesanan baru **`KM-104`** langsung muncul di urutan teratas. | **Sesuai (Terverifikasi `IT-01`):** `KM-104 • Aisyah Triwulandari` langsung tampil di daftar tanpa muat ulang manual. | **Lulus** |
| **TC-04** | **K-04:** Buka detail via `id` & perbarui status pesanan | Pesanan `KM-104` tersedia di daftar dengan status `Menunggu`. | Ketuk kartu `KM-104`, tekan **Ubah ke Diproses**, lalu tekan tombol kembali ke halaman Daftar. | Halaman Detail membuka data `KM-104`, status berubah menjadi `Aktif: Diproses`, dan lencana status di Daftar ikut berubah menjadi `Diproses`. | **Sesuai (Terverifikasi `IT-01`):** Perubahan status pada Detail langsung tersinkronisasi ke halaman Daftar. | **Lulus** |
| **TC-05** | **K-02 & K-07:** Filter status & tampilan keadaan kosong (*Empty State*) | Terdapat pesanan pada status `Menunggu`, `Diproses`, dan `Selesai`, tetapi `0` pesanan pada status `Diantar`. | Pilih chip filter **`Diantar`**, amati tampilan kosong, lalu tekan tombol **Tampilkan Semua**. | Tampil kotak informasi *"Tidak ada pesanan dengan status \"Diantar\""* beserta tombol pemulihan; setelah ditekan, semua pesanan tampil kembali. | **Sesuai (Terverifikasi `IT-02`):** Keadaan kosong tampil jelas dan tombol pemulihan mengembalikan daftar lengkap. | **Lulus** |
| **TC-06** | **K-07:** Penanganan keadaan gagal koneksi (*Error State*) & coba lagi | Halaman Daftar terbuka normal. | Tekan ikon Wi-Fi mati (**Simulasi keadaan gagal koneksi**) di AppBar, lalu tekan tombol **Coba Lagi**. | Muncul kartu peringatan *"Gagal Memuat Data Pesanan"* dengan tombol **Coba Lagi**; setelah ditekan, daftar pesanan kembali pulih. | **Sesuai (Terverifikasi `IT-02`):** Pesan error aman tampil tanpa stack trace dan tombol Coba Lagi memulihkan daftar. | **Lulus** |
| **TC-07** | **K-06:** Tata letak responsif pada lebar `400 px` dan `900 px` | Aplikasi terbuka pada Google Chrome dengan DevTools Device Toolbar aktif. | Atur lebar layar ke `400 x 800 px`, periksa overflow; ubah lebar layar ke `900 x 800 px`, periksa susunan kolom. | Tidak ada `RenderFlex overflowed`; lebar `400 px` menampilkan 1 kolom vertikal dan lebar `900 px` menampilkan 2 kolom berdampingan. | **Sesuai (Terverifikasi `IT-03`):** Tidak terjadi overflow pada kedua ukuran layar dan peralihan layout berjalan mulus. | **Lulus** |
| **TC-08** | **K-03:** Pencegahan duplikasi saat tombol simpan ditekan dua kali | Form valid terisi pada halaman pemesanan. | Tekan tombol simpan dua kali dengan jeda cepat (`< 300 ms`). | Tombol berubah menjadi nonaktif (`Menyimpan...`) pada ketukan pertama sehingga hanya **1** pesanan yang dibuat. | **Sesuai:** Terverifikasi pada `WT-03` (`tugas-13`) dan guard `_sedangMenyimpan` pada `HalamanFormPesananPage`. | **Lulus** |
| **TC-09** | Pemasangan dan pengujian APK pada emulator / perangkat Android fisik | Berkas `app-release.apk` dan emulator Android aktif. | Jalankan `flutter build apk --release` dan `flutter install` pada emulator Android lalu uji alur utama. | APK terpasang dan seluruh alur utama berjalan normal pada perangkat Android. | **Belum diuji:** Android SDK / emulator belum terpasang pada komputer pengembangan saat ini. | **Belum diuji** |
| **TC-10** | Persistensi data pada server API produksi setelah refresh browser | Backend REST API produksi terhubung ke `PesananRepository`. | Simpan pesanan baru, muat ulang halaman browser (`F5`), dan periksa apakah data tetap tersimpan. | Data pesanan baru tetap dimuat dari server API setelah halaman dimuat ulang. | **Belum diuji:** Penyimpanan pada `1.0.0-rc.1` masih berupa *in-memory state* dan belum terhubung ke database backend produksi. | **Belum diuji** |

---

## 3. Bukti Pengujian

| ID Test Case | Nama Berkas Bukti | Informasi yang Dibuktikan |
| :--- | :--- | :--- |
| `TC-01` s.d. `TC-08` | `bukti-pengujian/log-verifikasi-dan-pengujian.md` | Keluaran bersih `flutter analyze` (`No issues found!`), hasil `flutter test` (`All tests passed!`), dan hasil `flutter build web --release`. |
| `TC-01` | `bukti-pengujian/tc01-daftar-pesanan.png` | Tampilan halaman utama **Kumo Mentai — Pesanan** dengan ringkasan transaksi dan 3 pesanan awal. |
| `TC-02` & `TC-03` | `bukti-pengujian/tc02-validasi-form.png` | Tampilan pesan validasi form ketika kolom wajib kosong atau format nomor WhatsApp salah. |
| `TC-04` | `bukti-pengujian/tc03-detail-ubah-status.png` | Tampilan halaman **Detail Pesanan** dengan status aktif yang telah diperbarui menjadi `Diproses`. |
| `TC-05` & `TC-06` | `bukti-pengujian/tc04-keadaan-kosong-gagal.png` | Tampilan keadaan kosong / keadaan gagal koneksi beserta tombol pemulihan. |
| `TC-07` | `bukti-pengujian/tc05-responsif-400px-900px.png` | Tampilan tata letak responsif tanpa overflow pada Chrome DevTools. |

---

## 4. Pemeriksaan Project

| Perintah atau Pemeriksaan | Hasil Aktual | Catatan |
| :--- | :--- | :--- |
| `flutter pub get` | **Berhasil** (`Got dependencies!`) | Dijalankan pada folder `tugas-14/` tanpa konflik paket. |
| `flutter analyze` | **Berhasil** (`No issues found!`) | Tidak ditemukan error sintaks, warning tipe, maupun pelanggaran lint. |
| `flutter test` | **Berhasil** (`00:02 +3: All tests passed!`) | Seluruh 3 skenario pengujian otomatis (`IT-01`, `IT-02`, `IT-03`) lulus. |
| `flutter build web --release` | **Berhasil** (`Built build/web`) | Artefak rilis Web berhasil dikompilasi dan diuji pada Google Chrome. |
| `Menjalankan alur utama` | **Berhasil** (pada Google Chrome) | Alur Daftar $\rightarrow$ Form $\rightarrow$ Detail $\rightarrow$ Ubah Status $\rightarrow$ Filter berjalan lancar. |
| `flutter build apk --release` | **Belum dijalankan** | Android SDK belum terpasang; dicatat pada `tindak-lanjut.md` prioritas Tinggi. |

---

## 5. Batasan Pengujian

* **Pengujian Perangkat Android (`TC-09`):** Belum dijalankan secara langsung pada emulator maupun ponsel Android fisik karena Android SDK belum terpasang pada lingkungan pengembangan saat ini.
* **Persistensi Backend Nyata (`TC-10`):** Pengujian simpan permanen lintas sesi (*reload*) belum dilakukan karena `PesananRepository` pada kandidat rilis `1.0.0-rc.1` masih menggunakan memori runtime.
* **Integrasi Unggah Berkas Foto pada Form Utama:** Fitur kamera dan galeri sudah teruji pada modul `tugas-11/`, namun pada `tugas-14/` baru diintegrasikan dalam bentuk kolom catatan konfirmasi bukti pembayaran.

---

## 6. Catatan

Seluruh hasil pengujian pada tabel di atas dicatat berdasarkan eksekusi nyata pada target Google Chrome dan `flutter test`. Dua skenario yang ditandai **`Belum diuji`** (`TC-09` dan `TC-10`) serta integrasi modul foto tidak diklaim selesai, melainkan telah dimasukkan ke dalam berkas `tindak-lanjut.md` sebagai agenda perbaikan sebelum pengumpulan UAS.