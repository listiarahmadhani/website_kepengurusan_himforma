
class Item {
  final int? id;
  final String nomorInventaris;
  final String jenisBarang;
  final String asalBarang;
  final String merek;
  final int jumlah;
  final String bahan;
  final int tahunPerolehan;
  final String? kondisi;
  final String? foto;

  Item({
    this.id,
    required this.nomorInventaris,
    required this.jenisBarang,
    required this.asalBarang,
    required this.merek,
    required this.jumlah,
    required this.bahan,
    required this.tahunPerolehan,
    this.kondisi,
    this.foto,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nomor_inventaris': nomorInventaris,
      'jenis_barang': jenisBarang,
      'asal_barang': asalBarang,
      'merek': merek,
      'jumlah': jumlah,
      'bahan': bahan,
      'tahun_perolehan': tahunPerolehan,
      'kondisi': kondisi,
      'foto': foto,
    };
  }

  factory Item.fromMap(Map<String, dynamic> map) {
    return Item(
      id: map['id'] as int?,
      nomorInventaris: map['nomor_inventaris'] as String,
      jenisBarang: map['jenis_barang'] as String,
      asalBarang: map['asal_barang'] as String,
      merek: map['merek'] as String,
      jumlah: map['jumlah'] as int,
      bahan: map['bahan'] as String,
      tahunPerolehan: map['tahun_perolehan'] as int,
      kondisi: map['kondisi'] as String?,
      foto: map['foto'] as String?,
    );
  }
}
