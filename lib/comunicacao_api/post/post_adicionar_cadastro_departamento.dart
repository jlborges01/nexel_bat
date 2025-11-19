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
Future<String> postAdicionarDepartamento({
  required String codRecordFabrica ,
  required String descricaoDepartamento
}) async {
  //
  String retorno = '';

  try {
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
      "codRecordFabrica": codRecordFabrica ,
      "desDepartamento" : descricaoDepartamento
    };

    //
    // monta a url
    String url = '/nexel/cadastros/adicionardepartamento';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiPost(bodySend, url, usuario.token ?? '', false);
    //
    return respostaServidor;
    //
  } catch (e) {
    print('erro postAdicionarDepartamento: $e');
    retorno = 'erro';
  }

  return retorno;
}
