


//
//
//----------------------------------------------
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/screens/screen_chamado/controller/controller_chamado.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import '../../../widget_comum/widget_texto_simples.dart';
import 'widget_avatar_pessoa_associar_chamado.dart';

//
//
//----------------------------------------------
Widget listaPessoas() {
  return GetBuilder<ControllerChamado>(
    builder: (ctl) => ListView.builder(
      shrinkWrap: true, // ← diz para ocupar só o espaço necessário
      physics: NeverScrollableScrollPhysics(),
      itemCount: ctl.listaUsuariosChamadoFiltrada.length,
      itemBuilder: (context, index) {
        final user = ctl.listaUsuariosChamadoFiltrada[index];
        return Center(
          child: ListTile(
            onTap: () {
              Globais.codRecordUserChamado = user.codRecord.toString();
              ctl.nomeUsuarioChamado = user.nomeUsuario.toString();
              Globais.codRecordGrupoChamado = '';
              ctl.update(['nomeUsuarioChamado']);
              Get.back();
            },
            leading: buildAvatar(''),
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
