//
//
//
//
import 'dart:convert';
import 'package:get/get.dart';
import 'package:nexel/comunicacao_api/api_get.dart';
import 'package:nexel/main.dart';
import 'package:nexel/models/model_fabrica.dart';
import 'package:nexel/utils/variaveis_globais.dart';

//
//
//
//
void buscarListaFabricas() async {
  //
  // json que será enviado para a API
  var bodySend = {
    "nomeDevice": usuario.nomeDevice,
    "ipDevice": usuario.ipDevice,
    "codRecordUser": usuario.codRecord,
  };

  //
  // monta a url
  String url = '/nexel/usuario/fabricas';

  //
  // aguarda a resposta da API
  String respostaServidor = await chamarApiGet(
    bodySend,
    url,
    usuario.token ?? '',
  );

  //
  // resposta com erro
  if (respostaServidor == 'erro' || respostaServidor == '[]') {
    Get.toNamed('/nenhumafabrica');
    return;
  }

  //
  List<dynamic> jsonFabricas = json.decode(respostaServidor);

  //
  if (jsonFabricas.isNotEmpty) {
    //
    Globais.listaFabricas.clear();

    for (var fabrica in jsonFabricas) {
      Globais.listaFabricas.add(
        Fabricas(fabrica['cod_record_fabrica'], fabrica['des_fabrica']),
      );
    }

    if (Globais.listaFabricas.length > 1) {
      //
      // tudo foi validado.. move para a tela para selecionar a fábrica
      print('vai chamar a tela para selecionar a fábrica');
      //
      Get.toNamed('/fabricas');
      //
      return;
    } else {
      //
      // atualiza os campos referente à fabrica que foi selecionada
      usuario.codRecordFabrica = Globais.listaFabricas[0].codRecord;
      usuario.desFabrica = Globais.listaFabricas[0].desFabrica;

      //
      // tudo foi validado.. move para a tela principal
      Get.toNamed('/home');

      //
      return;
    }
    //
  }
  //
}
