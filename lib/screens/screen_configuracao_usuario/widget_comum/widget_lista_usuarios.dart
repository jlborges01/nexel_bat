//
//
//
//--------------------------------------
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/screens/screen_configuracao_usuario/controller/controller_lista_usuario.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_dialog_aguarde.dart';
import 'package:nexel/widget_comum/widget_mensagem_erro_leitura.dart';
import 'package:nexel/widget_comum/widget_texto_simples.dart';
import 'widget_circular.dart';

//
//
//
//--------------------------------------
Widget listaUsuarios() {
  return LayoutBuilder(
    builder: (context, constraints) {
      return Container(
        margin: EdgeInsets.only(left: (constraints.maxWidth * 0.05), right: (constraints.maxWidth * 0.05)),
        child: GetBuilder<ControllerCadastroUsuario>(
          init: ControllerCadastroUsuario(),
          id: 'listaUsuarios',
          builder: (ctl) => Column(
            children: [
              ctl.gerandoLista
                  ? circular()
                  : ctl.erroLeitura
                  ? mensagemErroLeitura()
                  : Expanded(
                child: ListView.separated(
                  separatorBuilder: (context, index) => SizedBox(height: 10),
                  shrinkWrap: true,
                  itemCount: ctl.listaUsuarioCompleta.length,
                  itemBuilder: (context, index) {
                    final user = ctl.listaUsuarioCompleta[index];
                    return Center(
                      child: Card(
                        elevation: 3,
                        color: Colors.white,
                        child: ListTile(
                          onTap: () async {
                            //

                            mostrarDialogAguardePersonalizado(context, 't_030'.tr, 't_167'.tr);

                            ctl.usuarioSelecionadoCodRecord = user.codRecord.toString();
                            ctl.usuarioSelecionadoLogin.text = user.userLogin.toString();
                            ctl.usuarioSelecionadoNome.text = user.nomeUsuario.toString();
                            ctl.usuarioSelecionadoEmail.text = user.email.toString();
                            ctl.usuarioSelecionadoAtivo = user.indActive.toString() == '1';
                            ctl.codRecordFabricaSelecionada = user.codRecordFabrica.toString();

                            await ctl.atualizarListaDepartamento();
                            ctl.codRecordDepartamentoSelecionado = user.codRecordDepartamento.toString();

                            print('codRecordDepartamentoSelecionado: ${ctl.codRecordDepartamentoSelecionado}');

                            ctl.update(['dropDownDepartamento']);

                            await ctl.atualizarListaWorkcenter();
                            ctl.codRecordWorkcenterSelecionado = user.codRecordWorkcenter.toString();
                            ctl.update(['dropDownWorkcenter']);

                            await ctl.buscaListaParametros();

                            ctl.update(['cabecalhoUsuarioSelecionado']);

                            Globais.alterouStatusUsuario = false;
                            ctl.indexUsuarioSelecionado = index;

                            Get.back();

                            // ignore: use_build_context_synchronously
                            if (MediaQuery.of(context).size.width < 880) {
                              Get.toNamed('/configurarusuario');
                            }

                          },
                          leading: CircleAvatar(child: Icon(Icons.person)),
                          title: TextoSimples(
                            texto:
                            '${user.userLogin.toString()} - ${user.nomeUsuario.toString()}',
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
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      );
    }
  );
}
