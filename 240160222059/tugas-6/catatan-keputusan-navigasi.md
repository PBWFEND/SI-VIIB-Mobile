# Catatan Keputusan Navigasi dan Interaksi — Generasi Coffee Mobile

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | Gilang Nugraha Priyadi |
| **NPM** | 240160222059 |
| **Kelas** | SI-VIIB |
| **Domain Pilihan** | Usaha Mikro — Generasi Coffee |

---

## Tabel Keputusan Navigasi dan Interaksi

| Keputusan | Pilihan Rancangan | Alasan (Merujuk IA, Kebutuhan, dan Prinsip Interaksi) |
| :--- | :--- | :--- |
| **Nama route** | Menggunakan peta route bernama terpusat pada `MaterialApp` (`'/'`, `'/detail'`, `'/form-pesan'`) dengan `Navigator.pushNamed` dan `Navigator.pop`. | Menjaga satu sumber kebenaran (*single source of truth*) yang selaras dengan layar pada *Information Architecture* Tugas 5 serta mencegah kesalahan pemanggilan layar maupun penutupan aplikasi secara tidak sengaja saat menekan tombol kembali. |
| **Data antarlayar** | Mengirim objek `DataMenuKopi` saat membuka `/detail` dan membacanya melalui `ModalRoute.of(context)?.settings.arguments` menggunakan pemeriksaan tipe `is` serta cabang *null*. | Memenuhi **F-01** dan **F-02** secara *read-only* di halaman detail tanpa duplikasi data, sekaligus mencegah *runtime error* apabila rute dibuka tanpa membawa argumen data. |
| **Validator tiap field** | Menggunakan `GlobalKey<FormState>` dengan validator pada keempat `TextFormField`: menolak nilai `null` atau spasi kosong (`value.trim().isEmpty`) pada Nama Pelanggan, Nama Menu, dan Varian, serta memvalidasi angka bulat positif (`> 0`) pada Jumlah Pesanan. | Memenuhi kebutuhan nonfungsional **NF-03 (Keamanan & Validasi)** agar pesanan kosong atau jumlah cup bernilai nol tidak dapat dikirim ke antrean barista, serta membersihkan seluruh `TextEditingController` pada `dispose()` untuk mencegah kebocoran memori. |
| **Feedback tiap aksi** | Menampilkan pesan error langsung di bawah `TextFormField` saat `validate()` gagal, dan menampilkan `SnackBar` konfirmasi *"Pesanan ... dikirim (simulasi)"* sebelum menjalankan `Navigator.pop(context)` saat form valid. | Memberikan kepastian langsung kepada Persona 1 (Dimas) bahwa sistem telah merespons inputnya dengan benar sehingga pengguna tidak menekan tombol kirim berulang kali. |