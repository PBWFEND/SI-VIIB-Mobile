/// Kontrak abstrak penyimpanan token sesi (implementasi production: flutter_secure_storage)
abstract class TokenStorage {
  Future<void> simpan(String token);
  Future<String?> baca();
  Future<void> hapus();
}

/// Implementasi penyimpanan sesi sementara di memori tanpa mencetak log token
class SimulasiSecureTokenStorage implements TokenStorage {
  String? _tokenTersimpan;

  @override
  Future<void> simpan(String token) async {
    _tokenTersimpan = token;
  }

  @override
  Future<String?> baca() async {
    return _tokenTersimpan;
  }

  @override
  Future<void> hapus() async {
    _tokenTersimpan = null;
  }
}

class KeamananService {
  static const String endpointPengajuan =
      'https://api.labkit-kampus.example.ac.id/v1/pengajuan';

  /// Memastikan komunikasi jaringan menggunakan skema HTTPS terenkripsi
  static bool validasiEndpointHttps(String url) {
    final uri = Uri.tryParse(url);
    return uri != null && uri.scheme.toLowerCase() == 'https';
  }

  /// Menerjemahkan kode status HTTP menjadi pesan aman tanpa stack trace atau token
  static String formatPesanErrorAman(int statusCode) {
    switch (statusCode) {
      case 401:
        return 'Sesi Anda telah berakhir atau tidak valid. Silakan login kembali.';
      case 403:
        return 'Anda tidak memiliki hak akses untuk melakukan tindakan ini.';
      case 404:
        return 'Data pengajuan yang diminta tidak ditemukan.';
      case 422:
        return 'Data yang dikirim tidak memenuhi aturan validasi server.';
      default:
        if (statusCode >= 500) {
          return 'Terjadi gangguan pada layanan server. Silakan coba beberapa saat lagi.';
        }
        return 'Permintaan tidak dapat diproses saat ini.';
    }
  }
}