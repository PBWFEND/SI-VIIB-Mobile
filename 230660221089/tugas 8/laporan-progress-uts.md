# Laporan Progress Project UTS (Milestone M4)

| | |
|:--|:--|
| **Nama** | Intan Nurdewi Sekarnasih |
| **NIM** | 230660221089 |
| **Kelas** | SI-VIIB |
| **Domain SI** | Peminjaman Alat Laboratorium Komputer |
| **Judul Aplikasi** | LabKit Mobile |
| **Tautan Repository** | https://github.com/PBWFEND/SI-VIIB-Mobile/tree/230660221092/tugas-8 |

---

## 1. Ringkasan Eksekutif Project

**LabKit Mobile** adalah aplikasi bergerak untuk layanan peminjaman peralatan praktikum di laboratorium komputer yang digunakan oleh mahasiswa sebagai peminjam utama dan laboran sebagai pengelola persetujuan. Aplikasi ini menyelesaikan permasalahan sulitnya memeriksa ketersediaan alat secara langsung, antrean pencatatan manual pada buku log, serta ketidakjelasan status permohonan peminjaman.

Solusi diwujudkan dalam bentuk aplikasi mobile karena aktivitas pengecekan stok dan pengajuan peminjaman dilakukan mahasiswa dalam konteks bergerak di sela jadwal kuliah yang singkat. Melalui antarmuka layar sentuh, mahasiswa dapat segera memeriksa status alat, mengajukan formulir peminjaman, serta memantau perubahan status persetujuan tanpa harus mendatangi ruang laboran berulang kali.

---

## 2. Ketercapaian Milestone (M1 s.d. M3)

| Milestone | Deliverable | Status | Catatan / Bukti |
|:----------|:------------|:-------|:----------------|
| **M1: Kebutuhan** | Dokumen kebutuhan + User Flow | **Selesai** | Tersedia pada berkas `dokumen-kebutuhan.md` di folder `tugas-4/` yang memuat 2 user persona, 7 kebutuhan fungsional, 3 kebutuhan nonfungsional terukur, prioritas MoSCoW, serta diagram user flow. |
| **M2: UI/UX** | Wireframe + Navigasi | **Selesai** | Tersedia pada folder `tugas-5/` (`information-architecture.md`, `wireframe.png`, `halaman-utama.dart`) dan folder `tugas-6/` (`navigation-flow.md`, `form-interaksi.dart`) dengan 3 route bernama dan validasi form. |
| **M3: MVP Awal** | Model data + CRUD lokal | **Selesai** | Tersedia pada berkas `crud-lokal.dart` di folder `tugas-7/` menggunakan model `DataPengajuan`, `StatefulWidget`, `setState`, serta operasi Create, Read, Update, dan Delete berbasis `id` unik. |

---

## 3. Matriks Kebutuhan ke Implementasi

| ID Kebutuhan | Deskripsi Kebutuhan | Prioritas MoSCoW | Halaman Pemenuh | Operasi Data Terkait |
|:-------------|:-------------------|:----------------:|:----------------|:---------------------|
| **F-01** | Mahasiswa melihat daftar alat laboratorium beserta status ketersediaannya | Must | Halaman Utama Katalog & Detail Alat | Read |
| **F-02** | Mahasiswa mencari alat berdasarkan nama atau kategori | Should | Halaman Utama Katalog | Read |
| **F-03** | Mahasiswa mengajukan peminjaman alat dengan mengisi tanggal, durasi, dan keperluan | Must | Halaman Form Pengajuan Peminjaman | Create |
| **F-04** | Mahasiswa melihat riwayat dan status pengajuan peminjaman terkini | Must | Halaman Daftar Pengajuan | Read |
| **F-05** | Laboran menyetujui atau menolak pengajuan peminjaman alat | Must | Halaman Daftar Pengajuan | Update |
| **F-06** | Mahasiswa menerima notifikasi pengingat batas waktu pengembalian | Could | *Belum diimplementasikan pada tahap MVP* | — |
| **F-07** | Mahasiswa mengunduh rekapitulasi riwayat peminjaman format PDF | Won't | *Di luar cakupan pengembangan semester ini* | — |

---

## 4. Tangkapan Layar Aplikasi Berjalan

| No. | File | Mengisi Bukti |
|:---:|:-----|:--------------|
| 1 | `screenshot-daftar.png` | Halaman utama daftar pengajuan yang menampilkan item hasil penambahan data baru beserta statusnya. |
| 2 | `screenshot-form.png` | Halaman formulir pengajuan peminjaman alat lengkap dengan validasi input setiap kolom. |
| 3 | `screenshot-hapus.png` | Dialog konfirmasi `AlertDialog` sebelum data pengajuan dihapus dari daftar. |

*(Pastikan ketiga berkas gambar di atas disimpan di dalam folder `tugas-8/` bersama laporan ini).*

---

## 5. Kendala dan Solusi Teknis

| No. | Kendala | Cara Mengatasinya |
|:---:|:--------|:------------------|
| 1 | Tampilan daftar tidak langsung berubah setelah pengguna menambahkan pengajuan baru atau mengubah status persetujuan pada `StatefulWidget`. | Membungkus setiap operasi mutasi `List<DataPengajuan>` ke dalam blok `setState(() { ... })` sehingga Flutter membangun ulang widget daftar sesuai kondisi state terbaru. |
| 2 | Penggunaan indeks daftar sebagai acuan pembaruan dan penghapusan berisiko mengenai data yang salah ketika posisi item bergeser setelah ada pengajuan yang dihapus. | Menambahkan field `id` unik berbasis stempel waktu (`DateTime.now().millisecondsSinceEpoch.toString()`) pada model `DataPengajuan` dan menggunakannya sebagai kunci pencarian pada `indexWhere` serta `removeWhere`. |

---

## 6. Rencana Pengembangan Milestone M5 (REST API)

Pada Pertemuan 9–10, penyimpanan data lokal sementara akan diintegrasikan dengan layanan backend REST API menggunakan package `http` dan mekanisme pemrograman asinkron (`Future`, `async`, `await`). Data yang akan disinkronkan melalui endpoint API mencakup daftar inventaris alat laboratorium (`GET /alat`) agar status ketersediaan selalu terbarui secara waktu nyata, pengiriman transaksi peminjaman baru (`POST /pengajuan`), serta pembaruan status persetujuan oleh laboran (`PUT /pengajuan/{id}`). Dengan integrasi backend tersebut, data pengajuan yang dibuat pada perangkat mahasiswa dapat langsung diterima dan diproses oleh akun laboran secara lintas perangkat.

---

## 7. Refleksi Pembelajaran Tengah Semester

Selama pengerjaan proyek dari Minggu 1 hingga Minggu 7, saya memahami bahwa arsitektur widget Flutter yang deklaratif membutuhkan pemisahan yang jelas antara model data, antarmuka pengguna, dan pengelolaan state. Penerapan `StatefulWidget` bersama `setState` sangat krusial untuk menjaga sinkronisasi antara perubahan data lokal dan tampilan layar pada setiap operasi CRUD. Tantangan utama dalam membangun aplikasi mobile ini adalah menjaga konsistensi antara dokumen analisis kebutuhan dengan struktur kode yang ditulis agar tidak ada fitur yang menyimpang dari kebutuhan pengguna.

---

Deklarasi penggunaan AI: Gemini — membantu menyusun struktur laporan progress UTS, memetakan matriks kebutuhan ke implementasi, dan merapikan perencanaan integrasi REST API; pengujian aplikasi, tangkapan layar, serta verifikasi seluruh isi laporan dilakukan oleh penulis.