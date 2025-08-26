//
//
//
//
import 'package:nexel/comunicacao_api/api_get.dart';
import 'package:nexel/models/model_usuario.dart';

//
//
//
Future<String> pesquisarNovoChamado(Usuario usuario) async {
  try {
    //
    // json que será enviado para a API
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
    };

    //
    // monta a url
    String url = '/nexel/usuario/getchamado';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiGet(
      bodySend,
      url,
      usuario.token ?? '',
    );

    //
    // resposta com erro
    if (respostaServidor == 'erro') {
      print('erro ao buscar novo chamado');
      return 'erro';
    }

    return respostaServidor;
  } catch (e) {
    print('erro _pesquisarNovoChamado(): $e');
  }
  //
  return '';
  //
}
