//
//
//
//
import 'package:get/get.dart';
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/main.dart';
import 'package:nexel/utils/variaveis_globais.dart';

//
//
//
//

void fabricaSelecionada(int index) async {
  try {
    // atualiza os campos referente à fabrica que foi selecionada
    usuario.codRecordFabrica = Globais.listaFabricas[index].codRecord;
    usuario.desFabrica = Globais.listaFabricas[index].desFabrica;

    //
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
      "codFabrica": '',
      "desFabrica": usuario.desFabrica,
    };

    //
    // monta a url
    String url = '/nexel/log/fabrica';

    //
    chamarApiPost(bodySend, url, usuario.token ?? '', false);

    //
    Get.toNamed('/home');
    //
  } catch (e) {
    print('erro: [$e]');
  }
}
