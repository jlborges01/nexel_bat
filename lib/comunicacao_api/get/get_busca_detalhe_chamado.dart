//
//
//
//
import 'package:nexel/comunicacao_api/api_get.dart';
import 'package:nexel/main.dart';
import 'package:nexel/utils/variaveis_globais.dart';

//
//
//
// busca novos chamados para o usuario
Future<String> getBuscarDetalheChamado() async {
  //
  try {
    //
    // json que será enviado para a API
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord, //
      "codRecordFabrica": usuario.codRecordFabrica, //
      "codRecordChamado": Globais.codRecordChamadoCriado,
    };

    //
    // monta a url
    String url = '/nexel/chamado/detalhe';

    //
    String respostaServidor = await chamarApiGet(bodySend, url, usuario.token ?? '',
        false //
    );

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
