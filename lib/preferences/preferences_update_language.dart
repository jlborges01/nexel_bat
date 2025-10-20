//
//
//
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:shared_preferences/shared_preferences.dart';

//
//
//
// atualiza o idioma na tela... e também na base
// proxima vez que abrir.. já vai abrir com o idioma selecionado
// ignore: strict_top_level_inference
//
void updateLanguage(int indexIdioma) async {
  //

  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();

  prefs.setString('language_code', Globais.idiomaLanguageCode);
  prefs.setString('country_code', Globais.idiomaCountryCode);
  prefs.setString('idioma', Globais.idiomaSelecionado);

  //Get.back();
  Get.updateLocale(
    Locale(
      Globais.idiomaLanguageCode, //
      Globais.idiomaCountryCode,
    ),
  );
  //
}
