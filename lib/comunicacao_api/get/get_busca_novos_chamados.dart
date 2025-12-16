//
//
//
//
import 'package:nexel/comunicacao_api/api_get.dart';
import 'package:nexel/servico_background/on_start/servicos_on_start_android.dart';

//
//
//
// busca novos chamados para o usuario
Future<String> getBuscarNovosChamados() async {
  //
  try {
    //
    // json que será enviado para a API
    var bodySend = {
      "nomeDevice": nomeDevice,
      "ipDevice": ipDevice,
      "codRecordUser": codRecordUser, //
    };

    //
    // monta a url
    String url = '/nexel/usuario/novochamado';

    //
    String respostaServidor = await chamarApiGet(bodySend, url, token, false);

    print('respostaServidor novos chamados: $respostaServidor');

    //
    return respostaServidor;

    //
  } catch (e) {
    print('erro getBuscarNovosChamados(): $e');
    return 'erro';
  }
  //
}
