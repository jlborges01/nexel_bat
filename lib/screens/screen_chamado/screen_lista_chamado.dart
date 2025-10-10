//
//
//
//
import 'package:flutter/material.dart';

//
//
//
//
class ScreenListaChamado extends StatefulWidget {
  const ScreenListaChamado({super.key});

  @override
  State<ScreenListaChamado> createState() => _ScreenListaChamadoState();
}

//
//
//
//
class _ScreenListaChamadoState extends State<ScreenListaChamado> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Lista de Chamados')),
      body: Container(color: Colors.amber),
    );
  }
}
