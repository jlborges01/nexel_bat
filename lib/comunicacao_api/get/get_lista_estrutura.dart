


//
//
//
//
import 'package:nexel/comunicacao_api/api_get.dart';
import 'package:nexel/main.dart';

//
//
//
//----------------------------------------------------------
Future<String> getListaEstrutura() async {

  String retorno = '';

  try{

    // json que será enviado para a API
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
      "codRecordFabrica": usuario.codRecordFabrica,
    };

    //
    // monta a url
    String url = '/nexel/chamado/listaestrutura';

    //
    // aguarda a resposta da API
    retorno = await chamarApiGet(bodySend, url, usuario.token ?? '', false);

    //
    // valida a resposta da API
    if (retorno == 'erro') {
      print('erro [$retorno]');
      return 'erro';
    }

    return retorno;
    //
  }catch(e){
    print('erro getListaEstrutura: $e');
    retorno = 'erro';
  }

  return retorno;

}