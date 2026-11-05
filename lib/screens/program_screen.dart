

import 'package:flutter/material.dart';
import 'detail_program_screen.dart';

const Color navy = Color(0xFF102B50);
const Color backgroundColor = Color(0xFFF6F8FC);

class ProgramScreen extends StatelessWidget {
  const ProgramScreen({super.key});

  static const Map<String, Map<String, List<Map<String, String>>>> data = {
    'Sekum': {
      'Proker': [
        {
          'nama': 'Rapat Kerja dan Upgrading',
          'tanggal': '15 Februari 2026',
          'keterangan': 'Terlaksana pada hari Minggu, 15 Februari 2026.'
        },
        {
          'nama': 'Rapat Evaluasi Triwulan',
          'tanggal': '15 April, 15–17 Juli, dan 10 November 2026',
          'keterangan': 'Triwulan pertama terlaksana. Triwulan kedua dan ketiga tercatat sebagai rencana.'
        },
        {
          'nama': 'Pendataan dan Pengadaan Inventaris',
          'tanggal': '5 Mei dan 25 Oktober 2026',
          'keterangan': 'Pendataan dilaksanakan 5 Mei. Pengadaan inventaris direncanakan 25 Oktober 2026.'
        },
      ],
      'Agenda': [
        {
          'nama': 'Pelatihan Administrasi',
          'tanggal': '23 Mei 2026',
          'keterangan': 'Tercatat terlaksana pada 23 Mei 2026.'
        },
      ],
    },
    'Bendum': {
      'Proker': [
        {
          'nama': 'Penarikan dan Pembukuan Keuangan',
          'tanggal': 'Setiap tanggal 15',
          'keterangan': 'Dilaksanakan satu bulan sekali setiap tanggal 15.'
        },
        {
          'nama': 'Pembuatan PDH',
          'tanggal': '3 Februari 2026',
          'keterangan': 'Terlaksana pada 3 Februari 2026.'
        },
        {
          'nama': 'Pembuatan ID Card',
          'tanggal': '31 Mei 2026',
          'keterangan': 'Pengadaan ID Card direncanakan pada 31 Mei 2026.'
        },
        {
          'nama': 'Pengadaan Badge Bendera Merah Putih dan Logo HIMFORMA UPGRIS',
          'tanggal': '3 Februari 2026',
          'keterangan': 'Terlaksana pada 3 Februari 2026.'
        },
      ],
      'Agenda': [
        {
          'nama': 'Pelatihan Administrasi',
          'tanggal': '23 Mei 2026',
          'keterangan': 'Tercatat terlaksana pada 23 Mei 2026.'
        },
      ],
    },
    'Kesos': {
      'Proker': [
        {
          'nama': 'Sarasehan Informatika',
          'tanggal': '28 April 2026',
          'keterangan': 'Terlaksana pada 28 April 2026.'
        },
        {
          'nama': 'Bakti Sosial',
          'tanggal': '14 Maret 2026',
          'keterangan': 'Terlaksana pada 14 Maret 2026.'
        },
        {
          'nama': 'Studi Banding',
          'tanggal': '26 Agustus 2026',
          'keterangan': 'Direncanakan pada 26 Agustus 2026.'
        },
      ],
      'Agenda': [
        {
          'nama': 'Muswil PERMIKOMNAS',
          'tanggal': '6–8 Februari 2026',
          'keterangan': 'Terlaksana pada 6–8 Februari 2026.'
        },
        {
          'nama': 'Pendelegasian Pengurus PERMIKOMNAS',
          'tanggal': '23 Februari 2026',
          'keterangan': 'Terlaksana pada 23 Februari 2026.'
        },
        {
          'nama': 'Rakerwil PERMIKOMNAS Jawa Tengah',
          'tanggal': '16–17 Mei 2026',
          'keterangan': 'Direncanakan pada 16–17 Mei 2026.'
        },
        {
          'nama': 'Penggalangan Dana',
          'tanggal': '4 Maret 2026',
          'keterangan': 'Terlaksana pada 4 Maret 2026.'
        },
        {
          'nama': 'Sapa Alumni Series',
          'tanggal': '11 April 2026',
          'keterangan': 'Terlaksana pada 11 April 2026.'
        },
        {
          'nama': 'Pendelegasian Pengabdian Masyarakat',
          'tanggal': '28 Agustus 2026',
          'keterangan': 'Direncanakan pada 28 Agustus 2026.'
        },
      ],
    },
    'SDM': {
      'Proker': [
        {
          'nama': 'Rapat Kerja dan Upgrading',
          'tanggal': '15 Februari 2026',
          'keterangan': 'Terlaksana pada 15 Februari 2026.'
        },
        {
          'nama': 'LKMM-TPD',
          'tanggal': '31 Oktober–1 November 2026',
          'keterangan': 'Direncanakan pada 31 Oktober–1 November 2026.'
        },
        {
          'nama': 'InTalkshow',
          'tanggal': 'Belum dicantumkan',
          'keterangan': 'Tanggal tidak tercantum secara jelas pada kalender.'
        },
        {
          'nama': 'Masa Pengenalan Mahasiswa Baru',
          'tanggal': 'Belum dicantumkan',
          'keterangan': 'Tanggal tidak tercantum secara jelas pada kalender.'
        },
        {
          'nama': 'Penerimaan Anggota Baru',
          'tanggal': '13 November 2026',
          'keterangan': 'Direncanakan pada 13 November 2026.'
        },
        {
          'nama': 'Musyawarah Besar',
          'tanggal': '5–6 Desember 2026',
          'keterangan': 'Direncanakan pada 5–6 Desember 2026.'
        },
        {
          'nama': 'Sarasehan Informatika',
          'tanggal': '28 April 2026',
          'keterangan': 'Terlaksana pada 28 April 2026.'
        },
      ],
      'Agenda': [
        {
          'nama': 'Link Aspirasi',
          'tanggal': 'Setiap bulan',
          'keterangan': 'Dilaksanakan satu kali setiap bulan.'
        },
        {
          'nama': 'MAKRAB Pengurus',
          'tanggal': '21–22 Juli 2026',
          'keterangan': 'Direncanakan pada 21–22 Juli 2026.'
        },
        {
          'nama': 'Rapat Evaluasi Triwulan',
          'tanggal': '15 April, 15–17 Juli, dan 10 November 2026',
          'keterangan': 'Mengikuti jadwal evaluasi triwulan pada kalender.'
        },
        {
          'nama': 'Evaluasi Kepengurusan bersama DPO',
          'tanggal': '3 Juli 2026',
          'keterangan': 'Direncanakan pada 3 Juli 2026.'
        },
        {
          'nama': 'Sarasehan Informatika',
          'tanggal': '28 April 2026',
          'keterangan': 'Tercantum pada kalender kerja.'
        },
        {
          'nama': 'Penerimaan Anggota Baru',
          'tanggal': '13 November 2026',
          'keterangan': 'Direncanakan pada 13 November 2026.'
        },
        {
          'nama': 'Musyawarah Besar',
          'tanggal': '5–6 Desember 2026',
          'keterangan': 'Direncanakan pada 5–6 Desember 2026.'
        },
      ],
    },
    'Kominfo': {
      'Proker': [
        {
          'nama': 'Pengelolaan Media Sosial',
          'tanggal': 'Selama satu periode kepengurusan',
          'keterangan': 'Dilaksanakan selama satu periode kepengurusan.'
        },
        {
          'nama': 'Pengelolaan Grup Chatting',
          'tanggal': 'Selama satu periode kepengurusan',
          'keterangan': 'Direncanakan selama satu periode kepengurusan.'
        },
        {
          'nama': 'Pembuatan Video Profil',
          'tanggal': '20–24 Juli 2026',
          'keterangan': 'Direncanakan pada 20–24 Juli 2026.'
        },
        {
          'nama': 'Pembuatan Foto Pengurus',
          'tanggal': '27 November 2026',
          'keterangan': 'Direncanakan pada 27 November 2026.'
        },
        {
          'nama': 'Pembuatan E-Buletin',
          'tanggal': '28 November 2026',
          'keterangan': 'Direncanakan pada 28 November 2026.'
        },
      ],
      'Agenda': [],
    },
    'Kreatif': {
      'Proker': [
        {
          'nama': 'Sosialisasi PKM',
          'tanggal': '14 Maret 2026',
          'keterangan': 'Terlaksana pada 14 Maret 2026.'
        },
        {
          'nama': 'Pelatihan Front End Back End',
          'tanggal': '20–21 Oktober 2026',
          'keterangan': 'Direncanakan pada 20–21 Oktober 2026.'
        },
        {
          'nama': 'Workshop Karya Tulis Ilmiah',
          'tanggal': '9 Mei 2026',
          'keterangan': 'Direncanakan pada 9 Mei 2026.'
        },
        {
          'nama': 'Pembuatan Video Profil',
          'tanggal': '20–24 Juli 2026',
          'keterangan': 'Direncanakan pada 20–24 Juli 2026.'
        },
        {
          'nama': 'Pelatihan UI/UX',
          'tanggal': '7 November 2026',
          'keterangan': 'Direncanakan pada 7 November 2026.'
        },
      ],
      'Agenda': [
        {
          'nama': 'Konten YouTube',
          'tanggal': 'Satu bulan sekali',
          'keterangan': 'Direncanakan satu bulan sekali.'
        },
        {
          'nama': 'PDH Informatika',
          'tanggal': '31 Oktober–1 November 2026',
          'keterangan': 'Tercantum pada kalender tanggal tersebut.'
        },
        {
          'nama': 'Ngabuburit Coding',
          'tanggal': '7 Maret 2026',
          'keterangan': 'Terlaksana pada 7 Maret 2026.'
        },
        {
          'nama': 'InforMe',
          'tanggal': 'Dua kali setiap bulan',
          'keterangan': 'Direncanakan dua kali setiap bulan.'
        },
      ],
    },
    'Bakmin': {
      'Proker': [
        {
          'nama': 'IN-FEST',
          'tanggal': '11 Mei–10 Juli 2026',
          'keterangan': 'Tercatat terlaksana pada periode 11 Mei–10 Juli 2026.'
        },
        {
          'nama': 'Delegasi PORSIMA',
          'tanggal': '29 Mei 2026',
          'keterangan': 'Direncanakan pada 29 Mei 2026.'
        },
        {
          'nama': 'Delegasi Dekan Cup',
          'tanggal': '24 Oktober 2026',
          'keterangan': 'Direncanakan pada 24 Oktober 2026.'
        },
      ],
      'Agenda': [
        {
          'nama': 'PODKESMATIKA',
          'tanggal': '13 April, 5 Juli, dan 15 Oktober 2026',
          'keterangan': 'Terdiri dari tiga jadwal pada kalender.'
        },
        {
          'nama': 'SABI',
          'tanggal': '4 Maret, 12 Juni, 8 Juli, dan 7 Oktober 2026',
          'keterangan': 'Terdiri dari empat jadwal pada kalender.'
        },
        {
          'nama': 'Informatics Talent',
          'tanggal': 'Satu kali setiap bulan',
          'keterangan': 'Direncanakan satu kali setiap bulan.'
        },
      ],
    },
  };

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: backgroundColor,
        appBar: AppBar(
          title: const Text(
            'Program Kerja HIMFORMA',
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: navy,
          iconTheme: const IconThemeData(color: Colors.white),
          bottom: const TabBar(
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            tabs: [
              Tab(icon: Icon(Icons.assignment), text: 'Program Kerja'),
              Tab(icon: Icon(Icons.calendar_month), text: 'Kalender'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            DaftarBidangTab(),
            KalenderProgramTab(),
          ],
        ),
      ),
    );
  }
}

class DaftarBidangTab extends StatelessWidget {
  const DaftarBidangTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Program Kerja dan Agenda',
          style: TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.bold,
            color: navy,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Pilih pengurus atau bidang untuk melihat daftar kegiatannya.',
          style: TextStyle(color: Colors.black54),
        ),
        const SizedBox(height: 18),
        ...ProgramScreen.data.keys.map(
          (nama) => Card(
            elevation: 1,
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(14),
              leading: const CircleAvatar(
                backgroundColor: Color(0xFFE4ECF6),
                child: Icon(Icons.groups, color: navy),
              ),
              title: Text(
                nama,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: navy,
                ),
              ),
              subtitle: const Text('Lihat Proker dan Agenda'),
              trailing: const Icon(Icons.chevron_right, color: navy),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DaftarKegiatanScreen(
                      namaPenanggungJawab: nama,
                      kegiatan: ProgramScreen.data[nama]!,
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

class KalenderProgramTab extends StatefulWidget {
  const KalenderProgramTab({super.key});

  @override
  State<KalenderProgramTab> createState() => _KalenderProgramTabState();
}

class _KalenderProgramTabState extends State<KalenderProgramTab> {
  DateTime tanggalDipilih = DateTime(2026, 2, 15);

  static final Map<DateTime, List<String>> jadwal = {
    DateTime(2026, 2, 3): [
      'Pembuatan PDH dan Badge',
    ],
    DateTime(2026, 2, 6): [
      'Muswil PERMIKOMNAS',
    ],
    DateTime(2026, 2, 7): [
      'Muswil PERMIKOMNAS',
    ],
    DateTime(2026, 2, 8): [
      'Muswil PERMIKOMNAS',
    ],
    DateTime(2026, 2, 15): [
      'Rapat Kerja dan Upgrading',
    ],
    DateTime(2026, 2, 23): [
      'Pendelegasian Pengurus PERMIKOMNAS',
    ],
    DateTime(2026, 3, 4): [
      'Penggalangan Dana',
      'SABI',
    ],
    DateTime(2026, 3, 7): [
      'Ngabuburit Coding',
    ],
    DateTime(2026, 3, 14): [
      'Bakti Sosial',
      'Sosialisasi PKM',
    ],
    DateTime(2026, 4, 11): [
      'Sapa Alumni Series',
    ],
    DateTime(2026, 4, 13): [
      'PODKESMATIKA',
    ],
    DateTime(2026, 4, 15): [
      'Rapat Evaluasi Triwulan',
    ],
    DateTime(2026, 4, 28): [
      'Sarasehan Informatika',
    ],
    DateTime(2026, 5, 5): [
      'Pendataan Inventaris',
    ],
    DateTime(2026, 5, 9): [
      'Workshop Karya Tulis Ilmiah',
    ],
    DateTime(2026, 5, 11): [
      'IN-FEST',
    ],
    DateTime(2026, 5, 15): [
      'Penarikan dan Pembukuan Keuangan',
    ],
    DateTime(2026, 5, 16): [
      'Rakerwil PERMIKOMNAS Jawa Tengah',
    ],
    DateTime(2026, 5, 17): [
      'Rakerwil PERMIKOMNAS Jawa Tengah',
    ],
    DateTime(2026, 5, 23): [
      'Pelatihan Administrasi',
    ],
    DateTime(2026, 5, 29): [
      'Delegasi PORSIMA',
    ],
    DateTime(2026, 5, 31): [
      'Pembuatan ID Card',
    ],
    DateTime(2026, 6, 12): [
      'SABI',
    ],
    DateTime(2026, 7, 3): [
      'Evaluasi Kepengurusan bersama DPO',
    ],
    DateTime(2026, 7, 5): [
      'PODKESMATIKA',
    ],
    DateTime(2026, 7, 8): [
      'SABI',
    ],
    DateTime(2026, 7, 15): [
      'Rapat Evaluasi Triwulan',
      'Penarikan dan Pembukuan Keuangan',
    ],
    DateTime(2026, 7, 20): [
      'Pembuatan Video Profil',
    ],
    DateTime(2026, 7, 21): [
      'MAKRAB Pengurus',
    ],
    DateTime(2026, 7, 22): [
      'MAKRAB Pengurus',
    ],
    DateTime(2026, 8, 26): [
      'Studi Banding',
    ],
    DateTime(2026, 8, 28): [
      'Pendelegasian Pengabdian Masyarakat',
    ],
    DateTime(2026, 10, 7): [
      'SABI',
    ],
    DateTime(2026, 10, 15): [
      'PODKESMATIKA',
    ],
    DateTime(2026, 10, 20): [
      'Pelatihan Front End Back End',
    ],
    DateTime(2026, 10, 21): [
      'Pelatihan Front End Back End',
    ],
    DateTime(2026, 10, 24): [
      'Delegasi Dekan Cup',
    ],
    DateTime(2026, 10, 25): [
      'Pengadaan Inventaris',
    ],
    DateTime(2026, 10, 31): [
      'LKMM-TPD dan PDH Informatika',
    ],
    DateTime(2026, 11, 1): [
      'LKMM-TPD dan PDH Informatika',
    ],
    DateTime(2026, 11, 7): [
      'Pelatihan UI/UX',
    ],
    DateTime(2026, 11, 10): [
      'Rapat Evaluasi Triwulan',
    ],
    DateTime(2026, 11, 13): [
      'Penerimaan Anggota Baru',
    ],
    DateTime(2026, 11, 27): [
      'Pembuatan Foto Pengurus',
    ],
    DateTime(2026, 11, 28): [
      'Pembuatan E-Buletin',
    ],
    DateTime(2026, 12, 5): [
      'Musyawarah Besar',
    ],
    DateTime(2026, 12, 6): [
      'Musyawarah Besar',
    ],
  };

  List<String> get kegiatanTerpilih {
    return jadwal[DateUtils.dateOnly(tanggalDipilih)] ?? [];
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: navy,
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Kalender Kerja HIMFORMA',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 6),
              Text(
                'Tahun Kepengurusan 2025/2026',
                style: TextStyle(color: Colors.white70),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Card(
          elevation: 1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: CalendarDatePicker(
              initialDate: tanggalDipilih,
              firstDate: DateTime(2026, 1, 1),
              lastDate: DateTime(2026, 12, 31),
              onDateChanged: (tanggal) {
                setState(() {
                  tanggalDipilih = DateUtils.dateOnly(tanggal);
                });
              },
            ),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            const Icon(Icons.event_available, color: navy),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                'Kegiatan ${tanggalDipilih.day} ${namaBulan(tanggalDipilih.month)} ${tanggalDipilih.year}',
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: navy,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        if (kegiatanTerpilih.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                children: [
                  Icon(
                    Icons.event_busy,
                    size: 38,
                    color: Colors.grey.shade400,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Tidak ada kegiatan yang tercatat pada tanggal ini.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.black54),
                  ),
                ],
              ),
            ),
          )
        else
          ...kegiatanTerpilih.map(
            (nama) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color(0xFFE4ECF6),
                  child: Icon(Icons.event, color: navy),
                ),
                title: Text(
                  nama,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: navy,
                  ),
                ),
                subtitle: const Text('Jadwal kegiatan HIMFORMA'),
              ),
            ),
          ),
        const SizedBox(height: 12),
        const Text(
          'Catatan: Kalender menampilkan tanggal kegiatan yang dicantumkan pada data program kerja. Jadwal yang belum memiliki tanggal pasti tidak ditampilkan pada kalender.',
          style: TextStyle(
            fontSize: 12,
            color: Colors.black54,
            height: 1.5,
          ),
        ),
      ],
    );
  }

  String namaBulan(int bulan) {
    const daftarBulan = [
      'Januari',
      'Februari',
      'Maret',
      'April',
      'Mei',
      'Juni',
      'Juli',
      'Agustus',
      'September',
      'Oktober',
      'November',
      'Desember',
    ];

    return daftarBulan[bulan - 1];
  }
}

class DaftarKegiatanScreen extends StatelessWidget {
  final String namaPenanggungJawab;
  final Map<String, List<Map<String, String>>> kegiatan;

  const DaftarKegiatanScreen({
    super.key,
    required this.namaPenanggungJawab,
    required this.kegiatan,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: Text(
          namaPenanggungJawab,
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: navy,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          bagianKegiatan(
            context,
            'Program Kerja',
            kegiatan['Proker'] ?? [],
          ),
          const SizedBox(height: 22),
          bagianKegiatan(
            context,
            'Agenda',
            kegiatan['Agenda'] ?? [],
          ),
        ],
      ),
    );
  }

  Widget bagianKegiatan(
    BuildContext context,
    String jenis,
    List<Map<String, String>> daftar,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          jenis,
          style: const TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.bold,
            color: navy,
          ),
        ),
        const SizedBox(height: 10),
        if (daftar.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text('Belum ada data yang tercantum.'),
            ),
          ),
        ...daftar.map(
          (item) => Card(
            margin: const EdgeInsets.only(bottom: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              leading: Icon(
                jenis == 'Program Kerja'
                    ? Icons.assignment
                    : Icons.event_note,
                color: navy,
              ),
              title: Text(
                item['nama'] ?? '',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(item['tanggal'] ?? ''),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailProgramScreen(
                      namaPenanggungJawab: namaPenanggungJawab,
                      jenis: jenis,
                      program: item,
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
