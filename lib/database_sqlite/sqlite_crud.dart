//
//
//
import 'package:sqflite/sqflite.dart';
import 'sqlite_connection_factory.dart';

//
//
//
class SqliteCrud {
  //
  //
  //
  static Future<void> criarTabelaSqlite(String sql) async {
    try {
      //
      var conn = await SqLiteConnectionFactory().openConnection();

      final rs = conn.batch();
      // criar a tabela de language
      rs.execute(sql);

      rs.commit();

      print('tabela criada com sucesso');
      //
    } catch (exception) {
      print('erro ao criar: ${exception.toString()}');
    }
  }

  //
  //
  //
  static Future<dynamic> selectSqlite({
    required String sql,
    required List<dynamic> parametros, //
  }) async {
    //
    try {
      //
      var conn = await SqLiteConnectionFactory().openConnection();
      var result = await conn.rawQuery(sql, parametros);
      //
      return result;
      //
    } on DatabaseException catch (e) {
      if (e.isNoSuchTableError()) {
        print('A tabela não existe.');
      } else {
        print('DatabaseException: ${e.toString()}');
      }
    } catch (exception) {
      print('erro inesperado ao selecionar registros: ${exception.toString()}');
    }
    return 'erro';
    //
  }

  //
  //
  //
  static Future<String> insertSqlite(
    String nomeTabela,
    String sql,
    List<dynamic> parametros,
  ) async {
    String retorno = 'erro';

    try {
      //
      var conn = await SqLiteConnectionFactory().openConnection();
      //
      await conn.rawInsert(sql, parametros);
      //
      print('registro inserido com sucesso na $nomeTabela');
      //
      retorno = 'sucesso';
      //
    } on DatabaseException catch (e) {
      if (e.isUniqueConstraintError()) {
        print('registro já existe na tabela $nomeTabela.');
      } else {
        print('DatabaseException ao selecionar $nomeTabela: ${e.toString()}');
      }
    } catch (exception) {
      print('erro generico: ${exception.toString()}');
    }

    return retorno;
  }

  //
  //
  //
  static Future<String> deleteRawSqlite(
    String nomeTabela,
    String sql,
    List<dynamic> parametros,
  ) async {
    //
    String retorno = 'erro';
    //
    try {
      //
      var conn = await SqLiteConnectionFactory().openConnection();
      //
      await conn.rawDelete(sql, parametros);
      //
      print('registro excluido com sucesso na $nomeTabela');
      //
      retorno = 'sucesso';
      //
    } on DatabaseException catch (e) {
      print('DatabaseException ao excluir registro: $nomeTabela: ${e.toString()}');
    } catch (exception) {
      print('erro generico: ${exception.toString()}');
    }

    return retorno;
  }

  //
  //
  //
  static Future<String> deleteSqlite(
    String nomeTabela, //
  ) async {
    //
    String retorno = 'erro';
    //
    try {
      //
      var conn = await SqLiteConnectionFactory().openConnection();
      //
      await conn.delete(nomeTabela);
      //
      print('registro excluido com sucesso na $nomeTabela');
      //
      retorno = 'sucesso';
      //
    } on DatabaseException catch (e) {
      print('DatabaseException ao excluir registro: $nomeTabela: ${e.toString()}');
    } catch (exception) {
      print('erro generico: ${exception.toString()}');
    }

    return retorno;
  }

  //
  //
  //
  static Future<String> updateSqlite(
    String nomeTabela,
    String sql,
    List<dynamic> parametros,
  ) async {
    //
    String retorno = 'erro';
    //
    try {
      //
      var conn = await SqLiteConnectionFactory().openConnection();
      //
      await conn.rawUpdate(sql, parametros);
      //
      print('registro atualizado com sucesso na $nomeTabela');
      //
      retorno = 'sucesso';
      //
    } on DatabaseException catch (e) {
      print('DatabaseException ao atualizar registro: $nomeTabela: ${e.toString()}');
    } catch (exception) {
      print('erro generico: ${exception.toString()}');
    }

    return retorno;
  }

  //
  //
  //
}
