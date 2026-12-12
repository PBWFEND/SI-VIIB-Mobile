# Refleksi Pembelajaran — Tugas 14

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | Gilang Nugraha Priyadi |
| **NPM** | 240160222059 |
| **Kelas** | SI-VIIB |

---

## Refleksi Tiga Kalimat

Integrasi fitur pemesanan Generasi Coffee membuktikan bahwa menyatukan halaman ke dalam satu project tidak cukup hanya dengan navigasi layar, melainkan membutuhkan satu model data (`PesananCoffee`) dan satu sumber data terpusat (`PesananRepository`) agar perubahan status di halaman detail langsung tercermin di halaman daftar tanpa inkonsistensi. Penyempurnaan UI/UX menggunakan tema Material 3, `LayoutBuilder` untuk peralihan otomatis satu dan dua kolom, serta pemisahan keadaan memuat, kosong, dan gagal menjadikan aplikasi bebas *overflow* dan jauh lebih mudah dipahami oleh pengguna maupun penguji penerima. Pada tahap persiapan demonstrasi akhir di Pertemuan 15, penyempurnaan berikutnya diarahkan pada pemolesan narasi skrip demo serta kesiapan penjelasan arsitektur dan batasan rilis.