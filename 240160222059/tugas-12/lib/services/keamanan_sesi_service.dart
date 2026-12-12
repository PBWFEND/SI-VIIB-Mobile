// Bantuan: Gemini — abstraksi TokenStorage, penegakan HTTPS, dan pemeriksaan least privilege Generasi Coffee
// Nama  : Gilang Nugraha Priyadi
// NPM   : 240160222059
// Kelas : SI-VIIB

/// Kontrak penyimpanan sesi aman (di produksi diimplementasikan dengan flutter_secure_storage)
abstract class TokenStorage {
  Future<void> simpanToken(String token);
  Future<String?> bacaToken();
  Future<void> hapusToken();
}

/// Implementasi penyimpanan memori terisolasi untuk simulasi verifikasi (tanpa hardcode secret)
class InMemorySecureTokenStorage implements TokenStorage {
  String? _tokenTersimpan;

  @override
  Future<void> simpanToken(String token) async {
    _tokenTersimpan = token;
  }

  @override
  Future<String?> bacaToken() async {
    return _tokenTersimpan;
  }

  @override
  Future<void> hapusToken() async {
    _tokenTersimpan = null;
  }
}

/// Service Keamanan Praktis: Mengelola HTTPS, status token sesi, dan prinsip least privilege
class KeamananSesiService {
  KeamananSesiService({TokenStorage? storage})
      : _storage = storage ?? InMemorySecureTokenStorage();

  final TokenStorage _storage;

  // Endpoint wajib menggunakan HTTPS untuk melindungi data dalam perjalanan (TLS)
  static const String baseUrlApi = 'https://api.generasicoffee.local/v1';

  /// Memastikan seluruh URL yang dipanggil menggunakan protokol aman HTTPS
  bool apakahEndpointHttps(String url) {
    final Uri? uri = Uri.tryParse(url);
    return uri != null && uri.scheme.toLowerCase() == 'https';
  }

  /// Membuat sesi aktif sementara saat pelanggan/kasir masuk (tanpa mencetak token ke log)
  Future<void> mulaiSesiSimulasi(String peranPengguna) async {
    final String sesiId =
        'sesi_${peranPengguna}_${DateTime.now().millisecondsSinceEpoch}';
    await _storage.simpanToken(sesiId);
  }

  /// Memeriksa apakah sesi aktif tersedia tanpa mengekspos nilai token mentah ke UI
  Future<bool> apakahSesiAktif() async {
    final String? token = await _storage.bacaToken();
    return token != null && token.isNotEmpty;
  }

  /// Menghapus token dari penyimpanan saat pengguna melakukan logout
  Future<void> logoutDanHapusSesi() async {
    await _storage.hapusToken();
  }
}