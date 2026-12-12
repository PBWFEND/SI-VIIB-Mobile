# Diagram Alur Integrasi Data dan Proses Bisnis — Generasi Coffee Mobile

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | Gilang Nugraha Priyadi |
| **NPM** | 240160222059 |
| **Kelas** | SI-VIIB |
| **Domain Pilihan** | Usaha Mikro — Generasi Coffee |

---

## Diagram Alur Request Paralel (`Future.wait`) dan Penggabungan Identifier

```mermaid
flowchart TD
    UI["HalamanIntegrasiPesanan<br>(State: Loading / Sukses / Kosong / Error)"] -->|"1. Panggil service"| SVC["IntegrasiCoffeeService<br>.ambilPesananTerintegrasi()"]
    SVC -->|"2. Eksekusi paralel via Future.wait"| FW{"Future.wait"}

    FW -->|"GET /users"| EP1["Endpoint Pelanggan"]
    FW -->|"GET /comments"| EP2["Endpoint Menu Kopi"]
    FW -->|"GET /posts"| EP3["Endpoint Transaksi Pesanan"]

    EP1 -->|"fromJson"| M1["List<DataPelanggan><br>(id, nama, nomorMeja)"]
    EP2 -->|"fromJson"| M2["List<DataMenuApi><br>(id, namaMenu, harga)"]
    EP3 -->|"fromJson"| M3["List<DataPesananApi><br>(id, userId, menuId, status)"]

    M1 -->|"Lookup berdasarkan userId"| JOIN["Penggabungan Data & Aturan Status<br>(Map Lookup O(1))"]
    M2 -->|"Lookup berdasarkan menuId"| JOIN
    M3 --> JOIN

    JOIN -->|"List<DataPesananTerintegrasi>"| UI
```