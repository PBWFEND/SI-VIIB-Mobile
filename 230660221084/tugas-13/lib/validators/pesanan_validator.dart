// Tugas 13 — Validator Input Form Pemesanan (Usaha Mikro Dimsum Mentai - Kumo Mentai)
// Nama   : Aisyah Triwulandari
// NPM    : 230660221084
// Kelas  : SI-VIIB

class PesananValidator {
  static const int panjangNamaMin = 3;
  static const int panjangNamaMax = 60;
  static const int porsiMin = 1;
  static const int porsiMax = 50;

  /// Validasi nama pemesan: wajib diisi, trim spasi, panjang 3-60 karakter.
  static String? validasiNamaPemesan(String? value) {
    final nama = value?.trim() ?? '';
    if (nama.isEmpty) {
      return 'Nama pemesan wajib diisi.';
    }
    if (nama.length < panjangNamaMin) {
      return 'Nama pemesan minimal $panjangNamaMin karakter.';
    }
    if (nama.length > panjangNamaMax) {
      return 'Nama pemesan maksimal $panjangNamaMax karakter.';
    }
    return null;
  }

  /// Validasi nomor WhatsApp: wajib diisi dan mengikuti pola nomor seluler Indonesia.
  static String? validasiNomorWhatsApp(String? value) {
    final nomor = (value ?? '').replaceAll(RegExp(r'[\s-]'), '');
    if (nomor.isEmpty) {
      return 'Nomor WhatsApp wajib diisi.';
    }
    final polaWa = RegExp(r'^(?:\+62|62|0)8[1-9][0-9]{7,11}$');
    if (!polaWa.hasMatch(nomor)) {
      return 'Format nomor WhatsApp tidak valid (contoh: 081234567890).';
    }
    return null;
  }

  /// Validasi jumlah porsi: bilangan bulat dalam rentang 1 sampai 50.
  static String? validasiJumlahPorsi(String? value) {
    final teks = value?.trim() ?? '';
    if (teks.isEmpty) {
      return 'Jumlah porsi wajib diisi.';
    }
    final porsi = int.tryParse(teks);
    if (porsi == null) {
      return 'Jumlah porsi harus berupa angka bulat.';
    }
    if (porsi < porsiMin || porsi > porsiMax) {
      return 'Jumlah porsi harus antara $porsiMin sampai $porsiMax porsi.';
    }
    return null;
  }
}