//
//
//
//

import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:synchronized/synchronized.dart';

//
//
//
//
class SqLiteConnectionFactory {
  //
  static const int _databaseVersion = 1;
  static const String _databaseName = 'SQLLITE_NEXEL';
  static SqLiteConnectionFactory? _instance;
  Database? _db;
  final _lock = Lock();

  // constructor privado
  SqLiteConnectionFactory._();

  factory SqLiteConnectionFactory() {
    _instance ??= SqLiteConnectionFactory._();
    return _instance!;
  }

  //
  //
  Future<Database> openConnection() async {
    //
    final String databasePath = await getDatabasesPath();
    final String databaseFinalPath = join(databasePath, _databaseName);

    if (_db == null) {
      await _lock.synchronized(() async {
        _db ??= await openDatabase(
          databaseFinalPath,
          version: _databaseVersion, //
        );
      });
    }
    return _db!;
  }

  //
  //
  void closeConnection() {
    _db?.close();
    _db = null;
  }

  //
  //
}
