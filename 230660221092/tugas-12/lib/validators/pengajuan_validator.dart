class PengajuanValidator {
  /// 1. Validator Nama Pemohon (wajib, trim spasi, 3-100 karakter)
  static String? validasiNama(String? value) {
    final nama = value?.trim() ?? '';
    if (nama.isEmpty) {
      return 'Nama pemohon wajib diisi.';
    }
    if (nama.length < 3) {
      return 'Nama pemohon minimal 3 karakter.';
    }
    if (nama.length > 100) {
      return 'Nama pemohon maksimal 100 karakter.';
    }
    return null;
  }

  /// 2. Validator Email Mahasiswa (wajib, format email valid)
  static String? validasiEmail(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) {
      return 'Email mahasiswa wajib diisi.';
    }
    final regexEmail = RegExp(r'^[\w\.\-]+@([\w\-]+\.)+[\w\-]{2,4}$');
    if (!regexEmail.hasMatch(email)) {
      return 'Format email tidak valid (contoh: nama@student.unsap.ac.id).';
    }
    return null;
  }

  /// 3. Validator Nama Alat Laboratorium (wajib, 3-80 karakter)
  static String? validasiNamaAlat(String? value) {
    final alat = value?.trim() ?? '';
    if (alat.isEmpty) {
      return 'Nama alat laboratorium wajib diisi.';
    }
    if (alat.length < 3) {
      return 'Nama alat minimal 3 karakter.';
    }
    if (alat.length > 80) {
      return 'Nama alat maksimal 80 karakter.';
    }
    return null;
  }

  /// 4. Validator Tanggal Peminjaman (wajib, format YYYY-MM-DD, tidak boleh tanggal lampau)
  static String? validasiTanggalPinjam(String? value) {
    final teks = value?.trim() ?? '';
    if (teks.isEmpty) {
      return 'Tanggal peminjaman wajib diisi.';
    }
    final regexTanggal = RegExp(r'^\d{4}-\d{2}-\d{2}$');
    if (!regexTanggal.hasMatch(teks)) {
      return 'Gunakan format tanggal YYYY-MM-DD (contoh: 2026-12-05).';
    }
    final tanggal = DateTime.tryParse(teks);
    if (tanggal == null) {
      return 'Tanggal tidak valid pada kalender.';
    }
    final sekarang = DateTime.now();
    final hariIni = DateTime(sekarang.year, sekarang.month, sekarang.day);
    if (tanggal.isBefore(hariIni)) {
      return 'Tanggal peminjaman tidak boleh sebelum hari ini.';
    }
    return null;
  }

  /// 5. Validator Durasi Peminjaman (wajib, angka bulat 1 s.d. 8 jam)
  static String? validasiDurasiJam(String? value) {
    final teks = value?.trim() ?? '';
    if (teks.isEmpty) {
      return 'Durasi peminjaman wajib diisi.';
    }
    final durasi = int.tryParse(teks);
    if (durasi == null) {
      return 'Durasi harus berupa angka bulat.';
    }
    if (durasi < 1 || durasi > 8) {
      return 'Durasi peminjaman harus antara 1 hingga 8 jam.';
    }
    return null;
  }
}