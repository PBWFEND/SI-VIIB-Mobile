import 'package:flutter/material.dart';
import 'models/catatan_pengguna.dart';
import 'services/catatan_service.dart';

void main() => runApp(const AplikasiCatatan());
class AplikasiCatatan extends StatelessWidget {
  const AplikasiCatatan({super.key});
  @override Widget build(BuildContext context) => MaterialApp(
    title: 'APK Catatan - Integrasi Data', debugShowCheckedModeBanner: false,
    theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6750A4)), useMaterial3: true),
    home: const HalamanIntegrasi(),
  );
}

class HalamanIntegrasi extends StatefulWidget {
  const HalamanIntegrasi({super.key});
  @override State<HalamanIntegrasi> createState() => _HalamanIntegrasiState();
}
class _HalamanIntegrasiState extends State<HalamanIntegrasi> {
  final service = CatatanService();
  List<CatatanPengguna> data = [];
  bool loading = true;
  String? error;

  @override void initState() { super.initState(); muat(); }

  Future<void> muat() async {
    setState(() { loading = true; error = null; });
    try {
      final hasil = await service.ambilGabungan();
      if (!mounted) return;
      setState(() { data = hasil; loading = false; });
    } catch (e) {
      if (!mounted) return;
      setState(() { error = e.toString(); loading = false; });
    }
  }

  @override void dispose() { service.dispose(); super.dispose(); }

  Widget isi() {
    if (loading) return const Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      CircularProgressIndicator(), SizedBox(height: 14), Text('Mengambil dan menggabungkan data...')
    ]));
    if (error != null) return Center(child: Padding(padding: const EdgeInsets.all(24), child: Column(
      mainAxisAlignment: MainAxisAlignment.center, children: [
        const Icon(Icons.cloud_off, size: 60, color: Colors.red),
        const SizedBox(height: 12), const Text('Data gagal dimuat', style: TextStyle(fontSize: 20)),
        Text(error!, textAlign: TextAlign.center),
        const SizedBox(height: 16),
        FilledButton.icon(onPressed: muat, icon: const Icon(Icons.refresh), label: const Text('Coba Lagi')),
      ])));
    if (data.isEmpty) return Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      const Icon(Icons.inbox_outlined, size: 60), const Text('Tidak ada data dari API'),
      OutlinedButton(onPressed: muat, child: const Text('Muat Ulang')),
    ]));
    return RefreshIndicator(onRefresh: muat, child: ListView.builder(
      padding: const EdgeInsets.all(12), itemCount: data.length,
      itemBuilder: (context, i) {
        final item = data[i];
        return Card(child: ListTile(
          leading: CircleAvatar(child: Text('${item.post.id}')),
          title: Text(item.post.title, maxLines: 2, overflow: TextOverflow.ellipsis),
          subtitle: Text('Pemilik: ${item.namaPemilik}\nUser ID: ${item.post.userId}\n${item.post.body}', maxLines: 4, overflow: TextOverflow.ellipsis),
        ));
      },
    ));
  }

  @override Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('APK Catatan - Integrasi Data'),
      backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      actions: [IconButton(onPressed: loading ? null : muat, icon: const Icon(Icons.refresh))]),
    body: Column(children: [
      const Card(margin: EdgeInsets.all(12), child: Padding(padding: EdgeInsets.all(14),
        child: Text('Data catatan dan nama pemilik digabungkan dari dua endpoint menggunakan userId.'))),
      Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: Row(children: [
        const Expanded(child: Text('Daftar Catatan dan Pemilik')),
        Text('${data.length} data'),
      ])),
      Expanded(child: isi()),
    ]),
  );
}
