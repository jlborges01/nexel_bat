//
//
//
//
import 'dart:async';
import 'package:flutter_background_service/flutter_background_service.dart';

//
//
//
//
void enviarSinalTelaAberta() async {

  try {

    while (true) {
      //
      FlutterBackgroundService().invoke('indicarTelaAberta');
      //
      await Future.delayed(Duration(seconds: 1));
    }

  } catch (exception) {
    print(exception.toString());
  }
  
}
