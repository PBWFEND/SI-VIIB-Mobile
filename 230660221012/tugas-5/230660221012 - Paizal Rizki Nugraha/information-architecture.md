# Information Architecture — APK Catatan

## 1. Inventaris Layar

Inventaris berikut mengikuti tabel pemetaan kebutuhan pada Tugas 4. Fitur sinkronisasi (F-09) berstatus *Won't have* pada versi awal sehingga tidak dimasukkan sebagai layar implementasi Tugas 5.

| No. | Nama layar | Kebutuhan yang dipenuhi | Keterangan |
|---:|---|---|---|
| 1 | Beranda / Daftar Catatan **(Layar Utama)** | F-02, F-05, F-06, F-07 | Menampilkan daftar catatan, kategori, status, akses pencarian, dan aksi penghapusan. Keadaan kosong ditampilkan jika belum ada catatan. |
| 2 | Form Tambah Catatan | F-01, F-07 | Form untuk memasukkan judul, isi, dan kategori catatan baru. |
| 3 | Detail Catatan | F-03, F-05, F-08 | Menampilkan isi catatan, menyediakan konteks untuk menghapus dan membagikan catatan. |
| 4 | Form Edit Catatan | F-04, F-07 | Form untuk mengubah judul, isi, dan kategori catatan. |

**Catatan cakupan:** F-06 (pencarian) ditempatkan sebagai fungsi pada Beranda/Daftar Catatan, bukan layar terpisah, sesuai pemetaan Tugas 4. F-09 tidak dibuat karena ditetapkan sebagai *Won't have* pada versi awal.

## 2. Diagram Information Architecture

```mermaid
flowchart TD
    A["Beranda / Daftar Catatan\n(Layar Utama)\nF-02, F-05, F-06, F-07"]
    A --> B["Form Tambah Catatan\nF-01, F-07"]
    A --> C["Detail Catatan\nF-03, F-05, F-08"]
    C --> D["Form Edit Catatan\nF-04, F-07"]
```

## 3. Alasan Pemilihan Layar Utama

Beranda/Daftar Catatan dipilih sebagai layar utama karena secara langsung memenuhi kebutuhan Must have F-02, yaitu melihat catatan yang tersimpan, serta menjadi titik akses untuk kebutuhan F-05 berupa penghapusan catatan. Layar ini juga mendukung pencarian dan pengelompokan kategori sesuai F-06 dan F-07.
