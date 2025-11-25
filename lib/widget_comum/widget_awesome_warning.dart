//
//
//
//
import 'package:flutter/material.dart';
import 'package:awesome_dialog/awesome_dialog.dart';

//
//
//
//
Future<void> awesomeWarning(BuildContext context, String message) async {
  return AwesomeDialog(
    context: context,
    dialogType: DialogType.warning,
    width: 500,
    headerAnimationLoop: false,
    animType: AnimType.rightSlide,
    showCloseIcon: true,
    closeIcon: const Icon(Icons.close_fullscreen_outlined),
    title: '',
    desc: message,
    onDismissCallback: (type) {},
    btnOkOnPress: () {},
  ).show();
}
