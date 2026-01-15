


// ignore_for_file: use_build_context_synchronously

//
//
//----------------------------------------------
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/comunicacao_api/post/post_atualizar_chamado_usuario_novo.dart';
import 'package:nexel/main.dart';
import 'package:nexel/screens/screen_chamado/controller/controller_chamado.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_awesome_warning.dart';
import '../../../widget_comum/widget_texto_simples.dart';

//
//
//----------------------------------------------
Widget listaPessoas({required String adicionarRedimencionar}) {
  return GetBuilder<ControllerChamado>(
    builder: (ctl) => ListView.builder(
      shrinkWrap: true, // ← diz para ocupar só o espaço necessário
      physics: NeverScrollableScrollPhysics(),
      itemCount: ctl.listaUsuariosChamadoFiltrada.length,
      itemBuilder: (context, index) {
        final user = ctl.listaUsuariosChamadoFiltrada[index];
        return Center(
          child: ListTile(
            //
            onTap: () async {

              if( adicionarRedimencionar == 'ADICIONAR'){

                Globais.codRecordUserChamado = user.codRecord.toString();
                ctl.nomeUsuarioChamado = user.nomeUsuario.toString();
                Globais.codRecordGrupoChamado = '';
                ctl.update(['nomeUsuarioChamado']);

                Get.back();

              }else{

                String resposta = await postAtualizarChamadoUsuarioNovo(
                  codRecordChamado: Globais.codRecordChamadoCriado,
                  codRecordNovoUsuario: user.codRecord.toString(),
                );

                if( resposta == 'erro' ){
                  awesomeWarning(context, 't_181'.tr);
                }else{

                  Globais.chamadoSelecionadoParaConsulta.nomeUsuarioEnderecado = user.nomeUsuario.toString();

                  ctl.update(['nomeUsuarioChamado']);

                  await AwesomeDialog(
                    context: Get.context!,
                    dialogType: DialogType.warning,
                    width: 500,
                    headerAnimationLoop: false,
                    animType: AnimType.rightSlide,
                    showCloseIcon: true,
                    closeIcon: const Icon(Icons.close_fullscreen_outlined),
                    title: '',
                    desc: 't_182'.tr,
                    onDismissCallback: (type) {},
                    btnOkOnPress: () {
                      Get.back();
                    },
                  ).show();
                  return;
                }

              }

            },
            leading: SizedBox(
              width: 40,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(50),
                child: CachedNetworkImage(
                  imageUrl:
                  'http://${usuario
                      .ipServidor}:5000/nexel/usuario/arquivomensagem?cod_record_mensagem=${user.codRecord}',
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
            title: TextoSimples(
              texto: user.nomeUsuario.toString(),
              tamanho: 16,
              bold: true,
              cor: user.indActive == '1' ? Colors.black : Colors.grey,
            ),
            subtitle: TextoSimples(
              texto: user.email.toString(),
              tamanho: 12,
              cor: user.indActive == '1' ? Colors.black : Colors.grey,
            ),
          ),
        );
      },
    ), //
  );
}
