
import 'package:flutter/material.dart';
import 'detail_program_screen.dart';

const Color navy = Color(0xFF102B50);

class DetailProgramScreen extends StatelessWidget {
  final String namaPenanggungJawab;
  final String jenis;
  final Map<String, String> program;

  const DetailProgramScreen({
    super.key,
    required this.namaPenanggungJawab,
    required this.jenis,
    required this.program,
  });

  @override
  Widget build(BuildContext context) {
    final bool proker = jenis == 'Program Kerja';

    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FC),
      appBar: AppBar(
        title: const Text(
          'Detail Kegiatan',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: navy,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    program['nama'] ?? '',
                    style: const TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                      color: navy,
                    ),
                  ),

                  const SizedBox(height: 20),

                  detailBaris(
                    'Penanggung Jawab',
                    namaPenanggungJawab,
                  ),

                  detailBaris(
                    'Jenis Kegiatan',
                    jenis,
                  ),

                  detailBaris(
                    'Tanggal Pelaksanaan',
                    program['tanggal'] ?? 'Belum dicantumkan',
                  ),

                  detailBaris(
                    'Pengajuan Proposal',
                    proker
                        ? 'Mengajukan proposal'
                        : 'Tidak mengajukan proposal',
                  ),

                  const Divider(height: 30),

                  const Text(
                    'Keterangan Kegiatan',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: navy,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    program['keterangan'] ??
                        'Belum ada keterangan kegiatan.',
                    style: const TextStyle(
                      fontSize: 14,
                      height: 1.6,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget detailBaris(String judul, String isi) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            judul,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: navy,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            isi,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
