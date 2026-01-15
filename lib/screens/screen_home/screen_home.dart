//
//
//
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:get/get.dart';
import 'package:nexel/main.dart';
import 'package:nexel/screens/screen_chamado/screen_lista_chamado.dart';
import 'package:nexel/screens/screen_home/controller/controller_home.dart';
import 'package:nexel/screens/screen_home/widget_comum/widget_barra_inferior_padrao_bat.dart';
import 'package:nexel/screens/screen_home/widget_comum/widget_cabecalho_home_horizontal.dart';
import 'package:nexel/screens/screen_home/widget_comum/widget_cabecalho_home_vertical.dart';
import 'package:nexel/screens/screen_home/widget_comum/widget_circular.dart';
import 'package:nexel/screens/screen_home/widget_comum/widget_drawer.dart';
import 'package:nexel/screens/screen_home/widget_comum/widget_grid_menu.dart';
import 'package:nexel/servico_background/servicos_tela_sinal_aberta.dart';
import 'package:nexel/utils/variaveis_globais.dart';

//
//
//------------------------------------------
class ScreenHome extends StatefulWidget {
  const ScreenHome({super.key});

  @override
  State<ScreenHome> createState() => _ScreenHomeState();
}

//
//
//------------------------------------------
class _ScreenHomeState extends State<ScreenHome> {
  //
  //
  //---------------------------------------
  @override
  void initState() {
    super.initState();
    //
    atualizaCodRecordServicoBackground();
    //
    //enviar sinal de tela aberta
    enviarSinalTelaAberta();
    //

    FlutterBackgroundService().on("token").listen((event) {
      Get.offNamed('/semcomunicacao');
    });
  }

  //
  //
  //---------------------------------------
  void atualizaCodRecordServicoBackground() async {
    //
    FlutterBackgroundService().invoke('usuario', {
      'ipServidor': usuario.ipServidor,
      'nomeDevice': usuario.nomeDevice,
      'ipDevice': usuario.ipDevice,
      'codRecordUser': usuario.codRecord,
      'token': usuario.token,
    });
    //
  }

  //
  //
  //---------------------------------------
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent, // Mantém a barra transparente
        statusBarIconBrightness: Brightness.light, // Ícones claros (brancos)
      ),
    );

    //
    largura = MediaQuery.of(context).size.width;

    if (largura > 750) {
      setState(() {
        containerSizelargura = 320;
        containerSizeAltura = 120;
        containerSizeMinwidth = 220;
        gridMenuLeftPadding = 40;
        gridMenuRightPadding = 40;
        deviceHorizontal = true;
      });
    } else {
      setState(() {
        containerSizelargura = 200;
        containerSizeAltura = 120;
        containerSizeMinwidth = 120;
        gridMenuLeftPadding = 10;
        gridMenuRightPadding = 10;
        deviceHorizontal = false;
      });
    }

    deviceHorizontal = largura > 880 && alturaTela > 500;

    return PopScope(
      canPop: false,
      child: GetBuilder<ControllerHome>(
        init: ControllerHome(),
        builder: (ctl) => Scaffold(
          backgroundColor: Globais.corBackgroundScaffold,
          drawer: buildDrawer(context),
          body: Stack(
            children: [
              Column(
                children: [
                  //
                  deviceHorizontal ? cabecalhoHomeHorizontal() : cabecalhoHomeVertical(),

                  //
                  ctl.carregandoMenu ? circular() : gridMenu(context),

                  SizedBox(height: 30,),

                  //
                ],
              ),
              barraInferiorPadraoBAT(context: context),
            ],
          ),
        ),
      ),
    );
  }

  //
  //
}
