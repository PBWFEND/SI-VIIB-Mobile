# Refleksi Tugas 14

1. Risiko paling penting pada tahap integrasi adalah ketidakkonsistenan state, di mana data yang diubah di halaman detail tidak terbarui di halaman daftar.
2. Mitigasi yang dipilih adalah dengan mengembalikan objek data yang telah diperbarui melalui `Navigator.pop` dan menangkapnya di halaman daftar untuk memperbarui `_daftarPesanan`.
3. Hal yang masih perlu diperbaiki adalah menyambungkan alur ini ke API sungguhan (REST API) dan menambahkan penanganan loading/error state saat data diambil dari server.