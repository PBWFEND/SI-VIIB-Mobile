class JastipValidator {
  static String? validasiNamaPemesan(String? value) {
    final teks = value?.trim() ?? '';
    if (teks.isEmpty) {
      return 'Nama pemesan wajib diisi.';
    }
    if (teks.length < 3) {
      return 'Nama pemesan minimal 3 karakter.';
    }
    return null;
  }

  static String? validasiKontak(String? value) {
    final teks = value?.trim() ?? '';
    if (teks.isEmpty) {
      return 'Kontak WhatsApp atau username pemesan wajib diisi.';
    }
    if (teks.length < 4) {
      return 'Kontak pemesan minimal 4 karakter.';
    }
    return null;
  }

  static String? validasiNamaBarang(String? value) {
    final teks = value?.trim() ?? '';
    if (teks.isEmpty) {
      return 'Nama barang titipan wajib diisi.';
    }
    if (teks.length < 3) {
      return 'Nama barang minimal 3 karakter.';
    }
    return null;
  }

  static String? validasiJumlah(String? value) {
    final teks = value?.trim() ?? '';
    if (teks.isEmpty) {
      return 'Jumlah pesanan wajib diisi.';
    }
    final angka = int.tryParse(teks);
    if (angka == null || angka < 1 || angka > 100) {
      return 'Jumlah harus berupa angka 1 sampai 100.';
    }
    return null;
  }

  static String? validasiHargaModal(String? value) {
    final teks = value?.trim() ?? '';
    if (teks.isEmpty) {
      return 'Harga modal satuan wajib diisi.';
    }
    final angka = int.tryParse(teks);
    if (angka == null || angka < 1000) {
      return 'Harga modal minimal Rp 1.000.';
    }
    return null;
  }

  static String? validasiHargaJual(String? value, String teksHargaModal) {
    final teks = value?.trim() ?? '';
    if (teks.isEmpty) {
      return 'Harga jual satuan (termasuk jasa) wajib diisi.';
    }
    final hargaJual = int.tryParse(teks);
    if (hargaJual == null || hargaJual < 1000) {
      return 'Harga jual minimal Rp 1.000.';
    }
    final hargaModal = int.tryParse(teksHargaModal.trim()) ?? 0;
    if (hargaModal >= 1000 && hargaJual < hargaModal) {
      return 'Harga jual tidak boleh lebih rendah dari harga modal.';
    }
    return null;
  }
}
