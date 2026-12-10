```markdown
# Pemetaan Kebutuhan dan Keputusan Teknis — Kantin Kampus Digital

* **Nama:** Reina Anatasya Kusumah Putri
* **NIM:** 230660221103
* **Kelas:** SI-VIIB
* **Domain Sistem Informasi:** Pemesanan & Antrean Kantin Kampus

---

## 1. Tabel Pemetaan Kebutuhan ke Implementasi

| Kebutuhan Utama Pengguna | Fitur atau Halaman | Status | Alasan atau Catatan Bukti |
| :--- | :--- | :---: | :--- |
| **KB-01:** Mahasiswa dan petugas dapat melihat daftar seluruh pesanan kantin secara teratur. | Halaman Utama Daftar Antrean (`HalamanUtamaTerintegrasi` — `_bangunDaftarPesanan` di `lib/main.dart`). | **Selesai** | Menampilkan nomor meja, nama menu, jumlah porsi, nama pemesan, ID unik, dan lencana status (`TC-01`). |
| **KB-02:** Pengguna dapat membuat pesanan baru dengan input yang tervalidasi agar tidak terjadi kesalahan jumlah atau data kosong. | Halaman Form Tambah Pesanan (`HalamanFormPesanan` di `lib/main.dart` & `ValidatorKantin` di `tugas-12`). | **Selesai** | Validasi wajib isi nama/menu serta rentang porsi `1..50` dan meja `1..99`, dilengkapi penjagaan *double-submit* (`TC-02`, `TC-05`). |
| **KB-03:** Pengguna dapat melihat rincian pesanan tertentu dan petugas dapat memperbarui status proses pesanan. | Panel / Halaman Detail Pesanan (`_bangunPanelDetail` & `_ubahStatusBerdasarkanId` di `lib/main.dart`). | **Selesai** | Menggunakan kunci unik `id` (`KTN-001`, dst.) dan method `salinDengan()` sehingga status langsung tersinkron ke daftar (`TC-03`). |
| **KB-04:** Pengguna dapat menyaring daftar pesanan berdasarkan status antrean (`Menunggu`, `Sedang Dimasak`, `Siap Diambil`). | Baris Filter Status (`_bangunBarisFilter` dengan `FilterChip` di `lib/main.dart`). | **Selesai** | Menyaring tampilan melalui getter `_daftarTersaring` tanpa memodifikasi daftar sumber `_semuaPesanan` (`TC-04`). |
| **KB-05:** Aplikasi tetap nyaman digunakan pada layar sempit (ponsel) maupun layar lebar (tablet/web) serta menangani kondisi kosong dan gagal. | Tata Letak Responsif `LayoutBuilder` (`breakpoint 720px`) & tampilan keadaan antarmuka (`_bangunKeadaanGagal`). | **Selesai** | Beralih otomatis antara 1 kolom (`400px`) dan 2 kolom (`900px`) tanpa `RenderFlex overflow` (`TC-06`, `TC-07`). |
| **KB-06:** Penyimpanan transaksi terhubung penuh ke database server multi-pengguna dengan autentikasi JWT persisten. | Integrasi Backend Produksi & `flutter_secure_storage`. | **Sebagian** | Struktur model `PesananKantin` dan abstraksi `TokenStorage` sudah siap, namun pada `1.0.0-rc.1` masih menggunakan state sesi lokal. |

---

## 2. Diagram Arsitektur Project

Diagram berikut mencerminkan struktur nyata kode yang diimplementasikan pada project **Kantin Kampus Digital**:

```mermaid
flowchart TB
  UI["Widget UI<br>(Daftar, FilterChip, Panel Detail, Form)"] <-->|"Interaksi & Render"| STATE["State Halaman Utama<br>(_HalamanUtamaTerintegrasiState)"]
  STATE <-->|"Kelola Daftar & Filter"| MODEL["Kontrak Data Bersama<br>(PesananKantin & StatusPesanan)"]
  STATE -.->|"Validasi & Keamanan"| SEC["ValidatorInput & SesiTokenStorage<br>(Modul Tugas 12)"]
  STATE -.->|"Uji Otomatis"| TEST["flutter_test & flutter analyze<br>(Modul Tugas 13)"]