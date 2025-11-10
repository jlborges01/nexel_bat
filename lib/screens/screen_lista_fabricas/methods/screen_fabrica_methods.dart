//
//
//
//
import 'package:get/get.dart';
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/comunicacao_api/post/post_atualiza_fabrica_selecionada.dart';
import 'package:nexel/main.dart';
import 'package:nexel/utils/variaveis_globais.dart';

//
//
//
//

void fabricaSelecionada(int index) async {
  //
  try {
    // atualiza os campos referente à fabrica que foi selecionada
    usuario.codRecordFabrica = Globais.listaFabricas[index].codRecord;
    usuario.desFabrica = Globais.listaFabricas[index].desFabrica;
    //
    await postAtualizaFabricaSelecionada();
    //
    Get.offNamed('/home');
    //
  } catch (e) {
    print('erro: [$e]');
  }
}
