//
//
//
import 'package:flutter/material.dart';
import 'package:get/get.dart';

//
//
//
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
        hintStyle: TextStyle(color: Colors.grey),
        suffixIcon: iconeSufixo,
      ),
    );
  }
}

//
//
//
class EntradaDadosPassword extends StatefulWidget {
  final TextEditingController controllerPassword;
  final String labelTextParameter;

  const EntradaDadosPassword({
    super.key,
    required this.controllerPassword,
    this.labelTextParameter = '',
  });

  @override
  State<EntradaDadosPassword> createState() => _EntradaDadosPasswordState();
}

class _EntradaDadosPasswordState extends State<EntradaDadosPassword> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return TextField(
      obscureText: _obscureText,
      controller: widget.controllerPassword,
      decoration: InputDecoration(
        labelText: widget.labelTextParameter,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
          borderSide: BorderSide(color: const Color.fromARGB(255, 181, 182, 182), width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
          borderSide: BorderSide(color: const Color.fromARGB(255, 181, 182, 182), width: 1),
        ),
        filled: true,
        fillColor: Colors.white,
        suffixIcon: GestureDetector(
          onTap: () {
            setState(() {
              _obscureText = !_obscureText;
            });
          },
          child: Icon(_obscureText ? Icons.visibility : Icons.visibility_off),
        ),
      ),
    );
  }
}

//
//
//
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

//
//
//
//
Center mensagemAguardeGerandoLista() {
  return Center(
    child: ListView(
      children: [
        SizedBox(height: 60),
        Center(child: CircularProgressIndicator()),
        SizedBox(height: 15),
        Center(child: TextoSimples(texto: 't_053'.tr, tamanho: 16)),
      ],
    ),
  );
}

//
//
//
//
Widget mensagemErroLeitura() {
  return Center(
    child: ListView(
      children: [
        SizedBox(height: 60),
        Center(child: Icon(Icons.error, size: 50, color: Colors.red)),
        SizedBox(height: 15),
        Center(
          child: TextoSimples(texto: 't_110'.tr, tamanho: 16, cor: Colors.red),
        ),
        SizedBox(height: 15),
      ],
    ),
  );
}
