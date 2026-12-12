# Refleksi Pembelajaran — Tugas 12

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | Gilang Nugraha Priyadi |
| **NPM** | 240160222059 |
| **Kelas** | SI-VIIB |

---

## Refleksi Tiga Kalimat

Risiko keamanan paling penting pada project Generasi Coffee Mobile adalah pengiriman data pesanan dan identitas sesi melalui jalur tidak terenkripsi serta manipulasi input jumlah pesanan atau harga apabila aplikasi hanya mengandalkan validasi di sisi client. Mitigasi yang dipilih adalah menerapkan lima validator ketat dengan sanitasi `trim()` dan batasan rentang nilai pada `PesananValidator`, mewajibkan protokol `https://` pada setiap endpoint, menghapus token sesi secara eksplisit saat tombol *logout* ditekan, serta menerapkan prinsip *least privilege* dengan hanya meminta izin kamera saat fitur lampiran bukti digunakan. Hal yang masih perlu diperbaiki untuk tahap produksi berikutnya adalah mengganti penyimpanan sesi simulasi dengan `flutter_secure_storage` berbasis enkripsi perangkat keras serta mengintegrasikan validasi otoritatif di sisi backend server.