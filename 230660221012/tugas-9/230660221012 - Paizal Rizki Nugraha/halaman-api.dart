import 'package:flutter/material.dart';
import 'service-api.dart';

void main() => runApp(const AplikasiCatatanApi());

class AplikasiCatatanApi extends StatelessWidget {
  const AplikasiCatatanApi({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'APK Catatan REST API',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6750A4)), useMaterial3: true),
    home: const HalamanApi(),
  );
}

class HalamanApi extends StatefulWidget {
  const HalamanApi({super.key});
  @override
  State<HalamanApi> createState() => _HalamanApiState();
}

class _HalamanApiState extends State<HalamanApi> {
  final _service = CatatanApiService();
  final _formKey = GlobalKey<FormState>();
  final _judul = TextEditingController();
  final _isi = TextEditingController();
  List<CatatanApi> _data = [];
  bool _loading = true;
  bool _sending = false;
  String? _error;

  @override
  void initState() { super.initState(); _load(); }

  Future<void> _load() async {
    setState(() { _loading = true; _error = null; });
    try {
      final result = await _service.ambilDaftarCatatan();
      if (!mounted) return;
      setState(() { _data = result; _loading = false; });
    } catch (e) {
      if (!mounted) return;
      setState(() { _error = e.toString(); _loading = false; });
    }
  }

  Future<void> _send() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _sending = true);
    try {
      final result = await _service.tambahCatatan(judul: _judul.text.trim(), isi: _isi.text.trim());
      if (!mounted) return;
      setState(() { _data = [result, ..._data]; _sending = false; });
      _judul.clear(); _isi.clear();
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Catatan berhasil dikirim ke API.')));
    } catch (e) {
      if (!mounted) return;
      setState(() => _sending = false);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Gagal mengirim: $e')));
    }
  }

  @override
  void dispose() { _judul.dispose(); _isi.dispose(); _service.dispose(); super.dispose(); }

  Widget _loadingView() => const Center(child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [CircularProgressIndicator(), SizedBox(height: 14), Text('Sedang mengambil data dari server...')],
  ));

  Widget _errorView() => Center(child: Padding(
    padding: const EdgeInsets.all(24),
    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      const Icon(Icons.cloud_off_outlined, size: 60, color: Colors.redAccent),
      const SizedBox(height: 12),
      const Text('Data gagal dimuat', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      Text(_error ?? 'Terjadi kesalahan.', textAlign: TextAlign.center),
      const SizedBox(height: 16),
      FilledButton.icon(onPressed: _load, icon: const Icon(Icons.refresh), label: const Text('Coba Lagi')),
    ]),
  ));

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('APK Catatan - REST API'),
      backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      actions: [IconButton(onPressed: _loading ? null : _load, icon: const Icon(Icons.refresh))],
    ),
    body: Column(children: [
      Card(
        margin: const EdgeInsets.fromLTRB(12, 12, 12, 8),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(key: _formKey, child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text('Tambah Catatan melalui API', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            TextFormField(
              controller: _judul, enabled: !_sending,
              decoration: const InputDecoration(labelText: 'Judul catatan', border: OutlineInputBorder()),
              validator: (v) => v == null || v.trim().isEmpty ? 'Judul wajib diisi.' : null,
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _isi, enabled: !_sending, maxLines: 2,
              decoration: const InputDecoration(labelText: 'Isi catatan', border: OutlineInputBorder()),
              validator: (v) => v == null || v.trim().isEmpty ? 'Isi catatan wajib diisi.' : null,
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: _sending ? null : _send,
              icon: _sending ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)) : const Icon(Icons.send),
              label: Text(_sending ? 'Mengirim...' : 'Kirim Catatan'),
            ),
          ])),
        ),
      ),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(children: [
          Expanded(child: Text('Daftar Catatan dari Server', style: Theme.of(context).textTheme.titleMedium)),
          Text('${_data.length} data'),
        ]),
      ),
      Expanded(child: _loading ? _loadingView() : _error != null ? _errorView() :
        _data.isEmpty ? const Center(child: Text('Belum ada data dari server.')) :
        RefreshIndicator(onRefresh: _load, child: ListView.builder(
          padding: const EdgeInsets.all(12), itemCount: _data.length,
          itemBuilder: (context, index) {
            final item = _data[index];
            return Card(child: ListTile(
              leading: CircleAvatar(child: Text('${item.id}')),
              title: Text(item.judul, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(item.isi),
            ));
          },
        )),
      ),
    ]),
  );
}
