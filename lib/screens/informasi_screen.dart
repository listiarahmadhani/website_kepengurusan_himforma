import 'package:flutter/material.dart';

const Color navy = Color(0xFF102B50);
const Color blue = Color(0xFF24558A);
const Color lightBlue = Color(0xFFEAF1F8);

class InformasiScreen extends StatelessWidget {
  const InformasiScreen({super.key});

  final List<Map<String, dynamic>> informasi = const [
    {
      'judul': 'Rapat Kerja HIMFORMA',
      'tanggal': '15 Februari 2026',
      'kategori': 'Kegiatan Organisasi',
      'deskripsi':
          'Kegiatan rapat kerja dan upgrading dilaksanakan untuk membahas serta menyusun program kerja HIMFORMA.',
      'icon': Icons.groups,
    },
    {
      'judul': 'Pelatihan Administrasi',
      'tanggal': '18 Maret 2026',
      'kategori': 'Pelatihan',
      'deskripsi':
          'Kegiatan pelatihan administrasi bertujuan meningkatkan pemahaman pengurus mengenai pengelolaan administrasi organisasi.',
      'icon': Icons.menu_book,
    },
    {
      'judul': 'Informasi Program Kerja',
      'tanggal': 'Periode 2025/2026',
      'kategori': 'Pengumuman',
      'deskripsi':
          'Mahasiswa dapat melihat daftar program kerja dan agenda setiap bidang melalui menu Program Kerja.',
      'icon': Icons.event_note,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FC),
      appBar: AppBar(
        title: const Text(
          'Informasi HIMFORMA',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: navy,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: navy,
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.campaign, color: Colors.white, size: 35),
                SizedBox(height: 12),
                Text(
                  'Informasi dan Pengumuman',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Temukan informasi kegiatan dan agenda HIMFORMA di sini.',
                  style: TextStyle(
                    color: Colors.white70,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 25),
          const Text(
            'Daftar Informasi',
            style: TextStyle(
              color: navy,
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),
          ...informasi.map((item) {
            return Card(
              color: Colors.white,
              margin: const EdgeInsets.only(bottom: 13),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.all(13),
                leading: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: lightBlue,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(item['icon'], color: navy),
                ),
                title: Text(
                  item['judul'],
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: navy,
                  ),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 5),
                  child: Text(
                    '${item['kategori']} • ${item['tanggal']}',
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
                trailing: const Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: blue,
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailInformasiScreen(
                        judul: item['judul'],
                        tanggal: item['tanggal'],
                        kategori: item['kategori'],
                        deskripsi: item['deskripsi'],
                        icon: item['icon'],
                      ),
                    ),
                  );
                },
              ),
            );
          }),
        ],
      ),
    );
  }
}

class DetailInformasiScreen extends StatelessWidget {
  final String judul;
  final String tanggal;
  final String kategori;
  final String deskripsi;
  final IconData icon;

  const DetailInformasiScreen({
    super.key,
    required this.judul,
    required this.tanggal,
    required this.kategori,
    required this.deskripsi,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FC),
      appBar: AppBar(
        title: const Text('Detail Informasi'),
        backgroundColor: navy,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Card(
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: blue, size: 45),
                const SizedBox(height: 20),
                Text(
                  kategori,
                  style: const TextStyle(
                    color: blue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  judul,
                  style: const TextStyle(
                    color: navy,
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  tanggal,
                  style: const TextStyle(color: Colors.grey),
                ),
                const Divider(height: 30),
                const Text(
                  'Keterangan',
                  style: TextStyle(
                    color: navy,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  deskripsi,
                  style: const TextStyle(
                    fontSize: 14,
                    height: 1.7,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}