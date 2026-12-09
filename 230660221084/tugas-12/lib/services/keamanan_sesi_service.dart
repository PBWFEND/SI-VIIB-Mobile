// Tugas 12 — Abstraksi Secure Storage, Kebijakan HTTPS & Sanitasi Error
// Nama   : Aisyah Triwulandari
// NPM    : 230660221084
// Kelas  : SI-VIIB

/// Kontrak penyimpanan aman token sesi sesuai panduan Pertemuan 12
/// (siap dihubungkan dengan flutter_secure_storage pada target Android/iOS).
abstract class TokenStorage {
  Future<void> simpan(String token);
  Future<String?> baca();
  Future<void> hapus();
}

/// Implementasi penyimpanan sesi terisolasi untuk verifikasi alur login/logout
/// tanpa menulis kredensial nyata pada source code maupun log konsol.
class SimulasiSecureTokenStorage implements TokenStorage {
  String? _tokenRahasia;

  @override
  Future<void> simpan(String token) async {
    if (token.trim().isEmpty) {
      throw ArgumentError('Token sesi tidak boleh kosong.');
    }
    _tokenRahasia = token;
  }

  @override
  Future<String?> baca() async {
    return _tokenRahasia;
  }

  @override
  Future<void> hapus() async {
    _tokenRahasia = null;
  }

  /// Mengembalikan status sesi aman untuk UI tanpa mengekspos nilai token.
  Future<String> statusSesiAman() async {
    final token = await baca();
    if (token == null || token.isEmpty) {
      return 'Tidak ada token aktif (Sesi bersih / Sudah Logout)';
    }
    return 'Tersimpan di Secure Storage (Terlindungi & tidak dicetak ke log)';
  }
}

/// Pemeriksa kebijakan komunikasi jaringan dan sanitasi pesan kesalahan.
class KebijakanKeamananApi {
  static const String endpointPesananProduction =
      '[https://jsonplaceholder.typicode.com/posts](https://jsonplaceholder.typicode.com/posts)';

  /// Memastikan endpoint tujuan menggunakan protokol terenkripsi HTTPS.
  static bool adalahEndpointHttps(String url) {
    final uri = Uri.tryParse(url.trim());
    return uri != null && uri.scheme == 'https' && uri.host.isNotEmpty;
  }

  /// Menyaring pesan error teknis agar tidak membocorkan token, kredensial,
  /// atau stack trace internal ke antarmuka pengguna.
  static String sanitasiPesanError(Object error) {
    final teksMentah = error.toString();
    final polaSensitif = RegExp(
      r'(bearer\s+\S+|token[=:]\S+|password[=:]\S+)',
      caseSensitive: false,
    );
    final tersaring = teksMentah
        .replaceAll(polaSensitif, '[DATA_TERLINDUNGI]')
        .replaceFirst('Exception: ', '');

    if (tersaring.length > 160) {
      return 'Terjadi kendala saat memproses permintaan. Silakan periksa kembali input Anda.';
    }
    return tersaring;
  }
}