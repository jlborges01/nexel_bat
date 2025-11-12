//
//
//
//
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/models/model_chamado.dart';
import 'package:nexel/screens/screen_chamado/controller/controller_lista_chamado.dart';
import 'package:nexel/comunicacao_api/get/get_buscar_lista_arquivos_anexados_chamado.dart';
import 'package:nexel/screens/screen_chamado/widget_comuns/widget_detalhe_chamado_selecionado.dart';
import 'package:nexel/screens/screen_chamado/widget_comuns/widget_dialog_filtro_chamado.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/dialog_aguarde.dart';
import 'package:nexel/widget_comum/widget_comun.dart';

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
    return GetBuilder<ControllerListaChamado>(
      //
      init: ControllerListaChamado(),
      //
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
                : Expanded(child: listaChamadoDispositivoTablet()),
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
  Widget listaChamadoDispositivoTablet() {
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
              barraSuperiorComandos(),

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
  Widget barraSuperiorComandos() {
    return SizedBox(
      height: 100, //
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          SizedBox(
            width: 150,
            child: ElevatedButton.icon(
              onPressed: () {
                print('iniciar chamado');
              },
              icon: const Icon(Icons.play_arrow),
              label: Text('Iniciar'),
              style: ButtonStyle(
                shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                  RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
                ),
                backgroundColor: WidgetStateProperty.all(const Color(0xFF0062C3)),
                foregroundColor: WidgetStateProperty.all(const Color.fromARGB(255, 255, 255, 255)),
              ),
            ),
          ),
          SizedBox(
            width: 150,
            child: ElevatedButton.icon(
              onPressed: () {
                print('parar');
              },
              icon: const Icon(Icons.stop),
              label: Text('Parar'),
              style: ButtonStyle(
                shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                  RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
                ),
                backgroundColor: WidgetStateProperty.all(const Color(0xFF0062C3)),
                foregroundColor: WidgetStateProperty.all(const Color.fromARGB(255, 255, 255, 255)),
              ),
            ),
          ),
          SizedBox(
            width: 150,
            child: ElevatedButton.icon(
              onPressed: () {
                print('iniciar chamado');
              },
              icon: const Icon(Icons.delete),
              label: Text('Excluir'),
              style: ButtonStyle(
                shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                  RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
                ),
                backgroundColor: WidgetStateProperty.all(const Color(0xFF0062C3)),
                foregroundColor: WidgetStateProperty.all(const Color.fromARGB(255, 255, 255, 255)),
              ),
            ),
          ),
          SizedBox(
            width: 150,
            child: ElevatedButton.icon(
              onPressed: () {
                print('iniciar chamado');
              },
              icon: const Icon(Icons.send_rounded),
              label: Text('Encaminhar'),
              style: ButtonStyle(
                shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                  RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
                ),
                backgroundColor: WidgetStateProperty.all(const Color(0xFF0062C3)),
                foregroundColor: WidgetStateProperty.all(const Color.fromARGB(255, 255, 255, 255)),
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
  Widget listaChamados() {
    return GetBuilder<ControllerListaChamado>(
      id: 'listaChamados',
      builder: (ctl) => ctl.carregandoLista
          ? mensagemAguardeGerandoLista()
          : ListView.separated(
              itemCount: ctl.listaChamados.length,
              separatorBuilder: (context, index) => SizedBox(height: 10),
              shrinkWrap: true,
              itemBuilder: (context, index) {
                final chamado = ctl.listaChamados[index];
                var selecionado = ctl.indiceSelecionado == index;
                return Padding(
                  padding: EdgeInsets.only(left: 10.0, right: 10.0),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: 400, // largura máxima
                    ),
                    child: GestureDetector(
                      onTap: () async {
                        if (larguraTela >= 880) {
                          mostrarDialogAguardePersonalizado(context, 't_030'.tr, 't_053'.tr);
                          ctl.indiceSelecionado = index;
                          Globais.chamadoSelecionadoParaConsulta = chamado;
                          await buscarListaArquivosAnexadosChamado();
                          Get.back();
                          ctl.update();
                        }
                      },
                      child: Card(
                        elevation: 3,
                        color: selecionado && larguraTela >= 880
                            ? const Color.fromARGB(255, 204, 203, 203)
                            : Colors.white,
                        child: IntrinsicHeight(
                          child: Padding(
                            padding: EdgeInsets.only(right: 10.0),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                //
                                barraLateralColorida(chamado.indStatus),
                                //
                                dadosDoChamado(chamado),
                                //
                                larguraTela <= 880
                                    ? iconeAcaoChamado(context, chamado.indStatus, chamado)
                                    : SizedBox(),
                                //
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }

  //
  //
  //
  Widget barraLateralColorida(String statusChamado) {
    //
    Color corBarraLateral = Colors.amber;
    //
    switch (statusChamado) {
      case 'canceled':
        corBarraLateral = const Color.fromARGB(255, 189, 189, 189);
        break;
      case 'canceled_user':
        corBarraLateral = const Color.fromARGB(255, 189, 189, 189);
        break;
      case 'not_answered':
        corBarraLateral = const Color.fromARGB(255, 240, 96, 13);
        break;
      case 'created':
        corBarraLateral = const Color.fromARGB(255, 10, 104, 1);
        break;
      case 'accepted':
        corBarraLateral = const Color.fromARGB(255, 61, 150, 233);
        break;
      case 'working':
        corBarraLateral = const Color.fromARGB(255, 28, 245, 9);
        break;
      case 'resolved':
        corBarraLateral = const Color.fromARGB(255, 8, 11, 230);
        break;
      default:
        corBarraLateral = Colors.amber;
    }

    //
    return ClipRRect(
      borderRadius: BorderRadius.only(topLeft: Radius.circular(6), bottomLeft: Radius.circular(6)),
      child: Container(width: 15, color: corBarraLateral),
    );
    //
  }

  //
  //
  //
  Widget dadosDoChamado(EstruturaChamado chamado) {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.only(left: 10.0, top: 10.0),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //
              textoWorkCenter(chamado.desWorkcenter),
              //
              textoResponsavel(chamado.nomeUsuarioEnderecado),
              //
              textoComentario(chamado.desComentario),
              //
              textoStatus(chamado.indStatus),
              //
              textoDataChamado(chamado.dataCriacao),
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
  Widget iconeAcaoChamado(BuildContext context, String status, EstruturaChamado chamado) {
    return Column(
      children: [
        SizedBox(
          height: 30,
          child: IconButton(
            onPressed: () async {
              mostrarDialogAguardePersonalizado(context, 't_030'.tr, 't_053'.tr);
              Globais.chamadoSelecionadoParaConsulta = chamado;
              await buscarListaArquivosAnexadosChamado();
              Get.back();
              Get.toNamed('/consultachamado');
            },
            icon: Icon(Icons.visibility, size: 25),
          ),
        ),
        SizedBox(
          height: 35,
          child: IconButton(
            onPressed: () {},
            //icon: Icon(Icons.play_arrow_rounded, size: 30),
            icon: Icon(
              Icons.stop,
              size: 30,
              color: status.contains('canceled') || status.contains('resolved')
                  ? Colors.black12
                  : Colors.black,
            ),
          ),
        ),
        SizedBox(
          height: 35,
          child: IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.send_rounded,
              size: 25,
              color:
                  status.contains('canceled') ||
                      status.contains('resolved') ||
                      status.contains('working')
                  ? Colors.black12
                  : Colors.black,
            ),
          ),
        ),
      ],
    );
  }

  //
  //
  //
  Widget textoWorkCenter(String desWorkcenter) {
    return Row(
      mainAxisSize: MainAxisSize.max,
      children: [
        SizedBox(
          width: 80,
          child: Align(
            alignment: AlignmentGeometry.centerLeft,
            child: TextoSimples(texto: 't_066'.tr, tamanho: 12, bold: true),
          ),
        ),
        TextoSimples(texto: desWorkcenter, tamanho: 14, bold: true),
      ],
    );
  }

  //
  //
  //
  Widget textoResponsavel(String responsavel) {
    return Row(
      children: [
        SizedBox(
          width: 80,
          child: TextoSimples(texto: 't_075'.tr, tamanho: 12, bold: false), // texto
        ),
        TextoSimples(texto: responsavel, tamanho: 14, bold: false),
      ],
    );
  }

  //
  //
  //
  Widget textoComentario(String comentario) {
    return Row(
      children: [
        SizedBox(
          width: 80,
          child: TextoSimples(texto: 't_068'.tr, tamanho: 12, bold: false), // label
        ),
        TextoSimples(texto: comentario, tamanho: 14, bold: false),
      ],
    );
  }

  //
  //
  //
  Widget textoStatus(String status) {
    return Row(
      children: [
        SizedBox(
          width: 80,
          child: TextoSimples(texto: 'status', tamanho: 12, bold: false), //label
        ),
        TextoSimples(texto: status, tamanho: 14, bold: false),
      ],
    );
  }

  //
  //
  //
  Widget textoDataChamado(String dataChamado) {
    return Row(
      children: [
        SizedBox(
          width: 80,
          child: TextoSimples(texto: 'data chamado', tamanho: 12, bold: false), //label
        ),
        TextoSimples(texto: dataChamado, tamanho: 12, bold: false),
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
                Get.find<ControllerListaChamado>().carregarListaChamados();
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
