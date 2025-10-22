//
//
//
//
import 'package:flutter/painting.dart';
import 'package:get/get.dart';
import 'package:nexel/utils/variaveis_globais.dart';

//
//
//
//
Future<void> atualizarLocale() async {
  try {
    Get.updateLocale(Locale(Globais.idiomaLanguageCode, Globais.idiomaCountryCode));
  } catch (exception) {
    print(exception.toString());
  }
}
