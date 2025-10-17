//
//
//
//
// ignore_for_file: use_build_context_synchronously

import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/main.dart';
import 'package:nexel/widget_comum/awesome_warning.dart';

//
//
//
//
class ControllerAdicionarUsuario extends GetxController {
  //
  static ControllerAdicionarUsuario get to => Get.find();

  //
  //
  //
  final TextEditingController loginController = TextEditingController();
  final TextEditingController nomeController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController senhaController = TextEditingController();

  bool usuarioAtivoCadastrar = false;

  //
  //
  //
  @override
  void onInit() {
    super.onInit();
    print('onInit()');
  }

  //
  //
  //
  @override
  void onClose() {
    print('onClose()');
    super.onClose();
  }

  //
  //
  //
  void cadastrarUsuario(BuildContext context) async {
    //
    try {
      if (loginController.text.trim().isEmpty ||
          nomeController.text.trim().isEmpty ||
          emailController.text.trim().isEmpty ||
          senhaController.text.trim().isEmpty) {
        //
        await awesomeWarning(context, 't_012'.tr);
        return;
        //
      }

      final senhaCriptograda = sha256.convert(utf8.encode(senhaController.text.trim())).toString();

      var bodySend = {
        "nomeDevice": usuario.nomeDevice,
        "ipDevice": usuario.ipDevice,
        "codRecordUser": usuario.codRecord,
        "login": loginController.text.trim(),
        "nome": nomeController.text.trim(),
        "email": emailController.text.trim(),
        "password": senhaCriptograda,
        "active": usuarioAtivoCadastrar ? '1' : '0',
      };

      //
      // monta a url
      String url = '/nexel/usuario/criarnovo';

      //
      // aguarda a resposta da API
      String respostaServidor = await chamarApiPost(bodySend, url, usuario.token ?? '', false);

      //
      // valida a resposta da API
      if (respostaServidor == 'erro') {
        //
        await awesomeWarning(context, 't_015'.tr);
        return;
        //
      }

      //
      // valida a resposta da API
      if (respostaServidor == 'usuário já existe') {
        //
        await awesomeWarning(context, 't_062'.tr);
        return;
        //
      }

      Get.back();
      //
    } catch (e) {
      print('erro cadastro usuario [$e]');
    }
  }

  //
  //
  //
}
