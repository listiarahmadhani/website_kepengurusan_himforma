import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:excel/excel.dart';
import 'package:cross_file/cross_file.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import 'item.dart';
import 'database_helper.dart';

class Laporan extends StatefulWidget {
  const Laporan({super.key});

  @override
  State<Laporan> createState() => _LaporanState();
}

class _LaporanState extends State<Laporan> {
  List<Item> items = [];
  bool isLoading = true;
  bool isExporting = false;

  final Color navy = const Color(0xFF102B50);
  final Color blue = const Color(0xFF24558A);

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final data = await DatabaseHelper.instance.readAll();

    if (!mounted) return;

    setState(() {
      items = data;
      isLoading = false;
    });
  }

  int get totalUnit {
    return items.fold(0, (total, item) => total + item.jumlah);
  }

  int get kondisiBaik {
    return items.where((item) => item.kondisi == 'B').length;
  }

  int get kondisiKurangBaik {
    return items.where((item) => item.kondisi == 'KB').length;
  }

  String kondisiText(String? kondisi) {
    if (kondisi == 'B') return 'Baik';
    if (kondisi == 'KB') return 'Kurang Baik';
    return 'Belum Ditentukan';
  }

  Future<void> exportExcel() async {
    if (items.isEmpty) {
      showMessage('Tidak ada data untuk diekspor.');
      return;
    }

    setState(() => isExporting = true);

    try {
      final excel = Excel.createExcel();
      final sheet = excel['Laporan Inventaris'];

      sheet.appendRow([
        'No',
        'Nomor Inventaris',
        'Jenis Barang',
        'Asal Barang',
        'Merek',
        'Jumlah',
        'Bahan',
        'Tahun Perolehan',
        'Kondisi',
      ].map((value) => TextCellValue(value)).toList());

      for (int i = 0; i < items.length; i++) {
        final item = items[i];

        sheet.appendRow([
          IntCellValue(i + 1),
          TextCellValue(item.nomorInventaris),
          TextCellValue(item.jenisBarang),
          TextCellValue(item.asalBarang),
          TextCellValue(item.merek),
          IntCellValue(item.jumlah),
          TextCellValue(item.bahan),
          IntCellValue(item.tahunPerolehan),
          TextCellValue(kondisiText(item.kondisi)),
        ]);
      }

      final bytes = excel.encode();

      if (bytes == null) {
        throw Exception('Gagal membuat Excel.');
      }

      final file = XFile.fromData(
        Uint8List.fromList(bytes),
        mimeType:
            'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        name: 'Laporan_Inventaris_HIMFORMA.xlsx',
      );

      await file.saveTo('Laporan_Inventaris_HIMFORMA.xlsx');

      showMessage('File Excel berhasil dibuat.');
    } catch (e) {
      showMessage('Gagal export Excel: $e');
    } finally {
      if (mounted) setState(() => isExporting = false);
    }
  }

  Future<void> exportPDF() async {
    if (items.isEmpty) {
      showMessage('Tidak ada data untuk dibuat PDF.');
      return;
    }

    setState(() => isExporting = true);

    try {
      final document = pw.Document();

      final tableData = <List<String>>[
        [
          'No',
          'Nomor',
          'Jenis Barang',
          'Asal',
          'Merek',
          'Jumlah',
          'Tahun',
          'Kondisi',
        ],
        ...List.generate(items.length, (index) {
          final item = items[index];

          return [
            '${index + 1}',
            item.nomorInventaris,
            item.jenisBarang,
            item.asalBarang,
            item.merek,
            '${item.jumlah}',
            '${item.tahunPerolehan}',
            kondisiText(item.kondisi),
          ];
        }),
      ];

      document.addPage(
        pw.MultiPage(
          pageFormat: PdfPageFormat.a4.landscape,
          margin: const pw.EdgeInsets.all(25),
          build: (context) => [
            pw.Center(
              child: pw.Text(
                'HIMFORMA - UPGRIS',
                style: pw.TextStyle(
                  fontSize: 20,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
            ),

            pw.SizedBox(height: 5),

            pw.Center(
              child: pw.Text(
                'LAPORAN DATA INVENTARIS',
                style: pw.TextStyle(
                  fontSize: 15,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
            ),

            pw.SizedBox(height: 8),

            pw.Divider(),

            pw.SizedBox(height: 12),

            pw.Text('Ringkasan Inventaris'),

            pw.SizedBox(height: 7),

            pw.Text('Total Jenis Barang: ${items.length}'),
            pw.Text('Total Unit Barang: $totalUnit'),
            pw.Text('Kondisi Baik: $kondisiBaik'),
            pw.Text('Kondisi Kurang Baik: $kondisiKurangBaik'),

            pw.SizedBox(height: 18),

            pw.Text(
              'Daftar Data Barang',
              style: pw.TextStyle(
                fontWeight: pw.FontWeight.bold,
                fontSize: 13,
              ),
            ),

            pw.SizedBox(height: 8),

            pw.TableHelper.fromTextArray(
              data: tableData,
              headerDecoration: const pw.BoxDecoration(
                color: PdfColors.blueGrey100,
              ),
              headerStyle: pw.TextStyle(
                fontWeight: pw.FontWeight.bold,
                fontSize: 8,
              ),
              cellStyle: const pw.TextStyle(fontSize: 8),
              cellAlignment: pw.Alignment.centerLeft,
              border: pw.TableBorder.all(
                color: PdfColors.grey400,
                width: 0.5,
              ),
              cellPadding: const pw.EdgeInsets.all(5),
            ),

            pw.SizedBox(height: 20),

            pw.Text(
              'Dokumen ini dibuat melalui Sistem Informasi Inventaris HIMFORMA.',
              style: const pw.TextStyle(fontSize: 9),
            ),
          ],
        ),
      );

      final bytes = await document.save();

      await Printing.sharePdf(
        bytes: bytes,
        filename: 'Laporan_Inventaris_HIMFORMA.pdf',
      );

      showMessage('Dokumen PDF berhasil dibuat.');
    } catch (e) {
      showMessage('Gagal membuat PDF: $e');
    } finally {
      if (mounted) setState(() => isExporting = false);
    }
  }

  void showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FB),
      appBar: AppBar(
        backgroundColor: navy,
        foregroundColor: Colors.white,
        title: const Text(
          'Laporan Inventaris',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: loadData,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: loadData,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [navy, blue],
                      ),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.assessment_outlined,
                          color: Colors.white,
                          size: 35,
                        ),
                        SizedBox(height: 12),
                        Text(
                          'Laporan Data Inventaris HIMFORMA',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Ringkasan data barang inventaris organisasi.',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    'Ringkasan Inventaris',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.7,
                    children: [
                      summaryCard(
                        'Jenis Barang',
                        '${items.length}',
                        Icons.inventory_2_outlined,
                      ),
                      summaryCard(
                        'Total Unit',
                        '$totalUnit',
                        Icons.widgets_outlined,
                      ),
                      summaryCard(
                        'Kondisi Baik',
                        '$kondisiBaik',
                        Icons.check_circle_outline,
                      ),
                      summaryCard(
                        'Kurang Baik',
                        '$kondisiKurangBaik',
                        Icons.warning_amber_outlined,
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  const Text(
                    'Unduh Laporan',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: isExporting ? null : exportExcel,
                      icon: const Icon(Icons.file_download_outlined),
                      label: const Text('Export Laporan ke Excel'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green.shade700,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: isExporting ? null : exportPDF,
                      icon: const Icon(Icons.picture_as_pdf_outlined),
                      label: const Text('Export Laporan ke PDF'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red.shade700,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  const Text(
                    'Daftar Data Inventaris',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  if (items.isEmpty)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.all(25),
                        child: Text('Belum ada data inventaris.'),
                      ),
                    )
                  else
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: DataTable(
                          headingRowColor:
                              WidgetStateProperty.all(
                            const Color(0xFFE8EFF8),
                          ),
                          columns: const [
                            DataColumn(label: Text('No.')),
                            DataColumn(label: Text('Nomor Inventaris')),
                            DataColumn(label: Text('Jenis Barang')),
                            DataColumn(label: Text('Asal')),
                            DataColumn(label: Text('Merek')),
                            DataColumn(label: Text('Jumlah')),
                            DataColumn(label: Text('Bahan')),
                            DataColumn(label: Text('Tahun')),
                            DataColumn(label: Text('Kondisi')),
                          ],
                          rows: List.generate(items.length, (index) {
                            final item = items[index];

                            return DataRow(
                              cells: [
                                DataCell(Text('${index + 1}')),
                                DataCell(Text(item.nomorInventaris)),
                                DataCell(Text(item.jenisBarang)),
                                DataCell(Text(item.asalBarang)),
                                DataCell(Text(item.merek)),
                                DataCell(Text('${item.jumlah}')),
                                DataCell(Text(item.bahan)),
                                DataCell(Text('${item.tahunPerolehan}')),
                                DataCell(Text(kondisiText(item.kondisi))),
                              ],
                            );
                          }),
                        ),
                      ),
                    ),

                  const SizedBox(height: 20),

                  Text(
                    'Jumlah ${items.length} jenis barang tercatat dalam database.',
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget summaryCard(String title, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, color: blue, size: 27),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    color: navy,
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),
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
        ],
      ),
    );
  }
}
