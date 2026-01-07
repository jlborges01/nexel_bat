//
//
//
//
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/main.dart';

//
//
//
//--------------------------------------------------
Future<String> postAdicionarNovoChatChamado({
  required String? inCodRecordChamado, //
  required String? inCodRecordUserOrigem,
  required String? inCodRecordUserDestino,
  required String? inDesChat,

}) async {
  String retorno = '';

  try {
    //
    // json que será enviado para a API
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
      "codRecordChamado": inCodRecordChamado,
      "codRecordUserOrigem": inCodRecordUserOrigem,
      "codRecordUserDestino": inCodRecordUserDestino,
      "desChat": inDesChat,
    };

    //
    // monta a url
    String url = '/nexel/chamado/addchat';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiPost(bodySend, url, usuario.token ?? '', true);

    return respostaServidor;

  } catch (e) {
    print('erro getListaEstrutura: $e');
    retorno = 'erro';
  }

  return retorno;
}
