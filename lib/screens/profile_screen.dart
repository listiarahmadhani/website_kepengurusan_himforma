
import 'package:flutter/material.dart';

const Color navy = Color(0xFF102B50);
const Color blue = Color(0xFF24558A);
const Color lightBlue = Color(0xFFEAF1F8);
const Color background = Color(0xFFF5F7FB);

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        title: const Text(
          'Profil HIMFORMA',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: navy,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // HEADER PROFIL
          Container(
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [navy, blue],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(22),
            ),
            child: const Column(
              children: [
                CircleAvatar(
                  radius: 42,
                  backgroundColor: Colors.white,
                  child: Text(
                    'H',
                    style: TextStyle(
                      fontSize: 45,
                      fontWeight: FontWeight.bold,
                      color: navy,
                    ),
                  ),
                ),
                SizedBox(height: 15),
                Text(
                  'HIMFORMA UPGRIS',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
                SizedBox(height: 7),
                Text(
                  'Himpunan Mahasiswa Program Studi Informatika',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                    height: 1.5,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Universitas PGRI Semarang',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),

          const Text(
            'Tentang Organisasi',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: navy,
            ),
          ),
          const SizedBox(height: 12),

          const ProfileInfoCard(
            icon: Icons.account_balance_outlined,
            title: 'Tentang HIMFORMA',
            content:
                'HIMFORMA merupakan Himpunan Mahasiswa Program Studi '
                'Informatika Universitas PGRI Semarang. Organisasi ini '
                'menjadi wadah bagi mahasiswa untuk mengembangkan '
                'kemampuan, kreativitas, komunikasi, dan pengalaman '
                'berorganisasi.',
          ),

          const ProfileInfoCard(
            icon: Icons.history,
            title: 'Sejarah Organisasi',
            content:
                'Bagian ini berisi sejarah berdirinya HIMFORMA, '
                'perkembangan organisasi, serta perjalanan kepengurusan '
                'dari periode ke periode. Lengkapi dengan sejarah resmi '
                'HIMFORMA agar informasi yang ditampilkan akurat.',
          ),

          const SizedBox(height: 20),

          const Text(
            'Arah Organisasi',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: navy,
            ),
          ),
          const SizedBox(height: 12),

          const ProfileInfoCard(
            icon: Icons.visibility_outlined,
            title: 'Visi',
            content:
                'Masukkan visi resmi HIMFORMA sesuai dengan hasil '
                'kesepakatan organisasi dan kepengurusan yang berlaku.',
          ),

          const ProfileInfoCard(
            icon: Icons.flag_outlined,
            title: 'Misi',
            content:
                'Masukkan misi resmi HIMFORMA yang menjadi pedoman '
                'dalam menjalankan kegiatan dan program kerja organisasi.',
          ),

          const SizedBox(height: 20),

          const Text(
            'Identitas Organisasi',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: navy,
            ),
          ),
          const SizedBox(height: 12),

          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(17),
            ),
            child: const Column(
              children: [
                IdentityItem(
                  icon: Icons.school_outlined,
                  label: 'Perguruan Tinggi',
                  value: 'Universitas PGRI Semarang',
                ),
                Divider(height: 25),
                IdentityItem(
                  icon: Icons.business_outlined,
                  label: 'Fakultas',
                  value: 'Fakultas Teknik dan Informatika',
                ),
                Divider(height: 25),
                IdentityItem(
                  icon: Icons.computer_outlined,
                  label: 'Program Studi',
                  value: 'Informatika',
                ),
                Divider(height: 25),
                IdentityItem(
                  icon: Icons.groups_outlined,
                  label: 'Nama Organisasi',
                  value: 'HIMFORMA',
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // KONTAK
          const Text(
            'Kontak Organisasi',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: navy,
            ),
          ),
          const SizedBox(height: 12),

          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: lightBlue,
              borderRadius: BorderRadius.circular(17),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.email_outlined, color: navy),
                    SizedBox(width: 10),
                    Text(
                      'Email Organisasi',
                      style: TextStyle(
                        color: navy,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Text(
                  'himainformatika@upgris.ac.id',
                  style: TextStyle(
                    color: blue,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),

          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: navy,
              borderRadius: BorderRadius.circular(17),
            ),
            child: const Column(
              children: [
                Text(
                  'HIMFORMA UPGRIS',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Bersama, Berkarya, dan Berkembang.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),
                SizedBox(height: 10),
                Text(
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
    );
  }
}

// KARTU INFORMASI PROFIL
class ProfileInfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String content;

  const ProfileInfoCard({
    super.key,
    required this.icon,
    required this.title,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ExpansionTile(
        leading: Container(
          width: 42,
          height: 42,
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
            fontSize: 14,
          ),
        ),
        iconColor: blue,
        collapsedIconColor: blue,
        childrenPadding: const EdgeInsets.fromLTRB(18, 0, 18, 18),
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              content,
              style: const TextStyle(
                color: Colors.black87,
                fontSize: 12,
                height: 1.7,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// IDENTITAS ORGANISASI
class IdentityItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const IdentityItem({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: blue, size: 22),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 11,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  color: navy,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
