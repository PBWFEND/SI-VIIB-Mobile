
import 'package:flutter_test/flutter_test.dart';
import 'package:faskampus/data_pengajuan.dart';

void main() {
  group('Pengujian Model DataPengajuan', () {
    test('DataPengajuan berhasil dibuat dari JSON', () {
      final json = {
        'id': 1,
        'namaFasilitas': 'Aula Kampus',
        'tanggal': '10/12/2026',
        'jamMulai': '08:00',
        'jamSelesai': '10:00',
        'tujuan': 'Seminar mahasiswa',
        'status': 'Menunggu',
      };

      final pengajuan = DataPengajuan.fromJson(json);

      expect(pengajuan.id, '1');
      expect(pengajuan.namaFasilitas, 'Aula Kampus');
      expect(pengajuan.tanggal, '10/12/2026');
      expect(pengajuan.jamMulai, '08:00');
      expect(pengajuan.jamSelesai, '10:00');
      expect(pengajuan.tujuan, 'Seminar mahasiswa');
      expect(pengajuan.status, 'Menunggu');
    });

    test('DataPengajuan menggunakan nilai default jika JSON kosong', () {
      final pengajuan = DataPengajuan.fromJson({});

      expect(pengajuan.id, '');
      expect(pengajuan.namaFasilitas, 'Fasilitas tidak diketahui');
      expect(pengajuan.tanggal, '-');
      expect(pengajuan.jamMulai, '-');
      expect(pengajuan.jamSelesai, '-');
      expect(pengajuan.tujuan, '-');
      expect(pengajuan.status, 'Menunggu');
    });

    test('DataPengajuan berhasil diubah menjadi JSON', () {
      const pengajuan = DataPengajuan(
        id: '1',
        namaFasilitas: 'Aula Kampus',
        tanggal: '10/12/2026',
        jamMulai: '08:00',
        jamSelesai: '10:00',
        tujuan: 'Seminar mahasiswa',
        status: 'Menunggu',
      );

      final json = pengajuan.toJson();

      expect(json['namaFasilitas'], 'Aula Kampus');
      expect(json['tanggal'], '10/12/2026');
      expect(json['jamMulai'], '08:00');
      expect(json['jamSelesai'], '10:00');
      expect(json['tujuan'], 'Seminar mahasiswa');
      expect(json['status'], 'Menunggu');
      expect(json['title'], 'Aula Kampus');
      expect(json['body'], 'Seminar mahasiswa');
      expect(json['userId'], 1);
    });

    test('toString menampilkan informasi pengajuan', () {
      const pengajuan = DataPengajuan(
        id: '1',
        namaFasilitas: 'Aula Kampus',
        tanggal: '10/12/2026',
        jamMulai: '08:00',
        jamSelesai: '10:00',
        tujuan: 'Seminar mahasiswa',
        status: 'Menunggu',
      );

      expect(
        pengajuan.toString(),
        'Aula Kampus - 10/12/2026 - Menunggu',
      );
    });
  });
}