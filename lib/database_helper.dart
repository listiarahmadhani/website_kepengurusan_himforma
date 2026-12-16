
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'item.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();

  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDB('inventaris_v2.db');
    return _database!;
  }

  Future<Database> _initDB(String fileName) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, fileName);

    return openDatabase(
      path,
      version: 3,
      onCreate: (db, version) async {
        await _createTable(db);
        await _createRiwayatTable(db);
        await _insertInitialData(db);
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await _createTable(db);
          await _insertInitialData(db);
        }

        if (oldVersion < 3) {
          await _createRiwayatTable(db);
        }
      },
    );
  }

  // TABEL INVENTARIS
  Future<void> _createTable(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS inventaris (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nomor_inventaris TEXT NOT NULL UNIQUE,
        jenis_barang TEXT NOT NULL,
        asal_barang TEXT NOT NULL,
        merek TEXT NOT NULL,
        jumlah INTEGER NOT NULL,
        bahan TEXT NOT NULL,
        tahun_perolehan INTEGER NOT NULL,
        kondisi TEXT,
        foto TEXT
      )
    ''');
  }

  // TABEL RIWAYAT AKTIVITAS
  Future<void> _createRiwayatTable(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS riwayat_aktivitas (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        aktivitas TEXT NOT NULL,
        keterangan TEXT NOT NULL,
        waktu TEXT NOT NULL
      )
    ''');
  }

  // DATA AWAL INVENTARIS
  Future<void> _insertInitialData(Database db) async {
    final result = await db.rawQuery(
      'SELECT COUNT(*) AS total FROM inventaris',
    );

    final total = result.first['total'] as int;

    if (total > 0) return;

    final data = <Item>[
      Item(nomorInventaris: '001/HIMFORMA/INVENT/XI/2026', jenisBarang: 'Baterai Kamera Canon', asalBarang: 'INV', merek: 'Canon', jumlah: 1, bahan: 'Elektronik', tahunPerolehan: 2024, kondisi: 'B'),
      Item(nomorInventaris: '002/HIMFORMA/INVENT/XI/2026', jenisBarang: 'Baterai Kamera Powerextra', asalBarang: 'INV', merek: 'Powerextra', jumlah: 1, bahan: 'Elektronik', tahunPerolehan: 2024),
      Item(nomorInventaris: '003/HIMFORMA/INVENT/XI/2026', jenisBarang: 'Bendera HIMA', asalBarang: 'INV', merek: '-', jumlah: 1, bahan: 'Kain', tahunPerolehan: 2016, kondisi: 'B'),
      Item(nomorInventaris: '004/HIMFORMA/INVENT/XI/2026', jenisBarang: 'Bendera Merah Putih', asalBarang: 'INV', merek: '-', jumlah: 1, bahan: 'Kain', tahunPerolehan: 2016, kondisi: 'B'),
      Item(nomorInventaris: '005/HIMFORMA/INVENT/XI/2026', jenisBarang: 'Bendera UPGRIS', asalBarang: 'INV', merek: '-', jumlah: 1, bahan: 'Kain', tahunPerolehan: 2025, kondisi: 'B'),
      Item(nomorInventaris: '006/HIMFORMA/INVENT/XI/2026', jenisBarang: 'Jersey', asalBarang: 'INV', merek: 'JS Sportware', jumlah: 12, bahan: 'Kain', tahunPerolehan: 2023, kondisi: 'B'),
      Item(nomorInventaris: '007/HIMFORMA/INVENT/XI/2026', jenisBarang: 'Jersey Hijau', asalBarang: 'INV', merek: 'D.Fans.C', jumlah: 12, bahan: 'Kain', tahunPerolehan: 2025, kondisi: 'B'),
      Item(nomorInventaris: '008/HIMFORMA/INVENT/XI/2026', jenisBarang: 'Kabel Konektor Microphone to Jack', asalBarang: 'INV', merek: '-', jumlah: 2, bahan: 'Elektronik', tahunPerolehan: 2020, kondisi: 'B'),
      Item(nomorInventaris: '009/HIMFORMA/INVENT/XI/2026', jenisBarang: 'Kabel Konektor Microphone to Mini XLR', asalBarang: 'INV', merek: '-', jumlah: 2, bahan: 'Elektronik', tahunPerolehan: 2020, kondisi: 'B'),
      Item(nomorInventaris: '010/HIMFORMA/INVENT/XI/2026', jenisBarang: 'Kabel Mixer', asalBarang: 'INV', merek: '-', jumlah: 2, bahan: 'Elektronik', tahunPerolehan: 2019, kondisi: 'B'),
      Item(nomorInventaris: '011/HIMFORMA/INVENT/XI/2026', jenisBarang: 'Kamera Canon', asalBarang: 'INV', merek: 'Canon', jumlah: 1, bahan: 'Elektronik', tahunPerolehan: 2024, kondisi: 'B'),
      Item(nomorInventaris: '012/HIMFORMA/INVENT/XI/2026', jenisBarang: 'Kartu Wasit', asalBarang: 'INV', merek: 'Speeds', jumlah: 1, bahan: 'Kertas', tahunPerolehan: 2024, kondisi: 'B'),
      Item(nomorInventaris: '013/HIMFORMA/INVENT/XI/2026', jenisBarang: 'Lemari', asalBarang: 'INV', merek: '-', jumlah: 1, bahan: 'Besi', tahunPerolehan: 2016, kondisi: 'B'),
      Item(nomorInventaris: '014/HIMFORMA/INVENT/XI/2026', jenisBarang: 'Memory Card Lenyes', asalBarang: 'INV', merek: 'Lenyes', jumlah: 1, bahan: 'Elektronik', tahunPerolehan: 2024),
      Item(nomorInventaris: '015/HIMFORMA/INVENT/XI/2026', jenisBarang: 'Memory Card V-Gen', asalBarang: 'INV', merek: 'V-Gen', jumlah: 1, bahan: 'Elektronik', tahunPerolehan: 2024),
      Item(nomorInventaris: '016/HIMFORMA/INVENT/XI/2026', jenisBarang: 'Microphone Kabel', asalBarang: 'INV', merek: 'Sonny SN 228', jumlah: 1, bahan: 'Elektronik', tahunPerolehan: 2020),
      Item(nomorInventaris: '017/HIMFORMA/INVENT/XI/2026', jenisBarang: 'Microphone Podcast', asalBarang: 'INV', merek: 'Taff Studio', jumlah: 2, bahan: 'Elektronik', tahunPerolehan: 2020, kondisi: 'B'),
      Item(nomorInventaris: '018/HIMFORMA/INVENT/XI/2026', jenisBarang: 'Microphone Wireless', asalBarang: 'INV', merek: 'Bismarck', jumlah: 2, bahan: 'Elektronik', tahunPerolehan: 2024, kondisi: 'B'),
      Item(nomorInventaris: '019/HIMFORMA/INVENT/XI/2026', jenisBarang: 'Mixer', asalBarang: 'INV', merek: '-', jumlah: 1, bahan: 'Elektronik', tahunPerolehan: 2019, kondisi: 'B'),
      Item(nomorInventaris: '020/HIMFORMA/INVENT/XI/2026', jenisBarang: 'Nampan', asalBarang: 'INV', merek: 'GBUplast', jumlah: 1, bahan: 'Plastik', tahunPerolehan: 2023, kondisi: 'B'),
      Item(nomorInventaris: '021/HIMFORMA/INVENT/XI/2026', jenisBarang: 'Palu Sidang', asalBarang: 'INV', merek: '-', jumlah: 1, bahan: 'Kayu', tahunPerolehan: 2016, kondisi: 'B'),
      Item(nomorInventaris: '022/HIMFORMA/INVENT/XI/2026', jenisBarang: 'Papan Catur', asalBarang: 'INV', merek: '-', jumlah: 1, bahan: 'Kayu', tahunPerolehan: 2024, kondisi: 'B'),
      Item(nomorInventaris: '023/HIMFORMA/INVENT/XI/2026', jenisBarang: 'Printer', asalBarang: 'INV', merek: 'Epson', jumlah: 1, bahan: 'Elektronik', tahunPerolehan: 2020, kondisi: 'B'),
      Item(nomorInventaris: '024/HIMFORMA/INVENT/XI/2026', jenisBarang: 'Rak Arsip', asalBarang: 'INV', merek: 'BIG', jumlah: 1, bahan: 'Plastik', tahunPerolehan: 2015, kondisi: 'B'),
      Item(nomorInventaris: '025/HIMFORMA/INVENT/XI/2026', jenisBarang: 'Roll Kabel', asalBarang: 'INV', merek: '-', jumlah: 1, bahan: 'Elektronik', tahunPerolehan: 2020, kondisi: 'B'),
      Item(nomorInventaris: '026/HIMFORMA/INVENT/XI/2026', jenisBarang: 'Sound', asalBarang: 'INV', merek: 'Minami', jumlah: 1, bahan: 'Elektronik', tahunPerolehan: 2019, kondisi: 'B'),
      Item(nomorInventaris: '027/HIMFORMA/INVENT/XI/2026', jenisBarang: 'Stand Bendera', asalBarang: 'INV', merek: '-', jumlah: 1, bahan: 'Kayu', tahunPerolehan: 2016, kondisi: 'B'),
      Item(nomorInventaris: '028/HIMFORMA/INVENT/XI/2026', jenisBarang: 'Stand Mic', asalBarang: 'INV', merek: '-', jumlah: 2, bahan: 'Elektronik', tahunPerolehan: 2021, kondisi: 'B'),
      Item(nomorInventaris: '029/HIMFORMA/INVENT/XI/2026', jenisBarang: 'Staples Tembak', asalBarang: 'INV', merek: 'Hotak', jumlah: 1, bahan: 'Besi', tahunPerolehan: 2025, kondisi: 'B'),
      Item(nomorInventaris: '030/HIMFORMA/INVENT/XI/2026', jenisBarang: 'Stempel HIMA', asalBarang: 'INV', merek: '-', jumlah: 2, bahan: 'Tinta', tahunPerolehan: 2016, kondisi: 'B'),
      Item(nomorInventaris: '031/HIMFORMA/INVENT/XI/2026', jenisBarang: 'Stempel Lunas', asalBarang: 'INV', merek: 'Kenko', jumlah: 1, bahan: 'Stainless Steel', tahunPerolehan: 2021, kondisi: 'B'),
      Item(nomorInventaris: '032/HIMFORMA/INVENT/XI/2026', jenisBarang: 'Taplak Meja', asalBarang: 'INV', merek: '-', jumlah: 2, bahan: 'Kain', tahunPerolehan: 2023, kondisi: 'B'),
      Item(nomorInventaris: '033/HIMFORMA/INVENT/XI/2026', jenisBarang: 'Tas Kamera', asalBarang: 'INV', merek: 'Canon', jumlah: 1, bahan: 'Kain', tahunPerolehan: 2024, kondisi: 'B'),
      Item(nomorInventaris: '034/HIMFORMA/INVENT/XI/2026', jenisBarang: 'Tatakan Stempel', asalBarang: 'INV', merek: 'Joyko', jumlah: 1, bahan: 'Tinta', tahunPerolehan: 2021, kondisi: 'B'),
      Item(nomorInventaris: '035/HIMFORMA/INVENT/XI/2026', jenisBarang: 'Tiang Bendera', asalBarang: 'INV', merek: '-', jumlah: 3, bahan: 'Kayu', tahunPerolehan: 2016, kondisi: 'B'),
      Item(nomorInventaris: '036/HIMFORMA/INVENT/XI/2026', jenisBarang: 'Toa', asalBarang: 'INV', merek: '-', jumlah: 1, bahan: 'Toa', tahunPerolehan: 2017, kondisi: 'B'),
      Item(nomorInventaris: '037/HIMFORMA/INVENT/XI/2026', jenisBarang: 'Web Cam', asalBarang: 'INV', merek: 'Logitech', jumlah: 1, bahan: 'Elektronik', tahunPerolehan: 2019, kondisi: 'B'),
      Item(nomorInventaris: '038/HIMFORMA/INVENT/XI/2026', jenisBarang: 'Baterai Charger Canon', asalBarang: 'INV', merek: 'Canon', jumlah: 1, bahan: 'Elektronik', tahunPerolehan: 2025, kondisi: 'B'),
      Item(nomorInventaris: '039/HIMFORMA/INVENT/XI/2026', jenisBarang: 'Lensa Kamera', asalBarang: 'INV', merek: 'Canon', jumlah: 1, bahan: 'Elektronik', tahunPerolehan: 2026, kondisi: 'B'),
      Item(nomorInventaris: '040/HIMFORMA/INVENT/XI/2026', jenisBarang: 'Stempel HIMA', asalBarang: 'BELI', merek: '-', jumlah: 2, bahan: 'Tinta', tahunPerolehan: 2026, kondisi: 'B'),
      Item(nomorInventaris: '041/HIMFORMA/INVENT/XI/2026', jenisBarang: 'Tiang Bendera', asalBarang: 'INV', merek: '-', jumlah: 1, bahan: 'Kayu', tahunPerolehan: 2025, kondisi: 'B'),
    ];

    for (final item in data) {
      await db.insert(
        'inventaris',
        item.toMap(),
        conflictAlgorithm: ConflictAlgorithm.ignore,
      );
    }
  }

  // MENAMBAHKAN RIWAYAT
  Future<void> catatAktivitas(
    String aktivitas,
    String keterangan,
  ) async {
    final db = await database;

    await db.insert('riwayat_aktivitas', {
      'aktivitas': aktivitas,
      'keterangan': keterangan,
      'waktu': DateTime.now().toString(),
    });
  }

  // TAMBAH BARANG
  Future<int> create(Item item) async {
    final db = await database;

    final id = await db.insert(
      'inventaris',
      item.toMap(),
      conflictAlgorithm: ConflictAlgorithm.abort,
    );

    await catatAktivitas(
      'Tambah Barang',
      'Menambahkan ${item.jenisBarang} sebanyak ${item.jumlah}',
    );

    return id;
  }

  // TAMPILKAN SEMUA BARANG
  Future<List<Item>> readAll() async {
    final db = await database;

    final result = await db.query(
      'inventaris',
      orderBy: 'nomor_inventaris ASC',
    );

    return result.map((map) => Item.fromMap(map)).toList();
  }

  // EDIT BARANG
  Future<int> update(Item item) async {
    final db = await database;

    final hasil = await db.update(
      'inventaris',
      item.toMap(),
      where: 'id = ?',
      whereArgs: [item.id],
    );

    if (hasil > 0) {
      await catatAktivitas(
        'Edit Barang',
        'Mengubah data ${item.jenisBarang}',
      );
    }

    return hasil;
  }

  // HAPUS BARANG
  Future<int> delete(int id) async {
    final db = await database;

    final data = await db.query(
      'inventaris',
      where: 'id = ?',
      whereArgs: [id],
    );

    if (data.isEmpty) return 0;

    final namaBarang = data.first['jenis_barang'].toString();

    final hasil = await db.delete(
      'inventaris',
      where: 'id = ?',
      whereArgs: [id],
    );

    if (hasil > 0) {
      await catatAktivitas(
        'Hapus Barang',
        'Menghapus barang $namaBarang',
      );
    }

    return hasil;
  }
}
