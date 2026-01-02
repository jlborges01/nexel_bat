//
//
//
//
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/screens/screen_chamado/controller/controller_chamado.dart';
import 'package:nexel/screens/screen_chamado/widget_comuns/widget_barra_superior_comandos.dart';
import 'package:nexel/screens/screen_chamado/widget_comuns/widget_detalhe_chamado_selecionado.dart';
import 'package:nexel/screens/screen_chamado/widget_comuns/widget_dialog_filtro_chamado.dart';
import 'package:nexel/screens/screen_chamado/widget_comuns/widget_lista_chamados.dart';
import 'package:nexel/utils/variaveis_globais.dart';

import '../../widget_comum/widget_texto_simples.dart';

//
//
var larguraTela = 0.0;
var alturaTela = 0.0;

//
//
class ScreenListaChamado extends StatelessWidget {
  const ScreenListaChamado({super.key});

  //
  //
  //
  @override
  Widget build(BuildContext context) {
    //
    larguraTela = MediaQuery.of(context).size.width;
    alturaTela = MediaQuery.of(context).size.height;

    print('largura da tela = [$larguraTela]');
    //
    return GetBuilder<ControllerChamado>(
      init: ControllerChamado(nomeTelaChamando: 'ScreenListaChamado'),
      builder: (ctl) => Scaffold(
        backgroundColor: Globais.corBackgroundScaffold,
        //appBar: appBar(context),
        body: Column(
          children: [
            //
            appBarPersonalizado(context),
            //
            larguraTela <= 880
                ? Expanded(child: listaChamadoDispositivoVertical())
                : Expanded(child: listaChamadoDispositivoTablet(context)),
          ],
        ),
      ),
    );
    //
  }

  //
  //
  //
  Widget listaChamadoDispositivoVertical() {
    return listaChamados();
  }

  //
  //
  //
  Widget listaChamadoDispositivoTablet(BuildContext context) {
    //
    return Row(
      mainAxisSize: MainAxisSize.max,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // lista de chamados
        Container(
          height: double.infinity,
          width: 500,
          padding: EdgeInsets.only(top: 15.0),
          child: listaChamados(), //
        ),
        // separacao
        Container(color: Colors.grey, width: 1),
        // detalhe dos chamados
        Expanded(
          child: Column(
            children: [
              //
              barraSuperiorComandos(context),

              //
              Divider(height: 1, color: const Color.fromARGB(255, 202, 201, 201)),
              //
              Expanded(
                child: Container(
                  color: Colors.white,
                  padding: EdgeInsets.only(left: 20.0, top: 5.0, right: 20.0),
                  child: detalheChamadoSelecionado(), //
                ),
              ),
              //Expanded(child: Container(color: Colors.amber,))
              //
            ],
          ),
        ),
      ], //
    );
  }



  //
  //
  //
  Widget appBarPersonalizado(BuildContext context) {
    return Container(
      height: 75,
      decoration: BoxDecoration(
        color: Globais.corAppBar,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2), // cor e opacidade da sombra
            offset: const Offset(0, 4), // deslocamento: 0 no eixo X, 4 no eixo Y (sombra pra baixo)
            blurRadius: 3, // suaviza a sombra
            spreadRadius: 0, // controla o quanto a sombra se espalha
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.only(top: 35.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(width: 15),
            IconButton(
              onPressed: () {
                Get.back();
              },
              icon: const Icon(Icons.arrow_back),
              color: Colors.white,
            ),
            SizedBox(width: 5),
            TextoSimples(
              texto: 't_117'.tr,
              tamanho: 18,
              cor: Colors.white, //
            ),
            Expanded(child: SizedBox(width: 1)),
            IconButton(
              onPressed: () {
                Get.find<ControllerChamado>().carregarListaChamados();
              },
              icon: Icon(
                Icons.refresh,
                size: 25,
                color: Colors.white, //
              ),
            ),
            IconButton(
              onPressed: () => abrirDialogFiltroStatus(context),
              icon: Icon(
                Icons.filter_alt,
                size: 25,
                color: Colors.white, //
              ),
            ),
            SizedBox(width: 15),
          ],
        ),
      ), //
    );
  }

  //
  //
  //
}
