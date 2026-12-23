enum StatusPengajuan {
  menunggu('Menunggu'),
  disetujui('Disetujui'),
  ditolak('Ditolak');

  const StatusPengajuan(this.label);

  final String label;

  static StatusPengajuan dariString(String? nilai) {
    switch (nilai?.trim().toLowerCase()) {
      case 'disetujui':
        return StatusPengajuan.disetujui;
      case 'ditolak':
        return StatusPengajuan.ditolak;
      default:
        return StatusPengajuan.menunggu;
    }
  }
}

enum StatusAlat {
  tersedia('Tersedia'),
  dipinjam('Dipinjam'),
  perbaikan('Perbaikan');

  const StatusAlat(this.label);

  final String label;
}