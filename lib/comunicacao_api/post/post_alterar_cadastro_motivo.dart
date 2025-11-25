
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
Future<String> postAlterarMotivo({
  required String codRecordMotivo,
  required String descricaoMotivo
}) async {
  //
  String retorno = '';

  try {
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
      "codRecordMotivo": codRecordMotivo,
      "desMotivo": descricaoMotivo
    };

    //
    // monta a url
    String url = '/nexel/cadastros/atualizarmotivo';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiPost(bodySend, url, usuario.token ?? '', false);
    //
    return respostaServidor;
    //
  } catch (e) {
    print('erro postAlterarMotivo: $e');
    retorno = 'erro';
  }

  return retorno;
}
