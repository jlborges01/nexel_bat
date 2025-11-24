//
//
//
//
import 'package:nexel/comunicacao_api/api_get.dart';
import 'package:nexel/main.dart';

//
//
//
//--------------------------------------------------
Future<String> getBuscarCadastroEquipamento({required String codRecordWorkcenter }) async {
  //
  String retorno = '';
  //
  try {
    //
    // json que será enviado para a API
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
      "codRecordWorkcenter": codRecordWorkcenter,
    };

    //
    // monta a url
    String url = '/nexel/cadastros/listaequipamentos';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiGet(bodySend, url, usuario.token ?? '', false);

    return respostaServidor;
    //
  } catch (e) {
    print('erro getListaEquipamentos: $e');
    retorno = 'erro';
  }

  return retorno;
}
