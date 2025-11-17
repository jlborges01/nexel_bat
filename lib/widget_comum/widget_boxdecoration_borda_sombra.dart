//
//
//
//-----------------------------------------------------
import 'package:flutter/material.dart';

//
//
//
//-----------------------------------------------------
BoxDecoration boxDecorationBordaSombra({Color? corPreenchimento = Colors.white}) {
  return BoxDecoration(
    color: corPreenchimento,
    borderRadius: BorderRadius.circular(16), // borda arredondada
    border: Border.all(color: Colors.grey.shade300), // opcional
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.16),
        offset: const Offset(2, 2), // sombra direita e embaixo
        blurRadius: 12,
        spreadRadius: 0,
      ),
    ],
  );
}
