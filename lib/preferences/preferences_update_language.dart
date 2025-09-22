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
  Locale locale = Globais.linguagens[indexIdioma]['locale'];

  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();

  prefs.setString('idioma_a', Globais.linguagens[indexIdioma]['idioma']);
  prefs.setString('idioma_b', Globais.linguagens[indexIdioma]['idiomab']);

  Globais.iconeBandeiraSelecionada = Globais.linguagens[indexIdioma]['image'];
  Globais.linguagemSelecionada = '$indexIdioma';

  //Get.back();
  Get.updateLocale(locale);
  //
}
