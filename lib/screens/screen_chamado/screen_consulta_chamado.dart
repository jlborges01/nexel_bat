//
//
//
//
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/main.dart';
import 'package:nexel/screens/screen_chamado/controller/controller_consulta_chamado.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_comun.dart';

//
//
//
//
class ScreenConsultaChamado extends StatelessWidget {
  const ScreenConsultaChamado({super.key});

  //
  //
  //
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: appBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(left: 20.0, top: 10.0, right: 20.0),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.stretch,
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
        ),
      ),
    );
  }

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
  AppBar appBar() {
    return AppBar(
      title: TextoSimples(texto: 't_126'.tr, tamanho: 17, cor: Colors.white),
      backgroundColor: const Color(0xFF0062C3),
      iconTheme: IconThemeData(color: Colors.white),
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
}
