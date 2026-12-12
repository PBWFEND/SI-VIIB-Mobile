# Information Architecture — Generasi Coffee Mobile

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | Gilang Nugraha Priyadi |
| **NPM** | 240160222059 |
| **Kelas** | SI-VIIB |
| **Domain Pilihan** | Usaha Mikro — Generasi Coffee |

---

## 1. Inventaris Layar (Berdasarkan Tabel Pemetaan Tugas 4)

Nama layar di bawah ini merujuk langsung pada kolom **Halaman yang Memenuhi** dalam dokumen analisis kebutuhan Tugas 4:

| No. | Nama Layar | ID Kebutuhan | Peran Pengguna | Fungsi Utama Layar |
| :---: | :--- | :---: | :--- | :--- |
| 1 | **Halaman Utama (Katalog Menu)** *(Layar Utama)* | F-01 | Pelanggan | Menampilkan daftar katalog menu minuman dan pastry beserta harga dan status stok (`Tersedia`/`Habis`). |
| 2 | **Halaman Detail & Kustomisasi Menu** | F-02 | Pelanggan | Memilih varian suhu (`Hot`/`Ice`), tingkat gula (`Normal`/`Less Sugar`), dan jumlah item pesanan. |
| 3 | **Halaman Keranjang & Checkout** | F-03 | Pelanggan | Meninjau item pesanan, memilih metode pembayaran (`QRIS`/`Tunai di Kasir`), dan mengirim pesanan. |
| 4 | **Halaman Status & Riwayat Pesanan** | F-04, F-07 | Pelanggan | Memantau progres antrean aktif (`Menunggu Konfirmasi`, `Sedang Diracik`, `Siap Diambil`) serta melihat riwayat lokal. |
| 5 | **Halaman Antrean Barista** | F-05 | Barista | Menampilkan antrean pesanan pelanggan masuk secara berurutan. |
| 6 | **Halaman Detail Antrean Barista** | F-06 | Barista | Melihat rincian varian racikan pesanan dan mengubah status menjadi `Siap Diambil`. |

---

## 2. Diagram Information Architecture (IA)

```mermaid
flowchart TD
    U["Halaman Utama (Katalog Menu)<br>[Layar Utama — F-01]"] --> D["Halaman Detail & Kustomisasi Menu<br>[F-02]"]
    U --> K["Halaman Keranjang & Checkout<br>[F-03]"]
    U --> R["Halaman Status & Riwayat Pesanan<br>[F-04, F-07]"]
    B["Halaman Antrean Barista<br>[F-05]"] --> BD["Halaman Detail Antrean Barista<br>[F-06]"]
```

---

## 3. Alasan Pemilihan Layar Utama

**Halaman Utama (Katalog Menu)** ditetapkan sebagai layar utama (*entry point*) aplikasi karena memenuhi kebutuhan prioritas tertinggi (*Must have* — `F-01`) bagi persona utama (Dimas — Pelanggan Reguler) untuk langsung memindai ketersediaan menu kopi saat membuka aplikasi. Dari layar utama ini, pengguna memiliki akses langsung menuju kustomisasi varian (`F-02`), ringkasan keranjang (`F-03`), maupun pemantauan status antrean pesanannya (`F-04`) tanpa melalui alur berlapis.