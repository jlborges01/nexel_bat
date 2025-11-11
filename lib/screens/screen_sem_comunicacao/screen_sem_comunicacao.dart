//
//
//
import 'package:flutter/material.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:get/get.dart';
import 'package:nexel/preferences/preferences_limpar.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_comun.dart';

//
//
//
class ScreenSemComunicacao extends StatefulWidget {
  const ScreenSemComunicacao({super.key});

  @override
  State<ScreenSemComunicacao> createState() => _ScreenSemComunicacaoState();
}

//
//
//
class _ScreenSemComunicacaoState extends State<ScreenSemComunicacao> {
  //
  //
  //
  @override
  void initState() {
    super.initState();
    //
    FlutterBackgroundService().invoke('usuario', {
      'ipServidor': '',
      'nomeDevice': '',
      'ipDevice': '',
      'codRecordUser': '',
      'token': '',
    }); //
    //
    limparPreferences();
    //
  }

  //
  //
  //
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  Globais.corBackgroundScaffold,
      body: Center(
        child: Card(
          elevation: 5,
          color: Colors.white,
          child: SizedBox(
            width: 350 ,
            height: 280,
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                children: [
                  //
                  Image.asset('lib/assets/logo_nexel.png', height: 80),
              
                  //
                  SizedBox(height: 20),
              
                  //
                  TextoSimples(texto: 't_129'.tr, tamanho: 20),
              
                  //
                  SizedBox(height: 10),
              
                  //
                  TextoSimples(texto: 't_130'.tr, tamanho: 20),
              
                  //
                  SizedBox(height: 20),
              
                  //
                  SizedBox(
                    width: 300,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Get.toNamed('/login');
                      },
                      label: Text('OK'),
                      style: ButtonStyle(
                        shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                          RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
                        ),
                        backgroundColor: WidgetStateProperty.all(const Color(0xFF0062C3)),
                        foregroundColor: WidgetStateProperty.all(
                          const Color.fromARGB(255, 255, 255, 255),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
