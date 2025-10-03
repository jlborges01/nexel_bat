//
//
//
//
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/models/model_notificacao.dart';
import 'package:nexel/screens/screen_lista_notificacao/controller/controller_lista_notificacao.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_comun.dart';

//
//
//
//
class ScreenListaNotificacao extends StatefulWidget {
  const ScreenListaNotificacao({super.key});

  @override
  State<ScreenListaNotificacao> createState() => _ScreenListaNotificacaoState();
}

//
//
//
//
class _ScreenListaNotificacaoState extends State<ScreenListaNotificacao> {
  //
  //
  //
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ControllerListaNotificacao>(
      init: ControllerListaNotificacao(),
      builder: (ctl) => Scaffold(
        appBar: appBar(),
        body: ctl.carregando
            ? circular()
            : ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 800),
                child: Stack(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: ListView(
                        children: [
                          //
                          SizedBox(height: 10),
                          //
                          ListView.separated(
                            itemCount: ctl.listaNotificacao.length,
                            separatorBuilder: (context, index) => SizedBox(height: 10),
                            shrinkWrap: true, // ← diz para ocupar só o espaço necessário
                            physics: NeverScrollableScrollPhysics(),
                            itemBuilder: (context, index) {
                              final chat = ctl.listaNotificacao[index];

                              return (chat.tipoNotificacao == 'texto' || chat.tipoNotificacao == 'imagem')
                                  ? notificacaoMensagem(ctl.listaNotificacao[index])
                                  : SizedBox();
                            },
                          ),
                        ],
                      ),
                    ),
                    //
                    // icone adicionar novo chat
                    //
                  ],
                ),
              ),
      ),
    );
  }

  //
  //
  //
  //
  Widget notificacaoMensagem(Notificacao chat) {
    //
    return Card(
      elevation: 3,
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.all(10.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildAvatar(chat.tipoNotificacao),
            SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(child: TextoSimples(texto: chat.remetente, tamanho: 15, bold: true)),
                      TextoSimples(texto: chat.dataHoraNotificacao, tamanho: 12),
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: TextoSimples(texto: chat.mensagem, tamanho: 12, cor: Colors.grey),
                      ),
                      SizedBox(width: 10),
                      GestureDetector(
                        onTap: () {
                          excluirNotificacaoIndividual(chat.codRecordNotificacao);
                        },
                        child: Icon(Icons.delete, size: 18, color: Colors.red),
                      ),
                    ],
                  ),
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
  void excluirNotificacaoIndividual(String codRecordNotificacao) {
    AwesomeDialog(
      context: context,
      dialogType: DialogType.question,
      width: 500,
      headerAnimationLoop: false,
      animType: AnimType.rightSlide,
      showCloseIcon: true,
      closeIcon: const Icon(Icons.close_fullscreen_outlined),
      title: '',
      desc: 't_108'.tr,
      onDismissCallback: (type) {},
      btnCancelOnPress: () {},
      btnOkOnPress: () {
        Get.find<ControllerListaNotificacao>().excluirNotificacao(codRecordNotificacao);
      },
      btnCancelText: 't_009'.tr,
      btnOkText: 't_008'.tr,
    ).show();
  }

  //
  //
  //
  Center circular() {
    return Center(
      child: ListView(
        children: [
          SizedBox(height: 60),
          Center(child: CircularProgressIndicator()),
          SizedBox(height: 15),
          Center(child: TextoSimples(texto: 't_053'.tr, tamanho: 16)),
        ],
      ),
    );
  }

  //
  //
  //
  AppBar appBar() {
    return AppBar(
      backgroundColor: Globais.corAppBar,
      title: TextoSimples(texto: 't_106'.tr, tamanho: 18, cor: Colors.white),
      iconTheme: IconThemeData(color: Colors.white),
      actions: [
        GetBuilder<ControllerListaNotificacao>(
          builder: (ctl) => IconButton(
            onPressed: () {
              ctl.buscaListaNotificacao();
            },
            icon: Icon(Icons.refresh),
            color: Colors.white,
          ),
        ),
        IconButton(
          onPressed: () {
            AwesomeDialog(
              context: context,
              dialogType: DialogType.question,
              width: 500,
              headerAnimationLoop: false,
              animType: AnimType.rightSlide,
              showCloseIcon: true,
              closeIcon: const Icon(Icons.close_fullscreen_outlined),
              title: '',
              desc: 't_107'.tr,
              onDismissCallback: (type) {},
              btnCancelOnPress: () {},
              btnOkOnPress: () {
                Get.find<ControllerListaNotificacao>().excluirTodasNotificacao();
              },
              btnCancelText: 't_009'.tr,
              btnOkText: 't_008'.tr,
            ).show();
          },
          icon: const Icon(Icons.delete),
          color: Colors.white,
        ),
      ],
    );
  }

  //
  //
  //
  //
  //
  //
  Widget _buildAvatar(String tipoMensagem) {
    //
    if (tipoMensagem == 'texto' || tipoMensagem == 'imagem') {
      //
      return Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(shape: BoxShape.circle),
        child: CircleAvatar(
          backgroundColor: Colors.white,
          child: Icon(Icons.message, color: Colors.blue),
        ),
      );
      //
    }

    return const CircleAvatar(child: Icon(Icons.person));
  }
}
