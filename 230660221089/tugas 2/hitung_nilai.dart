// ============================================================================
// Tugas 2: Modul Hitung Nilai - Pemrograman Aplikasi Bergerak
// Nama : Intan Nurdewi Sekarnasih
// NIM  :230660221089
// ============================================================================

/// Fungsi untuk menghitung rata-rata skor dari seluruh komponen penilaian.
/// Menerima parameter berupa List> dan mengembalikan nilai double.
double hitungRataRata(List> komponen) {
  if (komponen.isEmpty) return 0.0;

  num totalSkor = 0;
  for (var k in komponen) {
    totalSkor += (k['skor'] as num);
  }

  return totalSkor / komponen.length;
}

// Aturan predikat berdasarkan nilai rata-rata:
// Nilai >= 85.0          -> A (Sangat Memuaskan)
// Nilai >= 75.0 && < 85.0 -> B (Memuaskan)
// Nilai >= 65.0 && < 75.0 -> C (Cukup)
// Nilai >= 50.0 && < 65.0 -> D (Kurang)
// Nilai < 50.0           -> E / Perlu Perbaikan
String predikat(double nilai) {
  if (nilai >= 85.0) {
    return 'A (Sangat Memuaskan)';
  } else if (nilai >= 75.0) {
    return 'B (Memuaskan)';
  } else if (nilai >= 65.0) {
    return 'C (Cukup)';
  } else if (nilai >= 50.0) {
    return 'D (Kurang)';
  } else {
    return 'E (Perlu Perbaikan)';
  }
}

void main() {
  // 1. Nama Mata Kuliah
  final String namaMataKuliah = 'Pemrograman Aplikasi Bergerak';

  // 2. Data Komponen Penilaian (Minimal 5 komponen)
  final List> komponenPenilaian = [
    {'nama': 'Tugas 1 (Identifikasi Kebutuhan)', 'bobot': 20, 'skor': 19},
    {'nama': 'Tugas 2 (Modul Dart)', 'bobot': 20, 'skor': 18},
    {'nama': 'Praktikum & Latihan', 'bobot': 20, 'skor': 17},
    {'nama': 'Ujian Tengah Semester (UTS)', 'bobot': 20, 'skor': 16},
    {'nama': 'Ujian Akhir Semester (UAS)', 'bobot': 20, 'skor': 18},
  ];

  print('=== MODUL PENILAIAN MATA KULIAH ===');
  print('Mata Kuliah: $namaMataKuliah');
  print('--------------------------------------------------');
  print('Daftar Rincian Komponen Penilaian:');

  // Menampilkan rincian per komponen
  for (var i = 0; i < komponenPenilaian.length; i++) {
    final item = komponenPenilaian[i];
    print(
      '${i + 1}.${item['nama']} | Bobot: ${item['bobot']} \vert{} Skor diperoleh:${item['skor']}',
    );
  }

  // 3. Menghitung Rata-rata Skor
  final double rataRata = hitungRataRata(komponenPenilaian);

  // 4. Menentukan Predikat Akhir
  final String hasilPredikat = predikat(rataRata);

  print('--------------------------------------------------');
  print('Rata-rata Skor : ${rataRata.toStringAsFixed(2)}');
  print('Predikat Akhir : $hasilPredikat');
  print('==================================================');
}