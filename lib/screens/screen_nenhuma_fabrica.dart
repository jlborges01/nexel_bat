//
//
//

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/widget_comum/widget_comun.dart';

//
//
//

class ScreenNenhumaFabrica extends StatefulWidget {
  const ScreenNenhumaFabrica({super.key});

  @override
  State<ScreenNenhumaFabrica> createState() => _ScreenNenhumaFabricaState();
}

//
//
//

class _ScreenNenhumaFabricaState extends State<ScreenNenhumaFabrica> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.only(left: 15.0, right: 15.0, top: 60.0),
        children: [
          //
          // logo do sistema
          Image.asset('assets/logo_nexel.png', height: 80),

          //
          // espaçamento
          SizedBox(height: 40),

          //
          // logo da fábrica
          Image.asset('assets/icone-factory.png', height: 140),

          //
          // espaçamento
          SizedBox(height: 30),

          //
          // mensagem de texto
          Center(child: TextoSimples(texto: 't_019'.tr, tamanho: 18)),

          //
          // espaçamento
          SizedBox(height: 30),

          // botão de confirmar
          SizedBox(
            width: MediaQuery.of(context).size.width,
            height: 45,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ButtonStyle(
                shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
                backgroundColor: WidgetStateProperty.all(
                  const Color(0xFF0062C3),
                ),
                foregroundColor: WidgetStateProperty.all(
                  const Color.fromARGB(255, 255, 255, 255),
                ),
              ),
              child: TextoSimples(texto: 't_020'.tr, tamanho: 16), //
            ),
          ),
        ],
      ),
    );
  }
}
