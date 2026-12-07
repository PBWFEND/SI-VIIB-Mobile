/// Status proses pesanan beras di Pabrik BSM.
enum StatusPesanan {
  diproses('Diproses'),
  dikirim('Dikirim'),
  selesai('Selesai');

  const StatusPesanan(this.label);

  /// Label status yang ditampilkan pada antarmuka pengguna.
  final String label;
}

/// Model data pesanan beras pada aplikasi Pabrik BSM.
class Pesanan {
  const Pesanan({
    required this.id,
    required this.pemesan,
    required this.beratKg,
    required this.status,
  });

  final String id;
  final String pemesan;
  final int beratKg;
  final StatusPesanan status;

  /// Mengembalikan salinan [Pesanan] dengan pembaruan atribut opsional.
  Pesanan copyWith({
    String? id,
    String? pemesan,
    int? beratKg,
    StatusPesanan? status,
  }) {
    return Pesanan(
      id: id ?? this.id,
      pemesan: pemesan ?? this.pemesan,
      beratKg: beratKg ?? this.beratKg,
      status: status ?? this.status,
    );
  }
}
