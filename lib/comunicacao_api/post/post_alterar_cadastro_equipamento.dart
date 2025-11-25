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
Future<String> postAlterarEquipamento({
  required String codRecordEquipamento,
  required String descricaoEquipamento
}) async {
  //
  String retorno = '';

  try {
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
      "codRecordEquipamento": codRecordEquipamento,
      "desEquipamento": descricaoEquipamento
    };

    //
    // monta a url
    String url = '/nexel/cadastros/atualizarequipamento';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiPost(bodySend, url, usuario.token ?? '', false);
    //
    return respostaServidor;
    //
  } catch (e) {
    print('erro postAlterarEquipamento: $e');
    retorno = 'erro';
  }

  return retorno;
}
