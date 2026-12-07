# Ringkasan Integrasi — Tugas 14

| Bagian | Isi |
|:-------|:----|
| Nama alur | Alur Pengelolaan Pesanan Beras |
| Halaman yang terlibat | Halaman Daftar Pesanan, Halaman Detail Pesanan |
| Model data yang dipakai | Model `Pesanan` (id, pemesan, beratKg, status) |
| Status yang dipakai | `StatusPesanan` (diproses, dikirim, selesai) |
| Fitur yang terintegrasi | Navigasi dengan passing data, sinkronisasi state daftar-detail, filter UI |
| Batasan yang masih ada | Data masih disimulasikan secara lokal (belum terhubung REST API backend) |

## Alur Data
Halaman Daftar mengirim objek `Pesanan` ke Halaman Detail menggunakan `Navigator.push`. Ketika tombol "Tandai Selesai" ditekan di halaman detail, objek `Pesanan` baru yang statusnya diperbarui akan dikembalikan (via `Navigator.pop`) ke halaman daftar, lalu halaman daftar memperbarui state-nya via `setState` agar sinkron.