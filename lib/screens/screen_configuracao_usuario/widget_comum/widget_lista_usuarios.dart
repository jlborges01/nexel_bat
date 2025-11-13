//
//
//
//--------------------------------------
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/screens/screen_configuracao_usuario/controller/controller_lista_usuario.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_comun.dart';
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
        child: GetBuilder<ControllerListaUsuario>(
          init: ControllerListaUsuario(),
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
                          onTap: () {
                            //
                            ctl.usuarioSelecionadoCodRecord = user.codRecord.toString();
                            ctl.usuarioSelecionadoLogin.text = user.userLogin.toString();
                            ctl.usuarioSelecionadoNome.text = user.nomeUsuario.toString();
                            ctl.usuarioSelecionadoEmail.text = user.email.toString();
                            ctl.usuarioSelecionadoAtivo = user.indActive.toString() == '1';

                            ctl.update(['cabecalhoUsuarioSelecionado']);

                            Globais.alterouStatusUsuario = false;
                            ctl.indexUsuarioSelecionado = index;

                            if (MediaQuery.of(context).size.width < 880) {
                              Get.toNamed('/configurarusuario');
                            }
                            //Globais.parametroCodRecordUser = user.codRecord.toString();
                            //Globais.parametroNomeUsuario = user.nomeUsuario.toString();
                            //Globais.parametroEmailUsuario = user.email.toString();
                            //
                            //Get.toNamed('/configurarusuario')?.then((_) {
                            //  if (Globais.alterouStatusUsuario) {
                            //    ctl.buscaListaCompletaUsuarios();
                            //  }
                            //});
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
