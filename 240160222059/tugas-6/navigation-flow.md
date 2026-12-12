# Navigation Flow — Generasi Coffee Mobile

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | Gilang Nugraha Priyadi |
| **NPM** | 240160222059 |
| **Kelas** | SI-VIIB |
| **Domain Pilihan** | Usaha Mikro — Generasi Coffee |

---

## 1. Daftar Route (Berdasarkan IA Tugas 5)

| Nama Route | Layar pada IA | Dibuka Dari | Data yang Dikirim (`arguments`) | Kebutuhan Terpenuhi | Status Route |
| :--- | :--- | :--- | :--- | :---: | :--- |
| `/` | Layar Katalog Utama | Awal aplikasi (`initialRoute`) | — | F-01 | `initialRoute` |
| `/detail` | Layar Detail Menu (Read-Only) | Ketukan kartu menu pada `/` (`pushNamed`) | Objek `DataMenuKopi` | F-01, F-02 | Route dalam |
| `/form-pesan` | Layar Form Pemesanan & Kustomisasi | Tombol FAB di `/` atau tombol "Pesan Menu Ini" di `/detail` (`pushNamed`) | Opsional `String` nama menu terpilih | F-02, F-03 | Route dalam |

---

## 2. Diagram Navigation Flow

```mermaid
flowchart TD
    U["Layar Katalog Utama<br>(Route: '/' — F-01)"] -->|"Ketuk kartu menu<br>pushNamed('/detail', arguments: menu)"| D["Layar Detail Menu<br>(Route: '/detail' — Read-Only)"]
    D -->|"Tombol 'Kembali'<br>Navigator.pop()"| U
    U -->|"Tombol FAB 'Pesan Sekarang'<br>pushNamed('/form-pesan')"| F["Layar Form Pemesanan<br>(Route: '/form-pesan' — F-02, F-03)"]
    D -->|"Tombol 'Pesan Menu Ini'<br>pushNamed('/form-pesan', arguments: menu.nama)"| F
    F -->|"Submit valid → SnackBar → Navigator.pop()"| U
    F -->|"Tombol 'Batal & Kembali'<br>Navigator.pop()"| U
```

---

## 3. Alasan Pemilihan `initialRoute`

Route `/` (**Layar Katalog Utama**) ditetapkan sebagai `initialRoute` karena memenuhi kebutuhan prioritas utama (*Must have* — `F-01`) bagi pelanggan untuk langsung melihat daftar menu dan status ketersediaan stok saat aplikasi dibuka. Dari layar awal ini, pengguna dapat menelusuri rincian komposisi minuman pada `/detail` maupun langsung mengisi formulir pemesanan pada `/form-pesan` dalam satu kali ketukan.