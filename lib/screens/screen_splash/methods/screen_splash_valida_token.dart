//
//
//
//
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/comunicacao_api/post/post_validar_token.dart';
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

  // aguarda a resposta da API
  String respostaServidor = await postValidarToken();

  //
  // resposta com erro
  if (respostaServidor == 'ok' || respostaServidor == '[ok]') {
    return true;
  }

  //
  return false;
}
