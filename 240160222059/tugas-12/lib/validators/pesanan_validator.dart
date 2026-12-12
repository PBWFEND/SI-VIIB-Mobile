// Bantuan: Gemini — validator input & sanitasi terpusat untuk form pemesanan Generasi Coffee
// Nama  : Gilang Nugraha Priyadi
// NPM   : 240160222059
// Kelas : SI-VIIB

class PesananValidator {
  PesananValidator._();

  /// 1. Validator Nama Pelanggan (Field Wajib + Batas Panjang + Karakter Aman)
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
    final RegExp polaNamaAman = RegExp(r"^[a-zA-Z0-9\s\.\-\']+$");
    if (!polaNamaAman.hasMatch(nama)) {
      return 'Nama hanya boleh berisi huruf, angka, spasi, titik, atau tanda hubung.';
    }
    return null;
  }

  /// 2. Validator Email Pengiriman Struk Digital (Field Wajib + Format Email)
  static String? validasiEmailStruk(String? value) {
    final String email = (value ?? '').trim();
    if (email.isEmpty) {
      return 'Email penerima struk wajib diisi.';
    }
    if (email.length > 100) {
      return 'Alamat email maksimal 100 karakter.';
    }
    final RegExp polaEmail = RegExp(r'^[\w\.\-]+@([\w\-]+\.)+[a-zA-Z]{2,}$');
    if (!polaEmail.hasMatch(email)) {
      return 'Format email tidak valid (contoh: pelanggan@email.com).';
    }
    return null;
  }

  /// 3. Validator Nomor Meja / Kode Pengambilan (Field Wajib + Format Alfanumerik)
  static String? validasiNomorMeja(String? value) {
    final String meja = (value ?? '').trim();
    if (meja.isEmpty) {
      return 'Nomor meja atau keterangan Take Away wajib diisi.';
    }
    if (meja.length > 20) {
      return 'Keterangan meja maksimal 20 karakter.';
    }
    return null;
  }

  /// 4. Validator Jumlah Cup Pesanan (Field Wajib + Rentang Angka 1..20)
  static String? validasiJumlahCup(String? value) {
    final String teks = (value ?? '').trim();
    if (teks.isEmpty) {
      return 'Jumlah pesanan wajib diisi.';
    }
    final int? jumlah = int.tryParse(teks);
    if (jumlah == null) {
      return 'Jumlah pesanan harus berupa angka bulat.';
    }
    if (jumlah < 1 || jumlah > 20) {
      return 'Jumlah pesanan per transaksi harus antara 1 hingga 20 cup.';
    }
    return null;
  }

  /// 5. Validator Tanggal Ambil Pesanan (Format YYYY-MM-DD + Rentang Hari Ini s.d. +7 Hari)
  static String? validasiTanggalAmbil(String? value) {
    final String teks = (value ?? '').trim();
    if (teks.isEmpty) {
      return 'Tanggal pengambilan wajib diisi.';
    }
    final DateTime? tanggal = DateTime.tryParse(teks);
    if (tanggal == null) {
      return 'Format tanggal tidak valid. Gunakan format YYYY-MM-DD.';
    }

    final DateTime sekarang = DateTime.now();
    final DateTime hariIni = DateTime(sekarang.year, sekarang.month, sekarang.day);
    final DateTime batasMaksimal = hariIni.add(const Duration(days: 7));
    final DateTime tanggalTanpaJam =
        DateTime(tanggal.year, tanggal.month, tanggal.day);

    if (tanggalTanpaJam.isBefore(hariIni)) {
      return 'Tanggal pengambilan tidak boleh sebelum hari ini.';
    }
    if (tanggalTanpaJam.isAfter(batasMaksimal)) {
      return 'Pemesanan jadwal maksimal 7 hari ke depan.';
    }
    return null;
  }
}