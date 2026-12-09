# Tugas 9 — Implementasi Konsumsi REST API pada Flutter

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Mata Kuliah** | USA-WP2360241 — Pemrograman Aplikasi Bergerak |
| **Domain Sistem Informasi** | Usaha Mikro Dimsum Mentai (**Kumo Mentai**) |

---

## Daftar Berkas Tugas 9

1. **Lapisan Model & Service API:** [`service-api.dart`](./service-api.dart) — Berisi model `DataPesananApi` (`fromJson` & `toJson`) serta kelas `KumoMentaiApiService` untuk komunikasi `GET` dan `POST` dengan penanganan `timeout` dan `try-catch`.
2. **Antarmuka Pengguna REST API:** [`halaman-api.dart`](./halaman-api.dart) — Berisi halaman daftar dan form pemesanan berbasis `StatefulWidget` yang menangani status *loading*, *sukses*, dan *error* beserta tombol *retry*.
3. **Catatan Teknis Integrasi API:** [`catatan-integrasi-api.md`](./catatan-integrasi-api.md) — Dokumentasi kontrak endpoint HTTP, struktur pemetaan JSON ke model Dart, dan strategi penanganan error.
4. **Bukti Tangkapan Layar Eksekusi:**
   * Kondisi Loading: [`screenshot-loading.png`](./screenshot-loading.png)
   * Kondisi Sukses: [`screenshot-sukses.png`](./screenshot-sukses.png)
   * Kondisi Error: [`screenshot-error.png`](./screenshot-error.png)

---

## Refleksi

Bagian yang paling sulit dipahami di antara asynchronous programming, parsing JSON, dan penanganan error adalah merancang penanganan error secara menyeluruh karena kegagalan jaringan dapat terjadi pada berbagai titik, mulai dari batas waktu tunggu habis (*timeout*), koneksi terputus, hingga kode status HTTP `4xx`/`5xx` dari server. Selain itu, sinkronisasi state antarmuka setelah proses `async`/`await` selesai juga menuntut ketelitian agar flag `_sedangMemuat` maupun `_sedangMengirim` selalu dikembalikan ke kondisi semula melalui `setState` dan pengecekan `mounted`. Dengan memisahkan logika HTTP ke dalam kelas `KumoMentaiApiService` dan menangani setiap jenis pengecualian di dalam blok `try-catch`, antarmuka aplikasi tetap responsif dan memberikan umpan balik yang jelas kepada pengguna saat terjadi gangguan jaringan.

---

Deklarasi penggunaan AI: Gemini — membantu menjelaskan pemetaan field JSON JSONPlaceholder ke factory constructor fromJson serta penyusunan penanganan TimeoutException dan ClientException pada lapisan service; seluruh kode, pengujian layar, dan catatan teknis dirumuskan serta diverifikasi oleh penulis.