// Bantuan: Gemini — model relasional, aturan enum status proses bisnis, dan model tampilan gabungan Generasi Coffee
// Nama  : Gilang Nugraha Priyadi
// NPM   : 240160222059
// Kelas : SI-VIIB

/// Aturan Proses Bisnis: Status resmi antrean pesanan minuman Generasi Coffee
enum StatusPesanan { menunggu, diracik, siapDiambil }

StatusPesanan statusPesananDariKode(int nomorUrut) {
  if (nomorUrut % 3 == 0) {
    return StatusPesanan.siapDiambil;
  }
  if (nomorUrut % 2 == 0) {
    return StatusPesanan.diracik;
  }
  return StatusPesanan.menunggu;
}

String labelStatusPesanan(StatusPesanan status) {
  switch (status) {
    case StatusPesanan.menunggu:
      return 'Menunggu Konfirmasi';
    case StatusPesanan.diracik:
      return 'Sedang Diracik';
    case StatusPesanan.siapDiambil:
      return 'Siap Diambil';
  }
}

/// Model 1: Data Pelanggan dari endpoint GET /users
class DataPelanggan {
  const DataPelanggan({
    required this.id,
    required this.nama,
    required this.nomorMeja,
  });

  final int id;
  final String nama;
  final String nomorMeja;

  factory DataPelanggan.fromJson(Map<String, dynamic> json) {
    final int idPelanggan = json['id'] is int
        ? json['id'] as int
        : int.tryParse('${json['id'] ?? 0}') ?? 0;

    return DataPelanggan(
      id: idPelanggan,
      nama: json['name'] as String? ?? 'Pelanggan Walk-In',
      nomorMeja: 'Meja ${idPelanggan.toString().padLeft(2, '0')}',
    );
  }
}

/// Model 2: Data Katalog Menu Kopi dari endpoint GET /comments (simulasi menu)
class DataMenuApi {
  const DataMenuApi({
    required this.id,
    required this.namaMenu,
    required this.harga,
  });

  final int id;
  final String namaMenu;
  final String harga;

  static const List<String> _katalogGenerasiCoffee = [
    'Kopi Susu Gula Aren Generasi (Ice)',
    'Americano Arabica Gayo (Hot)',
    'Caramel Macchiato (Ice • Less Sugar)',
    'Matcha Latte Uji Premium (Ice)',
    'V60 Manual Brew Toraja (Hot)',
  ];

  static const List<String> _daftarHarga = [
    'Rp 18.000',
    'Rp 15.000',
    'Rp 22.000',
    'Rp 20.000',
    'Rp 23.000',
  ];

  factory DataMenuApi.fromJson(Map<String, dynamic> json) {
    final int idMenu = json['id'] is int
        ? json['id'] as int
        : int.tryParse('${json['id'] ?? 1}') ?? 1;
    final int indeksKatalog = (idMenu - 1).abs() % _katalogGenerasiCoffee.length;

    return DataMenuApi(
      id: idMenu,
      namaMenu: _katalogGenerasiCoffee[indeksKatalog],
      harga: _daftarHarga[indeksKatalog],
    );
  }
}

/// Model 3: Data Transaksi Pesanan dari endpoint GET /posts
class DataPesananApi {
  const DataPesananApi({
    required this.id,
    required this.userId,
    required this.menuId,
    required this.catatanBarista,
    required this.status,
  });

  final int id;
  final int userId;
  final int menuId;
  final String catatanBarista;
  final StatusPesanan status;

  factory DataPesananApi.fromJson(Map<String, dynamic> json) {
    final int idPesanan = json['id'] is int
        ? json['id'] as int
        : int.tryParse('${json['id'] ?? 0}') ?? 0;
    final int idUser = json['userId'] is int
        ? json['userId'] as int
        : int.tryParse('${json['userId'] ?? 1}') ?? 1;
    // Memetakan menuId berdasarkan kombinasi idPesanan agar terhubung ke DataMenuApi
    final int idMenuTerhubung = ((idPesanan - 1).abs() % 5) + 1;

    return DataPesananApi(
      id: idPesanan,
      userId: idUser,
      menuId: idMenuTerhubung,
      catatanBarista: (json['body'] as String? ?? 'Takaran standar').replaceAll(
        '\n',
        ' ',
      ),
      status: statusPesananDariKode(idPesanan),
    );
  }
}

/// ViewModel Gabungan: Hasil integrasi Pelanggan + Menu + Pesanan untuk ditampilkan di UI
class DataPesananTerintegrasi {
  const DataPesananTerintegrasi({
    required this.idPesanan,
    required this.namaPelanggan,
    required this.nomorMeja,
    required this.namaMenu,
    required this.hargaMenu,
    required this.catatanBarista,
    required this.status,
  });

  final int idPesanan;
  final String namaPelanggan;
  final String nomorMeja;
  final String namaMenu;
  final String hargaMenu;
  final String catatanBarista;
  final StatusPesanan status;

  DataPesananTerintegrasi copyWith({StatusPesanan? status}) {
    return DataPesananTerintegrasi(
      idPesanan: idPesanan,
      namaPelanggan: namaPelanggan,
      nomorMeja: nomorMeja,
      namaMenu: namaMenu,
      hargaMenu: hargaMenu,
      catatanBarista: catatanBarista,
      status: status ?? this.status,
    );
  }
}