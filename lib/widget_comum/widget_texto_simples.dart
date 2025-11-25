
//
//
//--------------------------------------------------
import 'package:flutter/material.dart';


//
//
//--------------------------------------------------
class TextoSimples extends StatelessWidget {
  final String texto;
  final double tamanho;
  final Color cor;
  final bool bold;

  const TextoSimples({
    super.key,
    required this.texto,
    required this.tamanho,
    this.cor = Colors.black,
    this.bold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      texto,
      style: TextStyle(
        fontFamily: 'Roboto-Light',
        fontSize: tamanho,
        fontWeight: !bold ? FontWeight.normal : FontWeight.bold,
        color: cor,
      ),
    );
  }
}