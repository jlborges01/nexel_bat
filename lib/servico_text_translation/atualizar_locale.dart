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
void atualizarLocale() {
  try {
    Get.updateLocale(Locale(Globais.idiomaLanguageCode, Globais.idiomaCountryCode));
  } catch (exception) {
    print(exception.toString());
  }
}
