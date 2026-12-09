# Diagram Alur Integrasi Data & Relasi Model — Kumo Mentai

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Domain Sistem Informasi** | Usaha Mikro Dimsum Mentai (**Kumo Mentai**) |

---

## 1. Diagram Alur Request, Parsing, dan Penggabungan Data (`Future.wait`)

```mermaid
flowchart TD
    UI["HalamanIntegrasiPesanan<br>(StatefulWidget)"] -->|"1. initState() / Refresh"| SVC["IntegrasiKumoMentaiService<br>.ambilPesananTerintegrasi()"]
    SVC -->|"2. Future.wait (Paralel)"| E1["GET /users<br>(Data Pelanggan)"]
    SVC -->|"2. Future.wait (Paralel)"| E2["GET /albums?_limit=5<br>(Katalog Menu Mentai)"]
    SVC -->|"2. Future.wait (Paralel)"| E3["GET /posts?_limit=10<br>(Transaksi Pesanan)"]

    E1 -->|"200 OK + fromJson"| M1["List<DataPelanggan><br>(Key: id)"]
    E2 -->|"200 OK + fromJson"| M2["List<DataMenuMentai><br>(Key: id)"]
    E3 -->|"200 OK + fromJson"| M3["List<DataPesananMentai><br>(FK: userId, menuId)"]

    M1 --> JOIN["3. Penggabungan Data via Lookup Map<br>(userId -> Pelanggan, menuId -> Menu)<br>+ Aturan Hitung Total Harga"]
    M2 --> JOIN
    M3 --> JOIN

    JOIN -->|"4. Return ViewModel"| VM["List<PesananTerintegrasi>"]
    VM -->|"5. setState()"| RENDER{"6. Evaluasi Kondisi UI"}
    RENDER -->|"Sukses (>0)"| LIST["ListView.builder + Tombol Transisi Status"]
    RENDER -->|"Kosong (0)"| EMPTY["Empty State (Inbox Icon)"]
    RENDER -->|"Gagal / Timeout"| ERR["Error State + Tombol Coba Lagi"]
```

---

## 2. Diagram Relasi Antar-Model Data

```mermaid
classDiagram
    class DataPelanggan {
        +int id
        +String nama
        +String telepon
        +String alamat
        +fromJson(Map) DataPelanggan
    }

    class DataMenuMentai {
        +int id
        +String namaMenu
        +int hargaSatuan
        +fromJson(Map) DataMenuMentai
    }

    class DataPesananMentai {
        +int id
        +int userId
        +int menuId
        +int jumlahPorsi
        +String catatanPedas
        +StatusPesanan status
        +fromJson(Map) DataPesananMentai
    }

    class PesananTerintegrasi {
        +int idPesanan
        +int userId
        +String namaPelanggan
        +String alamatPelanggan
        +int menuId
        +String namaMenu
        +int jumlahPorsi
        +int hargaSatuan
        +int totalHarga
        +StatusPesanan status
    }

    DataPesananMentai --> DataPelanggan : dihubungkan oleh userId
    DataPesananMentai --> DataMenuMentai : dihubungkan oleh menuId
    DataPelanggan ..> PesananTerintegrasi : menyuplai nama & alamat
    DataMenuMentai ..> PesananTerintegrasi : menyuplai namaMenu & hargaSatuan
    DataPesananMentai ..> PesananTerintegrasi : menyuplai transaksi & status
```