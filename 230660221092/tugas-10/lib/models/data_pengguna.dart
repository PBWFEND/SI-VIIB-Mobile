class DataPengguna {
  const DataPengguna({
    required this.id,
    required this.nama,
    required this.email,
  });

  final int id;
  final String nama;
  final String email;

  factory DataPengguna.fromJson(Map<String, dynamic> json) {
    return DataPengguna(
      id: json['id'] is int
          ? json['id'] as int
          : int.tryParse(json['id']?.toString() ?? '0') ?? 0,
      nama: json['name']?.toString() ?? 'Pemohon Tidak Diketahui',
      email: json['email']?.toString() ?? '-',
    );
  }
}