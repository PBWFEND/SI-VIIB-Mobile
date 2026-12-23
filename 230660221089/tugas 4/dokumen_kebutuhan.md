# Dokumen Kebutuhan dan User Flow — LabKit Mobile

- **Nama**: Intan Nurdewi Sekarnasih
- **NIM**: 230660221089
- **Kelas**: SI-VIIB
- **Domain SI**: Peminjaman Alat Laboratorium Komputer

---

## 1. Deskripsi Aplikasi

**LabKit Mobile** adalah aplikasi bergerak untuk layanan peminjaman peralatan praktikum di laboratorium komputer yang digunakan oleh mahasiswa sebagai peminjam utama dan laboran sebagai pengelola persetujuan. Aplikasi ini menyelesaikan masalah sulitnya mengecek ketersediaan alat secara langsung, antrean pencatatan manual di loket, serta ketidakjelasan status permohonan peminjaman. Solusi diwujudkan dalam bentuk aplikasi mobile karena aktivitas pengecekan dan peminjaman dilakukan dalam **konteks bergerak** saat mahasiswa berpindah antar-ruang kuliah, serta membutuhkan **sesi penggunaan singkat** untuk melihat status stok atau mengirim pengajuan langsung melalui layar sentuh ponsel tanpa harus membuka komputer.

---

## 2. User Persona

### Persona 1 — Mahasiswa Praktikan (Pengguna Utama)
| Komponen | Keterangan |
|:---------|:-----------|
| **Nama dan peran** | Raka — Mahasiswa Praktikan Sistem Informasi |
| **Tujuan** | Mengecek ketersediaan alat praktikum dan mengajukan peminjaman sebelum kelas dimulai tanpa harus bolak-balik ke ruang laboran. |
| **Kendala** | Jeda antar-jadwal kuliah hanya 10–15 menit dan sering tidak mengetahui apakah alat sedang dipakai kelas lain atau dalam perbaikan. |
| **Perangkat dan konteks** | Ponsel pintar Android dengan koneksi data seluler atau Wi-Fi kampus, diakses di koridor kampus maupun di depan ruang laboratorium. |
| **Frekuensi penggunaan** | 2–3 kali per minggu selama jadwal praktikum atau pengerjaan proyek mata kuliah. |

### Persona 2 — Petugas Laboratorium (Pengguna Pendukung)
| Komponen | Keterangan |
|:---------|:-----------|
| **Nama dan peran** | Bu Sari — Laboran Komputer |
| **Tujuan** | Memverifikasi pengajuan peminjaman alat yang masuk dan memantau status peralatan yang sedang dipinjam mahasiswa. |
| **Kendala** | Pencatatan peminjaman pada buku log manual rawan terselip dan menyulitkan pemeriksaan riwayat peminjaman saat jam pergantian sesi praktikum. |
| **Perangkat dan konteks** | Ponsel pintar pribadi saat mobile di area lab maupun peramban desktop di meja kerja laboratorium. |
| **Frekuensi penggunaan** | Setiap hari kerja (Senin–Jumat), terutama pada pagi dan siang hari menjelang pergantian sesi praktikum. |

---

## 3. Kebutuhan Fungsional

| ID | Rumusan Kebutuhan (Aktor – Aksi – Hasil) | Cara Verifikasi |
|:---:|:-----------------------------------------|:----------------|
| **F-01** | Mahasiswa dapat melihat daftar alat laboratorium beserta status ketersediaannya secara terkini pada halaman katalog. | Membuka halaman utama dan memastikan seluruh item alat tampil lengkap dengan indikator status (Tersedia, Dipinjam, atau Perbaikan). |
| **F-02** | Mahasiswa dapat mencari alat laboratorium berdasarkan nama atau kategori hingga daftar alat yang sesuai ditampilkan. | Memasukkan kata kunci pada kolom pencarian dan memverifikasi daftar tersaring sesuai kata kunci. |
| **F-03** | Mahasiswa dapat mengajukan peminjaman alat yang berstatus tersedia dengan mengisi tanggal pinjam, durasi, dan keperluan hingga pengajuan tercatat dengan status menunggu. | Mengisi seluruh kolom formulir peminjaman dengan data valid, menekan tombol ajukan, dan memastikan data tersimpan dengan status *Menunggu*. |
| **F-04** | Mahasiswa dapat melihat riwayat dan status pengajuan peminjaman miliknya (menunggu, disetujui, atau ditolak) secara terkini. | Membuka halaman riwayat pengajuan dan memverifikasi status berubah sesuai keputusan laboran. |
| **F-05** | Laboran dapat menyetujui atau menolak pengajuan peminjaman alat yang berstatus menunggu beserta catatan konfirmasi hingga status pengajuan berubah. | Masuk sebagai laboran, memilih satu pengajuan *Menunggu*, menekan tombol setujui/tolak, dan memastikan status peminjaman terbarui. |
| **F-06** | Mahasiswa dapat menerima notifikasi pengingat batas waktu pengembalian alat maksimal 1 jam sebelum durasi pinjam berakhir. | Melakukan simulasi waktu tenggat pengembalian dan memverifikasi notifikasi muncul pada perangkat pengguna. |
| **F-07** | Mahasiswa dapat mengunduh rekapitulasi riwayat peminjaman pribadi dalam format berkas cetak (PDF) per semester. | Memilih menu unduh rekap semester dan memastikan berkas PDF terunduh ke penyimpanan perangkat. |

---

## 4. Kebutuhan Nonfungsional

| ID | Kategori | Rumusan Kriteria Terukur |
|:---:|:---------|:-------------------------|
| **NF-01** | **Kegunaan** | Mahasiswa dapat menyelesaikan proses pengajuan peminjaman alat dari halaman katalog utama maksimal dalam **4 langkah** interaksi layar. |
| **NF-02** | **Kinerja** | Daftar katalog alat laboratorium termuat dan tampil di layar dalam waktu **kurang dari 3 detik** menggunakan koneksi 4G atau Wi-Fi kampus. |
| **NF-03** | **Keamanan** | Mahasiswa hanya dapat melihat dan membatalkan data pengajuan milik akunnya sendiri, sedangkan perubahan status persetujuan hanya dapat diakses oleh akun berstatus **laboran**. |

---

## 5. Prioritas Fitur (MoSCoW)

| Prioritas | ID Fitur | Alasan Penetapan Prioritas |
|:----------|:---------|:---------------------------|
| **Must have** *(4 fitur — maks. 5)* | **F-01, F-03, F-04, F-05** | Merupakan alur inti proses bisnis peminjaman alat bagi persona Raka (melihat stok, mengajukan pinjam, memantau status) dan Bu Sari (validasi persetujuan) agar aplikasi berfungsi menggantikan log kertas pada tahap MVP. |
| **Should have** | **F-02** | Sangat membantu persona Raka menemukan alat spesifik dengan cepat saat jumlah inventaris bertambah, namun pada tahap awal katalog masih dapat ditelusuri dengan menggulir daftar utama. |
| **Could have** | **F-06** | Memberikan nilai tambah untuk mencegah keterlambatan pengembalian alat oleh mahasiswa, tetapi dapat diimplementasikan pada tahap penyempurnaan setelah alur transaksi utama stabil. |
| **Won't have (saat ini)** | **F-07** | Tidak menjadi kebutuhan mendesak pada sesi penggunaan singkat di perangkat mobile; rekapitulasi laporan administrasi semester lebih sesuai ditangani pada sistem backend SI. |

---

## 6. User Flow — Alur Utama Pengajuan Peminjaman Alat

Diagram berikut menggambarkan alur utama pengguna utama (**Mahasiswa**) mulai dari membuka aplikasi hingga pengajuan peminjaman berhasil tercatat, mencakup **9 langkah proses** dan **2 titik keputusan** beserta cabang gagalnya:

```mermaid
flowchart TD
    Start(["Mulai: Mahasiswa membuka aplikasi"]) --> Step1["1. Halaman Utama: Melihat katalog alat laboratorium"]
    Step1 --> Step2["2. Memilih salah satu alat dari daftar"]
    Step2 --> Dec1{"3. Apakah status alat<br>Tersedia?"}
    
    Dec1 -- "Tidak (Dipinjam/Perbaikan)" --> Fail1["4a. Tampilkan pesan bahwa alat tidak tersedia"]
    Fail1 --> Step1
    
    Dec1 -- "Ya" --> Step4["4b. Halaman Detail: Membuka formulir pengajuan pinjam"]
    Step4 --> Step5["5. Mengisi tanggal pinjam, durasi, dan keperluan"]
    Step5 --> Step6["6. Menekan tombol Ajukan Peminjaman"]
    Step6 --> Dec2{"7. Apakah seluruh data<br>formulir valid?"}
    
    Dec2 -- "Tidak" --> Fail2["8a. Tampilkan pesan kesalahan pada kolom yang kosong/tidak valid"]
    Fail2 --> Step5
    
    Dec2 -- "Ya" --> Step8["8b. Sistem menyimpan data pengajuan dengan status Menunggu"]
    Step8 --> Step9["9. Menampilkan halaman konfirmasi & ringkasan pengajuan"]
    Step9 --> End(["Tujuan Tercapai: Pengajuan peminjaman tercatat"])