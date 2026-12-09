# Pemetaan Kebutuhan dan Keputusan Teknis — Kumo Mentai

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Domain Sistem Informasi** | Usaha Mikro Dimsum Mentai (**Kumo Mentai**) |

---

## 1. Tabel Pemetaan Kebutuhan ke Fitur Project

| Kode | Kebutuhan Utama Pengguna | Fitur atau Halaman Terkait | Status | Alasan atau Catatan Bukti |
| :---: | :--- | :--- | :---: | :--- |
| **K-01** | Pelanggan dan admin dapat melihat daftar seluruh pesanan dimsum mentai yang masuk beserta total tagihannya. | `HalamanDaftarPesananPage` (`tugas-14/lib/main.dart`) | **Selesai** | Menampilkan kartu ringkasan dan daftar kartu pesanan lengkap dengan kode `id`, menu, porsi, total harga terformat (`Rp`), dan lencana status (`TC-01`). |
| **K-02** | Admin dapur dapat menyaring pesanan berdasarkan tahap pengerjaan (`Menunggu`, `Diproses`, `Diantar`, `Selesai`). | Panel Filter `FilterChip` pada `HalamanDaftarPesananPage` & `PesananRepository.daftarTersaring` | **Selesai** | Menyaring daftar tanpa mengubah data sumber dan menampilkan jumlah item per status secara akurat (`TC-05`). |
| **K-03** | Pelanggan dapat membuat pesanan baru dengan masukan yang tervalidasi (nama, nomor WhatsApp, varian menu, porsi, alamat). | `HalamanFormPesananPage` (`tugas-14/lib/main.dart`) & `PesananValidator` (`tugas-13/lib/validators/pesanan_validator.dart`) | **Selesai** | Menolak input kosong, format nomor WA tidak valid, dan jumlah porsi di luar rentang `1–50`, serta mencegah duplikasi akibat double-tap (`TC-02`, `TC-03`). |
| **K-04** | Admin dapat membuka rincian lengkap satu pesanan dan memperbarui status pengerjaannya hingga langsung terlihat di daftar. | `HalamanDetailPesananPage` (`tugas-14/lib/main.dart`) & `PesananRepository.ubahStatusPesanan` | **Selesai** | Menggunakan `id` unik (`KM-101`, dst.) sebagai kunci pencarian dan menyinkronkan status otomatis ke halaman Daftar (`TC-04`). |
| **K-05** | Pelanggan dapat melampirkan foto bukti pembayaran QRIS/transfer dari kamera atau galeri dengan penanganan izin dan pembatalan. | `LampiranFotoService` (`tugas-11/lib/services/lampiran_foto_service.dart`) | **Sebagian** | Fitur pemilihan foto, validasi ukuran maks. 5 MB, pembatalan (`null`), dan penolakan izin sudah berjalan di `tugas-11/`, namun baru terintegrasi sebagai catatan teks pada `tugas-14/`. |
| **K-06** | Aplikasi tetap nyaman digunakan pada layar ponsel sempit maupun layar lebar tanpa elemen terpotong. | `LayoutBuilder` pada Daftar, Detail, dan Form (`tugas-14/lib/main.dart`) | **Selesai** | Teruji tanpa overflow pada lebar `400 px` (1 kolom) dan otomatis beralih menjadi 2 kolom pada lebar `>= 720 px` (`TC-07`). |
| **K-07** | Aplikasi membedakan kondisi memuat, daftar kosong, dan gangguan koneksi secara jelas dan aman. | `AnimatedBuilder` & state handler pada `HalamanDaftarPesananPage` | **Selesai** | Keadaan kosong menyediakan tombol pemulihan filter/tambah pesanan, sedangkan keadaan gagal menampilkan pesan aman dan tombol **Coba Lagi** (`TC-05`, `TC-06`). |

---

## 2. Diagram Arsitektur Aplikasi (`1.0.0-rc.1`)

Diagram berikut mencerminkan struktur komponen aktual pada kode `tugas-14/`:

```mermaid
flowchart TB
    subgraph UI["Lapisan Antarmuka (lib/main.dart)"]
        DAFTAR["HalamanDaftarPesananPage<br>(Daftar, FilterChip, LayoutBuilder)"]
        DETAIL["HalamanDetailPesananPage<br>(Rincian & Ubah Status)"]
        FORM["HalamanFormPesananPage<br>(Form & Validator Input)"]
    end

    subgraph REPO["Lapisan State & Sumber Data Tunggal (lib/services/)"]
        SERVICE["PesananRepository (ChangeNotifier)<br>• daftarTersaring<br>• tambahPesanan()<br>• ubahStatusPesanan()"]
    end

    subgraph MODEL["Lapisan Kontrak Data (lib/models/)"]
        ENTITY["PesananKumo & enum StatusPesanan<br>• id unik (KM-101, ...)<br>• copyWith() & totalHargaFormatted"]
    end

    DAFTAR <-->|"AnimatedBuilder & notifyListeners()"| SERVICE
    DETAIL <-->|"cariById(id) & ubahStatusPesanan()"| SERVICE
    FORM -->|"tambahPesanan()"| SERVICE
    SERVICE --> ENTITY
```

---

## 3. Keputusan Teknis Utama

### Keputusan 1 — Penyatuan Model dan Sumber Data Tunggal (`Single Source of Truth`)
* **Kebutuhan:** Perubahan data saat menambah pesanan di Form atau mengubah status di Detail harus langsung tercermin di halaman Daftar tanpa ketidakkonsistenan data.
* **Keputusan:** Menggunakan satu kelas model `PesananKumo` dengan `enum StatusPesanan` serta satu `PesananRepository` berbasis `ChangeNotifier` yang dibagikan ke seluruh halaman.
* **Alasan:** Menghindari duplikasi model antarhalaman, mencegah kesalahan pencocokan indeks daftar saat disaring, dan memastikan setiap halaman membaca status terbaru dari satu sumber yang sama.
* **Konsekuensi:** Setiap perubahan data harus melalui method repository (`tambahPesanan` atau `ubahStatusPesanan`) dan menggunakan `copyWith()` agar objek lama tidak termutasi secara tidak sengaja.

### Keputusan 2 — Tata Letak Responsif Berbasis `LayoutBuilder` (Breakpoint `720 px`)
* **Kebutuhan:** Aplikasi harus dapat digunakan dengan nyaman baik pada layar sempit ponsel (`400 px`) maupun layar desktop/tablet (`900 px` ke atas) tanpa *overflow*.
* **Keputusan:** Membungkus konten halaman Daftar, Detail, dan Form menggunakan `LayoutBuilder` yang memeriksa `constraints.maxWidth >= 720`.
* **Alasan:** `LayoutBuilder` mengukur ruang lebar aktual yang tersedia bagi widget induk, sehingga lebih akurat dibandingkan mendeteksi jenis perangkat atau orientasi layar saja.
* **Konsekuensi:** Pengembang perlu menyediakan dua susunan widget (1 kolom vertikal untuk `< 720 px` dan 2 kolom horizontal menggunakan `Row` + `Expanded` untuk `>= 720 px`) serta menguji kedua ukuran tersebut.

### Keputusan 3 — Validasi Input Client Berlapis dan Guard Anti Double-Tap
* **Kebutuhan:** Mencegah masuknya pesanan dengan data kosong, format nomor WhatsApp salah, jumlah porsi di luar kapasitas dapur (`1–50`), maupun pesanan ganda akibat tombol simpan ditekan dua kali.
* **Keputusan:** Menerapkan `Form` dengan `GlobalKey<FormState>`, fungsi validator khusus (`PesananValidator`), serta variabel penjaga state `_sedangMenyimpan` yang menonaktifkan tombol saat penyimpanan berlangsung.
* **Alasan:** Memberikan umpan balik perbaikan secara instan kepada pengguna dan menjaga kebersihan data transaksi sebelum dikirim ke lapisan layanan.
* **Konsekuensi:** Validasi di sisi client tetap harus dipasangkan dengan validasi otoritatif di sisi backend server ketika API produksi dihubungkan.

### Keputusan 4 — Pembedaan State Antarmuka (Memuat, Kosong, Gagal) dan Aksesibilitas Dasar
* **Kebutuhan:** Pengguna harus dapat membedakan antara daftar yang memang belum memiliki data dengan kondisi gangguan koneksi, serta dapat menekan tombol dengan nyaman.
* **Keputusan:** Memisahkan tampilan `sedangMemuat`, `pesanError != null`, dan `daftar.isEmpty`, menyertakan ikon serta label teks pada lencana status (`LencanaStatusPesanan`), dan menetapkan tinggi tombol minimal `48 px`.
* **Alasan:** Mencegah kebingungan pengguna saat terjadi gangguan jaringan dan memenuhi standar dasar aksesibilitas interaksi sentuh serta pembaca layar (`tooltip`).
* **Konsekuensi:** Setiap halaman daftar memerlukan penanganan percabangan state UI yang eksplisit beserta tombol aksi pemulihan yang sesuai konteksnya.