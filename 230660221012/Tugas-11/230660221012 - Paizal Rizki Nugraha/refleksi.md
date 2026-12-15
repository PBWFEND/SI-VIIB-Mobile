# Refleksi Tugas 11 — Integrasi Fitur Perangkat

## Alasan Teknis Pemilihan Fitur

Kamera dan galeri dipilih karena sesuai dengan kebutuhan APK Catatan untuk melampirkan dokumentasi visual, seperti bukti tugas, foto pengumuman, atau kegiatan. `image_picker` menyediakan pemilihan gambar secara asynchronous dan menghasilkan objek `XFile`.

## Kesulitan Konfigurasi

Hal yang perlu diperhatikan adalah perbedaan permission dan perilaku pemilih media pada tiap platform. Android memerlukan deklarasi izin kamera untuk pengambilan foto, sedangkan akses galeri mengikuti mekanisme pemilih media sistem. Pembatalan harus dibedakan dari error: hasil `null` berarti pengguna membatalkan, sedangkan exception ditampilkan sebagai pesan error tanpa menghapus foto sebelumnya.

## Skenario Pengujian

Kolom actual result belum diisi sebagai hasil pengujian nyata. Lengkapi setelah aplikasi dijalankan pada perangkat Android.

| Skenario | Expected result | Actual result |
|---|---|---|
| Fitur berhasil digunakan | Kamera mengambil foto atau galeri memilih gambar; pratinjau dan pesan berhasil muncul. | Belum diuji pada perangkat; isi setelah pengujian. |
| Pengguna membatalkan aksi | Hasil `null`; foto/state sebelumnya tetap dipertahankan dan pesan pembatalan muncul. | Belum diuji pada perangkat; isi setelah pengujian. |
| Permission ditolak | Pesan izin ditampilkan; aplikasi tidak crash dan state sebelumnya tetap ada. | Belum diuji pada perangkat; isi setelah pengujian. |
| Package atau perangkat menghasilkan error | Exception ditangkap; pesan error dan tindakan coba lagi ditampilkan. | Belum diuji pada perangkat; isi setelah pengujian. |

## Deklarasi Penggunaan AI

ChatGPT digunakan untuk membantu menyusun service `image_picker`, antarmuka Flutter, dokumentasi permission, dan skenario pengujian. Penulis bertanggung jawab memeriksa, menjalankan, menguji pada perangkat, dan memahami implementasi sebelum dikumpulkan.
