
import 'package:flutter/material.dart';

import 'item.dart';
import 'database_helper.dart';
import 'crud.dart';
import 'laporan.dart';
import 'riwayat.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  List<Item> items = [];
  bool isLoading = true;

  final Color navy = const Color(0xFF102B50);
  final Color blue = const Color(0xFF24558A);
  final Color background = const Color(0xFFF4F7FB);

  @override
  void initState() {
    super.initState();
    loadDashboard();
  }

  Future<void> loadDashboard() async {
    final data = await DatabaseHelper.instance.readAll();

    if (!mounted) return;

    setState(() {
      items = data;
      isLoading = false;
    });
  }

  int get totalUnit =>
      items.fold(0, (total, item) => total + item.jumlah);

  int get kondisiBaik =>
      items.where((item) => item.kondisi == 'B').length;

  int get kondisiKurangBaik =>
      items.where((item) => item.kondisi == 'KB').length;

  int get belumDitentukan =>
      items.where((item) => item.kondisi == null).length;

  String kondisiText(String? kondisi) {
    if (kondisi == 'B') return 'Baik';
    if (kondisi == 'KB') return 'Kurang Baik';
    return 'Belum Ditentukan';
  }

  Future<void> bukaInventaris() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CRUD()),
    );

    loadDashboard();
  }

  void bukaLaporan() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const Laporan()),
    );
  }

  Future<void> bukaRiwayat() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const Riwayat()),
    );
  }

  void tampilkanDaftar(String judul, List<Item> daftar) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(judul),
          content: SizedBox(
            width: 400,
            height: 350,
            child: daftar.isEmpty
                ? const Center(child: Text('Tidak ada data barang.'))
                : ListView.builder(
                    itemCount: daftar.length,
                    itemBuilder: (context, index) {
                      final item = daftar[index];

                      return ListTile(
                        leading: CircleAvatar(
                          backgroundColor: const Color(0xFFE8EFF8),
                          child: Icon(
                            Icons.inventory_2_outlined,
                            color: navy,
                          ),
                        ),
                        title: Text(
                          item.jenisBarang,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        subtitle: Text(
                          '${item.nomorInventaris} • Jumlah: ${item.jumlah}',
                        ),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () {
                          Navigator.pop(context);
                          tampilkanDetail(item);
                        },
                      );
                    },
                  ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Tutup'),
            ),
          ],
        );
      },
    );
  }

  void tampilkanDetail(Item item) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(item.jenisBarang),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              detailText('Nomor Inventaris', item.nomorInventaris),
              detailText('Asal Barang', item.asalBarang),
              detailText('Merek', item.merek),
              detailText('Jumlah', '${item.jumlah}'),
              detailText('Bahan', item.bahan),
              detailText('Tahun Perolehan', '${item.tahunPerolehan}'),
              detailText('Kondisi', kondisiText(item.kondisi)),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Tutup'),
            ),
          ],
        );
      },
    );
  }

  Widget detailText(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 125,
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 12,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: navy,
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Inventaris HIMFORMA',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: loadDashboard,
            icon: const Icon(Icons.refresh),
            tooltip: 'Muat ulang',
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: loadDashboard,
              child: ListView(
                padding: const EdgeInsets.all(18),
                children: [
                  // HEADER
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [navy, blue],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.inventory_2_outlined,
                          color: Colors.white,
                          size: 38,
                        ),
                        const SizedBox(height: 15),
                        const Text(
                          'Sistem Informasi Inventaris HIMFORMA',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Pengelolaan data barang inventaris Himpunan Mahasiswa Program Studi Informatika.',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 13,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 18),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 13,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            'Dashboard Inventaris',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    'Ringkasan Inventaris',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'Klik kartu untuk melihat data barang.',
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                  const SizedBox(height: 15),

                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.45,
                    children: [
                      summaryCard(
                        'Total Jenis Barang',
                        '${items.length}',
                        Icons.inventory_2_outlined,
                        Colors.blue,
                        () => tampilkanDaftar('Semua Jenis Barang', items),
                      ),
                      summaryCard(
                        'Total Unit Barang',
                        '$totalUnit',
                        Icons.widgets_outlined,
                        Colors.deepPurple,
                        () => tampilkanDaftar('Daftar Barang', items),
                      ),
                      summaryCard(
                        'Kondisi Baik',
                        '$kondisiBaik',
                        Icons.check_circle_outline,
                        Colors.green,
                        () => tampilkanDaftar(
                          'Barang Kondisi Baik',
                          items.where((item) => item.kondisi == 'B').toList(),
                        ),
                      ),
                      summaryCard(
                        'Kurang Baik',
                        '$kondisiKurangBaik',
                        Icons.warning_amber_outlined,
                        Colors.orange,
                        () => tampilkanDaftar(
                          'Barang Kondisi Kurang Baik',
                          items.where((item) => item.kondisi == 'KB').toList(),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    'Informasi Kondisi Barang',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 14),

                  conditionRow(
                    'Baik',
                    kondisiBaik,
                    Colors.green,
                    Icons.check_circle,
                  ),
                  conditionRow(
                    'Kurang Baik',
                    kondisiKurangBaik,
                    Colors.orange,
                    Icons.warning_amber,
                  ),
                  conditionRow(
                    'Belum Ditentukan',
                    belumDitentukan,
                    Colors.grey,
                    Icons.help_outline,
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    'Menu Utama',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 14),

                  menuButton(
                    'Data Inventaris',
                    'Tambah, edit, cari, dan hapus barang',
                    Icons.inventory,
                    navy,
                    bukaInventaris,
                  ),
                  const SizedBox(height: 12),

                  menuButton(
                    'Laporan Inventaris',
                    'Lihat ringkasan dan tabel seluruh barang',
                    Icons.assessment_outlined,
                    blue,
                    bukaLaporan,
                  ),
                  const SizedBox(height: 12),

                  menuButton(
                    'Riwayat Aktivitas',
                    'Lihat catatan tambah, edit, dan hapus barang',
                    Icons.history,
                    Colors.deepPurple,
                    bukaRiwayat,
                  ),

                  const SizedBox(height: 25),

                  Center(
                    child: Column(
                      children: [
                        Icon(
                          Icons.account_balance_outlined,
                          color: navy.withValues(alpha: 0.6),
                          size: 28,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'HIMFORMA - UPGRIS',
                          style: TextStyle(
                            color: navy,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Sistem Informasi Inventaris Organisasi',
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
    );
  }

  Widget summaryCard(
    String title,
    String value,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: Colors.grey.withValues(alpha: 0.12),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 28),
              const Spacer(),
              Text(
                value,
                style: TextStyle(
                  color: navy,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget conditionRow(
    String title,
    int total,
    Color color,
    IconData icon,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
      ),
      child: Row(
        children: [
          Icon(icon, color: color),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          Text(
            '$total barang',
            style: TextStyle(
              color: navy,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget menuButton(
    String title,
    String subtitle,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(15),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(15),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(13),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 27),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: navy,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios,
                size: 15,
                color: Colors.grey,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
