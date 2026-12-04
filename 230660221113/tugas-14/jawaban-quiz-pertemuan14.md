# Jawaban Quiz Pertemuan 14 — Integrasi Project dan Penyempurnaan UI/UX

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Pertemuan:** 14  
**CPMK:** CPMK-5  
**Nama:** Muhammad Andre Nugraha  
**NIM:** 230660221113  
**Project:** FasKampus

---

## Soal 1 — Integrasi Fitur

**Mengapa integrasi fitur memerlukan satu model data yang dipakai bersama? Jelaskan risiko yang muncul apabila setiap halaman memiliki model sendiri.**

Integrasi fitur memerlukan satu model data yang dipakai bersama agar seluruh halaman menggunakan struktur dan informasi yang sama. Dengan adanya satu model data, proses pengiriman, pengambilan, perubahan, dan penghapusan data menjadi lebih konsisten.

Contohnya pada aplikasi FasKampus, model `DataPengajuan` digunakan untuk menyimpan informasi seperti ID, nama fasilitas, tanggal, jam mulai, jam selesai, tujuan, dan status pengajuan.

Apabila setiap halaman memiliki model sendiri, beberapa risiko yang dapat terjadi adalah:

1. Struktur data antarhalaman menjadi berbeda.
2. Terjadi kesalahan ketika data dikirim dari satu halaman ke halaman lain.
3. Perubahan data harus dilakukan pada banyak model.
4. Status pengajuan dapat berbeda antara satu halaman dengan halaman lainnya.
5. Proses pemeliharaan aplikasi menjadi lebih sulit.

Oleh karena itu, penggunaan satu model data bersama membuat integrasi fitur lebih mudah dikelola dan mengurangi kemungkinan terjadinya kesalahan.

## Soal 2 — Sumber Data

**Apa yang dimaksud satu sumber data pada aplikasi Flutter? Jelaskan hubungan antara service, state halaman, dan widget.**

Satu sumber data atau *Single Source of Truth* adalah konsep ketika data utama aplikasi dikelola melalui satu sumber yang menjadi acuan bagi seluruh bagian aplikasi.

Dalam Flutter, hubungan antara service, state halaman, dan widget dapat dijelaskan sebagai berikut:

1. **Service:** Bertugas melakukan komunikasi dengan sumber data, seperti mengambil, menyimpan, mengubah, dan menghapus data melalui REST API.
2. **State halaman:** Menyimpan kondisi dan data yang sedang digunakan oleh halaman, misalnya daftar pengajuan, loading, berhasil, atau error.
3. **Widget:** Bertugas menampilkan data dan kondisi halaman kepada pengguna berdasarkan state yang tersedia.

Contoh penerapannya pada FasKampus:

- `PengajuanService` mengambil data pengajuan dari REST API menggunakan metode GET.
- State halaman menyimpan hasil pengambilan data tersebut.
- Widget menampilkan daftar pengajuan kepada pengguna.

Dengan pembagian tugas tersebut, kode menjadi lebih terstruktur dan perubahan data dapat ditampilkan melalui pembaruan state tanpa harus mengatur tampilan secara manual satu per satu.

## Soal 3 — Tata Letak Responsif

**Kapan `LayoutBuilder` lebih tepat digunakan daripada `MediaQuery.sizeOf`? Berikan satu contoh kasus pada halaman daftar dan detail.**

`LayoutBuilder` lebih tepat digunakan ketika tata letak perlu menyesuaikan ukuran ruang yang tersedia pada suatu widget atau komponen tertentu.

Sementara itu, `MediaQuery.sizeOf` digunakan ketika aplikasi membutuhkan informasi ukuran layar perangkat secara keseluruhan.

Contoh penerapan pada aplikasi FasKampus:

1. **Halaman Daftar:** `LayoutBuilder` dapat digunakan untuk mengatur jumlah kolom daftar fasilitas. Pada ruang yang sempit, fasilitas ditampilkan dalam satu kolom, sedangkan pada ruang yang lebih lebar dapat ditampilkan dalam dua kolom.
2. **Halaman Detail:** `LayoutBuilder` dapat digunakan untuk mengatur posisi informasi fasilitas dan detail pengajuan. Pada layar sempit, komponen ditampilkan secara vertikal, sedangkan pada layar lebar dapat disusun secara berdampingan.

Contoh kode:

```dart
LayoutBuilder(
  builder: (context, constraints) {
    if (constraints.maxWidth < 600) {
      return const Text('Tampilan satu kolom');
    }

    return const Text('Tampilan dua kolom');
  },
)
```

Dengan tata letak responsif, aplikasi dapat digunakan pada berbagai ukuran layar tanpa membuat komponen saling bertumpuk atau sulit dibaca.

## Soal 4 — Keadaan Antarmuka

**Mengapa keadaan kosong, keadaan gagal, dan keadaan memuat perlu dibedakan? Jelaskan akibatnya bagi pengguna apabila ketiganya ditampilkan dengan pesan yang sama.**

Keadaan kosong, gagal, dan memuat perlu dibedakan karena masing-masing menunjukkan kondisi aplikasi yang berbeda.

Penjelasannya:

1. **Loading (Memuat):** Menunjukkan bahwa aplikasi sedang mengambil atau memproses data dari server.
2. **Empty (Kosong):** Menunjukkan bahwa proses berhasil, tetapi belum ada data yang tersedia.
3. **Error (Gagal):** Menunjukkan bahwa proses pengambilan data mengalami masalah, misalnya karena koneksi internet atau server tidak dapat diakses.

Contoh penerapan pada FasKampus:

- Loading: Menampilkan indikator ketika daftar pengajuan sedang dimuat.
- Empty: Menampilkan pesan "Belum ada pengajuan" apabila server berhasil diakses tetapi belum memiliki data.
- Error: Menampilkan pesan "Tidak dapat memuat pengajuan" ketika permintaan ke server gagal.

Apabila ketiganya ditampilkan dengan pesan yang sama, pengguna akan kesulitan mengetahui kondisi sebenarnya. Pengguna juga bisa mengira datanya hilang padahal aplikasi hanya sedang memuat atau mengalami gangguan koneksi.

Dengan membedakan ketiga kondisi tersebut, pengguna dapat memahami keadaan aplikasi dan mengetahui tindakan yang perlu dilakukan.

## Soal 5 — Aksesibilitas

**Sebutkan tiga pemeriksaan aksesibilitas dasar pada aplikasi mobile beserta target praktis dan cara menerapkannya.**

Tiga pemeriksaan aksesibilitas dasar pada aplikasi mobile adalah:

1. **Kontras Warna**
   - Target praktis: Teks harus memiliki perbedaan warna yang cukup jelas dengan latar belakang.
   - Cara menerapkan: Menggunakan warna teks yang mudah dibaca dan tidak hanya mengandalkan warna untuk membedakan status pengajuan.
   - Contoh FasKampus: Status Menunggu, Disetujui, dan Ditolak ditampilkan dengan label teks yang jelas.

2. **Ukuran Teks**
   - Target praktis: Teks harus cukup besar dan mudah dibaca oleh pengguna.
   - Cara menerapkan: Menggunakan ukuran teks yang sesuai dan menghindari penggunaan teks terlalu kecil pada informasi penting.
   - Contoh FasKampus: Nama fasilitas, tanggal, waktu, dan status pengajuan menggunakan ukuran teks yang mudah dibaca.

3. **Ukuran Area Sentuh**
   - Target praktis: Tombol dan komponen interaktif memiliki area sentuh yang cukup luas, idealnya minimal 48 × 48 logical pixels pada Android.
   - Cara menerapkan: Memberikan ukuran dan padding yang cukup pada tombol, ikon, serta menu navigasi.
   - Contoh FasKampus: Tombol Simpan Pengajuan dan tombol aksi lainnya dibuat cukup besar agar mudah ditekan.

Pemeriksaan tersebut penting agar aplikasi dapat digunakan dengan nyaman oleh berbagai pengguna.

## Soal 6 — Candidate Release

**Sebutkan komponen catatan rilis candidate release. Mengapa versi bertanda `rc` perlu dicatat dan diuji oleh pihak lain sebelum dinyatakan final?**

Catatan rilis atau *Release Notes* merupakan dokumentasi yang menjelaskan informasi dan perubahan pada suatu versi aplikasi.

Komponen yang perlu dicantumkan dalam catatan rilis candidate release antara lain:

1. Nama dan versi aplikasi.
2. Tanggal rilis atau pembuatan build.
3. Daftar fitur yang sudah tersedia.
4. Perbaikan atau perubahan yang dilakukan.
5. Keterbatasan aplikasi yang masih diketahui.
6. Teknologi dan konfigurasi yang digunakan.
7. Cara menjalankan aplikasi.
8. Hasil pengujian.
9. Lokasi atau informasi file APK.

Versi yang memiliki tanda `rc` atau *Release Candidate* merupakan versi calon rilis final yang sudah siap untuk diuji lebih lanjut.

Versi tersebut perlu dicatat dan diuji oleh pihak lain karena:

- Untuk memastikan fitur berjalan dengan baik pada perangkat yang berbeda.
- Untuk menemukan kesalahan yang mungkin belum ditemukan oleh pengembang.
- Untuk memastikan tampilan dan navigasi mudah digunakan.
- Untuk memeriksa kestabilan aplikasi sebelum dinyatakan sebagai versi final.
- Untuk memastikan aplikasi benar-benar siap digunakan oleh pengguna.

Pada aplikasi FasKampus, versi Candidate Release dibuat dalam bentuk APK Release yang kemudian dipasang dan diuji pada perangkat Android.

Dengan adanya pengujian tambahan, aplikasi dapat diperbaiki terlebih dahulu apabila masih ditemukan masalah sebelum masuk ke tahap rilis final.

---

## Kesimpulan

Dari materi Pertemuan 14, saya memahami bahwa integrasi project tidak hanya menggabungkan fitur menjadi satu aplikasi, tetapi juga memastikan penggunaan model data yang konsisten, pengelolaan state yang baik, tampilan responsif, aksesibilitas, serta pengujian sebelum aplikasi dirilis.

Penerapan materi tersebut pada FasKampus membantu menjadikan aplikasi lebih terstruktur, mudah digunakan, dan siap memasuki tahap Candidate Release.