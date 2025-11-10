//
//
//
//
import 'package:nexel/comunicacao_api/api_get.dart';
import 'package:nexel/main.dart';

//
//
//
//------------------------------------------------
Future<String> getListaChamadoChatUsuario({
  required String chatSelecionadoCodRecord,
  required String ultimoCodRecordMensagemUsuario,
  //
}) async {
  //
  String retorno = '';

  try {
    //
    // json que será enviado para a API
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
      "codRecordChat": chatSelecionadoCodRecord,
      "codRecordMensagem": ultimoCodRecordMensagemUsuario,
    };

    //
    // monta a url
    String url = '/nexel/usuario/listamensagenschatusuario';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiGet(bodySend, url, usuario.token ?? '', false);

    return respostaServidor;
    //
  } catch (e) {
    print('erro getListaEstrutura: $e');
    retorno = 'erro';
  }

  return retorno;
}
