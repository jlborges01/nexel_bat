

//
//
//
//
import 'package:flutter/material.dart';


//
//
//
//
Widget barraInferiorPadraoBAT({required BuildContext context}) {
  return Positioned(
    bottom: 0,
    left: 0,
    right: 0,
    child: //
    SizedBox(
      height: MediaQuery.of(context).size.height > 700 ? 70 : 20,
      width: double.infinity,
      child: Row(
        children: [
          Expanded(flex: 30, child: Container(color: Color(0xFF0E2B63))),
          Expanded(flex: 22, child: Container(color: Color(0xFF004F9F))),
          Expanded(flex: 13, child: Container(color: Color(0xFF00B1EB))),
          Expanded(flex: 8, child: Container(color: Color(0xFFEF7D00))),
          Expanded(flex: 6, child: Container(color: Color(0xFFFFBB00))),
          Expanded(flex: 7, child: Container(color: Color(0xFF50AF47))),
          Expanded(flex: 5, child: Container(color: Color(0xFFAFCA0B))),
          Expanded(flex: 5, child: Container(color: Color(0xFF5A328A))),
          Expanded(flex: 3, child: Container(color: Color(0xFFE72582))),
        ],
      ),
    ),
  );
}
