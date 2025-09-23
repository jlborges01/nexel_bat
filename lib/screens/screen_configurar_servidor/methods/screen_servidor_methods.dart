//
//
//
//
//
//
import 'package:nexel/comunicacao_api/api_teste_servidor.dart';
import 'package:nexel/main.dart';
import 'package:nexel/preferences/preferences_salvar_valor.dart';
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
    await awesomeWarning(context, 't_024'.tr);
    //
    return;
  }

  //
  // dialog de aguarde
  mostrarDialogAguardePersonalizado(context, 't_030'.tr, 't_031'.tr);

  // chama a API para testar se o servidor existe ou não
  String respostaServidor = await chamarApiTesteServidor(ipDigitado);

  //
  if (respostaServidor == 'erro') {
    //
    // ignore: use_build_context_synchronously
    await awesomeWarning(context, 't_016'.tr);
    //
    Get.back();
    //
    return;
  }

  await salvarPreferencesIpServidor('ipServidor', ipDigitado);

  usuario.ipServidor = ipDigitado;

  Get.back();

  //
  Get.toNamed('/login');
  //
}
