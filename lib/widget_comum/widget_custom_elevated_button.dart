//
//
//
//---------------------------------------------------------------
import 'package:flutter/material.dart';
import 'package:nexel/utils/variaveis_globais.dart';

//
//
//
//---------------------------------------------------------------
Widget customElevatedButton({
  required VoidCallback funcao,
  required String texto,
  Icon? icone,//
}) {
  //
  return ElevatedButton.icon(
    onPressed: funcao,
    style: ButtonStyle(
      shape: MaterialStateProperty.all<RoundedRectangleBorder>(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
      ),
      backgroundColor: MaterialStateProperty.all(Globais.corAppBar),
      foregroundColor: MaterialStateProperty.all(Colors.white),
    ),
    icon: icone,
    label: Text(texto, style: TextStyle(fontSize: 16)),
  );
  //
}
