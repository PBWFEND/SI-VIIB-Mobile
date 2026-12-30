# Refleksi Pengerjaan Tugas 11

- **Nama**: Cecilia Erisca
- **NIM**: 230660221092
- **Kelas**: SI-VIIB

---

## Alasan Teknis Pemilihan Fitur

Fitur kamera dan galeri melalui package `image_picker` dipilih karena proses peminjaman peralatan laboratorium pada **LabKit Mobile** membutuhkan bukti visual kondisi fisik perangkat saat serah terima[cite: 19, 20]. Secara teknis, `image_picker` menyediakan antarmuka pemrograman asinkron yang mengembalikan `XFile?` sehingga mudah dibaca dalam bentuk byte dan divalidasi ukurannya sebelum dilampirkan ke dalam transaksi pengajuan[cite: 20].

## Kesulitan Konfigurasi dan Implementasi yang Ditemui

Kesulitan utama yang ditemui adalah menyesuaikan tampilan pratinjau gambar agar berjalan tanpa error pada target web Google Chrome sekaligus membedakan kondisi pengguna membatalkan pemilihan dengan kondisi gagal akses[cite: 19, 20]. Pada awalnya, penggunaan `Image.file` menimbulkan galat pada target web sehingga diubah menjadi pembacaan `Uint8List` melalui `readAsBytes()` untuk ditampilkan dengan `Image.memory`[cite: 19, 20]. Selain itu, nilai kembalian `null` dari `pickImage` ditangani secara eksplisit di lapisan service agar tidak memicu tampilan error dan tetap mempertahankan foto yang sudah dipilih sebelumnya[cite: 19, 20].

---

Deklarasi penggunaan AI: Gemini — membantu menjelaskan penanganan nilai null pada image_picker dan pembacaan byte gambar untuk target web; pengujian skenario dan verifikasi kode dilakukan oleh penulis.