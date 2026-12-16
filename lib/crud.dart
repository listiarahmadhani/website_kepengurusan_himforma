
import 'dart:convert';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

import 'item.dart';
import 'database_helper.dart';

class CRUD extends StatefulWidget {
  const CRUD({super.key});

  @override
  State<CRUD> createState() => _CRUDState();
}

class _CRUDState extends State<CRUD> {
  List<Item> items = [];

  final nomorController = TextEditingController();
  final jenisController = TextEditingController();
  final merekController = TextEditingController();
  final jumlahController = TextEditingController();
  final bahanController = TextEditingController();
  final tahunController = TextEditingController();
  final searchController = TextEditingController();

  final formKey = GlobalKey<FormState>();
  final ImagePicker picker = ImagePicker();

  final Color navy = const Color(0xFF102B50);
  final Color blue = const Color(0xFF24558A);

  bool loading = true;

  String asalSelected = 'INV';
  String? kondisiSelected;
  String? selectedFoto;
  Uint8List? selectedImageBytes;

  // FILTER INVENTARIS
  String filterAsal = 'Semua';
  String filterKondisi = 'Semua';

  @override
  void initState() {
    super.initState();
    loadItems();
  }

  @override
  void dispose() {
    nomorController.dispose();
    jenisController.dispose();
    merekController.dispose();
    jumlahController.dispose();
    bahanController.dispose();
    tahunController.dispose();
    searchController.dispose();
    super.dispose();
  }

  // MEMUAT DATA INVENTARIS
  Future<void> loadItems() async {
    try {
      final data = await DatabaseHelper.instance.readAll();

      if (!mounted) return;

      setState(() {
        items = data;
        loading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        loading = false;
      });

      showMessage('Gagal memuat data: $e');
    }
  }

  // PESAN
  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // MEMBERSIHKAN FORM
  void clearForm() {
    nomorController.clear();
    jenisController.clear();
    merekController.clear();
    jumlahController.clear();
    bahanController.clear();
    tahunController.clear();

    asalSelected = 'INV';
    kondisiSelected = null;
    selectedFoto = null;
    selectedImageBytes = null;
  }

  // RESET FILTER
  void resetFilter() {
    setState(() {
      searchController.clear();
      filterAsal = 'Semua';
      filterKondisi = 'Semua';
    });
  }

  // MEMILIH FOTO DARI KOMPUTER
  Future<void> pilihFoto() async {
    try {
      final XFile? image = await picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 70,
        maxWidth: 1000,
      );

      if (image == null) return;

      final bytes = await image.readAsBytes();

      if (!mounted) return;

      setState(() {
        selectedImageBytes = bytes;
        selectedFoto = base64Encode(bytes);
      });
    } catch (e) {
      showMessage('Gagal memilih foto: $e');
    }
  }

  // MENYIMPAN DATA
  Future<void> save(
    BuildContext dialogContext,
    Item? editing,
  ) async {
    if (!formKey.currentState!.validate()) return;

    final item = Item(
      id: editing?.id,
      nomorInventaris: nomorController.text.trim(),
      jenisBarang: jenisController.text.trim(),
      asalBarang: asalSelected,
      merek: merekController.text.trim(),
      jumlah: int.parse(jumlahController.text.trim()),
      bahan: bahanController.text.trim(),
      tahunPerolehan: int.parse(tahunController.text.trim()),
      kondisi: kondisiSelected,
      foto: selectedFoto,
    );

    try {
      if (editing == null) {
        await DatabaseHelper.instance.create(item);
      } else {
        await DatabaseHelper.instance.update(item);
      }

      if (!mounted) return;

      Navigator.pop(dialogContext);
      clearForm();

      await loadItems();

      if (!mounted) return;

      showMessage(
        editing == null
            ? 'Barang berhasil ditambahkan!'
            : 'Data barang berhasil diperbarui!',
      );
    } catch (e) {
      if (!mounted) return;
      showMessage('Gagal menyimpan data: $e');
    }
  }

  // FORM TAMBAH DAN EDIT
  void showForm({Item? item}) {
    clearForm();

    if (item != null) {
      nomorController.text = item.nomorInventaris;
      jenisController.text = item.jenisBarang;
      merekController.text = item.merek;
      jumlahController.text = item.jumlah.toString();
      bahanController.text = item.bahan;
      tahunController.text = item.tahunPerolehan.toString();

      asalSelected = item.asalBarang;
      kondisiSelected = item.kondisi;
      selectedFoto = item.foto;
    }

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, dialogSetState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: Text(
                item == null ? 'Tambah Barang' : 'Edit Barang',
                style: TextStyle(
                  color: navy,
                  fontWeight: FontWeight.bold,
                ),
              ),
              content: SizedBox(
                width: 460,
                child: SingleChildScrollView(
                  child: Form(
                    key: formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        buildField(
                          nomorController,
                          'Nomor Inventaris',
                          icon: Icons.qr_code,
                        ),
                        buildField(
                          jenisController,
                          'Jenis Barang',
                          icon: Icons.inventory_2_outlined,
                        ),
                        buildDropdown(
                          label: 'Asal Barang',
                          value: asalSelected,
                          values: const ['INV', 'BELI'],
                          onChanged: (value) {
                            dialogSetState(() {
                              asalSelected = value ?? 'INV';
                            });
                          },
                        ),
                        buildField(
                          merekController,
                          'Merek',
                          icon: Icons.branding_watermark_outlined,
                        ),
                        buildField(
                          jumlahController,
                          'Jumlah Barang',
                          number: true,
                          icon: Icons.numbers,
                        ),
                        buildField(
                          bahanController,
                          'Bahan',
                          icon: Icons.category_outlined,
                        ),
                        buildField(
                          tahunController,
                          'Tahun Perolehan',
                          number: true,
                          icon: Icons.calendar_today_outlined,
                        ),
                        buildDropdown(
                          label: 'Kondisi Barang',
                          value: kondisiSelected,
                          values: const ['B', 'KB'],
                          onChanged: (value) {
                            dialogSetState(() {
                              kondisiSelected = value;
                            });
                          },
                          allowEmpty: true,
                        ),

                        const SizedBox(height: 15),

                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Foto Barang',
                            style: TextStyle(
                              color: navy,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                        ),

                        const SizedBox(height: 10),

                        if (selectedImageBytes != null)
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.memory(
                              selectedImageBytes!,
                              height: 170,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          )
                        else if (selectedFoto != null &&
                            selectedFoto!.isNotEmpty)
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.memory(
                              base64Decode(selectedFoto!),
                              height: 170,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return const Text(
                                  'Foto tidak dapat ditampilkan',
                                );
                              },
                            ),
                          )
                        else
                          Container(
                            height: 140,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: const Color(0xFFEAF0F8),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.add_a_photo_outlined,
                                  size: 40,
                                  color: Colors.blueGrey,
                                ),
                                SizedBox(height: 8),
                                Text('Belum ada foto'),
                              ],
                            ),
                          ),

                        const SizedBox(height: 12),

                        SizedBox(
                          width: double.infinity,
                          child: OutlinedButton.icon(
                            onPressed: () async {
                              await pilihFoto();
                              dialogSetState(() {});
                            },
                            icon: const Icon(
                              Icons.photo_library_outlined,
                            ),
                            label: const Text(
                              'Pilih Foto dari Komputer',
                            ),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: navy,
                              minimumSize: const Size(0, 48),
                            ),
                          ),
                        ),

                        if (selectedFoto != null)
                          TextButton.icon(
                            onPressed: () {
                              dialogSetState(() {
                                selectedFoto = null;
                                selectedImageBytes = null;
                              });
                            },
                            icon: const Icon(
                              Icons.delete_outline,
                              color: Colors.red,
                            ),
                            label: const Text(
                              'Hapus Foto',
                              style: TextStyle(color: Colors.red),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(dialogContext);
                    clearForm();
                  },
                  child: const Text('Batal'),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: navy,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () => save(dialogContext, item),
                  child: Text(
                    item == null ? 'Simpan' : 'Update',
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // INPUT TEKS
  Widget buildField(
    TextEditingController controller,
    String label, {
    bool number = false,
    IconData icon = Icons.edit_note,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 13),
      child: TextFormField(
        controller: controller,
        keyboardType: number
            ? TextInputType.number
            : TextInputType.text,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: navy),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: blue,
              width: 2,
            ),
          ),
        ),
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return '$label harus diisi';
          }

          if (number) {
            final result = int.tryParse(value.trim());

            if (result == null || result < 0) {
              return 'Masukkan angka yang valid';
            }
          }

          return null;
        },
      ),
    );
  }

  // DROPDOWN FORM
  Widget buildDropdown({
    required String label,
    required String? value,
    required List<String> values,
    required ValueChanged<String?> onChanged,
    bool allowEmpty = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 13),
      child: DropdownButtonFormField<String>(
        value: value,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(Icons.list_alt, color: navy),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        items: [
          if (allowEmpty)
            const DropdownMenuItem<String>(
              value: null,
              child: Text('Belum ditentukan'),
            ),
          ...values.map(
            (value) => DropdownMenuItem<String>(
              value: value,
              child: Text(
                value == 'B'
                    ? 'B - Baik'
                    : value == 'KB'
                        ? 'KB - Kurang Baik'
                        : value,
              ),
            ),
          ),
        ],
        onChanged: onChanged,
      ),
    );
  }

  // MENENTUKAN GAMBAR BERDASARKAN NAMA BARANG
  int indeksKatalog(String jenis) {
    final nama = jenis.toLowerCase();

    if (nama.contains('charger')) return 2;
    if (nama.contains('baterai')) return 1;
    if (nama.contains('lensa')) return 3;
    if (nama.contains('kamera')) return 0;
    if (nama.contains('memory card')) return 4;

    if (nama.contains('microphone') ||
        nama.contains('microfon') ||
        nama.contains('mic')) {
      return nama.contains('stand') ? 19 : 5;
    }

    if (nama.contains('mixer')) return 6;
    if (nama.contains('kabel')) return 7;
    if (nama.contains('jersey')) return 8;

    if (nama.contains('bendera')) return 9;
    if (nama.contains('tiang')) return 26;

    if (nama.contains('printer')) return 10;
    if (nama.contains('lemari')) return 11;
    if (nama.contains('nampan')) return 12;
    if (nama.contains('palu')) return 13;
    if (nama.contains('catur')) return 14;
    if (nama.contains('kartu wasit')) return 15;
    if (nama.contains('rak')) return 16;
    if (nama.contains('roll kabel')) return 17;
    if (nama.contains('sound')) return 18;

    if (nama.contains('stand mic')) return 19;
    if (nama.contains('stand bendera')) return 20;
    if (nama.contains('stand')) return 20;

    if (nama.contains('staples')) return 21;
    if (nama.contains('stempel')) return 22;
    if (nama.contains('taplak')) return 23;
    if (nama.contains('tas kamera')) return 24;
    if (nama.contains('tatakan')) return 25;
    if (nama.contains('toa')) return 27;
    if (nama.contains('web cam') || nama.contains('webcam')) return 28;

    if (nama.contains('laptop')) return 29;
    if (nama.contains('proyektor')) return 30;
    if (nama.contains('layar')) return 31;
    if (nama.contains('whiteboard')) return 32;
    if (nama.contains('kursi')) return 33;
    if (nama.contains('meja')) return 34;
    if (nama.contains('tenda')) return 35;
    if (nama.contains('amplifier')) return 36;
    if (nama.contains('tripod')) return 37;
    if (nama.contains('handy talkie')) return 38;
    if (nama.contains('jam')) return 39;

    return 0;
  }

  // MENAMPILKAN FOTO BARANG
  Widget fotoBarang(Item item) {
    if (item.foto != null && item.foto!.isNotEmpty) {
      try {
        return ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.memory(
            base64Decode(item.foto!),
            width: 85,
            height: 85,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return CatalogCrop(
                index: indeksKatalog(item.jenisBarang),
              );
            },
          ),
        );
      } catch (_) {
        return CatalogCrop(
          index: indeksKatalog(item.jenisBarang),
        );
      }
    }

    return CatalogCrop(
      index: indeksKatalog(item.jenisBarang),
    );
  }

  // MENGHAPUS BARANG
  Future<void> deleteItem(Item item) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Hapus Barang'),
          content: Text(
            'Yakin ingin menghapus ${item.jenisBarang}?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text('Batal'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: const Text('Hapus'),
            ),
          ],
        );
      },
    );

    if (confirm != true) return;

    try {
      await DatabaseHelper.instance.delete(item.id!);
      await loadItems();

      if (!mounted) return;

      showMessage('Barang berhasil dihapus!');
    } catch (e) {
      if (!mounted) return;

      showMessage('Gagal menghapus data: $e');
    }
  }

  // DETAIL INFORMASI BARANG
  Widget detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          SizedBox(
            width: 125,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const Text(': '),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  // FILTER DATA INVENTARIS
  List<Item> get filteredItems {
    final keyword = searchController.text.toLowerCase().trim();

    return items.where((item) {
      final cocokPencarian =
          item.nomorInventaris.toLowerCase().contains(keyword) ||
          item.jenisBarang.toLowerCase().contains(keyword) ||
          item.asalBarang.toLowerCase().contains(keyword) ||
          item.merek.toLowerCase().contains(keyword) ||
          item.bahan.toLowerCase().contains(keyword);

      final cocokAsal =
          filterAsal == 'Semua' ||
          item.asalBarang == filterAsal;

      final cocokKondisi =
          filterKondisi == 'Semua' ||
          (filterKondisi == 'B' && item.kondisi == 'B') ||
          (filterKondisi == 'KB' && item.kondisi == 'KB') ||
          (filterKondisi == 'Belum ditentukan' &&
              item.kondisi == null);

      return cocokPencarian && cocokAsal && cocokKondisi;
    }).toList();
  }

  // TAMPILAN UTAMA
  @override
  Widget build(BuildContext context) {
    final hasilFilter = filteredItems;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FB),

      appBar: AppBar(
        backgroundColor: navy,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'Inventaris HIMFORMA',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: navy,
        foregroundColor: Colors.white,
        onPressed: () => showForm(),
        icon: const Icon(Icons.add),
        label: const Text('Tambah Barang'),
      ),

      body: RefreshIndicator(
        onRefresh: loadItems,
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            // HEADER
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [navy, blue],
                ),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Selamat Datang!',
                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Sistem Inventaris HIMFORMA',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      const Icon(
                        Icons.inventory_2,
                        color: Colors.white,
                        size: 40,
                      ),
                      const SizedBox(width: 15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${items.length}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Text(
                            'Total Jenis Barang',
                            style: TextStyle(
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'Daftar Inventaris Barang',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            // PENCARIAN
            TextField(
              controller: searchController,
              onChanged: (value) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Cari nomor, nama, merek, atau bahan...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: searchController.text.isNotEmpty
                    ? IconButton(
                        onPressed: () {
                          setState(() {
                            searchController.clear();
                          });
                        },
                        icon: const Icon(Icons.close),
                      )
                    : null,
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 16),

            // FILTER INVENTARIS
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.filter_list, color: navy),
                      const SizedBox(width: 8),
                      const Text(
                        'Filter Inventaris',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  DropdownButtonFormField<String>(
                    value: filterAsal,
                    isExpanded: true,
                    decoration: const InputDecoration(
                      labelText: 'Asal Barang',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.inventory),
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: 'Semua',
                        child: Text('Semua Asal Barang'),
                      ),
                      DropdownMenuItem(
                        value: 'INV',
                        child: Text('INV'),
                      ),
                      DropdownMenuItem(
                        value: 'BELI',
                        child: Text('BELI'),
                      ),
                    ],
                    onChanged: (value) {
                      setState(() {
                        filterAsal = value ?? 'Semua';
                      });
                    },
                  ),

                  const SizedBox(height: 12),

                  DropdownButtonFormField<String>(
                    value: filterKondisi,
                    isExpanded: true,
                    decoration: const InputDecoration(
                      labelText: 'Kondisi Barang',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.build_circle_outlined),
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: 'Semua',
                        child: Text('Semua Kondisi'),
                      ),
                      DropdownMenuItem(
                        value: 'B',
                        child: Text('B - Baik'),
                      ),
                      DropdownMenuItem(
                        value: 'KB',
                        child: Text('KB - Kurang Baik'),
                      ),
                      DropdownMenuItem(
                        value: 'Belum ditentukan',
                        child: Text('Belum ditentukan'),
                      ),
                    ],
                    onChanged: (value) {
                      setState(() {
                        filterKondisi = value ?? 'Semua';
                      });
                    },
                  ),

                  const SizedBox(height: 10),

                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton.icon(
                      onPressed: resetFilter,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Reset Filter'),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // JUMLAH HASIL FILTER
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 12,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFFE7EEF8),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.inventory_2_outlined,
                    color: navy,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Menampilkan ${hasilFilter.length} dari ${items.length} barang',
                      style: TextStyle(
                        color: navy,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            if (loading)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(30),
                  child: CircularProgressIndicator(),
                ),
              )
            else if (hasilFilter.isEmpty)
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(30),
                  child: Column(
                    children: [
                      Icon(
                        Icons.search_off,
                        size: 55,
                        color: Colors.grey.shade400,
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Data barang tidak ditemukan.',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 15,
                        ),
                      ),
                      TextButton(
                        onPressed: resetFilter,
                        child: const Text('Reset Pencarian dan Filter'),
                      ),
                    ],
                  ),
                ),
              )
            else
              ...hasilFilter.map((item) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 14),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.04),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          fotoBarang(item),

                          const SizedBox(width: 13),

                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.jenisBarang,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  item.nomorInventaris,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: Colors.grey,
                                  ),
                                ),
                                Text(
                                  'Asal: ${item.asalBarang}',
                                  style: TextStyle(
                                    color: blue,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          PopupMenuButton<String>(
                            onSelected: (value) {
                              if (value == 'edit') {
                                showForm(item: item);
                              } else if (value == 'hapus') {
                                deleteItem(item);
                              }
                            },
                            itemBuilder: (context) => const [
                              PopupMenuItem(
                                value: 'edit',
                                child: Text('Edit'),
                              ),
                              PopupMenuItem(
                                value: 'hapus',
                                child: Text('Hapus'),
                              ),
                            ],
                          ),
                        ],
                      ),

                      const Divider(height: 25),

                      detailRow('Merek', item.merek),
                      detailRow('Jumlah', '${item.jumlah}'),
                      detailRow('Bahan', item.bahan),

                      detailRow(
                        'Tahun Perolehan',
                        '${item.tahunPerolehan}',
                      ),

                      detailRow(
                        'Kondisi',
                        item.kondisi == null
                            ? 'Belum ditentukan'
                            : item.kondisi == 'B'
                                ? 'B - Baik'
                                : 'KB - Kurang Baik',
                      ),
                    ],
                  ),
                );
              }),

            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// GAMBAR KATALOG INVENTARIS
// ==========================================

class CatalogCrop extends StatefulWidget {
  final int index;

  const CatalogCrop({
    super.key,
    required this.index,
  });

  @override
  State<CatalogCrop> createState() => _CatalogCropState();
}

class _CatalogCropState extends State<CatalogCrop> {
  static Future<ui.Image>? _cachedImage;

  late Future<ui.Image> imageFuture;

  @override
  void initState() {
    super.initState();
    imageFuture = _cachedImage ??= _loadImage();
  }

  // MEMBACA GAMBAR WEBP
  Future<ui.Image> _loadImage() async {
    final data = await rootBundle.load(
      'assets/inventaris/katalog_inventaris.webp',
    );

    final codec = await ui.instantiateImageCodec(
      data.buffer.asUint8List(),
    );

    final frame = await codec.getNextFrame();

    return frame.image;
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        width: 85,
        height: 85,
        child: FutureBuilder<ui.Image>(
          future: imageFuture,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Container(
                color: const Color(0xFFE8F0FA),
                alignment: Alignment.center,
                child: const Icon(
                  Icons.broken_image_outlined,
                  color: Colors.red,
                ),
              );
            }

            if (!snapshot.hasData) {
              return Container(
                color: const Color(0xFFE8F0FA),
                alignment: Alignment.center,
                child: const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                  ),
                ),
              );
            }

            return CustomPaint(
              painter: _CatalogCropPainter(
                snapshot.data!,
                widget.index,
              ),
              size: const Size(85, 85),
            );
          },
        ),
      ),
    );
  }
}

// ==========================================
// MEMOTONG GAMBAR KATALOG
// ==========================================

class _CatalogCropPainter extends CustomPainter {
  final ui.Image image;
  final int index;

  _CatalogCropPainter(this.image, this.index);

  @override
  void paint(Canvas canvas, Size size) {
    const columns = 7;

    const rowTop = [
      0.0,
      198.0,
      392.0,
      584.0,
      778.0,
      890.0,
    ];

    const rowBottom = [
      198.0,
      392.0,
      584.0,
      778.0,
      890.0,
      1024.0,
    ];

    final safeIndex = index.clamp(0, 39);

    final col = safeIndex % columns;
    final row = safeIndex ~/ columns;

    final cellWidth = image.width / columns;

    final left = col * cellWidth;
    final right = (col + 1) * cellWidth;

    final src = Rect.fromLTRB(
      left + 5,
      rowTop[row] + 5,
      right - 5,
      rowBottom[row] - 5,
    );

    final paint = Paint()
      ..filterQuality = FilterQuality.high;

    canvas.drawImageRect(
      image,
      src,
      Offset.zero & size,
      paint,
    );
  }

  @override
  bool shouldRepaint(
    covariant _CatalogCropPainter oldDelegate,
  ) {
    return oldDelegate.image != image ||
        oldDelegate.index != index;
  }
}
