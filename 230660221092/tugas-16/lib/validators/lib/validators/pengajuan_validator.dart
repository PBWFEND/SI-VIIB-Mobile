class PengajuanValidator {
  static String? validasiNama(String? nilai) {
    if (nilai == null || nilai.trim().isEmpty) {
      return 'Nama pemohon wajib diisi.';
    }
    if (nilai.trim().length < 3) {
      return 'Nama pemohon minimal 3 karakter.';
    }
    return null;
  }

  static String? validasiEmail(String? nilai) {
    if (nilai == null || nilai.trim().isEmpty) {
      return 'Email mahasiswa wajib diisi.';
    }
    final regex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!regex.hasMatch(nilai.trim())) {
      return 'Format email tidak valid.';
    }
    return null;
  }

  static String? validasiAlat(String? nilai) {
    if (nilai == null || nilai.trim().isEmpty) {
      return 'Nama alat wajib diisi.';
    }
    return null;
  }

  static String? validasiTanggal(String? nilai) {
    if (nilai == null || nilai.trim().isEmpty) {
      return 'Tanggal pinjam wajib diisi.';
    }
    final regex = RegExp(r'^\d{4}-\d{2}-\d{2}$');
    if (!regex.hasMatch(nilai.trim())) {
      return 'Gunakan format YYYY-MM-DD (contoh: 2026-12-30).';
    }
    return null;
  }

  static String? validasiDurasi(String? nilai) {
    if (nilai == null || nilai.trim().isEmpty) {
      return 'Durasi pinjam wajib diisi.';
    }
    final durasi = int.tryParse(nilai.trim());
    if (durasi == null || durasi < 1 || durasi > 8) {
      return 'Durasi harus berupa angka 1 sampai 8 jam.';
    }
    return null;
  }
}