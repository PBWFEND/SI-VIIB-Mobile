# Pemetaan Kebutuhan dan Keputusan Teknis — LabKit Mobile

- **Nama:** Intan Nurdewi Sekarnasih
- **NIM:** 230660221089
- **Kelas:** SI-VIIB

---

## 1. Pemetaan Kebutuhan ke Fitur / Halaman

| Kebutuhan | Fitur atau Halaman | Status | Alasan atau Catatan |
|:----------|:------------------|:------:|:--------------------|
| Pengguna dapat melihat daftar alat & pengajuan | Halaman Daftar Pengajuan (`ListView.builder`) | Selesai | Menampilkan data dari state/service lengkap dengan *empty state* jika kosong. |
| Pengguna dapat menambah pengajuan baru dengan data valid | Form Pengajuan & 5 Validator (`tugas-12/lib/main.dart`) | Selesai | Memvalidasi nama, email, nama alat, durasi (1–24 jam), dan keperluan sebelum diproses. |
| Pengguna dapat melampirkan foto bukti kondisi alat | Halaman Lampiran Foto (`tugas-11/lib/main.dart`) | Selesai | Mendukung kamera & galeri melalui `image_picker`, validasi ukuran ≤ 5 MB, dan preview lintas platform. |
| Pengguna dapat memantau & memfilter status pengajuan | Label `enum StatusPengajuan` & Panel Filter | Selesai | Status konsisten (`Menunggu`, `Disetujui`, `Ditolak`) di daftar dan detail. |
| Aplikasi dapat mengambil & mengirim data via REST API | `LabKitApiService` & `IntegrasiService` (Tugas 9–10) | Sebagian | Berjalan dengan `https://jsonplaceholder.typicode.com`; menunggu endpoint SI resmi. |
| Tata letak nyaman di layar sempit maupun lebar | `LayoutBuilder` (breakpoint 720 px) | Selesai | Satu kolom di layar sempit (`< 720` px) dan dua kolom di layar lebar (`>= 720` px). |
| Autentikasi & penyimpanan token aman | Kontrak `TokenStorage` (`flutter_secure_storage`) | Belum | Menunggu ketersediaan backend autentikasi Sistem Informasi. |

---

## 2. Diagram Arsitektur Project

```mermaid
flowchart TB
  UI[Halaman dan Widget Material 3] --> STATE[State Halaman]
  STATE --> SERVICE[Service Layer: FotoService, ApiService, IntegrasiService]
  SERVICE --> API[REST API HTTPS Simulasi]
  SERVICE --> DEVICE[Fitur Perangkat: image_picker]
  SERVICE --> LOCAL[Data Lokal / State CRUD]
```

---

## 3. Keputusan Teknis Utama

### Keputusan 1 — Pemisahan Service Layer dari Widget
* **Kebutuhan:** Aplikasi harus mengelola request HTTP (`http`), penggabungan data (`Future.wait`), dan akses kamera/galeri (`image_picker`) tanpa mengotori kode antarmuka.
* **Keputusan:** Memisahkan seluruh logika jaringan dan fitur perangkat ke dalam kelas service (`LabKitApiService`, `IntegrasiService`, `FotoService`).
* **Alasan:** Memudahkan pengujian, mencegah `http.get` dipanggil di dalam `build()`, serta memungkinkan penggantian API simulasi ke API kampus nanti hanya di satu lapisan.
* **Konsekuensi:** Jumlah berkas bertambah dan diperlukan objek hasil terstruktur (seperti `HasilFoto` dan `DataPengajuanRingkas`) untuk berkomunikasi ke widget.

### Keputusan 2 — Validasi Berlapis & Pencegahan *Double Submit*
* **Kebutuhan:** Mencegah data pengajuan yang tidak valid atau ganda masuk ke sistem.
* **Keputusan:** Menerapkan 5 validator pada `TextFormField` di sisi client dan menonaktifkan tombol kirim saat `_sedangMengirim == true`.
* **Alasan:** Memberi umpan balik cepat kepada pengguna dan menghindari panggilan ganda saat tombol ditekan cepat.
* **Konsekuensi:** Validasi client tetap harus dilengkapi validasi otoritatif di backend SI ketika server resmi sudah tersedia.

### Keputusan 3 — `LayoutBuilder` untuk Tata Letak Responsif
* **Kebutuhan:** Aplikasi harus dapat digunakan pada ponsel, emulator Android, dan jendela web tanpa `RenderFlex overflowed`.
* **Keputusan:** Menggunakan `LayoutBuilder` dengan titik henti `720` piksel.
* **Alasan:** Keputusan berdasarkan lebar ruang induk (`constraints.maxWidth`) lebih akurat daripada nama perangkat atau orientasi saja.
* **Konsekuensi:** Perlu menguji tampilan minimal pada dua ukuran lebar (`400` px dan `900` px).