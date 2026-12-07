
# Pemetaan Kebutuhan dan Arsitektur

## 1. Tabel Pemetaan Kebutuhan
| Kebutuhan | Fitur atau halaman | Status | Alasan atau catatan |
|:----------|:-------------------|:-------|:--------------------|
| Melihat seluruh pesanan | Halaman Daftar Pesanan | Selesai | Menggunakan `ListView.builder` |
| Menyaring pesanan | Filter Status | Selesai | Menggunakan `FilterChip` |
| Melihat informasi rinci | Halaman Detail Pesanan | Selesai | Data dikirim via parameter `Navigator` |
| Memperbarui status | Tombol "Tandai Selesai" | Selesai | Mengembalikan objek baru via `Navigator.pop` |

## 2. Arsitektur Project
```mermaid
flowchart TB
  UI[Widget / Halaman UI] --> STATE[State Halaman]
  STATE --> MODEL[Model Data Pesanan]
  STATE --> NAV[Navigator Routing]
  ```

## 3. Keputusan Teknis

### Keputusan 1: Responsive Layout
- **Kebutuhan:** Tampilan harus nyaman digunakan di HP maupun Web (Desktop).
- **Keputusan:** Menggunakan `LayoutBuilder` untuk mendeteksi lebar layar. Jika < 720px (1 kolom), jika >= 720px (2 kolom).
- **Alasan:** Agar pengguna tidak perlu melakukan zoom saat membuka aplikasi di layar lebar.
- **Konsekuensi:** Kode UI menjadi sedikit lebih panjang karena harus menangani dua kondisi (`Row` vs `ListView`).

### Keputusan 2: Sinkronisasi State Antar Halaman
- **Kebutuhan:** Status pesanan yang diubah di halaman detail harus langsung terlihat di halaman daftar.
- **Keputusan:** Menggunakan `Navigator.pop(context, objekPesananBaru)` lalu menangkapnya dengan `await Navigator.push` di halaman daftar.
- **Alasan:** Menghindari penggunaan state management yang kompleks (seperti Provider/Bloc) untuk aplikasi berskala kecil.
- **Konsekuensi:** Jika alur aplikasi semakin besar, cara ini bisa jadi tidak efisien dan harus migrasi ke state management terpusat.