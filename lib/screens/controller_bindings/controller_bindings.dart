import 'package:get/get.dart';
import 'package:nexel/screens/screen_chat/methods/controller_chat_lista.dart';

class GlobalBindings extends Bindings {
  @override
  void dependencies() {
    // Se quer viver durante todo o app:
    //Get.put<ControllerChat>(ControllerChat(), permanent: true);

    // Alternativa (economiza memória, recria quando necessário):
    Get.lazyPut<ControllerChat>(() => ControllerChat(), fenix: true);
  }
}
