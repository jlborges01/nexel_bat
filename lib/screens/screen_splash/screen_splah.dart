//
//
//
//
import 'package:flutter/material.dart';
import 'package:nexel/widget_comum/widget_comun.dart';
import 'package:nexel/screens/screen_splash/controller/screen_splash_valida_preferencias.dart';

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
      validarPreferencias();
    });
    //
  }

  //
  //
}
