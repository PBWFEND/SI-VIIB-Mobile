// UAS Pertemuan 16 — Validator Berlapis Input Pemesanan (Kumo Mentai v1.0.0)
// Nama   : Aisyah Triwulandari
// NPM    : 230660221084
// Kelas  : SI-VIIB

class PesananValidator {
  static const int panjangNamaMin = 3;
  static const int panjangNamaMax = 60;
  static const int porsiMin = 1;
  static const int porsiMax = 50;
  static const int batasUkuranFileBytes = 5 * 1024 * 1024; // 5 MB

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

  static String? validasiJumlahPorsi(String? value) {
    final teks = value?.trim() ?? '';
    if (teks.isEmpty) {
      return 'Jumlah porsi wajib diisi.';
    }
    final porsi = int.tryParse(teks);
    if (porsi == null) {
      return 'Jumlah porsi harus berupa bilangan bulat.';
    }
    if (porsi < porsiMin || porsi > porsiMax) {
      return 'Jumlah porsi harus antara $porsiMin sampai $porsiMax porsi.';
    }
    return null;
  }

  static String? validasiAlamatAntar(String? value) {
    final alamat = value?.trim() ?? '';
    if (alamat.isEmpty) {
      return 'Alamat pengantaran atau patokan wajib diisi.';
    }
    if (alamat.length < 8) {
      return 'Tuliskan alamat pengantaran yang lebih lengkap (minimal 8 karakter).';
    }
    return null;
  }

  static String? validasiLampiranFoto({
    required String namaFile,
    required int ukuranBytes,
  }) {
    final namaBersih = namaFile.trim();
    if (namaBersih.isEmpty) {
      return 'Bukti pembayaran wajib dilampirkan.';
    }
    const ekstensiValid = ['jpg', 'jpeg', 'png', 'webp'];
    final ekstensi = namaBersih.contains('.')
        ? namaBersih.split('.').last.toLowerCase()
        : '';
    if (!ekstensiValid.contains(ekstensi)) {
      return 'Format berkas harus JPG, JPEG, PNG, atau WEBP.';
    }
    if (ukuranBytes <= 0 || ukuranBytes > batasUkuranFileBytes) {
      return 'Ukuran foto bukti pembayaran maksimal 5 MB.';
    }
    return null;
  }
}