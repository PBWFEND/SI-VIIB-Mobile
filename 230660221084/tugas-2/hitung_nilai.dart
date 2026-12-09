// Tugas 2 — Modul Hitung Nilai (Pemrograman Aplikasi Bergerak)
// Nama   : Aisyah Triwulandari
// NPM    : 230660221084
// Kelas  : SI-VIIB
// Domain : Usaha Mikro Dimsum Mentai (Kumo Mentai)

/// Menghitung rata-rata skor dari seluruh komponen penilaian.
/// Rumus: jumlah seluruh skor dibagi dengan jumlah komponen.
double hitungRataRata(List> komponen) {
  if (komponen.isEmpty) {
    return 0.0;
  }

  var totalSkor = 0;
  for (final item in komponen) {
    totalSkor += (item['skor'] as int?) ?? 0;
  }

  return totalSkor / komponen.length;
}

// Aturan predikat berdasarkan skala rata-rata 5 komponen (total bobot = 100,
// skor maksimal per komponen = bobot, sehingga rata-rata maksimal = 20.0):
// >= 17.2 (setara >= 86%)        -> A
// >= 15.2 s.d. < 17.2 (76%–85%) -> B
// >= 12.2 s.d. < 15.2 (61%–75%) -> C
// < 12.2 (setara < 61%)         -> Perlu perbaikan
String predikat(double nilai) {
  if (nilai >= 17.2) {
    return 'A';
  } else if (nilai >= 15.2) {
    return 'B';
  } else if (nilai >= 12.2) {
    return 'C';
  } else {
    return 'Perlu perbaikan';
  }
}

void main() {
  const String namaMataKuliah =
      'Pemrograman Aplikasi Bergerak — Studi Kasus Kumo Mentai';

  final List> komponen = [
    {'nama': 'Tugas Analisis Bisnis Dimsum Mentai', 'bobot': 20, 'skor': 19},
    {'nama': 'Praktikum Sintaks & Koleksi Dart', 'bobot': 20, 'skor': 18},
    {'nama': 'Studi Kasus Modul Katalog Kumo Mentai', 'bobot': 25, 'skor': 24},
    {'nama': 'UTS Perancangan Sistem Informasi', 'bobot': 15, 'skor': 13},
    {'nama': 'UAS Proyek Aplikasi Kumo Mentai', 'bobot': 20, 'skor': 18},
  ];

  // 1. Menampilkan nama mata kuliah
  print('Mata Kuliah : $namaMataKuliah');
  print('Mahasiswa   : Aisyah Triwulandari (230660221084 - SI-VIIB)');
  print('------------------------------------------------------------------');

  // 2. Menampilkan daftar komponen: nama, bobot, skor (satu baris per komponen)
  print('Daftar Komponen Penilaian:');
  for (var i = 0; i < komponen.length; i++) {
    final item = komponen[i];
    final nama = item['nama'] as String;
    final bobot = item['bobot'] as int;
    final skor = item['skor'] as int;
    print('${i + 1}. $nama \vert{} Bobot:$bobot% | Skor: $skor/$bobot');
  }

  print('------------------------------------------------------------------');

  // 3. Menghitung dan menampilkan rata-rata skor seluruh komponen
  final double rataRata = hitungRataRata(komponen);
  print('Rata-rata Skor : ${rataRata.toStringAsFixed(2)}');

  // 4. Menentukan dan menampilkan predikat akhir berdasarkan rata-rata
  final String predikatAkhir = predikat(rataRata);
  print('Predikat Akhir : $predikatAkhir');
}