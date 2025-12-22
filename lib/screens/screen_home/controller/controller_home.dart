//
//
//
//-----------------------------------------------------------------
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nexel/comunicacao_api/post/post_adicionar_user_screen.dart';
import 'package:nexel/comunicacao_api/post/post_atualizar_imagem_profile.dart';
import 'package:nexel/main.dart';
import 'package:nexel/preferences/preferences_limpar.dart';
import 'package:nexel/preferences/preferences_salvar_usuario.dart';
import 'package:image/image.dart' as img;


//
//
//
//-----------------------------------------------------------------
class ControllerHome extends GetxController {
  //
  static ControllerHome get to => Get.find();

  Uint8List? profilePicture;
  bool carregandoMenu = false;
  String versaoAtual = '1.0.0';
  TextEditingController controllerSenhaAtual = TextEditingController();
  TextEditingController controllerSenhaNova = TextEditingController();
  TextEditingController controllerSenhaConfirmacao = TextEditingController();

  //
  //--------------------------------------
  @override
  void onInit() {
    super.onInit();
    print('onInit home: $hashCode');
    inicializarVariaveis();
    enviarAtualizacaoScreen(descricaoScreen: 'ScreenHome');
  }

  //
  //
  //----------------------------------------
  @override
  void onClose() {
    print('onClose()');
    super.onClose();
  }

  //
  //
  //---------------------------------------
  void inicializarVariaveis() async {
    //
    profilePicture = base64Decode(usuario.profile.toString());

    // grava os dados do usuario em preferences
    await gravarPreferenceUsuario();

    //
    //await buscaListaMenuUsuario();

    carregandoMenu = false;

    //Globais.menuOptions;
    //
    update();
    //
  }

  //
  //
  //----------------------------------------------------------------------
  Future<void> updateProfilePicture() async {
    //

    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    //
    if (pickedFile != null) {
      //
      final file = File(pickedFile.path);

      //===============================================
      // atualiza profile
      //
      // json que será enviado para a API

      //List<int> imageBytes = await file.readAsBytes();
      String imagemBase64 = await reduzirImagemEConverterBase64(file);

      //
      await postAtualizarImagemProfile(imagemReduzida: imagemBase64);

      //
      usuario.profile = imagemBase64;

      profilePicture = base64Decode(usuario.profile.toString());
      //
      update();

      //
    }
  }

  //
  //
  //
  void logout() async {
    //
    limparPreferences();
    Get.offNamed('/login');
    //
  }

  //
  //
  //
  //-----------------------------------------------------------------------
  Future<String> reduzirImagemEConverterBase64(File file) async {
    // Lê os bytes originais da imagem
    final imageBytes = await file.readAsBytes();

    // Decodifica a imagem (JPEG, PNG, etc.)
    final image = img.decodeImage(imageBytes);
    if (image == null) {
      throw Exception('Não foi possível decodificar a imagem');
    }

    // Redimensiona para 100x100 pixels
    final resized = img.copyResize(image, width: 100, height: 100);

    // Re-encoda a imagem para PNG (ou JPEG se preferir)
    final resizedBytes = img.encodePng(resized);

    // Converte para Base64
    return base64Encode(resizedBytes);
  }
  //
  //
  //
}
