//
//
//-------------------------------------
// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:nexel/comunicacao_api/get/get_buscar_lista_arquivos_anexados_chamado.dart';
import 'package:nexel/screens/screen_chamado/controller/controller_chamado.dart';
import 'package:nexel/screens/screen_chamado/widget_comuns/widget_barra_lateral_colorida.dart';
import 'package:nexel/screens/screen_chamado/widget_comuns/widget_lista_dados_chamado.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_dialog_aguarde.dart';
import 'package:get/get.dart';

import '../../../widget_comum/widget_mensagem_gerando_lista.dart';


//
//
//-------------------------------------
Widget listaChamados() {
  return GetBuilder<ControllerChamado>(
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
        return LayoutBuilder(
          builder: (context , constraint) => Padding(
            padding: EdgeInsets.only(left: constraint.maxWidth * 0.05, right: constraint.maxWidth * 0.05),
            child: GestureDetector(
              onTap: () async {
                /*
                if (MediaQuery.of(context).size.width >= 880) {
                  mostrarDialogAguardePersonalizado(context, 't_030'.tr, 't_053'.tr);
                  ctl.indiceSelecionado = index;
                  Globais.chamadoSelecionadoParaConsulta = chamado;
                  await buscarListaArquivosAnexadosChamado();
                  Get.back();
                  ctl.update();
                }
                */

                mostrarDialogAguardePersonalizado(context, 't_030'.tr, 't_053'.tr);
                ctl.indiceSelecionado = index;
                Globais.chamadoSelecionadoParaConsulta = chamado;
                Globais.codRecordChamadoCriado= chamado.codRecordChamado;
                await buscarListaArquivosAnexadosChamado();
                Get.back();
                ctl.update();
                if( MediaQuery.of(context).size.width < 880 ){
                  Get.toNamed('/consultachamado');
                }

              },
              child: Card(
                elevation: 3,
                color: selecionado && MediaQuery.of(context).size.width >= 880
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
                        //MediaQuery.of(context).size.width <= 880
                        //    ? iconeAcaoChamado(context, chamado.indStatus, chamado)
                        //    : SizedBox(),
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

