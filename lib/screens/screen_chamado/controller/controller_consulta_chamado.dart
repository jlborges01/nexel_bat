//
//
//
//
import 'dart:convert';
import 'package:get/get.dart';
import 'package:nexel/comunicacao_api/api_get.dart';
import 'package:nexel/main.dart';
import 'package:nexel/utils/variaveis_globais.dart';

//
//
//
//
class ControllerConsultaChamado extends GetxController {
  //
  //
  //
  static ControllerConsultaChamado get to => Get.find();

  //
  //
  //
  List<String> listaArquivosAnexados = [];
  bool gerandoLista = true;
  //
  //
  //
  @override
  void onInit() {
    super.onInit();
    buscarListaArquivosAnexadosChamado();
  }

  //
  //
  //
  @override
  void onClose() {
    print('close');
    super.onClose();
  }

  //
  //
  //
  void buscarListaArquivosAnexadosChamado() async {
    //
    try {
      //
      gerandoLista = true;
      //
      listaArquivosAnexados.clear();

      if (Globais.chamadoSelecionadoParaConsulta.codRecordChamado == '') {
        gerandoLista = false;
        update();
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
        listaArquivosAnexados.add(listaArquivos[x]);
        //
      }

      gerandoLista = false;

      update();
      //
    } catch (e) {
      print('erro buscarListaArquivosAnexadosChamado(): $e');
    }
  }
}
