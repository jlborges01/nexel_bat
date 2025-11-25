//
//
//
//
//-----------------------------------------------------------------------
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/comunicacao_api/post/post_login.dart';
import 'package:nexel/main.dart';
import 'package:nexel/preferences/preferences_salvar_token.dart';
import 'package:nexel/screens/screen_home/methods/screen_home_buscar_menu.dart';
import 'package:nexel/widget_comum/widget_awesome_warning.dart';
import 'package:nexel/widget_comum/widget_dialog_aguarde.dart';
import 'package:nexel/comunicacao_api/get/get_buscar_lista_fabricas.dart';

//
//
//
//------------------------------------
void validarLogin(BuildContext context, String userController, String passwordController) async {
  //
  if (userController.isEmpty || passwordController.isEmpty) {
    //
    await awesomeWarning(context, 't_012'.tr);
    //
    return;
  }

  //
  mostrarDialogAguardePersonalizado(context, 't_030'.tr, 't_033'.tr);

  //
  bool logSucesso = await chamarApiLoginUsuario(userController, passwordController);

  //
  if (!logSucesso) {
    // ignore: use_build_context_synchronously
    await awesomeWarning(context, 't_017'.tr);
    //
    Get.back();
    //
    return;
  }

  //
  await gravarPreferenceToken(usuario.token ?? '', userController);

  //
  await buscaListaMenuUsuario();

  //
  Get.back();

  //
  // verifica se o usuário está cadastrado em mais de uma fábrica
  // caso tenha só uma ..  já vai pra tela de Home direto
  // caso tenha mais de uma ..  vai para uma tela de seleção da fábrica
  //
  buscarListaFabricas();

  //
}
