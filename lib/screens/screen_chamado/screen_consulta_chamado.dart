//
//
//
//
// ignore_for_file: use_build_context_synchronously

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/comunicacao_api/get/get_busca_codigo_chat_chamado.dart';
import 'package:nexel/screens/screen_chamado/controller/controller_chamado.dart';
import 'package:nexel/screens/screen_chamado/widget_comuns/widget_barra_superior_comandos.dart';
import 'package:nexel/screens/screen_chamado/widget_comuns/widget_detalhe_chamado_selecionado.dart';
import 'package:nexel/utils/variaveis_globais.dart';

import '../../widget_comum/widget_texto_simples.dart';

//
//
//
//------------------------------------------------
class ScreenConsultaChamado extends StatelessWidget {
  const ScreenConsultaChamado({super.key});

  //
  //
  //--------------------------------------------
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      onPopInvoked: (didPop) {
        if (didPop) {
          Get.find<ControllerChamado>().carregarListaChamados();
        }
      },
      child: Scaffold(
        backgroundColor: Globais.corBackgroundScaffold,
        body: Column(
          children: [
            appBarPersonalizado(context),
            SizedBox(height: 10),
            barraSuperiorComandos(context),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(left: 20.0, right: 20.0),
                child: detalheChamadoSelecionado(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  //
  //
  //--------------------------------------------------------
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
                Get.find<ControllerChamado>().carregarListaChamados();
                Get.back();
              },
              icon: const Icon(Icons.arrow_back),
              color: Colors.white,
            ),
            SizedBox(width: 5),
            TextoSimples(texto: 't_126'.tr, tamanho: 18, cor: Colors.white),
            Expanded(child: SizedBox()),
            GetBuilder<ControllerChamado>(
              builder: (ctl) => IconButton(
                onPressed: () async {

                  print('clicou para adicionar novo chat ao chamado ${Globais
                      .codRecordChamadoCriado}');

                  String codigoChat = await getBuscarCodigoChatChamado(
                    inCodRecordChamado: Globais.codRecordChamadoCriado,
                  );

                  if( codigoChat == '' ){
                    AwesomeDialog(
                      context: context,
                      dialogType: DialogType.question,
                      width: 500,
                      headerAnimationLoop: false,
                      animType: AnimType.rightSlide,
                      showCloseIcon: true,
                      closeIcon: const Icon(Icons.close_fullscreen_outlined),
                      title: '',
                      desc: 't_184'.tr,
                      onDismissCallback: (type) {},
                      btnCancelOnPress: () {
                        print('cancelar criar novo chat');
                      },
                      btnOkOnPress: () async {
                        await ctl.adicionarNovoChatAoChamadoSelecionado();
                      },
                      btnCancelText: 't_009'.tr,
                      btnOkText: 't_008'.tr,
                    ).show();
                  }else{
                    Get.toNamed('/listachat');
                  }

                },
                icon: Icon(
                  Icons.message_outlined,
                  size: 25,
                  color: Colors.white, //
                ),
              ),
            ),
            SizedBox(width: 10),
          ],
        ),
      ), //
    );
  }

  //
  //
  //
}
