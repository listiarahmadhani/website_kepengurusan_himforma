
import 'package:flutter/material.dart';

class BidangDetailScreen extends StatelessWidget {
  final String namaBidang;
  final String kepalaBidang;
  final List<String> anggota;

  const BidangDetailScreen({
    super.key,
    required this.namaBidang,
    required this.kepalaBidang,
    required this.anggota,
  });

  @override
  Widget build(BuildContext context) {
    const navy = Color(0xFF102B50);

    return Scaffold(
      appBar: AppBar(
        title: Text('Bidang $namaBidang'),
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
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                const Icon(
                  Icons.groups,
                  color: Colors.white,
                  size: 45,
                ),
                const SizedBox(height: 10),
                Text(
                  'Bidang $namaBidang',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  'HIMFORMA UPGRIS',
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Kepala Bidang',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          anggotaCard(kepalaBidang, 'Kepala Bidang'),
          const SizedBox(height: 24),
          const Text(
            'Anggota Bidang',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          ...anggota.map(
            (nama) => anggotaCard(nama, 'Anggota'),
          ),
        ],
      ),
    );
  }

  Widget anggotaCard(String nama, String jabatan) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: const CircleAvatar(
          backgroundColor: Color(0xFFEAF1FA),
          child: Icon(Icons.person, color: Color(0xFF102B50)),
        ),
        title: Text(nama),
        subtitle: Text(jabatan),
      ),
    );
  }
}
