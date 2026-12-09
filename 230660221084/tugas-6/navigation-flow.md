# Navigation Flow — Kumo Mentai

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Domain Sistem Informasi** | Usaha Mikro Dimsum Mentai (**Kumo Mentai**) |

---

## 1. Daftar Route (Berdasarkan Information Architecture Tugas 5)

Seluruh route berikut diturunkan langsung dari layar pelanggan pada Information Architecture Tugas 5 agar setiap perpindahan layar dapat ditelusuri ke kebutuhan fungsional *Must have*:

| Nama Route | Layar pada IA Tugas 5 | Dibuka Dari | Data yang Dikirim (`arguments`) | Kebutuhan yang Dipenuhi | `initialRoute` |
| :--- | :--- | :--- | :--- | :--- | :---: |
| **`/`** | **Halaman Utama (Katalog Menu)** | Titik masuk awal aplikasi (`initialRoute`) | — | `F-01` (Must) | **Ya** |
| **`/detail-menu`** | **Halaman Detail Menu** | Ketukan pada salah satu kartu menu (`pushNamed`) | Objek `DataMenuMentai` (read-only) | `F-02` (Must) | Tidak |
| **`/checkout`** | **Halaman Keranjang & Checkout** | Tombol aksi utama *"Buat Pesanan"* atau tombol *"Pesan Menu Ini"* (`pushNamed`) | Opsional: objek `DataMenuMentai` terpilih | `F-02`, `F-03` (Must) | Tidak |

---

## 2. Diagram Navigation Flow

Diagram berikut menggambarkan alur navigasi tugas utama pemesanan dimsum mentai mulai dari katalog menu hingga pengiriman form pesanan beserta mekanisme kembali (`pop`) dan feedback interaksi:

```mermaid
flowchart TD
    U["Halaman Utama (Katalog Menu)<br>(Route: '/' — initialRoute — F-01)"] -->|"Ketuk kartu menu<br>pushNamed '/detail-menu' + arguments"| D["Halaman Detail Menu<br>(Route: '/detail-menu' — F-02)"]
    D -->|"Tombol Kembali<br>Navigator.pop"| U
    D -->|"Tombol Pesan Menu Ini<br>pushNamed '/checkout' + arguments"| C["Halaman Keranjang & Checkout<br>(Route: '/checkout' — F-02, F-03)"]
    U -->|"Tombol Buat Pesanan<br>pushNamed '/checkout'"| C
    C -->|"Kirim form valid → SnackBar → Navigator.pop"| U
    C -->|"Tombol Batal / Kembali → Navigator.pop"| U
```

---

## 3. Alasan Pemilihan `initialRoute`

Route **`/`** (**Halaman Utama (Katalog Menu)**) dipilih sebagai `initialRoute` karena memenuhi kebutuhan *Must have* pertama (`F-01`), yaitu menampilkan daftar menu dimsum mentai beserta harga dan sisa stok porsi harian begitu aplikasi dibuka. Penempatan katalog sebagai titik masuk awal memudahkan Persona 1 (Nabila) memeriksa ketersediaan porsi sebelum melanjutkan ke layar detail menu (`F-02`) maupun pengisian form pemesanan (`F-03`).