//
//
//
//
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/main.dart';

//
//
//
//---------------------------------------------------
Future<void> atualizarParametrosUsuario({
  required String codRecordUser,
  required String codRecordParametro,
  required bool indSelecao,
}) async {
  //
  // json que será enviado para a API
  var bodySend = {
    "nomeDevice": usuario.nomeDevice,
    "ipDevice": usuario.ipDevice,
    "codRecordUser": usuario.codRecord,
    "codRecordUserAlterar": codRecordUser,
    "codRecordParametro": codRecordParametro,
    "novoValor": indSelecao ? "1" : "0",
  };

  //
  // monta a url
  String url = '/nexel/usuario/alterarparametrosusuario';

  //
  // aguarda a resposta da API
  String respostaServidor = await chamarApiPost(bodySend, url, usuario.token ?? '', false);

  //
  // resposta com erro
  if (respostaServidor == 'erro' || respostaServidor == '[]') {
    return;
  }
  //
  //
}
