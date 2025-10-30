//
//
//
//
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/main.dart';
import 'package:nexel/models/model_chamado.dart';
import 'package:nexel/screens/screen_chamado/controller/controller_consulta_chamado.dart';
import 'package:nexel/screens/screen_chamado/controller/controller_lista_chamado.dart';
import 'package:nexel/utils/variaveis_globais.dart';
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
        backgroundColor: Colors.white,
        appBar: appBar(context),
        body: ctl.carregandoLista
            ? mensagemAguardeGerandoLista()
            : ctl.erroLeitura
            ? mensagemErroLeitura()
            : larguraTela <= 880
            ? listaChamados()
            : telaTablet(),
      ),
    );
    //
  }

  //
  //
  //
  Widget telaTablet() {
    return Row(
      mainAxisSize: MainAxisSize.max,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // lista de chamados
        Container(
          color: Colors.white,
          height: double.infinity,
          width: 500,
          child: Padding(
            padding: EdgeInsets.only(top: 15.0),
            child: listaChamados(), //
          ), //
        ),
        // separacao
        Container(color: Colors.grey, width: 5),
        // detalhe dos chamados
        Expanded(child: detalheChamadoSelecionado()),
      ], //
    );
  }

  //
  //
  //
  Widget detalheChamadoSelecionado() {
    return Padding(
      padding: EdgeInsets.only(left: 20.0, top: 10.0, right: 20.0),
      child: ListView(
        //mainAxisSize: MainAxisSize.max,
        //crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          //
          // status do chamado
          dadosChamado(
            titulo: 't_127'.tr,
            conteudo: Globais.chamadoSelecionadoParaConsulta.indStatus,
          ),

          //
          // departamento
          dadosChamado(
            titulo: 't_065'.tr,
            conteudo: Globais.chamadoSelecionadoParaConsulta.desDepartamento,
          ),

          //
          // workcenter
          dadosChamado(
            titulo: 't_066'.tr,
            conteudo: Globais.chamadoSelecionadoParaConsulta.desWorkcenter,
          ),

          //
          // equipamento
          dadosChamado(
            titulo: 't_067'.tr,
            conteudo: Globais.chamadoSelecionadoParaConsulta.desEquipamento,
          ),

          //
          // motivo
          dadosChamado(
            titulo: 't_068'.tr,
            conteudo: Globais.chamadoSelecionadoParaConsulta.desMotivoChamado,
          ),

          //
          // comentario
          dadosChamado(
            titulo: 't_072'.tr,
            conteudo: Globais.chamadoSelecionadoParaConsulta.desComentario,
          ),

          //
          // endereçado para
          dadosChamado(
            titulo: 't_075'.tr,
            conteudo: Globais.chamadoSelecionadoParaConsulta.nomeUsuarioEnderecado,
          ),

          //
          // lista de imagens
          TextoSimples(texto: 't_128'.tr, tamanho: 12),

          SizedBox(
            height: 150,
            child: GetBuilder<ControllerConsultaChamado>(
              init: ControllerConsultaChamado(),
              builder: (ctl) => ctl.gerandoLista
                  ? mensagemAguardeGerandoLista()
                  : ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: ctl.listaArquivosAnexados.length,
                      separatorBuilder: (_, _) => SizedBox(width: 10),
                      itemBuilder: (context, index) {
                        String urlImagem =
                            'http://${usuario.ipServidor}:5000/nexel/usuario/arquivomensagem?cod_record_mensagem=${ctl.listaArquivosAnexados[index]}';
                        return SizedBox(
                          height: 150,
                          width: 150,
                          child: GestureDetector(
                            onTap: () {
                              mostrarImagemEmDestaque(context, urlImagem);
                            },
                            child: Card(
                              elevation: 3,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: CachedNetworkImage(
                                  imageUrl: urlImagem,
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
                            ),
                          ),
                        );
                      },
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
  void mostrarImagemEmDestaque(BuildContext context, String urlImagem) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: Colors.white,
        insetPadding: EdgeInsets.all(5),
        child: GestureDetector(
          onTap: () => Navigator.of(context).pop(),
          child: InteractiveViewer(
            child: CachedNetworkImage(
              imageUrl: urlImagem,
              placeholder: (context, url) => Center(child: CircularProgressIndicator()),
              errorWidget: (context, url, error) => Icon(Icons.error, color: Colors.white),
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
    );
  }

  //
  //
  //
  Widget dadosChamado({required String titulo, required String conteudo}) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextoSimples(texto: titulo, tamanho: 12),
        TextoSimples(texto: conteudo, tamanho: 16, bold: true),
        SizedBox(height: 10),
      ],
    );
  }

  //
  //
  //
  Widget listaChamados() {
    return GetBuilder<ControllerListaChamado>(
      builder: (ctl) => ListView.separated(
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
                onTap: () {
                  if (larguraTela >= 880) {
                    ctl.indiceSelecionado = index;
                    Globais.chamadoSelecionadoParaConsulta = chamado;
                    Get.find<ControllerConsultaChamado>().buscarListaArquivosAnexadosChamado();
                    ctl.update();
                  }
                },
                child: Card(
                  elevation: 3,
                  color: selecionado ? const Color.fromARGB(255, 204, 203, 203) : Colors.white,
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
                              ? iconeAcaoChamado(chamado.indStatus, chamado)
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
  Widget iconeAcaoChamado(String status, EstruturaChamado chamado) {
    return Column(
      children: [
        SizedBox(
          height: 30,
          child: IconButton(
            onPressed: () {
              Globais.chamadoSelecionadoParaConsulta = chamado;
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
  AppBar appBar(BuildContext context) {
    return AppBar(
      title: TextoSimples(texto: 't_117'.tr, tamanho: 17, cor: Colors.white),
      backgroundColor: const Color(0xFF0062C3),
      iconTheme: IconThemeData(color: Colors.white),
      actions: [
        IconButton(
          onPressed: () {
            Get.find<ControllerListaChamado>().carregarListaChamados();
          },
          icon: Icon(Icons.refresh, size: 25, color: Colors.white),
        ),
        IconButton(
          onPressed: () => abrirDialogFiltroStatus(context),
          icon: Icon(Icons.filter_alt, size: 25, color: Colors.white),
        ),
      ],
    );
  }

  //
  //
  //
  Future<void> abrirDialogFiltroStatus(BuildContext context) {
    return showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          backgroundColor: Colors.white,
          child: SingleChildScrollView(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: GetBuilder<ControllerListaChamado>(
                builder: (ctl) => Column(
                  children: [
                    Container(
                      width: double.infinity,
                      color: Globais.corAppBar,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: TextoSimples(
                          texto: 't_118'.tr,
                          tamanho: 14,
                          bold: false,
                          cor: Colors.white,
                        ),
                      ),
                    ),

                    SizedBox(height: 20),

                    Row(
                      children: [
                        SizedBox(width: 10),
                        SizedBox(width: 20, height: 20),
                        Checkbox(
                          value: ctl.statusTodos,
                          onChanged: (valor) {
                            ctl.statusTodos = valor ?? false;
                            ctl.atualizarTodosStatus();
                          },
                        ),
                      ],
                    ),

                    Row(
                      children: [
                        SizedBox(width: 10),
                        Container(
                          color: const Color.fromARGB(255, 10, 104, 1),
                          width: 20,
                          height: 20,
                        ),
                        Checkbox(
                          value: ctl.statusCreated,
                          onChanged: (valor) {
                            ctl.statusCreated = valor ?? false;
                            ctl.update();
                          },
                        ),
                        SizedBox(width: 20),
                        GestureDetector(
                          onTap: () {
                            ctl.statusCreated = !ctl.statusCreated;
                            ctl.update();
                          },
                          child: TextoSimples(texto: 't_119'.tr, tamanho: 13),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        SizedBox(width: 10),
                        Container(
                          color: const Color.fromARGB(255, 61, 150, 233),
                          width: 20,
                          height: 20,
                        ),
                        Checkbox(
                          value: ctl.statusAccepted,
                          onChanged: (valor) {
                            ctl.statusAccepted = valor ?? false;
                            ctl.update();
                          },
                        ),
                        SizedBox(width: 20),
                        GestureDetector(
                          onTap: () {
                            ctl.statusAccepted = !ctl.statusAccepted;
                            ctl.update();
                          },
                          child: TextoSimples(texto: 't_120'.tr, tamanho: 13),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        SizedBox(width: 10),
                        Container(
                          color: const Color.fromARGB(255, 28, 245, 9),
                          width: 20,
                          height: 20,
                        ),
                        Checkbox(
                          value: ctl.statusWorking,
                          onChanged: (valor) {
                            ctl.statusWorking = valor ?? false;
                            ctl.update();
                          },
                        ),
                        SizedBox(width: 20),
                        GestureDetector(
                          onTap: () {
                            ctl.statusWorking = !ctl.statusWorking;
                            ctl.update();
                          },
                          child: TextoSimples(texto: 't_121'.tr, tamanho: 13),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        SizedBox(width: 10),
                        Container(
                          color: const Color.fromARGB(255, 8, 11, 230),
                          width: 20,
                          height: 20,
                        ),
                        Checkbox(
                          value: ctl.statusResolved,
                          onChanged: (valor) {
                            ctl.statusResolved = valor ?? false;
                            ctl.update();
                          },
                        ),
                        SizedBox(width: 20),
                        GestureDetector(
                          onTap: () {
                            ctl.statusResolved = !ctl.statusResolved;
                            ctl.update();
                          },
                          child: TextoSimples(texto: 't_122'.tr, tamanho: 13),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        SizedBox(width: 10),
                        Container(
                          color: const Color.fromARGB(255, 240, 96, 13),
                          width: 20,
                          height: 20,
                        ),
                        Checkbox(
                          value: ctl.statusNotAsnwered,
                          onChanged: (valor) {
                            ctl.statusNotAsnwered = valor ?? false;
                            ctl.update();
                          },
                        ),
                        SizedBox(width: 20),
                        GestureDetector(
                          onTap: () {
                            ctl.statusNotAsnwered = !ctl.statusNotAsnwered;
                            ctl.update();
                          },
                          child: TextoSimples(texto: 't_123'.tr, tamanho: 13),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        SizedBox(width: 10),
                        Container(
                          color: const Color.fromARGB(255, 189, 189, 189),
                          width: 20,
                          height: 20,
                        ),
                        Checkbox(
                          value: ctl.statusCanceled,
                          onChanged: (valor) {
                            ctl.statusCanceled = valor ?? false;
                            ctl.update();
                          },
                        ),
                        SizedBox(width: 20),
                        GestureDetector(
                          onTap: () {
                            ctl.statusCanceled = !ctl.statusCanceled;
                            ctl.update();
                          },
                          child: TextoSimples(texto: 't_124'.tr, tamanho: 13),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        SizedBox(width: 10),
                        Container(
                          color: const Color.fromARGB(255, 189, 189, 189),
                          width: 20,
                          height: 20,
                        ),
                        Checkbox(
                          value: ctl.statusCanceledUser,
                          onChanged: (valor) {
                            ctl.statusCanceledUser = valor ?? false;
                            ctl.update();
                          },
                        ),
                        SizedBox(width: 20),
                        GestureDetector(
                          onTap: () {
                            ctl.statusCanceledUser = !ctl.statusCanceledUser;
                            ctl.update();
                          },
                          child: TextoSimples(texto: 't_125'.tr, tamanho: 13),
                        ),
                      ],
                    ),
                    Divider(height: 2),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        ElevatedButton(
                          onPressed: () => Get.back(),
                          style: ButtonStyle(
                            shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
                            ),
                            backgroundColor: WidgetStateProperty.all(Globais.corAppBar),
                            foregroundColor: WidgetStateProperty.all(
                              const Color.fromARGB(255, 255, 255, 255),
                            ),
                          ),
                          child: Text('t_009'.tr, style: TextStyle(fontSize: 16)),
                        ),
                        ElevatedButton(
                          onPressed: () async {
                            await Get.find<ControllerListaChamado>().aplicarFiltroListaChamados();
                            Get.back();
                          },
                          style: ButtonStyle(
                            shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
                            ),
                            backgroundColor: WidgetStateProperty.all(Globais.corAppBar),
                            foregroundColor: WidgetStateProperty.all(
                              const Color.fromARGB(255, 255, 255, 255),
                            ),
                          ),
                          child: Text('t_008'.tr, style: TextStyle(fontSize: 16)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  //
  //
  //
}
