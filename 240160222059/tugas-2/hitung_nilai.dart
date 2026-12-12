// Bantuan: Gemini — penyusunan struktur fungsi hitungRataRata, predikat, dan validasi tipe data Dart
// Nama  : Gilang Nugraha Priyadi
// NPM   : 240160222059
// Kelas : SI-VIIB

/// Menghitung rata-rata skor dari seluruh komponen penilaian.
/// Mengembalikan nilai bertipe [double].
double hitungRataRata(List> komponen) {
  if (komponen.isEmpty) return 0.0;

  var totalSkor = 0;
  for (final item in komponen) {
    final skor = item['skor'] as int;
    totalSkor += skor;
  }

  return totalSkor / komponen.length;
}

// Aturan predikat berdasarkan rata-rata skor komponen (skala 0 - 25):
// >= 18.0 -> A (Sangat Baik)
// 15.0 - 17.99 -> B (Baik)
// 12.0 - 14.99 -> C (Cukup)
// < 12.0 -> Perlu perbaikan
String predikat(double nilai) {
  if (nilai >= 18.0) {
    return 'A (Sangat Baik)';
  } else if (nilai >= 15.0) {
    return 'B (Baik)';
  } else if (nilai >= 12.0) {
    return 'C (Cukup)';
  } else {
    return 'Perlu perbaikan';
  }
}

void main() {
  const namaMataKuliah = 'Pemrograman Aplikasi Bergerak (USA-WP2360241)';

  // Struktur data: List> dengan 6 komponen penilaian (total bobot = 100%)
  final List> komponenPenilaian = [
    {'nama': 'Kehadiran & Keaktifan', 'bobot': 10, 'skor': 10},
    {'nama': 'Tugas Mingguan', 'bobot': 20, 'skor': 19},
    {'nama': 'Praktikum Mandiri', 'bobot': 20, 'skor': 18},
    {'nama': 'Kuis Formatif', 'bobot': 10, 'skor': 9},
    {'nama': 'UTS (Evaluasi Tengah)', 'bobot': 20, 'skor': 17},
    {'nama': 'UAS (Project Generasi Coffee)', 'bobot': 20, 'skor': 19},
  ];

  print('=======================================================');
  print('MODUL HITUNG NILAI MAHASISWA');
  print('Mata Kuliah : $namaMataKuliah');
  print('Mahasiswa   : Gilang Nugraha Priyadi (240160222059)');
  print('Kelas       : SI-VIIB');
  print('=======================================================');
  print('Daftar Komponen Penilaian:');

  var totalBobot = 0;
  var totalSkorAkumulasi = 0;

  for (var i = 0; i < komponenPenilaian.length; i++) {
    final item = komponenPenilaian[i];
    final nama = item['nama'] as String;
    final bobot = item['bobot'] as int;
    final skor = item['skor'] as int;

    totalBobot += bobot;
    totalSkorAkumulasi += skor;

    print('${i + 1}. $nama | Bobot: $bobot% | Skor: $skor/$bobot');
  }

  final rataRataSkor = hitungRataRata(komponenPenilaian);
  final predikatAkhir = predikat(rataRataSkor);

  print('-------------------------------------------------------');
  print('Total Bobot Keseluruhan : $totalBobot%');
  print('Total Skor Terkumpul    : $totalSkorAkumulasi / 100');
  print('Rata-rata Skor Komponen : ${rataRataSkor.toStringAsFixed(2)}');
  print('Predikat Akhir          : $predikatAkhir');
  print('=======================================================');
}