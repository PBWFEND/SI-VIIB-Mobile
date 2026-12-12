# Bukti Pemeriksaan Otomatis dan Log Verifikasi — Generasi Coffee (`v1.0.0-rc.1`)

## 1. Bukti Pemeriksaan Static Analysis (`flutter analyze`)

```text
$ flutter analyze
Analyzing generasi_coffee_candidate_release...
No issues found! (ran in 1.8s)
```

## 2. Bukti Eksekusi Pengujian Otomatis (`flutter test`)

```text
$ flutter test
00:00 +0: loading test/widget_test.dart
00:01 +1: IT-01: Alur tambah pesanan baru langsung muncul di daftar utama
00:01 +2: IT-02: Ubah status di halaman detail langsung menyinkronkan daftar
00:02 +3: IT-03: Tata letak responsif 400px dan 900px berjalan tanpa overflow
00:02 +3: All tests passed!
```

## 3. Ringkasan Verifikasi Fungsional pada Target Web Chrome (`flutter run -d chrome`)

* **TC-01 (Daftar Antrean Awal):** Terverifikasi menampilkan kartu *Ringkasan Operasional* (`Total antrean: 2 • Menunggu racik: 1`) dan daftar kartu `ORD-101` serta `ORD-102`.
* **TC-02 & TC-03 (Tambah Pesanan & Validasi Input):** Form menolak input nama kosong dan jumlah cup `25` dengan pesan validasi bahasa Indonesia yang jelas; ketika diisi `Gilang Nugraha`, `Meja 08`, `3` cup, item `ORD-103` langsung ditambahkan ke daftar utama.
* **TC-04 (Sinkronisasi Status Detail ke Daftar):** Perubahan status `ORD-101` menjadi *Siap Diambil* pada halaman detail langsung memperbarui badge status pada halaman daftar utama.
* **TC-05 & TC-06 (Keadaan Kosong & Gagal Koneksi):** Pemilihan filter tanpa hasil memunculkan kartu keadaan kosong dengan tombol **Reset Filter**; simulasi gangguan koneksi menampilkan kartu `errorContainer` dengan tombol **Coba Lagi** yang memulihkan daftar saat diklik.
* **TC-07 (Tata Letak Responsif):** Pada lebar `400 px` halaman tersusun 1 kolom vertikal; pada lebar `900 px` halaman terbagi 2 kolom (`300 px` panel filter kiri + `Expanded` daftar kanan) tanpa pesan *RenderFlex overflowed*.