//
//
//
//
import 'package:nexel/comunicacao_api/api_get.dart';
import 'package:nexel/main.dart';

//
//
//
// busca novos chamados para o usuario
Future<String> getBuscarCodigoChatChamado({required String  inCodRecordChamado}) async {
  //
  try {
    //
    // json que será enviado para a API
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord, //
      "codRecordChamado": inCodRecordChamado,
    };

    //
    // monta a url
    String url = '/nexel/chamado/getchat';

    //
    String respostaServidor = await chamarApiGet(bodySend, url, usuario.token ?? '', false);

    if (respostaServidor == 'autenticacao_token' || respostaServidor == 'erro') {
      //
      return '';
      //
    }

    //
    return respostaServidor;

    //
  } catch (e) {
    print('erro getBuscarNovosChamados(): $e');
    return 'erro';
  }
  //
}
