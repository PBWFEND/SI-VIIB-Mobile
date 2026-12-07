# Quiz Pertemuan 14

**Soal 1:** Satu model data memastikan struktur data konsisten di semua halaman. Jika setiap halaman punya model sendiri, risiko utamanya adalah *mismatch* (ketidakcocokan) nama field atau tipe data, yang menyebabkan data hilang atau error (crash) saat dipindahkan antarhalaman.

**Soal 2:** Satu sumber data (Single Source of Truth) berarti data hanya diambil/disimpan dari satu tempat (misal: *Service* atau *Repository*). Hubungannya: Service mengambil data dari API/DB, menyimpannya ke State halaman, dan Widget hanya bertugas menampilkan data dari State tersebut.

**Soal 3:** `LayoutBuilder` lebih tepat digunakan saat kita perlu tahu batasan ukuran dari *widget induk* (misal: di dalam *split-screen* atau *grid*). `MediaQuery.sizeOf` digunakan untuk mengetahui ukuran *layar penuh* perangkat. Contoh: Di layar tablet, halaman daftar dibagi 2, sehingga area daftar hanya selebar 400px. `LayoutBuilder` akan mendeteksi 400px dan menampilkan 1 kolom, sedangkan `MediaQuery` akan salah mengira layar selebar 1000px dan memaksa 2 kolom.

**Soal 4:** Karena ketiganya memiliki makna berbeda. Memuat = sedang menunggu data. Kosong = data berhasil diambil tetapi memang tidak ada isinya (user tidak perlu melakukan apa-apa). Gagal = terjadi error jaringan (user harus mencoba lagi). Jika disamakan, pengguna akan bingung apakah harus menunggu, menambah data, atau memperbaiki internet.

**Soal 5:** 
1. Target sentuh minimal 48x48 piksel (terapkan `minimumSize` di tombol).
2. Kontras warna teks minimal 4.5:1 (gunakan `ColorScheme`).
3. Label pembaca layar (terapkan `tooltip` pada `IconButton`).

**Soal 6:** Komponen catatan rilis: Versi, Tanggal, Target, Fitur Utama, Perbaikan, Batasan, Cara Menjalankan. Versi `rc` (Release Candidate) perlu dicatat dan diuji karena masih dalam tahap kandidat; jika ada bug saat diuji, kita bisa memperbaikinya dan menaikkan versi menjadi `rc.2` sebelum rilis final (1.0.0).