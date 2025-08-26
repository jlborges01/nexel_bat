//
//
//
//
// ignore_for_file: avoid_print, strict_top_level_inference

import 'package:flutter/material.dart';
import 'package:nexel/main.dart';
import 'package:nexel/screens/screen_configurar_servidor.dart';
import 'package:nexel/screens/screen_home.dart';
import 'package:nexel/screens/screen_login.dart';
import 'package:nexel/widget_comum/widget_comun.dart';

//
//
//
class ScreenSplash extends StatefulWidget {
  const ScreenSplash({super.key});

  @override
  State<ScreenSplash> createState() => _ScreenSplashState();
}

//
//
//
class _ScreenSplashState extends State<ScreenSplash> {
  //
  //
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //
      backgroundColor: Colors.white,
      //
      body: Center(
        child: SizedBox(
          width: 200,
          height: 200,
          child: Column(
            children: [
              // logo nexel
              Image.asset('lib/assets/logo_nexel.png', height: 100),

              // espaço
              SizedBox(height: 20),

              // texto loading
              TextoSimples(texto: 'Loading settings...', tamanho: 18),

              // espaço
              SizedBox(height: 20),

              // circular
              CircularProgressIndicator(color: Color(0xFF0062C3)),

              //
            ],
          ),
        ),
      ),
    );
  }

  //
  //
  @override
  void initState() {
    super.initState();
    //
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _carregarPreferencias();
    });
    //
  }

  //
  //
  //
  _carregarPreferencias() async {
    print('codRecord = ${usuario.codRecord}');

    //
    try {
      // caso encontre valores já passa para tela de Login
      // se não encontrar ... deverá solicitar a configuração do servidor
      if (usuario.ipServidor == '') {
        await Navigator.pushReplacement(
          // ignore: use_build_context_synchronously
          context,
          MaterialPageRoute(builder: (context) => ScreenConfigurarServidor()),
        );
      } else {
        if (usuario.codRecord.toString() != '') {
          await Navigator.pushReplacement(
            // ignore: use_build_context_synchronously
            context,
            MaterialPageRoute(builder: (context) => ScreenHome()),
          );
        } else {
          await Navigator.pushReplacement(
            // ignore: use_build_context_synchronously
            context,
            MaterialPageRoute(builder: (context) => ScreenLogin()),
          );
        }
      }
      //
    } catch (e) {
      print('erro _carregarPreferencias(): [$e]');
    }
    //
    //
  }
}
