import 'post_api.dart';
import 'user_api.dart';

class CatatanPengguna {
  final PostApi post;
  final UserApi? pengguna;
  const CatatanPengguna({required this.post, required this.pengguna});
  String get namaPemilik => pengguna?.name ?? 'Pengguna tidak ditemukan';
}
