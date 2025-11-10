

//
//
//
import 'dart:convert';

import 'package:nexel/comunicacao_api/api_get.dart';
import 'package:nexel/main.dart';
import 'package:nexel/utils/variaveis_globais.dart';

//
//
//
Future<void> buscarListaArquivosAnexadosChamado() async {
  //
  try {
    //
    Globais.listaArquivosAnexados.clear();

    if (Globais.chamadoSelecionadoParaConsulta.codRecordChamado == '') {
      return;
    }

    // json que será enviado para a API
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
      "codRecordChamado": Globais.chamadoSelecionadoParaConsulta.codRecordChamado,
    };

    //
    // monta a url
    String url = '/nexel/chamado/listaarquivosanexados';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiGet(bodySend, url, usuario.token ?? '', false);

    //
    // valida a resposta da API
    if (respostaServidor == 'erro') {
      print('erro [$respostaServidor]');
      return;
    }

    List<dynamic> listaArquivos = json.decode(respostaServidor);

    for (int x = 0; x < listaArquivos.length; x++) {
      //
      Globais.listaArquivosAnexados.add(listaArquivos[x]);
      //
    }
    //
  } catch (e) {
    print('erro buscarListaArquivosAnexadosChamado(): $e');
  }
}
