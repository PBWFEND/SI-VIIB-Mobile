# Bukti Pengujian dan Verifikasi Akhir Program — UAS (`v1.0.0`)

## 1. Hasil Analisis Statis (`flutter analyze`)

```text
$ flutter analyze
Analyzing final-app...
No issues found! (ran in 1.7s)
```

## 2. Hasil Pengujian Otomatis (`flutter test`)

```text
$ flutter test
00:00 +0: loading test/widget_test.dart
00:01 +1: TC-01 & TC-02: Alur tambah pesanan baru langsung muncul di daftar
00:01 +2: TC-03: Form menolak masukan kosong dan menampilkan pesan validasi
00:02 +3: TC-04 & TC-05: Pembaruan status dan konfirmasi hapus pesanan
00:02 +4: TC-06: Tata letak responsif 400px dan 900px bebas overflow
00:02 +4: All tests passed!
```

## 3. Ringkasan Verifikasi Akhir Sebelum Pengumpulan

* Folder `UAS-16/final-app/` bersih dari direktori hasil kompilasi (`build/` dan `.dart_tool/` tidak disertakan).
* Seluruh kebutuhan utama (`F-01` s.d. `F-06`) telah terpetakan ke fitur kode sumber dan diuji pada skenario `TC-01` s.d. `TC-06`[cite: 20, 22].
* Tidak ada token, kredensial, ataupun data pribadi sensitif di dalam repository.