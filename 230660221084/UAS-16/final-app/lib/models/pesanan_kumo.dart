// UAS Pertemuan 16 — Model Data Final Terpadu (Kumo Mentai v1.0.0)
// Nama   : Aisyah Triwulandari
// NPM    : 230660221084
// Kelas  : SI-VIIB

/// Status pengerjaan pesanan dimsum mentai yang seragam di seluruh aplikasi.
enum StatusPesanan {
  menunggu('Menunggu', 'Pesanan baru masuk, menunggu verifikasi bukti bayar dapur.'),
  diproses('Diproses', 'Dimsum mentai sedang dikukus dan dipanggang saus mentai.'),
  diantar('Diantar', 'Kurir sedang mengantarkan pesanan ke alamat pelanggan.'),
  selesai('Selesai', 'Pesanan telah diterima pelanggan dan transaksi selesai.');

  const StatusPesanan(this.label, this.deskripsi);

  final String label;
  final String deskripsi;
}

/// Model entitas tunggal untuk setiap transaksi pesanan Kumo Mentai.
class PesananKumo {
  const PesananKumo({
    required this.id,
    required this.namaPemesan,
    required this.nomorWhatsApp,
    required this.varianMenu,
    required this.jumlahPorsi,
    required this.hargaSatuan,
    required this.alamatAntar,
    required this.lampiranBuktiBayar,
    required this.catatan,
    required this.status,
    required this.waktuPesan,
  });

  final String id;
  final String namaPemesan;
  final String nomorWhatsApp;
  final String varianMenu;
  final int jumlahPorsi;
  final int hargaSatuan;
  final String alamatAntar;
  final String lampiranBuktiBayar;
  final String catatan;
  final StatusPesanan status;
  final String waktuPesan;

  int get totalHarga => jumlahPorsi * hargaSatuan;

  String get totalHargaFormatted {
    final angka = totalHarga.toString();
    final buffer = StringBuffer();
    for (int i = 0; i < angka.length; i++) {
      final posisiDariKanan = angka.length - i;
      buffer.write(angka[i]);
      if (posisiDariKanan > 1 && posisiDariKanan % 3 == 1) {
        buffer.write('.');
      }
    }
    return 'Rp$buffer';
  }

  PesananKumo copyWith({
    String? id,
    String? namaPemesan,
    String? nomorWhatsApp,
    String? varianMenu,
    int? jumlahPorsi,
    int? hargaSatuan,
    String? alamatAntar,
    String? lampiranBuktiBayar,
    String? catatan,
    StatusPesanan? status,
    String? waktuPesan,
  }) {
    return PesananKumo(
      id: id ?? this.id,
      namaPemesan: namaPemesan ?? this.namaPemesan,
      nomorWhatsApp: nomorWhatsApp ?? this.nomorWhatsApp,
      varianMenu: varianMenu ?? this.varianMenu,
      jumlahPorsi: jumlahPorsi ?? this.jumlahPorsi,
      hargaSatuan: hargaSatuan ?? this.hargaSatuan,
      alamatAntar: alamatAntar ?? this.alamatAntar,
      lampiranBuktiBayar: lampiranBuktiBayar ?? this.lampiranBuktiBayar,
      catatan: catatan ?? this.catatan,
      status: status ?? this.status,
      waktuPesan: waktuPesan ?? this.waktuPesan,
    );
  }
}