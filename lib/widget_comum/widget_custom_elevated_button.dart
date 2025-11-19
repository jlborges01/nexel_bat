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
  required String texto, //
}) {
  //
  return ElevatedButton(
    onPressed: funcao,
    style: ButtonStyle(
      shape: MaterialStateProperty.all<RoundedRectangleBorder>(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
      ),
      backgroundColor: MaterialStateProperty.all(Globais.corAppBar),
      foregroundColor: MaterialStateProperty.all(Colors.white),
    ),
    child: Text(texto, style: TextStyle(fontSize: 16)),
  );
  //
}
