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
Future<String> postAdicionarFabrica({
  required String descricaoFabrica
}) async {
  //
  String retorno = '';

  try {
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
      "desFabrica": descricaoFabrica
    };

    //
    // monta a url
    String url = '/nexel/cadastros/adicionarfabrica';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiPost(bodySend, url, usuario.token ?? '', false);
    //
    return respostaServidor;
    //
  } catch (e) {
    print('erro postAdicionarFabrica: $e');
    retorno = 'erro';
  }

  return retorno;
}
