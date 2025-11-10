//
//
//
//------------------------------------------
import 'package:nexel/database_sqlite/sqlite_crud.dart';
import 'package:nexel/main.dart';
import 'package:nexel/utils/variaveis_globais.dart';

//
//
//
//------------------------------------------
Future<void> buscarParametroTamanhoFonteChatSqlite() async {
  //
  try {
    //
    String sql = '''
                    select val_valor 
                    from tb_parameter 
                    where cod_record_user = ? 
                    and val_parameter = ?
                  ''';

    List<dynamic> parametros = [];
    parametros.add(usuario.codRecord);
    parametros.add('chat_font_size');

    var tamanho = await SqliteCrud.selectSqlite(sql: sql, parametros: parametros);

    if (tamanho.isEmpty) {
      sql = '''
            insert into tb_parameter 
            (
              cod_record_user , 
              val_parameter , 
              val_valor 
            )
            values( ? , ? , ? )
        ''';
      parametros = [];
      parametros.add(usuario.codRecord);
      parametros.add('chat_font_size');
      parametros.add(Globais.tamanhoFonteChat);

      await SqliteCrud.insertSqlite('tb_parameter', sql, parametros);
      //
    } else {
      Globais.tamanhoFonteChat = double.parse(tamanho[0]['val_valor']);
      Globais.tamanhoFonteChatTemp = Globais.tamanhoFonteChat;
    }

    //
  } catch (exception) {
    print(exception.toString());
  }
}
