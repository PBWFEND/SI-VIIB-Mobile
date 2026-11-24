enum StatusPengajuan { menunggu, disetujui, ditolak }

extension StatusPengajuanExtension on StatusPengajuan {
  String get label {
    switch (this) {
      case StatusPengajuan.disetujui:
        return 'Disetujui';
      case StatusPengajuan.ditolak:
        return 'Ditolak';
      case StatusPengajuan.menunggu:
        return 'Menunggu';
    }
  }

  static StatusPengajuan dariString(String? nilai) {
    switch (nilai?.toLowerCase()) {
      case 'disetujui':
        return StatusPengajuan.disetujui;
      case 'ditolak':
        return StatusPengajuan.ditolak;
      default:
        return StatusPengajuan.menunggu;
    }
  }
}

class DataPengajuan {
  const DataPengajuan({
    required this.id,
    required this.userId,
    required this.alatId,
    required this.keperluan,
    required this.status,
  });

  final int id;
  final int userId;
  final int alatId;
  final String keperluan;
  final StatusPengajuan status;

  factory DataPengajuan.fromJson(Map<String, dynamic> json) {
    final idPengajuan = json['id'] is int
        ? json['id'] as int
        : int.tryParse(json['id']?.toString() ?? '0') ?? 0;

    return DataPengajuan(
      id: idPengajuan,
      userId: json['userId'] is int
          ? json['userId'] as int
          : int.tryParse(json['userId']?.toString() ?? '0') ?? 0,
      // Pemetaan identifier alatId dari field simulasi
      alatId: json['alatId'] is int ? json['alatId'] as int : idPengajuan,
      keperluan: json['title']?.toString() ?? 'Keperluan praktikum laboratorium',
      status: StatusPengajuanExtension.dariString(json['status']?.toString()),
    );
  }
}

/// ViewModel terintegrasi yang siap ditampilkan oleh widget UI
class DataPengajuanRingkas {
  const DataPengajuanRingkas({
    required this.id,
    required this.namaPemohon,
    required this.emailPemohon,
    required this.namaAlat,
    required this.keperluan,
    required this.status,
  });

  final int id;
  final String namaPemohon;
  final String emailPemohon;
  final String namaAlat;
  final String keperluan;
  final StatusPengajuan status;

  DataPengajuanRingkas copyWith({StatusPengajuan? status}) {
    return DataPengajuanRingkas(
      id: id,
      namaPemohon: namaPemohon,
      emailPemohon: emailPemohon,
      namaAlat: namaAlat,
      keperluan: keperluan,
      status: status ?? this.status,
    );
  }
}