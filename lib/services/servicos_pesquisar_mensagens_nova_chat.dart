//
//
//
import 'package:nexel/comunicacao_api/api_get.dart';
import 'package:nexel/services/servicos_background.dart';

//
//
//
Future<String> pesquisarMensagemNovaChat(String codRecordUser) async {
  //
  try {
    //
    // json que será enviado para a API
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": codRecordUser,
    };

    //
    // monta a url
    String url = '/nexel/usuario/novasnotificacoes';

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
      print('erro ao buscar novas notificaçoes');
      return 'erro';
    }

    return respostaServidor;
  } catch (e) {
    if (e.toString().contains('tatus code of 401')) {
      //limparPreferences();
      //pararServico = true;
    }
    print('erro ao pesquisar mensagem nova [$e]');
  }
  //
  return '';
} //
