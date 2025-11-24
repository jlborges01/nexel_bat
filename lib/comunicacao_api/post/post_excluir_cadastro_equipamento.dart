//
//
//
//----------------------------------------
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/main.dart';

//
//
//
//----------------------------------------
Future<String> postExcluirEquipamento({
  required String codRecordEquipamento
}) async {
  //
  String retorno = '';

  try {
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
      "codRecordEquipamento": codRecordEquipamento
    };

    //
    // monta a url
    String url = '/nexel/cadastros/excluirequipamento';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiPost(bodySend, url, usuario.token ?? '', false);
    //
    return respostaServidor;
    //
  } catch (e) {
    print('erro postExcluirEquipamento: $e');
    retorno = 'erro';
  }

  return retorno;
}
