//
//
//
//
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/main.dart';

//
//
//
//
Future<bool> validarTokenAtivo() async {
  //
  //
  if (usuario.codRecord.toString() == '' || usuario.token.toString() == '') {
    return false;
  }

  //
  // json que será enviado para a API
  var bodySend = {
    "nomeDevice": usuario.nomeDevice,
    "ipDevice": usuario.ipDevice,
    "codRecordUser": usuario.codRecord,
  };

  //
  // monta a url
  String url = '/nexel/servidor/testeautenticacao';

  //
  // aguarda a resposta da API
  String respostaServidor = await chamarApiPost(
    bodySend,
    url,
    usuario.token ?? '',
  );

  //
  // resposta com erro
  if (respostaServidor == 'ok' || respostaServidor == '[ok]') {
    return true;
  }

  //
  return false;
}
