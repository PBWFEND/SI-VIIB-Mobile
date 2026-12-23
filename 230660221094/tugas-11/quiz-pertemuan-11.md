quiz-pertemuan-11.md
# Quiz Pertemuan 11 — Fitur Perangkat Sesuai Kebutuhan

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Pertemuan:** 11  
**CPMK:** CPMK-3  
**Proyek:** SIPUSKAM (Sistem Informasi Perpustakaan Kampus)

---

## Soal 1 — Pemilihan Fitur

Pemilihan fitur perangkat harus disesuaikan dengan kebutuhan pengguna dan proses bisnis aplikasi. Fitur yang dikembangkan sebaiknya memberikan manfaat nyata serta membantu pengguna menyelesaikan aktivitasnya.

Pada proyek SIPUSKAM, fitur yang dipilih adalah pemilihan foto sampul buku menggunakan kamera dan galeri.

Fitur ini dipilih karena petugas perpustakaan membutuhkan gambar sampul untuk melengkapi informasi buku. Dengan memanfaatkan kamera dan galeri, petugas dapat mengambil foto secara langsung atau memilih gambar yang sudah tersedia pada perangkat.

Oleh karena itu, fitur kamera dan galeri sesuai dengan kebutuhan pengelolaan informasi buku pada aplikasi SIPUSKAM.

## Soal 2 — Permission

Permission merupakan izin yang diperlukan aplikasi untuk mengakses fitur atau sumber daya tertentu pada perangkat, seperti kamera dan galeri. Permission diperlukan untuk menjaga keamanan dan privasi pengguna agar aplikasi tidak mengakses perangkat tanpa persetujuan.

Beberapa kondisi yang harus ditangani aplikasi adalah:

1. **Permission diminta:** Aplikasi menjalankan proses permintaan izin sesuai kebutuhan akses perangkat.
2. **Permission diterima:** Aplikasi dapat melanjutkan proses pengambilan atau pemilihan gambar.
3. **Permission ditolak:** Aplikasi harus menangani penolakan dengan menampilkan informasi yang sesuai dan tidak memaksakan akses.
4. **Fitur tidak tersedia:** Aplikasi perlu menampilkan pesan bahwa fitur perangkat tidak dapat digunakan.

Pada SIPUSKAM, proses pengambilan gambar ditangani melalui package `image_picker`, sedangkan kesalahan selama proses ditangani menggunakan `try-catch`.

## Soal 3 — Pembatalan Pemilihan

`XFile?` merupakan tipe data yang digunakan untuk menampung file gambar hasil pemilihan. Tanda `?` menunjukkan bahwa nilai tersebut boleh berupa objek `XFile` atau `null`.

Jika hasil pemilihan bernilai `null`, artinya pengguna membatalkan proses pemilihan gambar dan tidak menghasilkan file gambar baru.

Pada aplikasi SIPUSKAM, kondisi tersebut ditangani dengan memeriksa apakah hasil pemilihan tidak bernilai `null` sebelum memperbarui gambar yang dipilih.

Contoh implementasi:

```dart
if (hasil != null) {
  _gambarTerpilih = hasil;
}
```

Dengan demikian, ketika pengguna membatalkan pemilihan gambar, aplikasi tidak mengalami error dan gambar sebelumnya tetap dipertahankan.

## Soal 4 — Service Layer

Service layer merupakan bagian aplikasi yang bertanggung jawab menangani proses atau logika tertentu, sehingga tidak bercampur langsung dengan kode antarmuka pengguna.

Pada proyek SIPUSKAM, service layer diimplementasikan melalui file `lib/services/layanan-gambar.dart`.

File tersebut menyediakan dua method utama:

- `ambilDariKamera()`: menangani proses pengambilan gambar menggunakan kamera.
- `ambilDariGaleri()`: menangani proses pemilihan gambar melalui galeri.

Pemanggilan package sebaiknya ditempatkan pada service layer agar kode lebih terstruktur, mudah dipelihara, dan dapat digunakan kembali.

Sementara itu, widget bertanggung jawab mengatur tampilan, menerima interaksi pengguna, serta memperbarui state berdasarkan hasil yang diterima dari service layer.

Pemisahan tersebut membuat kode aplikasi lebih mudah dikembangkan dan mengurangi ketergantungan antara tampilan dengan proses pengambilan gambar.

## Soal 5 — State Fitur Perangkat

Dalam penggunaan fitur perangkat, terdapat beberapa state yang perlu ditangani, yaitu:

1. **Loading:** Menunjukkan bahwa proses pengambilan atau pemilihan gambar sedang berlangsung.
2. **Success:** Menunjukkan bahwa gambar berhasil dipilih dan dapat ditampilkan pada area pratinjau.
3. **Cancelled:** Menunjukkan bahwa pengguna membatalkan pemilihan gambar sehingga aplikasi tidak mengganti gambar sebelumnya.
4. **Error:** Menunjukkan bahwa terjadi kesalahan selama proses pengambilan atau pemilihan gambar.
5. **Permission Denied:** Menunjukkan bahwa pengguna menolak izin akses perangkat sehingga aplikasi tidak dapat melanjutkan proses yang membutuhkan izin tersebut.

Pada aplikasi SIPUSKAM, state dikelola menggunakan variabel:

```dart
XFile? _gambarTerpilih;
bool _sedangMemuat = false;
String? _pesanError;
```

Ketiga variabel tersebut digunakan untuk mengelola hasil gambar, indikator loading, dan pesan kesalahan. Kondisi pembatalan ditangani melalui pemeriksaan nilai `null`, sedangkan penolakan izin atau kesalahan akses ditangani melalui mekanisme error.

---

## Kesimpulan

Berdasarkan materi Pertemuan 11, pengembangan fitur perangkat harus disesuaikan dengan kebutuhan pengguna dan proses bisnis aplikasi. Melalui proyek SIPUSKAM, saya menerapkan fitur kamera dan galeri menggunakan package `image_picker`, menerapkan service layer, serta menangani kondisi loading, berhasil, pembatalan, dan error.

Dengan penerapan tersebut, aplikasi menjadi lebih interaktif dan dapat memanfaatkan kemampuan perangkat sesuai kebutuhan pengelolaan informasi buku.