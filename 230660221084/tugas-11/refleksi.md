# Refleksi Tugas 11 — Integrasi Fitur Perangkat

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Domain Sistem Informasi** | Usaha Mikro Dimsum Mentai (**Kumo Mentai**) |

---

## Refleksi Teknis

1. **Alasan Teknis Pemilihan Fitur Kamera dan Galeri (`image_picker`):**
   Fitur kamera dan galeri dipilih karena secara langsung menjawab kebutuhan verifikasi bukti transfer pembayaran dan foto patokan lokasi pengantaran pada proses bisnis pemesanan **Kumo Mentai**, sehingga pelanggan tidak perlu lagi mengirimkan gambar secara terpisah melalui WhatsApp. Dibandingkan fitur lokasi GPS atau notifikasi latar belakang, pengambilan gambar menghasilkan data visual konkret yang dapat langsung divalidasi oleh admin dapur dan diuji secara nyata pada target Flutter Web maupun perangkat seluler.

2. **Kesulitan Konfigurasi dan Penanganan Siklus Hidup Fitur:**
   Kesulitan utama yang ditemui adalah menyesuaikan cara menampilkan pratinjau gambar dari objek `XFile` agar berjalan tanpa error pada target web (`flutter run -d chrome`), karena penggunaan `Image.file(File(xfile.path))` tidak didukung oleh peramban web dan memicu error `_Namespace`. Masalah tersebut diatasi dengan membaca isi berkas sebagai `Uint8List` melalui `readAsBytes()` pada lapisan `LampiranFotoService` dan menampilkannya memakai `Image.memory`, sekaligus memisahkan penanganan nilai kembalian `null` (ketika pengguna membatalkan pemilihan) dari `PlatformException` (ketika izin kamera ditolak).

---

Deklarasi penggunaan AI: Gemini — membantu menjelaskan perbedaan penanganan XFile antara target web dan mobile menggunakan readAsBytes serta pola pemisahan PlatformException pada service layer; implementasi service, validasi ukuran berkas, dan pengujian di Chrome dilakukan serta diverifikasi oleh penulis.