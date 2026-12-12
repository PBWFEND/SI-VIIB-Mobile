# Tugas 2 — Modul Hitung Nilai (Dasar Pemrograman Dart)

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | Gilang Nugraha Priyadi |
| **NPM** | 240160222059 |
| **Kelas** | SI-VIIB |
| **Mata Kuliah** | Pemrograman Aplikasi Bergerak (USA-WP2360241) |

---

## 1. Hasil Keluaran Program (`dart hitung_nilai.dart`)

```text
=======================================================
MODUL HITUNG NILAI MAHASISWA
Mata Kuliah : Pemrograman Aplikasi Bergerak (USA-WP2360241)
Mahasiswa   : Gilang Nugraha Priyadi (240160222059)
Kelas       : SI-VIIB
=======================================================
Daftar Komponen Penilaian:
1. Kehadiran & Keaktifan | Bobot: 10% | Skor: 10/10
2. Tugas Mingguan | Bobot: 20% | Skor: 19/20
3. Praktikum Mandiri | Bobot: 20% | Skor: 18/20
4. Kuis Formatif | Bobot: 10% | Skor: 9/10
5. UTS (Evaluasi Tengah) | Bobot: 20% | Skor: 17/20
6. UAS (Project Generasi Coffee) | Bobot: 20% | Skor: 19/20
-------------------------------------------------------
Total Bobot Keseluruhan : 100%
Total Skor Terkumpul    : 92 / 100
Rata-rata Skor Komponen : 15.33
Predikat Akhir          : B (Baik)
=======================================================
```

---

## 2. Refleksi

Sintaks dasar Dart yang paling sering saya salahgunakan adalah pembedaan antara deklarasi variabel `var`, `final`, dan `const`, serta konversi tipe data menggunakan `int.parse()`. Pada awalnya, saya terbiasa memakai `var` untuk semua variabel padahal nilai yang tidak berubah setelah inisialisasi seharusnya memakai `final`, dan saya sering keliru memperkirakan hasil pembagian (`/`) yang ternyata selalu bertipe `double` meskipun kedua operand-nya `int`. Selain itu, saat mengakses nilai dari koleksi `List>`, saya sempat lupa melakukan *type casting* (`as int` atau `as String`) sehingga memicu *compile-time error* ketika nilai tersebut dioperasikan secara aritmetika.