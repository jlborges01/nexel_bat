//
//
//
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/main.dart';
import 'package:nexel/screens/screen_chamado/controller/controller_chamado.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import '../../../widget_comum/widget_texto_simples.dart';
import 'widget_mostrar_imagem_destaque.dart';
import 'widget_dados_chamado.dart';


//
//
//
//
Widget detalheChamadoSelecionado() {
  //
  return ListView(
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
      GetBuilder<ControllerChamado>(
        id: 'nomeUsuarioChamado',
        builder: (ctl) => dadosChamado(
          titulo: 't_075'.tr,
          conteudo: Globais.chamadoSelecionadoParaConsulta.nomeUsuarioEnderecado,
        ),
      ),

      //
      // lista de imagens
      TextoSimples(texto: 't_128'.tr, tamanho: 12),

      SizedBox(
        height: 150,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: Globais.listaArquivosAnexados.length,
          separatorBuilder: (_, _) => SizedBox(width: 10),
          itemBuilder: (context, index) {
            String urlImagem =
                'http://${usuario.ipServidor}:5000/nexel/usuario/arquivomensagemthumbnail?cod_record_mensagem=${Globais.listaArquivosAnexados[index]}';
            return SizedBox(
              height: 150,
              width: 150,
              child: GestureDetector(
                onTap: () {
                  mostrarImagemEmDestaque(
                    context,
                    'http://${usuario.ipServidor}:5000/nexel/usuario/arquivomensagem?cod_record_mensagem=${Globais.listaArquivosAnexados[index]}',
                  );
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
    ],
  );
}


