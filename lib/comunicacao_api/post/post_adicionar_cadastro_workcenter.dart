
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
Future<String> postAdicionarWorkcenter({
  required String codRecordDepartamento ,
  required String descricaoWorkcenter
}) async {
  //
  String retorno = '';

  try {
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
      "codRecordDepartamento": codRecordDepartamento ,
      "desWorkcenter" : descricaoWorkcenter
    };

    //
    // monta a url
    String url = '/nexel/cadastros/adicionarworkcenter';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiPost(bodySend, url, usuario.token ?? '', false);
    //
    return respostaServidor;
    //
  } catch (e) {
    print('erro postAdicionarWorkcenter: $e');
    retorno = 'erro';
  }

  return retorno;
}
