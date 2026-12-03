class Pengajuan {
  final String id;
  final String jenisPengajuan;
  final String jenisPelaksanaan;
  final List<AnggotaPengajuanData> anggota;
  final String semester;
  final String programStudi;
  final String whatsapp;
  final String tempat;
  final String alamat;
  final String tanggalMulai;
  final String tanggalSelesai;
  final String topik;
  final bool untukMataKuliah;
  final String? mataKuliah;
  final String? dokumenPendukungNama;
  final StatusPengajuan status;
  final DateTime? dibuatPada;

  Pengajuan({
    required this.id,
    required this.jenisPengajuan,
    this.jenisPelaksanaan = 'Individu',
    List<AnggotaPengajuanData> anggota = const [],
    required this.semester,
    required this.programStudi,
    required this.whatsapp,
    required this.tempat,
    required this.alamat,
    required this.tanggalMulai,
    required this.tanggalSelesai,
    required this.topik,
    this.untukMataKuliah = false,
    this.mataKuliah,
    this.dokumenPendukungNama,
    this.status = StatusPengajuan.diproses,
    this.dibuatPada,
  }) : anggota = List.unmodifiable(anggota);

  /// Mengubah data JSON menjadi objek Pengajuan.
  factory Pengajuan.fromJson(Map<String, dynamic> json) {
    // Mendukung format JSON dengan data di dalam properti "data".
    final Map<String, dynamic> data = json['data'] is Map<String, dynamic>
        ? json['data'] as Map<String, dynamic>
        : json;

    final List<AnggotaPengajuanData> daftarAnggota = [];

    if (data['anggota'] is List) {
      for (final item in data['anggota'] as List) {
        if (item is Map) {
          daftarAnggota.add(
            AnggotaPengajuanData.fromJson(Map<String, dynamic>.from(item)),
          );
        }
      }
    }

    return Pengajuan(
      id: json['id']?.toString() ?? '',
      jenisPengajuan: data['jenisPengajuan']?.toString() ?? '',
      jenisPelaksanaan: data['jenisPelaksanaan']?.toString() ?? 'Individu',
      anggota: daftarAnggota,
      semester: data['semester']?.toString() ?? '',
      programStudi: data['programStudi']?.toString() ?? '',
      whatsapp: data['whatsapp']?.toString() ?? '',
      tempat: data['tempat']?.toString() ?? '',
      alamat: data['alamat']?.toString() ?? '',
      tanggalMulai: data['tanggalMulai']?.toString() ?? '',
      tanggalSelesai: data['tanggalSelesai']?.toString() ?? '',
      topik: data['topik']?.toString() ?? '',
      untukMataKuliah: _parseBool(data['untukMataKuliah']),
      mataKuliah: data['mataKuliah']?.toString(),
      dokumenPendukungNama: data['dokumenPendukungNama']?.toString(),
      status: StatusPengajuan.fromValue(data['status']),
      dibuatPada: _parseDateTime(json['createdAt'] ?? data['dibuatPada']),
    );
  }

  /// Mengubah data formulir menjadi objek Pengajuan.
  factory Pengajuan.fromForm(Map<String, dynamic> form, {String id = ''}) {
    final List<AnggotaPengajuanData> daftarAnggota = [];

    final anggotaForm = form['anggota'];

    if (anggotaForm is List) {
      for (final item in anggotaForm) {
        if (item is Map) {
          daftarAnggota.add(
            AnggotaPengajuanData(
              nama: item['nama']?.toString() ?? '',
              nimNpm: item['nimNpm']?.toString() ?? '',
            ),
          );
        }
      }
    }

    return Pengajuan(
      id: id,
      jenisPengajuan: form['jenisPengajuan']?.toString() ?? '',
      jenisPelaksanaan: form['jenisPelaksanaan']?.toString() ?? 'Individu',
      anggota: daftarAnggota,
      semester: form['semester']?.toString() ?? '',
      programStudi: form['programStudi']?.toString() ?? '',
      whatsapp: form['whatsapp']?.toString() ?? '',
      tempat: form['tempat']?.toString() ?? '',
      alamat: form['alamat']?.toString() ?? '',
      tanggalMulai: _formatTanggal(form['tanggalMulai']),
      tanggalSelesai: _formatTanggal(form['tanggalSelesai']),
      topik: form['topik']?.toString() ?? '',
      untukMataKuliah: _parseBool(form['untukMataKuliah']),
      mataKuliah: form['mataKuliah']?.toString(),
      dokumenPendukungNama: form['dokumenPendukungNama']?.toString(),
      status: StatusPengajuan.diproses,
      dibuatPada: DateTime.now(),
    );
  }

  /// Mengubah objek Pengajuan menjadi JSON.
  Map<String, dynamic> toJson() {
    return {
      'jenisPengajuan': jenisPengajuan,
      'jenisPelaksanaan': jenisPelaksanaan,
      'anggota': anggota.map((item) => item.toJson()).toList(),
      'semester': semester,
      'programStudi': programStudi,
      'whatsapp': whatsapp,
      'tempat': tempat,
      'alamat': alamat,
      'tanggalMulai': tanggalMulai,
      'tanggalSelesai': tanggalSelesai,
      'topik': topik,
      'untukMataKuliah': untukMataKuliah,
      'mataKuliah': mataKuliah,
      'dokumenPendukungNama': dokumenPendukungNama,
      'status': status.label,
    };
  }

  /// Membuat salinan objek dengan perubahan tertentu.
  Pengajuan copyWith({
    String? id,
    String? jenisPengajuan,
    String? jenisPelaksanaan,
    List<AnggotaPengajuanData>? anggota,
    String? semester,
    String? programStudi,
    String? whatsapp,
    String? tempat,
    String? alamat,
    String? tanggalMulai,
    String? tanggalSelesai,
    String? topik,
    bool? untukMataKuliah,
    String? mataKuliah,
    String? dokumenPendukungNama,
    StatusPengajuan? status,
    DateTime? dibuatPada,
  }) {
    return Pengajuan(
      id: id ?? this.id,
      jenisPengajuan: jenisPengajuan ?? this.jenisPengajuan,
      jenisPelaksanaan: jenisPelaksanaan ?? this.jenisPelaksanaan,
      anggota: anggota ?? this.anggota,
      semester: semester ?? this.semester,
      programStudi: programStudi ?? this.programStudi,
      whatsapp: whatsapp ?? this.whatsapp,
      tempat: tempat ?? this.tempat,
      alamat: alamat ?? this.alamat,
      tanggalMulai: tanggalMulai ?? this.tanggalMulai,
      tanggalSelesai: tanggalSelesai ?? this.tanggalSelesai,
      topik: topik ?? this.topik,
      untukMataKuliah: untukMataKuliah ?? this.untukMataKuliah,
      mataKuliah: mataKuliah ?? this.mataKuliah,
      dokumenPendukungNama: dokumenPendukungNama ?? this.dokumenPendukungNama,
      status: status ?? this.status,
      dibuatPada: dibuatPada ?? this.dibuatPada,
    );
  }
}

/// Model untuk anggota pengajuan kelompok.
class AnggotaPengajuanData {
  final String nama;
  final String nimNpm;

  const AnggotaPengajuanData({required this.nama, required this.nimNpm});

  factory AnggotaPengajuanData.fromJson(Map<String, dynamic> json) {
    return AnggotaPengajuanData(
      nama: json['nama']?.toString() ?? '',
      nimNpm: json['nimNpm']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'nama': nama, 'nimNpm': nimNpm};
  }
}

/// Status pengajuan menggunakan enum agar konsisten
/// pada seluruh halaman aplikasi.
enum StatusPengajuan {
  diproses('Diproses'),
  disetujui('Disetujui'),
  ditolak('Ditolak'),
  selesai('Selesai');

  const StatusPengajuan(this.label);

  final String label;

  /// Mengubah nilai status dari JSON menjadi enum.
  factory StatusPengajuan.fromValue(dynamic value) {
    final String status = value?.toString().toLowerCase() ?? '';

    switch (status) {
      case 'diproses':
      case 'menunggu':
        return StatusPengajuan.diproses;

      case 'disetujui':
        return StatusPengajuan.disetujui;

      case 'ditolak':
        return StatusPengajuan.ditolak;

      case 'selesai':
        return StatusPengajuan.selesai;

      default:
        return StatusPengajuan.diproses;
    }
  }
}

/// Mengubah nilai tanggal menjadi format String.
String _formatTanggal(dynamic value) {
  if (value == null) return '';

  if (value is DateTime) {
    final String tahun = value.year.toString();
    final String bulan = value.month.toString().padLeft(2, '0');
    final String hari = value.day.toString().padLeft(2, '0');

    return '$tahun-$bulan-$hari';
  }

  return value.toString();
}

/// Mengubah nilai menjadi Boolean dengan aman.
bool _parseBool(dynamic value) {
  if (value is bool) return value;

  if (value is num) {
    return value != 0;
  }

  if (value is String) {
    return value.toLowerCase() == 'true' || value == '1';
  }

  return false;
}

/// Mengubah nilai menjadi DateTime dengan aman.
DateTime? _parseDateTime(dynamic value) {
  if (value == null) return null;

  if (value is DateTime) return value;

  return DateTime.tryParse(value.toString());
}
