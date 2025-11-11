//
//
//
import 'package:nexel/main.dart';
import 'package:nexel/utils/variaveis_globais.dart';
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
      List<Map<String, Object?>> result = await conn.rawQuery(sql, parametros);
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
    return Null;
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

  static Future<void> excluirChatList(dynamic listaIdExcluir) async {
    try {
      //
      var conn = await SqLiteConnectionFactory().openConnection();
      //
      final placeholders = List.filled(listaIdExcluir.length, '?').join(',');
      await conn.delete(
        'tb_chat_list',
        where: 'cod_record_chat IN ($placeholders)',
        whereArgs: listaIdExcluir.toList(),
      );
      //
    } on DatabaseException catch (e) {
      print('DatabaseException ao excluir registro: ${e.toString()}');
    } catch (exception) {
      print('erro generico: ${exception.toString()}');
    }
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

  //
  //
  //
  static Future<String> insertChatList({required List<dynamic> chatList}) async {
    String retorno = 'erro';

    try {
      //
      var conn = await SqLiteConnectionFactory().openConnection();
      //
      final batch = conn.batch();
      //
      String sql = '';
      //
      for (int x = 0; x < chatList.length; x++) {
        sql = '''
          insert into tb_chat_list 
          ( cod_record_user 
           , cod_record_chat 
           , des_chat
           , ind_grupo
           , nome_exibicao 
           , cod_usuario_exibicao 
           , cod_record_remetente
           , val_mensagem_texto 
           , ind_tipo_mensagem 
           , val_url_arquivo 
           , dtt_record 
           , cod_record_mensagem_resposta 
           , cod_record_chat_mensagem_status 
           , status_se_usuario_ja_leu
           , profile_picture  
           , qtd_mensagens_nao_lidas
           )
          values( ? , ? , ? , ? , ? , ? , ? , ? , ? , ? , ? , ? , ? , ? , ? , ? )
          ON CONFLICT(cod_record_user, cod_record_chat)
          DO UPDATE SET 
            des_chat = excluded.des_chat,
            ind_grupo = excluded.ind_grupo,
            nome_exibicao = excluded.nome_exibicao,
            cod_usuario_exibicao = excluded.cod_usuario_exibicao,
            cod_record_remetente = excluded.cod_record_remetente,
            val_mensagem_texto = excluded.val_mensagem_texto,
            ind_tipo_mensagem = excluded.ind_tipo_mensagem,
            val_url_arquivo = excluded.val_url_arquivo,
            dtt_record = excluded.dtt_record,
            cod_record_mensagem_resposta = excluded.cod_record_mensagem_resposta,
            cod_record_chat_mensagem_status = excluded.cod_record_chat_mensagem_status,
            status_se_usuario_ja_leu = excluded.status_se_usuario_ja_leu,
            profile_picture = excluded.profile_picture,
            qtd_mensagens_nao_lidas = excluded.qtd_mensagens_nao_lidas; 
         ''';
        List<dynamic> parametros = [];
        parametros.add(usuario.codRecord);
        parametros.add(chatList[x]['cod_record_chat']);
        parametros.add(chatList[x]['des_chat']);
        parametros.add(chatList[x]['ind_grupo']);
        parametros.add(chatList[x]['nome_exibicao']);
        parametros.add(chatList[x]['cod_usuario_exibicao']);
        parametros.add(chatList[x]['cod_record_remetente']);
        parametros.add(chatList[x]['val_mensagem_texto']);
        parametros.add(chatList[x]['ind_tipo_mensagem']);
        parametros.add(chatList[x]['val_url_arquivo']);
        parametros.add(chatList[x]['dtt_record']);
        parametros.add(chatList[x]['cod_record_mensagem_resposta']);
        parametros.add(chatList[x]['cod_record_chat_mensagem_status']);
        parametros.add(chatList[x]['status_se_usuario_ja_leu']);
        parametros.add(chatList[x]['profile_picture']);
        parametros.add(chatList[x]['qtd_mensagens_nao_lidas']);
        //
        batch.execute(sql, parametros);
      }
      await batch.commit(noResult: true);
      //
      retorno = 'sucesso';
      //
    } on DatabaseException catch (e) {
      print('DatabaseException ao inserir dados na tb_chat_list: ${e.toString()}');
    } catch (exception) {
      print('erro generico: ${exception.toString()}');
    }

    return retorno;
  }

  //
  //
  //
  static Future<String> insertListaMensagem({required List<dynamic> listaMensagem}) async {
    //
    String retorno = 'erro';

    try {
      //
      var conn = await SqLiteConnectionFactory().openConnection();
      //
      final batch = conn.batch();
      //
      String sql = '';
      //

      for (int x = 0; x < listaMensagem.length; x++) {
        sql = '''
          insert into tb_chat
          ( cod_record_user 
           , cod_record_mensagem 
           , cod_record_chat
           , cod_record_remetente
           , val_mensagem_texto
           , ind_tipo_mensagem 
           , dtt_record 
           , cod_record_mensagem_resposta 
           , cod_record_chat_mensagem_status 
           )
          values( ? , ? , ? , ? , ? , ? , ? , ? , ? )
         ''';

        List<dynamic> parametros = [];
        parametros.add(usuario.codRecord);
        parametros.add(listaMensagem[x]['cod_record'] ?? '');
        parametros.add(listaMensagem[x]['cod_record_chat'] ?? '');
        parametros.add(listaMensagem[x]['cod_record_remetente'] ?? '');
        parametros.add(listaMensagem[x]['val_mensagem_texto'] ?? '');
        parametros.add(listaMensagem[x]['ind_tipo_mensagem'] ?? '');
        parametros.add(listaMensagem[x]['dtt_record'] ?? '');
        parametros.add(listaMensagem[x]['cod_record_mensagem_resposta'] ?? '');
        parametros.add(''); //parametros.add(listaMensagem[x]['cod_record_chat_mensagem_status'] ?? '');
        //
        batch.execute(sql, parametros);

        Globais.codRecordUltimaMensagemLida = listaMensagem[x]['cod_record'];
      }
      await batch.commit(noResult: true);
      //
      return 'sucesso';
      //
    } on DatabaseException catch (e) {
      print('DatabaseException ao inserir dados na tb_chat: ${e.toString()}');
    } catch (exception) {
      print('erro generico: ${exception.toString()}');
    }

    return retorno;
  }
}
