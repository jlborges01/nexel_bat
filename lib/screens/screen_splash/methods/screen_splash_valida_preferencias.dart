//
//
//
//
import 'package:nexel/main.dart';
import 'package:get/get.dart';
import 'package:nexel/screens/screen_home/methods/screen_home_buscar_menu.dart';
import 'package:nexel/screens/screen_splash/methods/screen_splash_valida_token.dart';
import 'package:nexel/servico_text_translation/atualizar_locale.dart';
import 'package:nexel/servico_text_translation/buscar_lista_idiomas.dart';
import 'package:nexel/servico_text_translation/text_translation_buscar_lista.dart';
import 'package:nexel/servico_text_translation/atualiza_globais_idioma.dart';

//
//
//
Future<void> validarPreferencias() async {
  //
  try {
    //
    // caso encontre valores já passa para tela de Login
    // se não encontrar ... deverá solicitar a configuração do servidor
    //
    if (usuario.ipServidor == '') {
      //
      Get.offNamed('/servidor');
      //
    } else {
      //

      print('buscar lista de translations');
      await buscarListaTextTranslation();

      print('buscar lista de idiomas ');
      await buscarListaIdiomas();

      print('atualizar dados de idioma nas globais ');
      await atualizarGlobaisIdioma();

      print('atualizar locale');
      await atualizarLocale();

      //
      if (await validarTokenAtivo()) {
        //
        //
        await buscaListaMenuUsuario();

        //
        Get.offNamed('/home');
        //
      } else {
        //
        Get.offNamed('/login');
        //
      }
      //
    }
    //
  } catch (e) {
    print('erro _carregarPreferencias(): [$e]');
  }
  //
  //
}
