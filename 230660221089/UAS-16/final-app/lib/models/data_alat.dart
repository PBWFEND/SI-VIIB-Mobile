import 'status_pengajuan.dart';

class DataAlat {
  const DataAlat({
    required this.id,
    required this.namaAlat,
    required this.kategori,
    required this.spesifikasi,
    required this.status,
  });

  final int id;
  final String namaAlat;
  final String kategori;
  final String spesifikasi;
  final StatusAlat status;

  static const List<DataAlat> katalogBawaan = [
    DataAlat(
      id: 1,
      namaAlat: 'Laptop Dell XPS 13',
      kategori: 'Komputer & Laptop',
      spesifikasi: 'Intel Core i7, RAM 16 GB, SSD 512 GB, layar 13.4 inci.',
      status: StatusAlat.tersedia,
    ),
    DataAlat(
      id: 2,
      namaAlat: 'Proyektor Epson EB-X400',
      kategori: 'Multimedia',
      spesifikasi: '3300 Lumens, XGA, port HDMI & VGA untuk presentasi kelas.',
      status: StatusAlat.dipinjam,
    ),
    DataAlat(
      id: 3,
      namaAlat: 'Cable Tester RJ45',
      kategori: 'Jaringan Komputer',
      spesifikasi: 'Penguji konektivitas kabel UTP Cat5e/Cat6 port RJ45 & RJ11.',
      status: StatusAlat.tersedia,
    ),
    DataAlat(
      id: 4,
      namaAlat: 'Arduino Uno Starter Kit',
      kategori: 'IoT & Hardware',
      spesifikasi: 'Board Arduino Uno R3, breadboard, jumper, dan paket sensor dasar.',
      status: StatusAlat.perbaikan,
    ),
    DataAlat(
      id: 5,
      namaAlat: 'Router MikroTik RB750Gr3',
      kategori: 'Jaringan Komputer',
      spesifikasi: '5 port Gigabit Ethernet, dukungan VLAN & simulasi routing lab.',
      status: StatusAlat.tersedia,
    ),
    DataAlat(
      id: 6,
      namaAlat: 'Switch Cisco Catalyst 2960',
      kategori: 'Jaringan Komputer',
      spesifikasi: '24 port Fast Ethernet manageable untuk praktikum topologi LAN.',
      status: StatusAlat.tersedia,
    ),
  ];
}