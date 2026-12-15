class UserApi {
  final int id;
  final String name;
  final String email;
  const UserApi({required this.id, required this.name, required this.email});
  factory UserApi.fromJson(Map<String,dynamic> j) => UserApi(
    id: (j['id'] as num?)?.toInt() ?? 0,
    name: j['name'] as String? ?? 'Nama tidak tersedia',
    email: j['email'] as String? ?? 'Email tidak tersedia',
  );
}
