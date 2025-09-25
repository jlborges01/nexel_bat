//
//
//
//
import 'package:nexel/main.dart';
import 'package:get/get.dart';
import 'package:nexel/screens/screen_splash/methods/screen_splash_valida_token.dart';

//
//
//
void validarPreferencias() async {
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
      if (await validarTokenAtivo()) {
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
