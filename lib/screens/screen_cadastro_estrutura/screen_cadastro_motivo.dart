//
//
//----------------------------------------------------------
// ignore_for_file: use_build_context_synchronously

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:nexel/screens/screen_cadastro_estrutura/controller/controller_cadastro_estrutura.dart';
import 'package:nexel/screens/screen_cadastro_estrutura/widget_comuns/widget_aguarde_gerando_lista.dart';
import 'package:nexel/screens/screen_cadastro_estrutura/widget_comuns/widget_popup_adicionar_motivo.dart';
import 'package:nexel/screens/screen_cadastro_estrutura/widget_comuns/widget_popup_alterar_motivo.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:get/get.dart';
import 'package:nexel/widget_comum/widget_awesome_warning.dart';
import 'package:nexel/widget_comum/widget_boxdecoration_borda_sombra.dart';
import 'package:nexel/widget_comum/widget_mensagem_erro_leitura.dart';

import '../../widget_comum/widget_texto_simples.dart';

//
//
//----------------------------------------------------------
class ScreenCadastroMotivo extends StatelessWidget {
  const ScreenCadastroMotivo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Globais.corBackgroundScaffold,
      body: Column(
        children: [
          appBarPersonalizado(context),
          Expanded(
            child: GetBuilder<ControllerEstrutura>(
              id: 'listaMotivos',
              builder: (ctl) => SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(top: 25.0, left: 25.0, right: 25.0),
                      width: MediaQuery.of(context).size.width < 880
                          ? MediaQuery.of(context).size.width * 0.9
                          : MediaQuery.of(context).size.width * 0.5,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            TextoSimples(texto: ctl.selecaoDesFabrica, tamanho: 16, bold: true),
                            SizedBox(width: 10),
                            TextoSimples(texto: '/', tamanho: 16),
                            SizedBox(width: 10),
                            TextoSimples(texto: ctl.selecaoDesDepartamento, tamanho: 16, bold: true),
                            SizedBox(width: 10),
                            TextoSimples(texto: '/', tamanho: 16),
                            SizedBox(width: 10),
                            TextoSimples(texto: ctl.selecaoDesWorkcenter, tamanho: 16, bold: true),
                            SizedBox(width: 10),
                            TextoSimples(texto: '/', tamanho: 16),
                            SizedBox(width: 10),
                            TextoSimples(texto: ctl.selecaoDesEquipamento, tamanho: 16, bold: true),
                          ],
                        ),
                      ),
                    ),
                    Container(
                      decoration: boxDecorationBordaSombra(),
                      margin: const EdgeInsets.all(25.0),
                      width: MediaQuery.of(context).size.width < 880
                          ? MediaQuery.of(context).size.width * 0.9
                          : MediaQuery.of(context).size.width * 0.5,
                      child: ctl.carregandoListaMotivo
                          ? aguardeCarregandoEstrutura()
                          : ctl.erroLeituraMotivo
                          ? mensagemErroLeitura()
                          : ListView.separated(
                              separatorBuilder: (context, index) {
                                return Divider(height: 5); // ou SizedBox(height: 20)
                              },
                              itemCount: ctl.listaMotivo.length,
                              shrinkWrap: true, // ← diz para ocupar só o espaço necessário
                              itemBuilder: (context, index) {
                                var motivo = ctl.listaMotivo[index];
                                return GestureDetector(
                                  onTap: () async {},
                                  child: SizedBox(
                                    height: 50,
                                    child: Padding(
                                      padding: const EdgeInsets.only(left: 15.0, right: 10.0),
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: TextoSimples(
                                              texto: motivo.descricao,
                                              tamanho: 16,
                                            ),
                                          ),
                                          IconButton(
                                            icon: Icon(Icons.edit),
                                            onPressed: () {
                                              ctl.selecaoCodMotivo = motivo.codRecord;
                                              ctl.insertDescricaoMotivo.text = motivo.descricao;
                                              popupAlterarMotivo(context);
                                            }, //
                                          ),
                                          IconButton(
                                            icon: Icon(Icons.delete),
                                            onPressed: () {
                                              AwesomeDialog(
                                                context: context,
                                                dialogType: DialogType.question,
                                                width: 500,
                                                headerAnimationLoop: false,
                                                animType: AnimType.rightSlide,
                                                showCloseIcon: true,
                                                closeIcon: const Icon(
                                                  Icons.close_fullscreen_outlined,
                                                ),
                                                title: '',
                                                desc: 't_141'.tr,
                                                onDismissCallback: (type) {},
                                                btnCancelOnPress: () {},
                                                btnOkOnPress: () async {
                                                  ctl.selecaoCodMotivo = motivo.codRecord;
                                                  if (await ctl.excluirCadastroMotivo() ==
                                                      'sucesso') {
                                                    await awesomeWarning(
                                                      context,
                                                      'sucesso ao excluir motivo',
                                                    );
                                                    ctl.carregarListaMotivo();
                                                  } else {
                                                    await awesomeWarning(
                                                      context,
                                                      'falha ao tentar excluir motivo',
                                                    );
                                                  }
                                                },
                                                btnCancelText: 't_009'.tr,
                                                btnOkText: 't_008'.tr,
                                              ).show();
                                            }, //
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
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
              texto: 't_154'.tr,
              tamanho: 18,
              cor: Colors.white, //
            ),
            Expanded(child: SizedBox(width: 1)),
            IconButton(
              onPressed: () {
                Get.find<ControllerEstrutura>().atualizarListaMotivo();
              },
              icon: Icon(
                Icons.refresh,
                size: 25,
                color: Colors.white, //
              ),
            ),
            IconButton(
              onPressed: () {
                popupAdicionarMotivo(context);
              },
              icon: Icon(
                Icons.add,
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
}
