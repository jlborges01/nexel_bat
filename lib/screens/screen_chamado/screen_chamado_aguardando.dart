//
//
//
//
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/comunicacao_api/post/post_chamado_cancelado_pelo_usuario.dart';
import 'package:nexel/comunicacao_api/post/post_chamado_nao_aceito.dart';
import 'package:nexel/screens/screen_chamado/controller/controller_chamado_aguardando.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_boxdecoration_borda_sombra.dart';
import 'dart:math' as math;
import 'package:nexel/widget_comum/widget_comun.dart';

//
//
//
//
class ScreenChamadoAguardando extends StatefulWidget {
  const ScreenChamadoAguardando({super.key});

  @override
  State<ScreenChamadoAguardando> createState() => _ScreenChamadoAguardandoState();
}

//
//
//
//
class _ScreenChamadoAguardandoState extends State<ScreenChamadoAguardando>
    with SingleTickerProviderStateMixin {
  //
  //
  late AnimationController _controller;
  bool loopContadorAguardando = true;
  int tempoAguardandoAtendimento = 60;

  //
  //
  @override
  void initState() {
    _controller = AnimationController(vsync: this, duration: Duration(seconds: 4))..repeat();
    contadorSegundos();
    super.initState();
  }

  //
  //
  @override
  void dispose() {
    _controller.dispose();
    loopContadorAguardando = false;
    super.dispose();
  }

  //
  //
  //
  void contadorSegundos() async {
    //
    while (loopContadorAguardando) {
      //
      setState(() {
        tempoAguardandoAtendimento--;
      });
      //
      if (tempoAguardandoAtendimento <= 0) {
        loopContadorAguardando = false;
        dialogChamadoNaoAceito();
      }
      //
      await Future.delayed(Duration(seconds: 1));
    }
    //
  }

  //
  //
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ControllerChamadoAguardando>(
      init: ControllerChamadoAguardando(),
      builder: (ctl) => Scaffold(
        backgroundColor: Globais.corBackgroundScaffold,
        appBar: _appBar(),
        body: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              margin: EdgeInsets.all(25.0),
              padding: EdgeInsets.all(25.0),
              width: MediaQuery.of(context).size.width < 880 ?
              MediaQuery.of(context).size.width * 0.9
                  : MediaQuery.of(context).size.width * 0.5,
              decoration: boxDecorationBordaSombra(),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  //
                  iconeAnimadoAguardando(),
                  //
                  SizedBox(height: 50),
                  // texto aguardando
                  Center(child: TextoSimples(texto: 't_081'.tr, tamanho: 18)),
                  //
                  SizedBox(height: 25),
                  //
                  textoTempoAguardandoChamadoSerAceito(),
                  //
                  SizedBox(height: 50),
                  // botão cancelar chamado
                  botaoCancelarAjuda(),
                  //
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  //
  //
  //
  Widget textoTempoAguardandoChamadoSerAceito() {
    return Center(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextoSimples(texto: 't_082'.tr, tamanho: 14),
          SizedBox(width: 20),
          TextoSimples(
            texto: '$tempoAguardandoAtendimento',
            tamanho: 18,
            cor: Colors.green,
            bold: true,
          ),
        ],
      ),
    );
  }

  //
  //
  //
  Widget botaoCancelarAjuda() {
    return ElevatedButton(
      onPressed: () {
        if (tempoAguardandoAtendimento <= 0) {
          dialogChamadoNaoAceito();
        } else {
          chamadoCanceladoPeloUsuario();
          Get.back();
        }
      },
      style: ButtonStyle(
        shape: WidgetStateProperty.all<RoundedRectangleBorder>(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
        ),
        backgroundColor: WidgetStateProperty.all(const Color(0xFF0062C3)),
        foregroundColor: WidgetStateProperty.all(const Color.fromARGB(255, 255, 255, 255)),
      ),
      child: Text('t_009'.tr, style: TextStyle(fontSize: 16)),
    );
  }

  //
  //
  //
  Widget iconeAnimadoAguardando() {
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, child) {
        return Transform.rotate(
          angle: _controller.value * 2 * math.pi,
          child: Icon(Icons.hourglass_top, size: 80, color: Colors.orange),
        );
      },
    );
  }

  //
  //
  //
  AppBar _appBar() {
    return AppBar(
      title: TextoSimples(texto: 't_063'.tr, tamanho: 16, cor: Colors.white),
      backgroundColor: Globais.corAppBar,
      iconTheme: IconThemeData(color: Colors.white),
    );
  }

  //
  //
  //
  void dialogChamadoNaoAceito() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setStateDialog) {
            return Dialog(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Container(
                  color: Colors.white,
                  height: 350,
                  child: ListView(
                    children: [
                      //
                      TextoSimples(texto: 't_083'.tr, tamanho: 20),

                      //
                      SizedBox(height: 20),

                      //
                      TextoSimples(texto: 't_084'.tr, tamanho: 16),

                      //
                      SizedBox(height: 12),

                      //
                      textoContadorDecrescente(),

                      //
                      SizedBox(height: 20),

                      //
                      botaoChamadoNaoAceito(),
                      //
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  //
  //
  //
  Widget textoContadorDecrescente() {
    //
    return TextField(
      controller: Get.find<ControllerChamadoAguardando>().comentarioController,
      keyboardType: TextInputType.multiline,
      maxLines: 5,
      minLines: 5,
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        labelText: 't_072'.tr,
        labelStyle: TextStyle(fontSize: 13),
      ),
    );
    //
  }

  //
  //
  //
  Widget botaoChamadoNaoAceito() {
    //
    return ElevatedButton(
      //
      onPressed: () {
        chamadoNaoAceito(
          comentarioController: Get.find<ControllerChamadoAguardando>().comentarioController.text,
        );

        Get.offNamed('/home');
      },
      //
      style: ButtonStyle(
        shape: WidgetStateProperty.all<RoundedRectangleBorder>(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
        ),
        backgroundColor: WidgetStateProperty.all(const Color(0xFF0062C3)),
        foregroundColor: WidgetStateProperty.all(const Color.fromARGB(255, 255, 255, 255)),
      ),
      child: Text('t_008'.tr, style: TextStyle(fontSize: 16)),
    );
    //
  }

  //
  //
}
