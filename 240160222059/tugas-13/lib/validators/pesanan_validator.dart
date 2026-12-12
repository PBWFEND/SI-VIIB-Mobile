// Bantuan: Gemini — validator input terisolasi untuk pengujian unit dan widget Generasi Coffee
// Nama  : Gilang Nugraha Priyadi
// NPM   : 240160222059
// Kelas : SI-VIIB

class PesananValidator {
  PesananValidator._();

  static String? validasiNamaPelanggan(String? value) {
    final String nama = (value ?? '').trim();
    if (nama.isEmpty) {
      return 'Nama pelanggan wajib diisi.';
    }
    if (nama.length < 3) {
      return 'Nama pelanggan minimal 3 karakter.';
    }
    if (nama.length > 60) {
      return 'Nama pelanggan maksimal 60 karakter.';
    }
    return null;
  }

  static String? validasiEmailStruk(String? value) {
    final String email = (value ?? '').trim();
    if (email.isEmpty) {
      return 'Email penerima struk wajib diisi.';
    }
    final RegExp polaEmail = RegExp(r'^[\w\.\-]+@([\w\-]+\.)+[a-zA-Z]{2,}$');
    if (!polaEmail.hasMatch(email)) {
      return 'Format email tidak valid.';
    }
    return null;
  }

  static String? validasiJumlahCup(String? value) {
    final String teks = (value ?? '').trim();
    if (teks.isEmpty) {
      return 'Jumlah pesanan wajib diisi.';
    }
    final int? jumlah = int.tryParse(teks);
    if (jumlah == null || jumlah < 1 || jumlah > 20) {
      return 'Jumlah pesanan harus angka 1 hingga 20 cup.';
    }
    return null;
  }
}