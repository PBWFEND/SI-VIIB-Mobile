# Catatan Keputusan Navigasi dan Interaksi — Kumo Mentai

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Domain Sistem Informasi** | Usaha Mikro Dimsum Mentai (**Kumo Mentai**) |

---

## Tabel Keputusan Navigasi dan Interaksi

| Keputusan | Pilihan Anda | Alasan (Merujuk Information Architecture dan Kebutuhan) |
| :--- | :--- | :--- |
| **Nama route** | Peta route bernama terpusat pada `MaterialApp`: `'/'` (Halaman Utama / Katalog Menu), `'/detail-menu'` (Halaman Detail Menu), dan `'/checkout'` (Halaman Keranjang & Checkout) | Seluruh nama route diturunkan langsung dari tiga layar pelanggan *Must have* pada IA Tugas 5 (`F-01`, `F-02`, `F-03`) dengan penulisan huruf kecil terpusat agar terhindar dari kesalahan ketik (*case-sensitive*) dan mudah ditelusuri kembali ke dokumen analisis. |
| **Data antarlayar (`arguments`)** | Mengirim objek `DataMenuMentai` secara satu arah (*read-only*) saat kartu menu diketuk menuju `'/detail-menu'` (dan opsional ke `'/checkout'`), disertai pemeriksaan tipe `args is DataMenuMentai` serta tampilan pengganti bila bernilai `null` | Memenuhi kebutuhan **`F-02`** agar pelanggan melihat rincian varian saus, harga, dan sisa stok menu yang dipilih tanpa harus mengetik ulang nama menu, sekaligus menjaga layar detail tetap aman dari error apabila dibuka tanpa membawa data. |
| **Validator tiap field** | Menggunakan `GlobalKey<FormState>` dengan validator pada seluruh 5 field (`Nama Pemesan`, `Menu Dimsum Mentai`, `Jumlah Porsi`, `Varian Saus & Level Pedas`, dan `Metode Pengambilan / Alamat`) yang menolak input kosong/spasi (`value == null \|\| value.trim().isEmpty`) serta memvalidasi angka `> 0` pada jumlah porsi | Memenuhi kebutuhan **`F-02`** dan **`F-03`** serta mencegah masalah pencatatan pesanan manual pada Tugas 4 (varian saus dan level pedas yang terlewat atau pesanan kosong), sekaligus memastikan seluruh `TextEditingController` dibersihkan melalui `dispose()` pada `StatefulWidget`. |
| **Feedback tiap aksi** | Menampilkan pesan validator berwarna merah langsung di bawah kolom yang belum valid saat pengiriman gagal, serta menampilkan `SnackBar` konfirmasi rincian pesanan saat pengiriman valid sebelum `Navigator.pop(context)` | Memberikan kepastian visual bagi Persona 1 (Nabila) yang memesan dalam durasi singkat (2–5 menit) mengenai kolom mana yang perlu diperbaiki maupun konfirmasi bahwa pesanannya telah tercatat (simulasi) agar tidak menekan tombol kirim berulang kali. |
| **Jalan kembali (`Navigator.pop`)** | Menyediakan tombol kembali eksplisit (`OutlinedButton.icon`) dan tombol kembali bawaan `AppBar` hanya pada layar dalam (`'/detail-menu'` dan `'/checkout'`), tanpa tombol `pop` pada layar utama `'/'` | Mencegah pengguna keluar dari aplikasi secara tidak sengaja akibat pemanggilan `Navigator.pop` pada tumpukan (*stack*) terdasar (`'/'`), sekaligus memastikan alur pemesanan ringkas maksimal tiga layar. |