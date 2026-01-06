//
//
//
//
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/main.dart';

//
//
//
//--------------------------------------------------------------
Future<String> postAtualizarChamadoUsuarioNovo({
  required String codRecordChamado,
  required String codRecordNovoUsuario,
}) async {
  //
  try {
    // json que será enviado para a API
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
      "codRecordChamado": codRecordChamado,
      "codRecordNovoUsuario": codRecordNovoUsuario
    };

    //
    // monta a url
    String url = '/nexel/chamado/redirecionarusuario';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiPost(bodySend, url, usuario.token ?? '', false);

    //
    // valida a resposta da API
    if (respostaServidor == 'erro' || respostaServidor == 'falha') {
      return 'erro';
    }

    return respostaServidor;

    //
  } catch (e) {
    print('erro: [$e]');
    return 'erro';
  }
  //
}
