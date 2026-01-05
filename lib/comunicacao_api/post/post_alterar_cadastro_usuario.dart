//
//
//
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/main.dart';

//
//
//------------------------------------------------------------------------------
Future<String> postAlterarCadastroUsuario({
  required String inCodRecord,
  required String inUserLogin,
  required String inNomeUsuario,
  required String inEmailUsuario,
  required String inIndActive,
  required String inCodRecordFabrica,
  required String codRecordDepartamento,
  required String codRecordWorkcenter,
}) async {
  //
  try {
    //
    // json que será enviado para a API
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
      "codRecord": inCodRecord,
      "userLogin": inUserLogin,
      "nomeUsuario": inNomeUsuario,
      "email": inEmailUsuario,
      "indActive": inIndActive,
      "codRecordFabrica": inCodRecordFabrica,
      "codRecordDepartamento": codRecordDepartamento,
      "codRecordWorkcenter": codRecordWorkcenter
    };

    //
    // monta a url
    String url = '/nexel/usuario/alterarcadastro';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiPost(bodySend, url, usuario.token ?? '', false);

    //
    // resposta com erro
    if (respostaServidor == 'erro' || respostaServidor == '[]') {
      return 'erro';
    }

    print('respostaServidor: $respostaServidor');

    return respostaServidor;
    //
  } catch (e) {
    print('erro: $e');
    return 'erro';
  }
  //
}
