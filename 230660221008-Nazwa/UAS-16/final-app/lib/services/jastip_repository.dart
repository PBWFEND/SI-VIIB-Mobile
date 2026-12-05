import '../models/pesanan_jastip.dart';

class LayananJastipException implements Exception {
  const LayananJastipException(this.pesan);

  final String pesan;

  @override
  String toString() => pesan;
}

class JastipRepository {
  JastipRepository({
    this.simulasiDelay = const Duration(milliseconds: 180),
    bool muatDataAwal = true,
  }) {
    if (muatDataAwal) {
      _daftarPesanan.addAll(_buatDataAwal());
    }
  }

  final Duration simulasiDelay;
  final List<PesananJastip> _daftarPesanan = [];
  int _urutanKode = 104;
  bool simulasiGagalMuat = false;

  static List<PesananJastip> _buatDataAwal() {
    return const [
      PesananJastip(
        id: 'JST-101',
        namaPemesan: 'Nadia Putri',
        kontakPemesan: '081234567890',
        namaBarang: 'Bolen Pisang Lilit Cokelat Keju',
        kategori: 'Kuliner',
        jumlah: 2,
        hargaModalSatuan: 55000,
        hargaJualSatuan: 65000,
        statusBayar: StatusBayar.lunas,
        statusBarang: StatusBarang.sudahDibeli,
        catatan: 'Titip kemasan dus tambahan agar tidak penyok.',
      ),
      PesananJastip(
        id: 'JST-102',
        namaPemesan: 'Raka Pratama',
        kontakPemesan: '@rakapratama',
        namaBarang: 'Sunscreen Gel SPF 50 50ml',
        kategori: 'Skincare',
        jumlah: 1,
        hargaModalSatuan: 78000,
        hargaJualSatuan: 90000,
        statusBayar: StatusBayar.dp,
        statusBarang: StatusBarang.belumDibeli,
        catatan: 'Cari varian kemasan biru untuk kulit berminyak.',
      ),
      PesananJastip(
        id: 'JST-103',
        namaPemesan: 'Salsa Maharani',
        kontakPemesan: '085711223344',
        namaBarang: 'Buku Catatan Grid B5 Spiral',
        kategori: 'Buku & ATK',
        jumlah: 3,
        hargaModalSatuan: 25000,
        hargaJualSatuan: 32000,
        statusBayar: StatusBayar.belumBayar,
        statusBarang: StatusBarang.belumDibeli,
      ),
      PesananJastip(
        id: 'JST-104',
        namaPemesan: 'Dimas Aditya',
        kontakPemesan: '082199887766',
        namaBarang: 'Kopi Susu Botol 1 Liter',
        kategori: 'Kuliner',
        jumlah: 1,
        hargaModalSatuan: 60000,
        hargaJualSatuan: 70000,
        statusBayar: StatusBayar.lunas,
        statusBarang: StatusBarang.diserahkan,
        catatan: 'Level gula normal, sudah diambil di kampus.',
      ),
    ];
  }

  Future<List<PesananJastip>> ambilSemuaPesanan() async {
    await Future<void>.delayed(simulasiDelay);
    if (simulasiGagalMuat) {
      throw const LayananJastipException(
        'Gagal memuat data rekap pre-order. Silakan coba lagi.',
      );
    }
    return List<PesananJastip>.unmodifiable(_daftarPesanan);
  }

  PesananJastip? cariBerdasarkanId(String id) {
    for (final item in _daftarPesanan) {
      if (item.id == id) {
        return item;
      }
    }
    return null;
  }

  Future<PesananJastip> tambahPesanan({
    required String namaPemesan,
    required String kontakPemesan,
    required String namaBarang,
    required String kategori,
    required int jumlah,
    required int hargaModalSatuan,
    required int hargaJualSatuan,
    required StatusBayar statusBayar,
    String? catatan,
  }) async {
    await Future<void>.delayed(simulasiDelay);
    _urutanKode += 1;
    final pesananBaru = PesananJastip(
      id: 'JST-$_urutanKode',
      namaPemesan: namaPemesan.trim(),
      kontakPemesan: kontakPemesan.trim(),
      namaBarang: namaBarang.trim(),
      kategori: kategori,
      jumlah: jumlah,
      hargaModalSatuan: hargaModalSatuan,
      hargaJualSatuan: hargaJualSatuan,
      statusBayar: statusBayar,
      statusBarang: StatusBarang.belumDibeli,
      catatan: (catatan == null || catatan.trim().isEmpty)
          ? null
          : catatan.trim(),
    );
    _daftarPesanan.insert(0, pesananBaru);
    return pesananBaru;
  }

  Future<PesananJastip> ubahStatusBarang({
    required String id,
    required StatusBarang statusBaru,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 100));
    final index = _daftarPesanan.indexWhere((item) => item.id == id);
    if (index == -1) {
      throw const LayananJastipException('Data pesanan tidak ditemukan.');
    }
    final diperbarui = _daftarPesanan[index].copyWith(statusBarang: statusBaru);
    _daftarPesanan[index] = diperbarui;
    return diperbarui;
  }

  Future<PesananJastip> ubahStatusBayar({
    required String id,
    required StatusBayar statusBaru,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 100));
    final index = _daftarPesanan.indexWhere((item) => item.id == id);
    if (index == -1) {
      throw const LayananJastipException('Data pesanan tidak ditemukan.');
    }
    final diperbarui = _daftarPesanan[index].copyWith(statusBayar: statusBaru);
    _daftarPesanan[index] = diperbarui;
    return diperbarui;
  }

  Future<void> hapusPesanan(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 100));
    _daftarPesanan.removeWhere((item) => item.id == id);
  }
}
