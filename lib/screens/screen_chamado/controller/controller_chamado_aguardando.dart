//
//
//
//
import 'package:flutter/material.dart';
import 'package:get/get.dart';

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
