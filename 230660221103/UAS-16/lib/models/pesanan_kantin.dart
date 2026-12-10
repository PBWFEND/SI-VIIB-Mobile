// Tugas 16 (UAS): Project Akhir Individu — Model Data Final (v1.0.0)
// Nama  : Reina Anatasya Kusumah Putri
// NIM   : 230660221103
// Kelas : SI-VIIB

/// Status siklus hidup pesanan kantin kampus
enum StatusPesanan {
  menunggu('Menunggu'),
  diproses('Sedang Dimasak'),
  siapDiambil('Siap Diambil'),
  dibatalkan('Dibatalkan');

  const StatusPesanan(this.label);
  final String label;
}

/// Model entitas utama pesanan yang dipakai bersama oleh Daftar, Detail, Filter, dan Form
class PesananKantin {
  const PesananKantin({
    required this.id,
    required this.namaPemesan,
    required this.namaMenu,
    required this.jumlahPorsi,
    required this.nomorMeja,
    required this.catatan,
    required this.status,
  });

  final String id;
  final String namaPemesan;
  final String namaMenu;
  final int jumlahPorsi;
  final int nomorMeja;
  final String catatan;
  final StatusPesanan status;

  PesananKantin salinDengan({StatusPesanan? status}) {
    return PesananKantin(
      id: id,
      namaPemesan: namaPemesan,
      namaMenu: namaMenu,
      jumlahPorsi: jumlahPorsi,
      nomorMeja: nomorMeja,
      catatan: catatan,
      status: status ?? this.status,
    );
  }
}