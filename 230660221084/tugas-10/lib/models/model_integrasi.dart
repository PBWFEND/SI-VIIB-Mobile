// Tugas 10 — Model Relasional & Aturan Status Proses Bisnis (Kumo Mentai)
// Nama   : Aisyah Triwulandari
// NPM    : 230660221084
// Kelas  : SI-VIIB

/// Enum aturan status proses bisnis pesanan dimsum mentai.
enum StatusPesanan {
  menunggu,
  diproses,
  siap,
  selesai,
}

/// Helper aturan proses bisnis untuk konversi dan transisi status pesanan.
class AturanProsesPesanan {
  static StatusPesanan dariJson(String? value) {
    switch (value?.toLowerCase()) {
      case 'diproses':
        return StatusPesanan.diproses;
      case 'siap':
        return StatusPesanan.siap;
      case 'selesai':
        return StatusPesanan.selesai;
      default:
        return StatusPesanan.menunggu;
    }
  }

  static String label(StatusPesanan status) {
    switch (status) {
      case StatusPesanan.menunggu:
        return 'Menunggu Konfirmasi';
      case StatusPesanan.diproses:
        return 'Dikukus & Di-torch';
      case StatusPesanan.siap:
        return 'Siap Diambil / Diantar';
      case StatusPesanan.selesai:
        return 'Selesai';
    }
  }

  /// Menentukan tahap status berikutnya sesuai alur dapur Kumo Mentai.
  static StatusPesanan tahapBerikutnya(StatusPesanan saatIni) {
    switch (saatIni) {
      case StatusPesanan.menunggu:
        return StatusPesanan.diproses;
      case StatusPesanan.diproses:
        return StatusPesanan.siap;
      case StatusPesanan.siap:
        return StatusPesanan.selesai;
      case StatusPesanan.selesai:
        return StatusPesanan.selesai;
    }
  }

  /// Menghitung total biaya pesanan sesuai aturan harga satuan menu.
  static int hitungTotalHarga({
    required int jumlahPorsi,
    required int hargaSatuan,
  }) {
    final porsiValid = jumlahPorsi < 1 ? 1 : jumlahPorsi;
    return porsiValid * hargaSatuan;
  }
}

/// Model 1: Data Pelanggan dari endpoint GET /users.
class DataPelanggan {
  const DataPelanggan({
    required this.id,
    required this.nama,
    required this.telepon,
    required this.alamat,
  });

  final int id;
  final String nama;
  final String telepon;
  final String alamat;

  factory DataPelanggan.fromJson(Map<String, dynamic> json) {
    final addressMap = json['address'] as Map<String, dynamic>?;
    final street = addressMap?['street'] as String? ?? 'Jl. Kartini';
    final city = addressMap?['city'] as String? ?? 'Sumedang';

    return DataPelanggan(
      id: (json['id'] as num?)?.toInt() ?? 0,
      nama: json['name'] as String? ?? 'Pelanggan Tanpa Nama',
      telepon: json['phone'] as String? ?? '-',
      alamat: '$street, $city',
    );
  }
}

/// Model 2: Data Katalog Menu Dimsum Mentai dari endpoint GET /albums.
class DataMenuMentai {
  const DataMenuMentai({
    required this.id,
    required this.namaMenu,
    required this.hargaSatuan,
  });

  final int id;
  final String namaMenu;
  final int hargaSatuan;

  /// Pemetaan data simulasi endpoint /albums ke item katalog Kumo Mentai.
  factory DataMenuMentai.fromJson(Map<String, dynamic> json) {
    const daftarNamaMenu = [
      'Dimsum Ayam Mentai Original (6 pcs)',
      'Dimsum Udang Mentai Torch (6 pcs)',
      'Dimsum Mozzarella Mentai Melt (6 pcs)',
      'Dimsum Crabstick Mentai Spicy (6 pcs)',
      'Paket Platter Family Mentai (16 pcs)',
    ];

    const daftarHarga = [25000, 28000, 30000, 27000, 65000];

    final rawId = (json['id'] as num?)?.toInt() ?? 1;
    final indeksMenu = (rawId - 1).abs() % daftarNamaMenu.length;

    return DataMenuMentai(
      id: rawId,
      namaMenu: json['namaMenu'] as String? ?? daftarNamaMenu[indeksMenu],
      hargaSatuan:
          (json['hargaSatuan'] as num?)?.toInt() ?? daftarHarga[indeksMenu],
    );
  }
}

/// Model 3: Data Transaksi Pesanan Mentah dari endpoint GET /posts.
class DataPesananMentai {
  const DataPesananMentai({
    required this.id,
    required this.userId,
    required this.menuId,
    required this.jumlahPorsi,
    required this.catatanPedas,
    required this.status,
  });

  final int id;
  final int userId;
  final int menuId;
  final int jumlahPorsi;
  final String catatanPedas;
  final StatusPesanan status;

  factory DataPesananMentai.fromJson(Map<String, dynamic> json) {
    final postId = (json['id'] as num?)?.toInt() ?? 1;
    final rawUserId = (json['userId'] as num?)?.toInt() ?? 1;

    // Simulasi relasi identifier menuId (1..5) dan status awal berdasarkan postId
    final simulasiMenuId = (json['menuId'] as num?)?.toInt() ?? ((postId - 1) % 5) + 1;
    final simulasiPorsi = (json['jumlahPorsi'] as num?)?.toInt() ?? ((postId % 3) + 1);
    const simulasiStatus = ['menunggu', 'diproses', 'siap'];
    final statusTeks = json['status'] as String? ??
        simulasiStatus[(postId - 1) % simulasiStatus.length];

    return DataPesananMentai(
      id: postId,
      userId: rawUserId,
      menuId: simulasiMenuId,
      jumlahPorsi: simulasiPorsi,
      catatanPedas: json['catatanPedas'] as String? ??
          'Mentai Creamy, Pedas Level ${(postId % 3) + 1}',
      status: AturanProsesPesanan.dariJson(statusTeks),
    );
  }
}

/// ViewModel Gabungan: Hasil integrasi Pelanggan + Menu + Pesanan untuk tampilan UI.
class PesananTerintegrasi {
  const PesananTerintegrasi({
    required this.idPesanan,
    required this.userId,
    required this.namaPelanggan,
    required this.alamatPelanggan,
    required this.menuId,
    required this.namaMenu,
    required this.jumlahPorsi,
    required this.hargaSatuan,
    required this.totalHarga,
    required this.catatanPedas,
    required this.status,
  });

  final int idPesanan;
  final int userId;
  final String namaPelanggan;
  final String alamatPelanggan;
  final int menuId;
  final String namaMenu;
  final int jumlahPorsi;
  final int hargaSatuan;
  final int totalHarga;
  final String catatanPedas;
  final StatusPesanan status;

  PesananTerintegrasi salinDenganStatus(StatusPesanan statusBaru) {
    return PesananTerintegrasi(
      idPesanan: idPesanan,
      userId: userId,
      namaPelanggan: namaPelanggan,
      alamatPelanggan: alamatPelanggan,
      menuId: menuId,
      namaMenu: namaMenu,
      jumlahPorsi: jumlahPorsi,
      hargaSatuan: hargaSatuan,
      totalHarga: totalHarga,
      catatanPedas: catatanPedas,
      status: statusBaru,
    );
  }
}