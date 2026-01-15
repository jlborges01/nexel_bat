


//
//
//-----------------------------------------
import 'package:flutter/material.dart';


//
//
//-----------------------------------------
class EntradaDadosSimples extends StatelessWidget {
  final TextEditingController controllerServidor;
  final String? textoHint;
  final Color? corPreenchimento;
  final Icon? iconeSufixo;
  final String? labelText;

  const EntradaDadosSimples({
    super.key,
    required this.controllerServidor,
    this.textoHint = '',
    this.corPreenchimento = Colors.white,
    this.iconeSufixo,
    this.labelText,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controllerServidor,
      style: const TextStyle(
        color: Colors.black, // 👈 cor do texto digitado
      ),
      decoration: InputDecoration(
        labelText: labelText,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
          borderSide: BorderSide(color: const Color.fromARGB(255, 181, 182, 182), width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
          borderSide: BorderSide(color: const Color.fromARGB(255, 181, 182, 182), width: 1),
        ),
        filled: true,
        fillColor: corPreenchimento,
        hintText: textoHint,
        suffixIcon: iconeSufixo,
      ),
    );
  }
}

