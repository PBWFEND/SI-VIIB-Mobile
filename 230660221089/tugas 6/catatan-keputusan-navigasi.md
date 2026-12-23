# Catatan Keputusan Navigasi — LabKit Mobile

- **Nama**: Intan Nurdewi Sekarnasih
- **NIM**: 230660221089
- **Kelas**: SI-VIIB

---

| Keputusan | Pilihan Anda | Alasan (Merujuk IA / Kebutuhan) |
|:----------|:-------------|:--------------------------------|
| **Nama route** | Menggunakan route bernama terpusat: `'/'`, `'/detail'`, dan `'/form'` | Menjaga konsistensi pemetaan layar dari *Information Architecture* Tugas 5 sehingga setiap perpindahan layar dapat dilacak langsung ke kebutuhan **F-01** dan **F-03** tanpa penulisan konstruktor layar yang tersebar. |
| **Data antarlayar** | Mengirim objek model `AlatLab` melalui parameter `arguments` pada `Navigator.pushNamed` disertai pengecekan tipe `is` dan cabang `null` | Memenuhi kebutuhan **F-01** agar layar `/detail` dapat menampilkan spesifikasi alat yang dipilih dari katalog secara *read-only*, sekaligus mencegah aplikasi crash apabila route dibuka tanpa data *arguments*. |
| **Validator tiap field** | Validasi input wajib (`value == null \|\| value.trim().isEmpty`), validasi angka bulat positif untuk durasi, serta panjang minimal 5 karakter untuk keperluan | Memenuhi kebutuhan **F-03** dengan mencegah masuknya data pengajuan kosong, spasi saja, atau durasi tidak valid sebelum pengajuan diproses. |
| **Feedback tiap aksi** | Pesan error otomatis di bawah masing-masing `TextFormField` saat input salah, serta `SnackBar` konfirmasi saat form berhasil dikirim | Memberikan kepastian respons bagi persona mahasiswa (Raka) yang terburu-buru di sela jadwal kuliah agar tidak mengirim pengajuan berulang kali akibat tidak ada umpan balik sistem. |