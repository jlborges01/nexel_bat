//
//
//
import 'package:get/get.dart';
import 'package:nexel/preferences/preferences_limpar.dart';

void logout() async {
  //
  limparPreferences();

  Get.offNamed('/login');

  //
}
