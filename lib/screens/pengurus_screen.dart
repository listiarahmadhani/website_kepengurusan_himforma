import 'package:flutter/material.dart';

const Color navy = Color(0xFF102B50);
const Color blue = Color(0xFF24558A);
const Color lightBlue = Color(0xFFEAF1F8);
const Color bg = Color(0xFFF5F7FB);

const String pengurusPath = 'assets/images/pengurus/';
const String bidangPath = 'assets/images/bidang/';

String foto(String nama) => '$pengurusPath$nama.png';

class PengurusScreen extends StatelessWidget {
  const PengurusScreen({super.key});

  static final List<Map<String, String>> pengurusHarian = [
    {
      'nama': 'Mohammad Hadi Sofa',
      'jabatan': 'Ketua',
      'npm': '24670136',
      'bidang': 'Pengurus Harian',
      'foto': foto('ketua_umum'),
    },
    {
      'nama': 'Sayna Kurnia Putri',
      'jabatan': 'Wakil',
      'npm': '24670083',
      'bidang': 'Pengurus Harian',
      'foto': foto('wakil_ketua_umum'),
    },
    {
      'nama': 'Elida Mei Praswiti',
      'jabatan': 'Sekretaris Umum 1',
      'npm': '24670047',
      'bidang': 'Pengurus Harian',
      'foto': foto('sekertaris_umum1'),
    },
    {
      'nama': 'Listia Rahmadhani',
      'jabatan': 'Sekretaris Umum 2',
      'npm': '25670095',
      'bidang': 'Pengurus Harian',
      'foto': foto('sekertaris_umum2'),
    },
    {
      'nama': 'Tino Widiansyah',
      'jabatan': 'Bendahara Umum 1',
      'npm': '24670132',
      'bidang': 'Pengurus Harian',
      'foto': foto('bendahara umum1'),
    },
    {
      'nama': "Sheril Zalfa'ul Latif",
      'jabatan': 'Bendahara Umum 2',
      'npm': '25670018',
      'bidang': 'Pengurus Harian',
      'foto': foto('bendahara umum2'),
    },
  ];

  static final List<Map<String, dynamic>> daftarBidang = [
    {
      'nama': 'Kesejahteraan dan Sosial',
      'singkatan': 'Kesos',
      'logo': '${bidangPath}logo kesos.png',
      'anggota': [
        {
          'nama': "Nabilla Annanta Syafi'ie",
          'jabatan': 'Ketua Bidang',
          'npm': '24670127',
          'foto': foto('ketua_bidangkesos'),
        },
        {
          'nama': 'Fitriatida Hilal Majid',
          'jabatan': 'Staf',
          'npm': '25670033',
          'foto': foto('Sekretaris_bidangkesos'),
        },
        {
          'nama': 'Ahmad Athoillah Almadany',
          'jabatan': 'Staf',
          'npm': '24670012',
          'foto': foto('staf_bidangkesos1'),
        },
        {
          'nama': 'Arezha Zaki Nugraha',
          'jabatan': 'Staf',
          'npm': '25670045',
          'foto': foto('staf_bidangkesos2'),
        },
      ],
    },
    {
      'nama': 'Sumber Daya Manusia',
      'singkatan': 'SDM',
      'logo': '${bidangPath}logo sdm.png',
      'anggota': [
        {
          'nama': 'Nevri Amelia Putri',
          'jabatan': 'Ketua Bidang',
          'npm': '24670061',
          'foto': foto('ketua_bidangsdm'),
        },
        {
          'nama': 'Muhamad Rizqi Maulana',
          'jabatan': 'Staf',
          'npm': '25670055',
          'foto': foto('sekertaris_bidangsdm'),
        },
        {
          'nama': 'Syuhada Ulinnuha',
          'jabatan': 'Staf',
          'npm': '23670076',
          'foto': foto('staf_bidangsdm1'),
        },
      ],
    },
    {
      'nama': 'Komunikasi dan Informasi',
      'singkatan': 'Kominfo',
      'logo': '${bidangPath}logo kominfo.png',
      'anggota': [
        {
          'nama': 'Mifgha Hanif Syahputra',
          'jabatan': 'Ketua Bidang',
          'npm': '24670078',
          'foto': foto('ketua_bidangkominfo'),
        },
        {
          'nama': 'Firman Andika Putra',
          'jabatan': 'Sekretaris Bidang',
          'npm': '25670050',
          'foto': foto('sekertaris_bidangkominfo'),
        },
      ],
    },
    {
      'nama': 'Penalaran dan Kreativitas',
      'singkatan': 'Kreatif',
      'logo': '${bidangPath}logo kreatif.png',
      'anggota': [
        {
          'nama': 'Luriyanti Novika Purnama Sari',
          'jabatan': 'Ketua Bidang',
          'npm': '24670055',
          'foto': foto('ketua_bidangkreatif'),
        },
        {
          'nama': 'Rafika Arta Meivia',
          'jabatan': 'Staf',
          'npm': '25670111',
          'foto': foto('sekertaris_bidangkreatif'),
        },
        {
          'nama': 'Heru Pamungkas Prasetyo',
          'jabatan': 'Staf',
          'npm': '24670131',
          'foto': foto('staf_bidangkreatif1'),
        },
      ],
    },
    {
      'nama': 'Minat dan Bakat',
      'singkatan': 'Bakmin',
      'logo': '${bidangPath}logo bakmin.png',
      'anggota': [
        {
          'nama': 'M. Abdurrahman Ar-Rafif',
          'jabatan': 'Ketua Bidang',
          'npm': '24670042',
          'foto': foto('ketua_bidangbakmin'),
        },
        {
          'nama': 'Muhibat Yazid',
          'jabatan': 'Staf',
          'npm': '25670041',
          'foto': foto('sekertaris_bidangbakmin'),
        },
        {
          'nama': 'Muhammad Alvin Alfarizi',
          'jabatan': 'Staf',
          'npm': '23670075',
          'foto': foto('staf_bidangbakmin1'),
        },
        {
          'nama': 'Sultan Muhammad Iman Al Fat H',
          'jabatan': 'Staf',
          'npm': '25670007',
          'foto': foto('staf_bidangbakmin2'),
        },
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: navy,
        foregroundColor: Colors.white,
        title: const Text(
          'Struktur Pengurus',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [navy, blue],
              ),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Row(
              children: [
                Image.asset(
                  '${bidangPath}logo_ph.png',
                  width: 65,
                  height: 65,
                  errorBuilder: (_, __, ___) => const Icon(
                    Icons.groups,
                    color: Colors.white,
                    size: 48,
                  ),
                ),
                const SizedBox(width: 15),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Struktur Organisasi HIMFORMA',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 7),
                      Text(
                        'Masa Bakti 2025–2026',
                        style: TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 25),
          const JudulBagian(
            judul: 'Pengurus Harian (PH)',
            keterangan: 'Klik pengurus untuk melihat detail.',
          ),
          const SizedBox(height: 12),
          ...pengurusHarian.map(
            (orang) => KartuOrang(
              orang: orang,
              onTap: () => bukaDetail(context, orang),
            ),
          ),
          const SizedBox(height: 22),
          const JudulBagian(
            judul: 'Bidang HIMFORMA',
            keterangan: 'Pilih bidang untuk melihat pengurus dan anggotanya.',
          ),
          const SizedBox(height: 12),
          ...daftarBidang.map(
            (bidang) => KartuBidang(
              bidang: bidang,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => HalamanAnggota(
                      namaBidang: bidang['nama'],
                      singkatan: bidang['singkatan'],
                      logo: bidang['logo'],
                      anggota: List<Map<String, String>>.from(
                        bidang['anggota'],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 20),
          const Center(
            child: Text(
              'HIMFORMA UPGRIS © 2026',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}

void bukaDetail(BuildContext context, Map<String, String> orang) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => DetailPengurus(
        nama: orang['nama']!,
        jabatan: orang['jabatan']!,
        npm: orang['npm']!,
        bidang: orang['bidang'] ?? 'HIMFORMA',
        foto: orang['foto'] ?? '',
      ),
    ),
  );
}

class JudulBagian extends StatelessWidget {
  final String judul;
  final String keterangan;

  const JudulBagian({
    super.key,
    required this.judul,
    required this.keterangan,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          judul,
          style: const TextStyle(
            color: navy,
            fontSize: 19,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          keterangan,
          style: const TextStyle(color: Colors.black54, fontSize: 12),
        ),
      ],
    );
  }
}

class FotoProfil extends StatelessWidget {
  final String path;
  final double ukuran;

  const FotoProfil({
    super.key,
    required this.path,
    this.ukuran = 55,
  });

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: SizedBox(
        width: ukuran,
        height: ukuran,
        child: Image.asset(
          path,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => Container(
            color: lightBlue,
            child: Icon(
              Icons.person,
              color: blue,
              size: ukuran * 0.6,
            ),
          ),
        ),
      ),
    );
  }
}

class KartuOrang extends StatelessWidget {
  final Map<String, String> orang;
  final VoidCallback onTap;

  const KartuOrang({
    super.key,
    required this.orang,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 11),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
      ),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.all(13),
        leading: FotoProfil(path: orang['foto'] ?? ''),
        title: Text(
          orang['nama']!,
          style: const TextStyle(
            color: navy,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Text(
            '${orang['jabatan']} • NPM: ${orang['npm']}',
            style: const TextStyle(fontSize: 11),
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          color: blue,
          size: 16,
        ),
      ),
    );
  }
}

class KartuBidang extends StatelessWidget {
  final Map<String, dynamic> bidang;
  final VoidCallback onTap;

  const KartuBidang({
    super.key,
    required this.bidang,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
      ),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.all(13),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset(
            bidang['logo'],
            width: 55,
            height: 55,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              width: 55,
              height: 55,
              color: lightBlue,
              child: const Icon(Icons.groups, color: blue),
            ),
          ),
        ),
        title: Text(
          bidang['nama'],
          style: const TextStyle(
            color: navy,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Text(
            '${bidang['singkatan']} • ${bidang['anggota'].length} anggota',
            style: const TextStyle(fontSize: 12),
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          color: blue,
          size: 16,
        ),
      ),
    );
  }
}

class HalamanAnggota extends StatelessWidget {
  final String namaBidang;
  final String singkatan;
  final String logo;
  final List<Map<String, String>> anggota;

  const HalamanAnggota({
    super.key,
    required this.namaBidang,
    required this.singkatan,
    required this.logo,
    required this.anggota,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: navy,
        foregroundColor: Colors.white,
        title: Text('Bidang $singkatan'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [navy, blue],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Image.asset(
                  logo,
                  width: 75,
                  height: 75,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const Icon(
                    Icons.groups,
                    color: Colors.white,
                    size: 55,
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Text(
                    namaBidang,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 25),
          const Text(
            'Daftar Pengurus dan Anggota',
            style: TextStyle(
              color: navy,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          ...anggota.map(
            (orang) => KartuOrang(
              orang: {
                ...orang,
                'bidang': namaBidang,
              },
              onTap: () => bukaDetail(
                context,
                {
                  ...orang,
                  'bidang': namaBidang,
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class DetailPengurus extends StatelessWidget {
  final String nama;
  final String jabatan;
  final String npm;
  final String bidang;
  final String foto;

  const DetailPengurus({
    super.key,
    required this.nama,
    required this.jabatan,
    required this.npm,
    required this.bidang,
    required this.foto,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: navy,
        foregroundColor: Colors.white,
        title: const Text('Detail Pengurus'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [navy, blue],
              ),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: FotoProfil(
                    path: foto,
                    ukuran: 115,
                  ),
                ),
                const SizedBox(height: 17),
                Text(
                  nama,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  jabatan,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 25),
          const Text(
            'Informasi Anggota',
            style: TextStyle(
              color: navy,
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),
          KartuInfo(
            icon: Icons.person_outline,
            label: 'Nama Lengkap',
            value: nama,
          ),
          KartuInfo(
            icon: Icons.badge_outlined,
            label: 'Jabatan',
            value: jabatan,
          ),
          KartuInfo(
            icon: Icons.school_outlined,
            label: 'NPM',
            value: npm,
          ),
          KartuInfo(
            icon: Icons.groups_outlined,
            label: 'Bagian',
            value: bidang,
          ),
          const KartuInfo(
            icon: Icons.account_balance_outlined,
            label: 'Organisasi',
            value: 'HIMFORMA UPGRIS',
          ),
        ],
      ),
    );
  }
}

class KartuInfo extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const KartuInfo({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 13),
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(icon, color: blue, size: 25),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: Colors.black54,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  value,
                  style: const TextStyle(
                    color: navy,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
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