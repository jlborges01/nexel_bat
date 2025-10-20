//
//
//
//
//
//
import 'package:nexel/comunicacao_api/api_teste_servidor.dart';
import 'package:nexel/main.dart';
import 'package:nexel/preferences/preferences_salvar_valor.dart';
import 'package:nexel/servico_text_translation/atualiza_globais_idioma.dart';
import 'package:nexel/servico_text_translation/buscar_lista_idiomas.dart';
import 'package:nexel/servico_text_translation/text_translation_buscar_lista.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/awesome_warning.dart';
import 'package:nexel/widget_comum/dialog_aguarde.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

//
//
//
//
void salvarConfiguracao(BuildContext context, String ipDigitado) async {
  //
  if (ipDigitado.isEmpty) {
    //
    await awesomeWarning(context, 'IP address cannot be blank');
    //
    return;
  }

  //
  // dialog de aguarde
  mostrarDialogAguardePersonalizado(context, 'Wait', 'trying to connect to server');

  // chama a API para testar se o servidor existe ou não
  String respostaServidor = await chamarApiTesteServidor(ipDigitado);

  //
  if (respostaServidor == 'erro') {
    //
    // ignore: use_build_context_synchronously
    await awesomeWarning(context, 'Server not responding, please provide another address.');
    //
    Get.back();
    //
    return;
  }

  await salvarPreferencesIpServidor('ipServidor', ipDigitado);

  usuario.ipServidor = ipDigitado;

  await buscarListaIdiomas();

  atualizarGlobaisIdioma();

  buscarListaTextTranslation();

  Get.updateLocale(Locale(Globais.idiomaLanguageCode, Globais.idiomaCountryCode));

  Get.back();

  //
  Get.toNamed('/login');
  //
}
