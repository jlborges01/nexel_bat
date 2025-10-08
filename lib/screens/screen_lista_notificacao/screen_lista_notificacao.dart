//
//
//
//
import 'dart:typed_data';

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/main.dart';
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
        backgroundColor: Colors.white,
        appBar: appBar(),
        body: ctl.carregando
            ? circular()
            : ctl.erroLeitura
            ? mensagemErroLeitura()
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
                              //
                              final chat = ctl.listaNotificacao[index];

                              if (chat.tipoNotificacao == 'texto' ||
                                  chat.tipoNotificacao == 'imagem') {
                                return notificacaoMensagem(chat);
                              } else if (chat.tipoNotificacao == 'chamado') {
                                return notificacaoChamado(chat);
                              } else {
                                return SizedBox.shrink();
                              }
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
  Widget mensagemErroLeitura() {
    return Center(
      child: ListView(
        children: [
          SizedBox(height: 60),
          Center(child: Icon(Icons.error, size: 50, color: Colors.red)),
          SizedBox(height: 15),
          Center(
            child: TextoSimples(texto: 't_110'.tr, tamanho: 16, cor: Colors.red),
          ),
          SizedBox(height: 15),
        ],
      ),
    );
  }

  //
  //
  //
  //
  Widget notificacaoMensagem(Notificacao chat) {
    //
    return GestureDetector(
      onTap: () async {
        openDialogDetalheNotificacao(chat);
      },
      child: Card(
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
                        Expanded(
                          child: TextoSimples(texto: chat.remetente, tamanho: 15, bold: true),
                        ),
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
      ),
    );
  }

  //
  //
  //
  //
  Widget notificacaoChamado(Notificacao chat) {
    //
    return GestureDetector(
      onTap: () async {
        openDialogDetalheNotificacao(chat);
      },
      child: Card(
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
                        Expanded(
                          child: TextoSimples(texto: chat.remetente, tamanho: 15, bold: true),
                        ),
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

    //
    if (tipoMensagem == 'chamado') {
      //
      return Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(shape: BoxShape.circle),
        child: CircleAvatar(
          backgroundColor: Colors.white,
          child: Icon(Icons.call, color: Colors.blue),
        ),
      );
      //
    }

    return const CircleAvatar(child: Icon(Icons.person));
  }

  //
  //
  //
  Widget buildAvatarNotificacao(Uint8List profilePicture) {
    //
    return Container(
      height: 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: Color.fromRGBO(240, 240, 240, 1), // Cor da borda
          width: 1, // Largura da borda
        ),
      ),
      child: CircleAvatar(backgroundImage: MemoryImage(profilePicture)),
    );
  }

  //
  //
  //
  void openDialogDetalheNotificacao(Notificacao chat) {
    //
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  color: Globais.corAppBar,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextoSimples(
                      texto: 't_109'.tr,
                      tamanho: 14,
                      bold: false,
                      cor: Colors.white,
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 8.0, right: 8.0, top: 10.0, bottom: 8.0),
                  child: Row(
                    children: [
                      buildAvatarNotificacao(chat.profilePicture),
                      SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextoSimples(texto: chat.remetente, tamanho: 17, bold: true),
                          TextoSimples(texto: chat.dataHoraNotificacao, tamanho: 12, bold: false),
                        ],
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SizedBox(
                    width: double.infinity,
                    child: chat.tipoNotificacao == 'texto'
                        ? detalheTipoTexto(chat.mensagem)
                        : detalheTipoImagem(chat.codRecordMensagem),
                  ),
                ),
                Divider(height: 2),
                Center(
                  child: OutlinedButton(
                    child: Text('t_008'.tr),
                    onPressed: () {
                      Get.back();
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
    //
  }

  //
  //
  //
  Widget detalheTipoTexto(String msg) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: TextoSimples(texto: msg, tamanho: 15, bold: false),
      ),
    );
  }

  //
  //
  //
  Widget detalheTipoImagem(String codRecordMensagem) {
    return SizedBox(
      height: 250,
      width: double.infinity,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: CachedNetworkImage(
          imageUrl:
              'http://${usuario.ipServidor}:5000/nexel/usuario/arquivomensagem?cod_record_mensagem=$codRecordMensagem',
          placeholder: (context, url) => Center(
            child: SizedBox(
              height: 30,
              width: 30,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          ),
          errorWidget: (context, url, error) => Icon(Icons.error),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  //
  //
  //

  void teste(Notificacao chat) {
    //
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('t_109'.tr),
          content: Card(
            color: Colors.white,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Divider(height: 2),
                SizedBox(height: 10),
                Row(
                  children: [
                    buildAvatarNotificacao(chat.profilePicture),
                    SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextoSimples(texto: chat.remetente, tamanho: 17, bold: true),
                        TextoSimples(texto: chat.dataHoraNotificacao, tamanho: 12, bold: false),
                        SizedBox(height: 5),
                      ],
                    ),
                  ],
                ),
                Row(
                  children: [
                    SizedBox(width: 50),
                    TextoSimples(texto: chat.mensagem, tamanho: 15, bold: false),
                  ],
                ),
              ],
            ),
          ),
          actions: [
            OutlinedButton(
              child: Text('t_008'.tr),
              onPressed: () {
                Get.back();
              },
            ),
          ],
        );
      },
    );
  }
}
