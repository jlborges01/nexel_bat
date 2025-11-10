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
import 'package:nexel/comunicacao_api/post/post_criar_novo_usuario.dart';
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
      //
      final senhaCriptografada = sha256
          .convert(utf8.encode(senhaController.text.trim()))
          .toString();
      //
      String respostaServidor = await postCriarNovoUsuario(
        loginController: loginController.text.trim(),
        nomeController: nomeController.text.trim(),
        emailController: emailController.text.trim(),
        senhaCriptografada: senhaCriptografada,
        usuarioAtivoCadastrar: usuarioAtivoCadastrar ? '1' : '0',
      );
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
      //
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
