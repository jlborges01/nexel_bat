//
//
//
//
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:get/get.dart';

//
//
//
//
void recebeFalhaToken() async {
  try {
      //
      FlutterBackgroundService().on('token').listen((event) {

        print('passou aqui para registrar sem comunicação');

        Get.offNamed('/semcomunicacao');
      });

  } catch (exception) {
    print(exception.toString());
  }
}
