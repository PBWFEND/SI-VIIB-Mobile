class PostApi {
  final int id, userId;
  final String title, body;
  const PostApi({required this.id, required this.userId, required this.title, required this.body});
  factory PostApi.fromJson(Map<String,dynamic> j) => PostApi(
    id: (j['id'] as num?)?.toInt() ?? 0,
    userId: (j['userId'] as num?)?.toInt() ?? 0,
    title: j['title'] as String? ?? '(Tanpa judul)',
    body: j['body'] as String? ?? '',
  );
}
