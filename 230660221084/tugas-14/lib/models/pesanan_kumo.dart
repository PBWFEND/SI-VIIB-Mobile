// Tugas 14 — Model Data Terpadu (Usaha Mikro Dimsum Mentai - Kumo Mentai)
// Nama   : Aisyah Triwulandari
// NPM    : 230660221084
// Kelas  : SI-VIIB

/// Enum status pesanan yang seragam di seluruh halaman (Daftar, Detail, Form, Filter).
enum StatusPesanan {
  menunggu('Menunggu', 'Pesanan baru masuk, menunggu konfirmasi admin dapur.'),
  diproses('Diproses', 'Dimsum mentai sedang dikukus dan dipanggang torch.'),
  diantar('Diantar', 'Kurir sedang mengantarkan pesanan ke alamat pelanggan.'),
  selesai('Selesai', 'Pesanan telah diterima pelanggan dan transaksi tuntas.');

  const StatusPesanan(this.label, this.deskripsi);

  final String label;
  final String deskripsi;
}

/// Kontrak model data tunggal untuk entitas pesanan Kumo Mentai.
class PesananKumo {
  const PesananKumo({
    required this.id,
    required this.namaPemesan,
    required this.nomorWhatsApp,
    required this.varianMenu,
    required this.jumlahPorsi,
    required this.hargaSatuan,
    required this.alamatAntar,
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

  /// Membuat salinan objek baru ketika status atau atribut diperbarui
  /// agar objek lama tidak termutasi secara tidak sengaja.
  PesananKumo copyWith({
    String? id,
    String? namaPemesan,
    String? nomorWhatsApp,
    String? varianMenu,
    int? jumlahPorsi,
    int? hargaSatuan,
    String? alamatAntar,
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
      catatan: catatan ?? this.catatan,
      status: status ?? this.status,
      waktuPesan: waktuPesan ?? this.waktuPesan,
    );
  }
}