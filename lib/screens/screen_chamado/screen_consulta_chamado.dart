//
//
//
//
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/screens/screen_chamado/widget_comuns/widget_comuns_chamado.dart';
import 'package:nexel/widget_comum/widget_comun.dart';

//
//
//
//
class ScreenConsultaChamado extends StatelessWidget {
  const ScreenConsultaChamado({super.key});

  //
  //
  //
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: appBar(),
      body: SingleChildScrollView(
        child: detalheChamadoSelecionado(),
      ),
    );
  }


  //
  //
  //
  AppBar appBar() {
    return AppBar(
      title: TextoSimples(texto: 't_126'.tr, tamanho: 17, cor: Colors.white),
      backgroundColor: const Color(0xFF0062C3),
      iconTheme: IconThemeData(color: Colors.white),
    );
  }

  //
  //
  //
}
