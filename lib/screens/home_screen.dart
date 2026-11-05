
import 'package:flutter/material.dart';

import 'informasi_screen.dart';
import 'profile_screen.dart';
import 'pengurus_screen.dart';
import 'program_screen.dart';

const Color navy = Color(0xFF102B50);
const Color blue = Color(0xFF24558A);
const Color lightBlue = Color(0xFFEAF1F8);
const Color background = Color(0xFFF5F7FB);

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void bukaHalaman(BuildContext context, Widget halaman) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => halaman),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 30),
          children: [

            // HEADER LOGO HIMFORMA DAN KABINET
            Row(
              children: [
                Image.asset(
                  'assets/images/logo/logo_himforma.png',
                  width: 43,
                  height: 43,
                  fit: BoxFit.contain,
                ),
                const SizedBox(width: 7),
                Image.asset(
                  'assets/images/logo/logo_kabinet.png',
                  width: 43,
                  height: 43,
                  fit: BoxFit.contain,
                ),
                const SizedBox(width: 10),

                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'HIMFORMA',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: navy,
                        ),
                      ),
                      Text(
                        'Universitas PGRI Semarang',
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),

                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: IconButton(
                    onPressed: () => bukaHalaman(
                      context,
                      const InformasiScreen(),
                    ),
                    icon: const Icon(
                      Icons.notifications_none,
                      color: navy,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            // SAPAAN
            const Text(
              'Halo, Mahasiswa! 👋',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: navy,
              ),
            ),

            const SizedBox(height: 5),

            const Text(
              'Selamat datang di pusat informasi HIMFORMA.',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 15),

            // FOTO BERSAMA HIMFORMA
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Image.asset(
                'assets/images/home/foto_bersama.png',
                width: double.infinity,
                height: 180,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 180,
                    color: lightBlue,
                    child: const Center(
                      child: Text(
                        'Foto bersama belum ditemukan',
                        style: TextStyle(color: navy),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 22),

            // BANNER
            Container(
              padding: const EdgeInsets.all(23),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF102B50),
                    Color(0xFF24558A),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(23),
                boxShadow: [
                  BoxShadow(
                    color: navy.withOpacity(0.18),
                    blurRadius: 15,
                    offset: const Offset(0, 7),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'INFORMATIKA UPGRIS',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        letterSpacing: 1.5,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 17),

                  const Text(
                    'HIMFORMA APP',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 27,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 9),

                  const Text(
                    'Mengenal organisasi, menjalin kebersamaan, '
                    'dan mengembangkan potensi mahasiswa Informatika.',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                      height: 1.6,
                    ),
                  ),

                  const SizedBox(height: 20),

                  ElevatedButton(
                    onPressed: () => bukaHalaman(
                      context,
                      const ProfileScreen(),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: navy,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Kenali HIMFORMA',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(width: 8),
                        Icon(Icons.arrow_forward, size: 17),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 27),

            // RINGKASAN HIMFORMA
            const Text(
              'Ringkasan HIMFORMA',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: navy,
              ),
            ),

            const SizedBox(height: 13),

            Row(
              children: [
                Expanded(
                  child: SummaryCard(
                    icon: Icons.groups_outlined,
                    angka: '7',
                    judul: 'Bidang',
                    onTap: () => bukaHalaman(
                      context,
                      const PengurusScreen(),
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: SummaryCard(
                    icon: Icons.article_outlined,
                    angka: '2',
                    judul: 'Informasi',
                    onTap: () => bukaHalaman(
                      context,
                      const InformasiScreen(),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 27),

            // MENU UTAMA
            const Text(
              'Menu Utama',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: navy,
              ),
            ),

            const SizedBox(height: 5),

            const Text(
              'Jelajahi berbagai informasi organisasi',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 15),

            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 13,
              mainAxisSpacing: 13,
              childAspectRatio: 1.3,
              children: [
                HomeMenuCard(
                  title: 'Profil HIMFORMA',
                  subtitle: 'Tentang organisasi',
                  icon: Icons.account_balance_outlined,
                  onTap: () => bukaHalaman(
                    context,
                    const ProfileScreen(),
                  ),
                ),

                HomeMenuCard(
                  title: 'Struktur Pengurus',
                  subtitle: 'Kenali pengurus',
                  icon: Icons.groups_outlined,
                  onTap: () => bukaHalaman(
                    context,
                    const PengurusScreen(),
                  ),
                ),

                HomeMenuCard(
                  title: 'Program Kerja',
                  subtitle: 'Proker dan agenda',
                  icon: Icons.event_note_outlined,
                  onTap: () => bukaHalaman(
                    context,
                    const ProgramScreen(),
                  ),
                ),

                HomeMenuCard(
                  title: 'Informasi',
                  subtitle: 'Berita dan pengumuman',
                  icon: Icons.campaign_outlined,
                  onTap: () => bukaHalaman(
                    context,
                    const InformasiScreen(),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 27),

            // AKSES CEPAT
            const Text(
              'Akses Cepat',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: navy,
              ),
            ),

            const SizedBox(height: 13),

            QuickAccessCard(
              icon: Icons.people_alt_outlined,
              title: 'Lihat Struktur Pengurus',
              subtitle: 'Kenali pengurus dan anggota setiap bidang',
              onTap: () => bukaHalaman(
                context,
                const PengurusScreen(),
              ),
            ),

            QuickAccessCard(
              icon: Icons.calendar_month_outlined,
              title: 'Jelajahi Program Kerja',
              subtitle: 'Lihat kegiatan dan agenda organisasi',
              onTap: () => bukaHalaman(
                context,
                const ProgramScreen(),
              ),
            ),

            const SizedBox(height: 20),

            // INFORMASI TERBARU
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Informasi Terbaru',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: navy,
                  ),
                ),

                TextButton(
                  onPressed: () => bukaHalaman(
                    context,
                    const InformasiScreen(),
                  ),
                  child: const Text(
                    'Lihat Semua',
                    style: TextStyle(
                      color: blue,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 5),

            NewsCard(
              title: 'Rapat Kerja HIMFORMA',
              subtitle: 'Penyusunan program kerja organisasi.',
              date: '15 Februari 2026',
              icon: Icons.groups,
              onTap: () => bukaHalaman(
                context,
                const InformasiScreen(),
              ),
            ),

            NewsCard(
              title: 'Pelatihan Administrasi',
              subtitle: 'Meningkatkan kemampuan administrasi.',
              date: '18 Maret 2026',
              icon: Icons.menu_book,
              onTap: () => bukaHalaman(
                context,
                const InformasiScreen(),
              ),
            ),

            const SizedBox(height: 20),

            // FOOTER
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: navy,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  Image.asset(
                    'assets/images/logo/logo_himforma.png',
                    width: 55,
                    height: 55,
                    fit: BoxFit.contain,
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    'HIMFORMA UPGRIS',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),

                  const SizedBox(height: 6),

                  const Text(
                    'Himpunan Mahasiswa Program Studi Informatika',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 11,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    '© 2026 HIMFORMA',
                    style: TextStyle(
                      color: Colors.white54,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// KARTU RINGKASAN
class SummaryCard extends StatelessWidget {
  final IconData icon;
  final String angka;
  final String judul;
  final VoidCallback onTap;

  const SummaryCard({
    super.key,
    required this.icon,
    required this.angka,
    required this.judul,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(17),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(17),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: lightBlue,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: blue),
              ),

              const SizedBox(width: 11),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      angka,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: navy,
                      ),
                    ),

                    Text(
                      judul,
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),

              const Icon(
                Icons.arrow_forward_ios,
                size: 13,
                color: blue,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// KARTU MENU
class HomeMenuCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  const HomeMenuCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 43,
                height: 43,
                decoration: BoxDecoration(
                  color: lightBlue,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(icon, color: blue, size: 25),
              ),

              const SizedBox(height: 12),

              Text(
                title,
                style: const TextStyle(
                  color: navy,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                subtitle,
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 10,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// KARTU AKSES CEPAT
class QuickAccessCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const QuickAccessCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 5,
        ),
        leading: Container(
          width: 45,
          height: 45,
          decoration: BoxDecoration(
            color: lightBlue,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: navy),
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: navy,
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 10,
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 15,
          color: blue,
        ),
      ),
    );
  }
}

// KARTU INFORMASI TERBARU
class NewsCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String date;
  final IconData icon;
  final VoidCallback onTap;

  const NewsCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.date,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 12),
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(15),
        child: ListTile(
          contentPadding: const EdgeInsets.all(12),
          leading: Container(
            width: 45,
            height: 45,
            decoration: BoxDecoration(
              color: lightBlue,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: navy),
          ),
          title: Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: navy,
              fontSize: 13,
            ),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 4),

              Text(
                subtitle,
                style: const TextStyle(fontSize: 11),
              ),

              const SizedBox(height: 5),

              Text(
                date,
                style: const TextStyle(
                  color: blue,
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          trailing: const Icon(
            Icons.arrow_forward_ios,
            size: 14,
            color: blue,
          ),
        ),
      ),
    );
  }
}
