//
//
//
//
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/screens/screen_chamado/controller/controller_lista_chamado.dart';
import 'package:nexel/widget_comum/widget_comun.dart';

//
//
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
    return GetBuilder<ControllerListaChamado>(
      //
      init: ControllerListaChamado(),
      //
      builder: (ctl) => Scaffold(
        appBar: appBar(),
        body: ctl.carregandoLista
            ? circular()
            : ctl.erroLeitura
            ? mensagemErroLeitura()
            : ListView.separated(
                itemCount: ctl.listaChamados.length,
                separatorBuilder: (context, index) => SizedBox(height: 10),
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  final chamado = ctl.listaChamados[index];
                  return Card(
                    elevation: 3,
                    child: Row(
                      children: [
                        Column(
                          children: [
                            Row(
                              children: [
                                TextoSimples(texto: 't_066'.tr, tamanho: 12, bold: true),
                                TextoSimples(texto: chamado.desWorkcenter, tamanho: 14, bold: true),
                              ],
                            ),
                            Row(
                              children: [
                                TextoSimples(texto: 'responsável', tamanho: 12, bold: false),
                                TextoSimples(
                                  texto: chamado.nomeUsuarioEnderecado,
                                  tamanho: 14,
                                  bold: false,
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                TextoSimples(texto: 'resumo', tamanho: 12, bold: false),
                                TextoSimples(
                                  texto: chamado.desComentario,
                                  tamanho: 14,
                                  bold: false,
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                TextoSimples(texto: 'status', tamanho: 12, bold: false),
                                TextoSimples(texto: chamado.indStatus, tamanho: 14, bold: false),
                              ],
                            ),
                            Row(
                              children: [
                                TextoSimples(texto: 'data chamado', tamanho: 12, bold: false),
                                TextoSimples(texto: chamado.dataCriacao, tamanho: 14, bold: false),
                              ],
                            ),
                          ],
                        ),
                        Row(children: []),
                      ],
                    ),
                  );
                },
              ),
      ),
    );
    //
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
  AppBar appBar() {
    return AppBar(
      title: TextoSimples(texto: 't_117'.tr, tamanho: 17, cor: Colors.white),
      backgroundColor: const Color(0xFF0062C3),
      iconTheme: IconThemeData(color: Colors.white),
      actions: [
        IconButton(
          onPressed: () {
            print('vai chamar a funcao para atualizar');
            Get.find<ControllerListaChamado>().carregarListaChamados();
          },
          icon: Icon(Icons.refresh, size: 25, color: Colors.white),
        ),
        IconButton(
          onPressed: () {},
          icon: Icon(Icons.filter_alt, size: 25, color: Colors.white),
        ),
      ],
    );
  }
}
