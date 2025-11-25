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
Future<String> postAlterarWorkcenter({
  required String codRecordWorkcenter,
  required String descricaoWorkcenter
}) async {
  //
  String retorno = '';

  try {
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
      "codRecordWorkcenter": codRecordWorkcenter,
      "desWorkcenter": descricaoWorkcenter
    };

    //
    // monta a url
    String url = '/nexel/cadastros/atualizarworkcenter';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiPost(bodySend, url, usuario.token ?? '', false);
    //
    return respostaServidor;
    //
  } catch (e) {
    print('erro postAlterarWorkcenter: $e');
    retorno = 'erro';
  }

  return retorno;
}
