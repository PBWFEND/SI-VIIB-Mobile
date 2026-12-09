// Tugas 12 — Kumpulan Validator Input Client (Usaha Mikro Dimsum Mentai - Kumo Mentai)
// Nama   : Aisyah Triwulandari
// NPM    : 230660221084
// Kelas  : SI-VIIB

/// Kelas validator terpusat untuk memeriksa seluruh input form pesanan
/// sebelum request dikirim ke server.
class PesananValidator {
  static const int panjangNamaMin = 3;
  static const int panjangNamaMax = 60;
  static const int porsiMin = 1;
  static const int porsiMax = 50;
  static const int batasHariPemesanan = 14;
  static const int batasUkuranFileBytes = 5 * 1024 * 1024; // 5 MB

  /// 1. Validator Nama Pemesan: wajib diisi, trim spasi, panjang 3-60 karakter, karakter valid.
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
    final polaNama = RegExp(r"^[a-zA-Z\s.,'-]+$");
    if (!polaNama.hasMatch(nama)) {
      return 'Nama hanya boleh berisi huruf, spasi, titik, atau tanda petik.';
    }
    return null;
  }

  /// 2. Validator Nomor WhatsApp: wajib diisi dan mengikuti format nomor seluler Indonesia.
  static String? validasiNomorWhatsApp(String? value) {
    final nomor = (value ?? '').replaceAll(RegExp(r'[\s-]'), '');
    if (nomor.isEmpty) {
      return 'Nomor WhatsApp wajib diisi untuk konfirmasi pesanan.';
    }
    final polaWa = RegExp(r'^(?:\+62|62|0)8[1-9][0-9]{7,11}$');
    if (!polaWa.hasMatch(nomor)) {
      return 'Format nomor WhatsApp tidak valid (contoh: 081234567890).';
    }
    return null;
  }

  /// 3. Validator Email Pelanggan: wajib diisi dan sesuai pola alamat email dasar.
  static String? validasiEmail(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) {
      return 'Email konfirmasi struk wajib diisi.';
    }
    if (email.length > 100) {
      return 'Alamat email maksimal 100 karakter.';
    }
    final polaEmail = RegExp(r'^[\w.+-]+@[\w-]+\.[\w.-]{2,}$');
    if (!polaEmail.hasMatch(email)) {
      return 'Format email tidak valid (contoh: pelanggan@email.com).';
    }
    return null;
  }

  /// 4. Validator Jumlah Porsi: wajib angka bulat dalam rentang 1 hingga 50 porsi.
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
      return 'Jumlah porsi harus antara $porsiMin sampai$porsiMax porsi.';
    }
    return null;
  }

  /// 5. Validator Tanggal Pengantaran: format YYYY-MM-DD, kalender valid,
  /// dan berada pada rentang hari ini hingga 14 hari ke depan.
  static String? validasiTanggalPengantaran(String? value) {
    final teks = value?.trim() ?? '';
    if (teks.isEmpty) {
      return 'Tanggal pengantaran wajib diisi.';
    }
    final polaTanggal = RegExp(r'^\d{4}-\d{2}-\d{2}$');
    if (!polaTanggal.hasMatch(teks)) {
      return 'Gunakan format tanggal YYYY-MM-DD (contoh: 2026-12-10).';
    }

    final bagian = teks.split('-');
    final tahun = int.parse(bagian[0]);
    final bulan = int.parse(bagian[1]);
    final hari = int.parse(bagian[2]);
    final tanggalInput = DateTime(tahun, bulan, hari);

    // Pastikan tanggal kalender nyata (menolak 2026-02-30)
    if (tanggalInput.year != tahun ||
        tanggalInput.month != bulan ||
        tanggalInput.day != hari) {
      return 'Tanggal pada kalender tidak valid.';
    }

    final sekarang = DateTime.now();
    final hariIni = DateTime(sekarang.year, sekarang.month, sekarang.day);
    final batasMaksimal = hariIni.add(const Duration(days: batasHariPemesanan));

    if (tanggalInput.isBefore(hariIni)) {
      return 'Tanggal pengantaran tidak boleh di masa lalu.';
    }
    if (tanggalInput.isAfter(batasMaksimal)) {
      return 'Pemesanan maksimal $batasHariPemesanan hari ke depan.';
    }
    return null;
  }

  /// 6. Validator Lampiran Bukti Pembayaran: memeriksa ekstensi gambar & ukuran maks 5 MB.
  static String? validasiLampiranFoto({
    required String namaFile,
    required int ukuranBytes,
  }) {
    final namaBersih = namaFile.trim();
    if (namaBersih.isEmpty) {
      return 'Lampiran foto bukti pembayaran wajib dipilih.';
    }
    const ekstensiValid = ['jpg', 'jpeg', 'png', 'webp'];
    final ekstensi = namaBersih.contains('.')
        ? namaBersih.split('.').last.toLowerCase()
        : '';
    if (!ekstensiValid.contains(ekstensi)) {
      return 'Format berkas harus JPG, JPEG, PNG, atau WEBP.';
    }
    if (ukuranBytes <= 0) {
      return 'Berkas gambar kosong atau rusak.';
    }
    if (ukuranBytes > batasUkuranFileBytes) {
      return 'Ukuran foto maksimal 5 MB.';
    }
    return null;
  }
}