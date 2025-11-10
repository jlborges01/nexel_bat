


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
//------------------------------------------------
Future<String> getListaMensagemUsuario() async {
  //
  String retorno = '';

  try {
    //
    // json que será enviado para a API
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
      "codRecordMensagem": Globais.codRecordUltimaMensagemLida,
    };

    //
    // monta a url
    String url = '/nexel/usuario/listamensagensusuario';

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
