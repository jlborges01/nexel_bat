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
class ScreenListaNotificacao extends StatelessWidget {
  ScreenListaNotificacao({super.key});

  //
  //
  //
  final Color corMensagem = const Color.fromARGB(255, 236, 15, 45);
  final Color corChamado = const Color.fromARGB(255, 34, 147, 240);
  final Color corPerformance = const Color.fromARGB(255, 24, 228, 109);

  var largura = 0.0;

  //
  //
  //
  @override
  Widget build(BuildContext context) {
    largura = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 240, 240, 240),
      //appBar: appBar(context),
      body: Column(
        children: [
          appBarPersonalizado(context),
          Expanded(
            child: Row(
              children: [
                //
                SizedBox(width: 400, child: Padding(
                  padding: EdgeInsets.only(left: 10.0, right: 10.0),
                  child: listaChamados(),
                )), //
                Container(color: Colors.grey, width: 5), //
                Expanded(child: Container(color: Colors.green)),
              ], //
            ),
          ),
          //largura >= 880 ? listaChamadoDispositivoTablet() : listaChamadoDispositivoVertical(),
        ],
      ),
    );
  }

  //
  //
  //
  Widget listaChamadoDispositivoTablet() {
    //
    return Row(
      mainAxisSize: MainAxisSize.max,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // lista de chamados
        SizedBox(
          width: 400,
          height: double.infinity,
          child: Container(color: Colors.green), //listaChamados(), //
        ),

        // separacao
        Container(color: Colors.grey, width: 1),

        // detalhe do chamado selecionado
        Container(child: listaDetalheChamadoSelecionado()),
      ],
    );
  }

  //
  //
  //
  Widget listaChamadoDispositivoVertical() {
    return Expanded(child: listaChamados());
  }

  //
  //
  //
  Widget listaChamados() {
    return GetBuilder<ControllerListaNotificacao>(
      init: ControllerListaNotificacao(),
      builder: (ctl) => ctl.carregando
          ? mensagemAguardeGerandoLista()
          : ctl.erroLeitura
          ? mensagemErroLeitura()
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 600),
                child: ListView.separated(
                  itemCount: ctl.listaNotificacao.length,
                  separatorBuilder: (context, index) => SizedBox(height: 10),
                  shrinkWrap: true, // ← diz para ocupar só o espaço necessário
                  //physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    //
                    final chat = ctl.listaNotificacao[index];

                    if (chat.tipoNotificacao == 'texto' || chat.tipoNotificacao == 'imagem') {
                      return notificacaoMensagem(context, chat);
                    } else if (chat.tipoNotificacao == 'chamado') {
                      return notificacaoChamado(context, chat);
                    } else if (chat.tipoNotificacao == 'performance') {
                      return notificacaoPerformance(context, chat);
                    } else {
                      return SizedBox.shrink();
                    }
                  },
                ),
              ),
            ),
    );
  }

  //
  //
  //
  //
  Widget notificacaoMensagem(BuildContext context, Notificacao chat) {
    //
    return GestureDetector(
      onTap: () async {
        Globais.notificacaoSelecionada = chat;
        if (largura < 880) openDialogDetalheNotificacao(context);
      },
      child: SizedBox(
        height: 100,
        child: Card(
          elevation: 3,
          color: Colors.white,
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // borda lateral
                ClipRRect(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(6),
                    bottomLeft: Radius.circular(6),
                  ),
                  child: Container(width: 10, color: corMensagem),
                ),
                // icone para identificar chamado ou mensagem
                _buildAvatar(chat.tipoNotificacao),
                //
                SizedBox(width: 10),
                //
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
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
                              child: TextoSimples(
                                texto: chat.mensagem,
                                tamanho: 12,
                                cor: Colors.grey,
                              ),
                            ),
                            SizedBox(width: 10),
                            //
                            iconeLixeiraExcluirNotificacao(context, chat.codRecordNotificacao),
                            //
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  //
  //
  //
  //
  Widget notificacaoPerformance(BuildContext context, Notificacao chat) {
    //
    return GestureDetector(
      onTap: () async {
        Globais.notificacaoSelecionada = chat;
        if (largura < 880) openDialogDetalheNotificacao(context);
      },
      child: Card(
        elevation: 3,
        color: Colors.white,
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // borda lateral
              ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(6),
                  bottomLeft: Radius.circular(6),
                ),
                child: Container(width: 10, color: corPerformance),
              ),
              // icone para identificar chamado ou mensagem
              _buildAvatar(chat.tipoNotificacao),
              //
              SizedBox(width: 10),
              //
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: TextoSimples(texto: chat.remetente, tamanho: 14, bold: true),
                          ),
                          TextoSimples(texto: chat.dataHoraNotificacao, tamanho: 12),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: TextoSimples(
                              texto: chat.mensagem,
                              tamanho: 12,
                              cor: Colors.grey,
                            ),
                          ),
                          SizedBox(width: 10),
                          //
                          iconeLixeiraExcluirNotificacao(context, chat.codRecordNotificacao),
                          //
                        ],
                      ),
                    ],
                  ),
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
  Widget notificacaoChamado(BuildContext context, Notificacao chat) {
    //
    return GestureDetector(
      onTap: () async {
        Globais.notificacaoSelecionada = chat;
        if (largura < 880) openDialogDetalheNotificacao(context);
      },
      child: Card(
        elevation: 3,
        color: Colors.white,
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(6),
                  bottomLeft: Radius.circular(6),
                ),
                child: Container(width: 10, color: corChamado),
              ),
              _buildAvatar(chat.tipoNotificacao),
              SizedBox(width: 10),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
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
                            child: TextoSimples(
                              texto: 'departamento: [${chat.departamento}]',
                              tamanho: 12,
                              cor: Colors.grey,
                            ),
                          ),
                          SizedBox(width: 10),
                          //
                          iconeLixeiraExcluirNotificacao(context, chat.codRecordNotificacao),
                          //
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: TextoSimples(
                              texto: 'workcenter: [${chat.workcenter}]',
                              tamanho: 12,
                              cor: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: TextoSimples(
                              texto: 'equipamento: [${chat.equipamento}]',
                              tamanho: 12,
                              cor: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: TextoSimples(
                                texto: 'motivo: [${chat.motivo}]',
                                tamanho: 12,
                                cor: Colors.grey,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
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
  Widget iconeLixeiraExcluirNotificacao(BuildContext context, String codRecordNotificacao) {
    return GestureDetector(
      onTap: () {
        excluirNotificacaoIndividual(context, codRecordNotificacao);
      },
      child: Icon(Icons.delete, size: 22, color: Colors.red),
    );
  }

  //
  //
  //
  //
  void excluirNotificacaoIndividual(BuildContext context, String codRecordNotificacao) {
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
  AppBar appBar(BuildContext context) {
    return AppBar(
      backgroundColor: Globais.corAppBar,
      title: TextoSimples(texto: 't_106'.tr, tamanho: 18, cor: Colors.white),
      iconTheme: IconThemeData(color: Colors.white),
      actions: [
        IconButton(
          onPressed: () {
            Get.find<ControllerListaNotificacao>().buscaListaNotificacao();
          },
          icon: Icon(Icons.refresh),
          color: Colors.white,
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
  Widget appBarPersonalizado(BuildContext context) {
    return Container(
      height: 75,
      decoration: BoxDecoration(
        color: Colors.white,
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
              color: Globais.corAppBar,
            ),
            SizedBox(width: 5),
            TextoSimples(texto: 't_106'.tr, tamanho: 18, cor: Globais.corAppBar),
            Expanded(child: SizedBox(width: 1)),
            IconButton(
              onPressed: () {
                Get.find<ControllerListaNotificacao>().buscaListaNotificacao();
              },
              icon: Icon(Icons.refresh),
              color: Globais.corAppBar,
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
              color: Globais.corAppBar,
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
          child: Icon(Icons.message, color: corMensagem, size: 25),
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
          child: Icon(Icons.call, color: corChamado, size: 25),
        ),
      );
      //
    }

    //
    if (tipoMensagem == 'performance') {
      //
      return Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(shape: BoxShape.circle),
        child: CircleAvatar(
          backgroundColor: Colors.white,
          child: Icon(Icons.bar_chart, color: corPerformance, size: 30),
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
  void openDialogDetalheNotificacao(BuildContext context) {
    //
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          backgroundColor: Colors.white,
          child: listaDetalheChamadoSelecionado(),
        );
      },
    );
    //
  }

  //
  //
  //
  Widget listaDetalheChamadoSelecionado() {
    //
    Color corTipo =
        (Globais.notificacaoSelecionada.tipoNotificacao == 'texto' ||
            Globais.notificacaoSelecionada.tipoNotificacao == 'imagem')
        ? corMensagem
        : Globais.notificacaoSelecionada.tipoNotificacao == 'chamado'
        ? corChamado
        : corPerformance;
    //

    return SingleChildScrollView(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              color: corTipo,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextoSimples(texto: 't_109'.tr, tamanho: 14, bold: false, cor: Colors.white),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: 8.0, right: 8.0, top: 10.0, bottom: 8.0),
              child: Row(
                children: [
                  Globais.notificacaoSelecionada.tipoNotificacao == 'performance'
                      ? _buildAvatar(Globais.notificacaoSelecionada.tipoNotificacao)
                      : buildAvatarNotificacao(Globais.notificacaoSelecionada.profilePicture),
                  SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextoSimples(
                        texto: Globais.notificacaoSelecionada.remetente,
                        tamanho: 17,
                        bold: true,
                      ),
                      TextoSimples(
                        texto: Globais.notificacaoSelecionada.dataHoraNotificacao,
                        tamanho: 12,
                        bold: false,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                width: double.infinity,
                child: Globais.notificacaoSelecionada.tipoNotificacao == 'texto'
                    ? detalheTipoTexto(Globais.notificacaoSelecionada.mensagem)
                    : Globais.notificacaoSelecionada.tipoNotificacao == 'imagem'
                    ? detalheTipoImagem(Globais.notificacaoSelecionada.codRecordMensagem)
                    : Globais.notificacaoSelecionada.tipoNotificacao == 'chamado'
                    ? detalheTipoChamado(Globais.notificacaoSelecionada)
                    : detalheTipoPerformance(Globais.notificacaoSelecionada.mensagem),
              ),
            ),
            SizedBox(height: 20),
            Divider(height: 2),
            Center(
              child: ElevatedButton(
                onPressed: () => Get.back(),
                style: ButtonStyle(
                  shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                    RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
                  ),
                  backgroundColor: WidgetStateProperty.all(corTipo),
                  foregroundColor: WidgetStateProperty.all(
                    const Color.fromARGB(255, 255, 255, 255),
                  ),
                ),
                child: Text('t_008'.tr, style: TextStyle(fontSize: 16)),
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
  //
  Widget detalheTipoChamado(Notificacao chat) {
    return Column(
      children: [
        Row(
          children: [
            SizedBox(width: 70, child: TextoSimples(texto: 't_065'.tr, tamanho: 12)),
            TextoSimples(texto: chat.departamento, tamanho: 14, bold: true),
          ],
        ),
        Row(
          children: [
            SizedBox(width: 70, child: TextoSimples(texto: 't_066'.tr, tamanho: 12)),
            TextoSimples(texto: chat.workcenter, tamanho: 14, bold: true),
          ],
        ),
        Row(
          children: [
            SizedBox(width: 70, child: TextoSimples(texto: 't_067'.tr, tamanho: 12)),
            TextoSimples(texto: chat.equipamento, tamanho: 14, bold: true),
          ],
        ),
        Row(
          children: [
            SizedBox(width: 70, child: TextoSimples(texto: 't_068'.tr, tamanho: 12)),
            TextoSimples(texto: chat.motivo, tamanho: 14, bold: true),
          ],
        ),
        SizedBox(height: 20),
      ],
    );
  }

  //
  //
  //
  //
  Widget detalheTipoPerformance(String mensagem) {
    return Column(
      children: [
        Row(children: [TextoSimples(texto: mensagem, tamanho: 14, bold: true)]),
        SizedBox(height: 20),
      ],
    );
  }

  //
  //
  //
  Widget detalheTipoTexto(String mensagem) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: TextoSimples(texto: mensagem, tamanho: 15, bold: false),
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
}
