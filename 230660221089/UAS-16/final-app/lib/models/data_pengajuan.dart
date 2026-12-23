import 'status_pengajuan.dart';

class DataPengajuan {
  const DataPengajuan({
    required this.id,
    required this.userId,
    required this.alatId,
    required this.namaAlat,
    required this.namaPemohon,
    required this.emailPemohon,
    required this.tanggalPinjam,
    required this.durasiJam,
    required this.keperluan,
    required this.status,
    this.catatanLaboran,
  });

  final String id;
  final int userId;
  final int alatId;
  final String namaAlat;
  final String namaPemohon;
  final String emailPemohon;
  final String tanggalPinjam;
  final int durasiJam;
  final String keperluan;
  final StatusPengajuan status;
  final String? catatanLaboran;

  DataPengajuan copyWith({
    String? id,
    StatusPengajuan? status,
    String? catatanLaboran,
  }) {
    return DataPengajuan(
      id: id ?? this.id,
      userId: userId,
      alatId: alatId,
      namaAlat: namaAlat,
      namaPemohon: namaPemohon,
      emailPemohon: emailPemohon,
      tanggalPinjam: tanggalPinjam,
      durasiJam: durasiJam,
      keperluan: keperluan,
      status: status ?? this.status,
      catatanLaboran: catatanLaboran ?? this.catatanLaboran,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': namaAlat,
      'body': keperluan,
      'status': status.label,
      'userId': userId,
      'alatId': alatId,
      'tanggal_pinjam': tanggalPinjam,
      'durasi_jam': durasiJam,
    };
  }
}