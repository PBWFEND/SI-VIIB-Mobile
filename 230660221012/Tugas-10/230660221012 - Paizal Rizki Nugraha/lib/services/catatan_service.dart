import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user_api.dart';
import '../models/post_api.dart';
import '../models/catatan_pengguna.dart';

class ApiException implements Exception {
  final String message;
  const ApiException(this.message);
  @override String toString() => message;
}

class CatatanService {
  static const base = 'https://jsonplaceholder.typicode.com';
  static const timeout = Duration(seconds: 15);
  final http.Client client;
  CatatanService({http.Client? client}) : client = client ?? http.Client();

  Future<List<UserApi>> _users() async {
    try {
      final r = await client.get(Uri.parse('$base/users')).timeout(timeout);
      if (r.statusCode != 200) throw ApiException('GET users gagal: HTTP ${r.statusCode}');
      final j = jsonDecode(r.body);
      if (j is! List) throw const ApiException('Format JSON users tidak sesuai');
      return j.whereType<Map<String,dynamic>>().map(UserApi.fromJson).toList();
    } on TimeoutException { throw const ApiException('Request users timeout'); }
      on http.ClientException { throw const ApiException('Koneksi users gagal'); }
      on FormatException { throw const ApiException('JSON users tidak valid'); }
  }

  Future<List<PostApi>> _posts() async {
    try {
      final r = await client.get(Uri.parse('$base/posts')).timeout(timeout);
      if (r.statusCode != 200) throw ApiException('GET posts gagal: HTTP ${r.statusCode}');
      final j = jsonDecode(r.body);
      if (j is! List) throw const ApiException('Format JSON posts tidak sesuai');
      return j.whereType<Map<String,dynamic>>().map(PostApi.fromJson).toList();
    } on TimeoutException { throw const ApiException('Request posts timeout'); }
      on http.ClientException { throw const ApiException('Koneksi posts gagal'); }
      on FormatException { throw const ApiException('JSON posts tidak valid'); }
  }

  Future<List<CatatanPengguna>> ambilGabungan() async {
    final hasil = await Future.wait([_users(), _posts()]);
    final users = hasil[0] as List<UserApi>;
    final posts = hasil[1] as List<PostApi>;
    final byId = {for (final u in users) u.id: u};
    return posts.map((p) => CatatanPengguna(post: p, pengguna: byId[p.userId])).toList();
  }

  void dispose() => client.close();
}
