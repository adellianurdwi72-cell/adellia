import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'student_model.dart';

class DBHelper {
  static final DBHelper _instance = DBHelper._internal();
  factory DBHelper() => _instance;
  DBHelper._internal();

  static Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'ppdb.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE students (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nisn TEXT,
            namaLengkap TEXT,
            jenisKelamin TEXT,
            agama TEXT,
            tempatTanggalLahir TEXT,
            nik TEXT,
            noHp TEXT,
            jalan TEXT,
            rtRw TEXT,
            dusun TEXT,
            desa TEXT,
            kecamatan TEXT,
            kabupaten TEXT,
            provinsi TEXT,
            kodePos TEXT,
            namaAyah TEXT,
            namaIbu TEXT,
            namaWali TEXT,
            alamatOrtu TEXT
          )
        ''');
      },
    );
  }

  Future<int> insertStudent(Student s) async {
    final db = await database;
    print("DEBUG INSERT: ${s.toMap()}"); // cek data sebelum masuk DB
    return await db.insert('students', s.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<List<Student>> getStudents() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('students');
    print("DEBUG GET: $maps"); // cek data hasil ambil
    return List.generate(maps.length, (i) => Student.fromMap(maps[i]));
  }

  Future<int> updateStudent(Student s) async {
    final db = await database;
    return await db.update(
      'students',
      s.toMap(),
      where: 'id = ?',
      whereArgs: [s.id],
    );
  }

  Future<int> deleteStudent(int id) async {
    final db = await database;
    return await db.delete(
      'students',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
