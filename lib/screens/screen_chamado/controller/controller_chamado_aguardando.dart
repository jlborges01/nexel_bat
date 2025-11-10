//
//
//
//
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/main.dart';
import 'package:nexel/utils/variaveis_globais.dart';

//
//
//
//
class ControllerChamadoAguardando extends GetxController {
  //
  //
  static ControllerChamadoAguardando get to => Get.find();

  //
  //
  TextEditingController comentarioController = TextEditingController();

  //
  //
  //
  @override
  void onInit() {
    super.onInit();
    print('onInit');
  }

  //
  //
  //
  @override
  void onClose() {
    print('close');
    super.onClose();
  }



  //
  //
  //
}
