//
//
//
//
// ignore_for_file: type_literal_in_constant_pattern

import 'dart:convert';
import 'package:get/get.dart';
import 'package:nexel/comunicacao_api/api_get.dart';
import 'package:nexel/comunicacao_api/get/get_buscar_lista_text_translation.dart';
import 'package:nexel/main.dart';
import 'package:nexel/utils/variaveis_globais.dart';

//
//
//
//
Future<void> buscarListaTextTranslation() async {
  //
  try {
    //
    Globais.listaTextTranslation.clear();

    // aguarda a resposta da API
    String respostaServidor = await getBuscarListaTextTranslation();

    //
    // resposta com erro
    if (respostaServidor == 'erro') {
      print('erro ao buscar novas notificaçoes');
    }

    Globais.listaTextTranslation.clear();

    Globais.listaTextTranslation = toGetXTranslations(jsonDecode(respostaServidor));

    Get.addTranslations(Globais.listaTextTranslation);

    //
  } catch (exception) {
    print(exception.toString());
  }
}

Map<String, Map<String, String>> toGetXTranslations(dynamic data) {
  if (data is List) {
    final result = <String, Map<String, String>>{};
    for (final row in data) {
      final locale = row['val_idioma'] as String?;
      final code = row['val_codigo'] as String?;
      final text = row['des_text'] as String?;
      if (locale == null || code == null || text == null) continue;
      result.putIfAbsent(locale, () => {});
      result[locale]![code] = text;
    }
    return result;
  }
  return {};
}
