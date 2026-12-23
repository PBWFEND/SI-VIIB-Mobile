class DataAlat {
  const DataAlat({
    required this.id,
    required this.namaAlat,
    required this.kategori,
  });

  final int id;
  final String namaAlat;
  final String kategori;

  factory DataAlat.fromJson(Map<String, dynamic> json) {
    final rawNama = json['name']?.toString() ?? 'Alat Laboratorium';
    final namaRingkas =
        rawNama.length > 32 ? '${rawNama.substring(0, 32)}...' : rawNama;

    return DataAlat(
      id: json['id'] is int
          ? json['id'] as int
          : int.tryParse(json['id']?.toString() ?? '0') ?? 0,
      namaAlat: 'Perangkat Lab #$namaRingkas',
      kategori: json['email']?.toString() ?? 'Umum',
    );
  }
}