String? validasiNamaPemohon(String? value) {
  final teks = value?.trim() ?? '';
  if (teks.isEmpty) {
    return 'Nama pemohon wajib diisi.';
  }
  if (teks.length < 3) {
    return 'Nama pemohon minimal 3 karakter.';
  }
  if (teks.length > 80) {
    return 'Nama pemohon maksimal 80 karakter.';
  }
  return null;
}

String? validasiAlatId(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Pilih alat laboratorium yang akan dipinjam.';
  }
  return null;
}

String? validasiTanggal(String? value) {
  final teks = value?.trim() ?? '';
  if (teks.isEmpty) {
    return 'Tanggal peminjaman wajib diisi.';
  }
  if (teks.length > 40) {
    return 'Tanggal peminjaman terlalu panjang.';
  }
  return null;
}

String? validasiDurasi(String? value) {
  final teks = value?.trim() ?? '';
  if (teks.isEmpty) {
    return 'Durasi peminjaman wajib diisi.';
  }
  final angka = int.tryParse(teks);
  if (angka == null || angka <= 0) {
    return 'Durasi harus berupa angka bulat lebih dari 0.';
  }
  if (angka > 72) {
    return 'Durasi maksimal adalah 72 jam.';
  }
  return null;
}

String? validasiKeperluan(String? value) {
  final teks = value?.trim() ?? '';
  if (teks.isEmpty) {
    return 'Keperluan peminjaman wajib diisi.';
  }
  if (teks.length < 5) {
    return 'Keperluan minimal 5 karakter.';
  }
  if (teks.length > 250) {
    return 'Keperluan maksimal 250 karakter.';
  }
  return null;
}

String formatTanggalIndonesia(DateTime tanggal) {
  const namaBulan = [
    'Januari',
    'Februari',
    'Maret',
    'April',
    'Mei',
    'Juni',
    'Juli',
    'Agustus',
    'September',
    'Oktober',
    'November',
    'Desember',
  ];
  return '${tanggal.day} ${namaBulan[tanggal.month - 1]} ${tanggal.year}';
}