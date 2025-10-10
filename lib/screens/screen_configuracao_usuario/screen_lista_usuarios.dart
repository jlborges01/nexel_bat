//
//
//
import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/models/model_usuario.dart';
import 'package:nexel/screens/screen_configuracao_usuario/controller/controller_lista_usuario.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_comun.dart';

//
//
//
class ScreenConfiguracaoUsuario extends StatefulWidget {
  const ScreenConfiguracaoUsuario({super.key});

  @override
  State<ScreenConfiguracaoUsuario> createState() => _ScreenConfiguracaoUsuarioState();
}

//
//
//
class _ScreenConfiguracaoUsuarioState extends State<ScreenConfiguracaoUsuario> with RouteAware {
  //
  //
  //
  @override
  void initState() {
    super.initState();
  }

  //
  //
  //
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ControllerListaUsuario>(
      init: ControllerListaUsuario(),
      builder: (ctl) => Scaffold(
        backgroundColor: Colors.white,
        //
        appBar: appBar(),
        //
        body: Padding(
          padding: const EdgeInsets.only(left: 20.0),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Column(
              children: [
                ctl.gerandoLista
                    ? circular()
                    : ctl.erroLeitura
                    ? mensagemErroLeitura()
                    : Expanded(
                        child: ListView.builder(
                          shrinkWrap: true,
                          //physics: NeverScrollableScrollPhysics(),
                          itemCount: ctl.listaUsuarioCompleta.length,
                          itemBuilder: (context, index) {
                            final user = ctl.listaUsuarioCompleta[index];
                            return Center(
                              child: ListTile(
                                onTap: () {
                                  //
                                  Globais.parametroCodRecordUser = user.codRecord.toString();
                                  Globais.parametroNomeUsuario = user.nomeUsuario.toString();
                                  Globais.parametroEmailUsuario = user.email.toString();
                                  //
                                  Get.toNamed('/configurarusuario')?.then((_) {
                                    if (Globais.alterouStatusUsuario) {
                                      ctl.buscaListaCompletaUsuarios();
                                    }
                                  });
                                },
                                leading: _buildAvatar(user),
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
                            );
                          },
                        ),
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  //
  //
  //
  AppBar appBar() {
    return AppBar(
      backgroundColor: Globais.corAppBar,
      title: TextoSimples(texto: 't_044'.tr, tamanho: 18, cor: Colors.white),
      iconTheme: IconThemeData(color: Colors.white),
      actions: [
        IconButton(
          onPressed: () async {
            await Get.find<ControllerListaUsuario>().buscaListaCompletaUsuarios();
          },
          icon: Icon(Icons.refresh),
          color: Colors.white,
        ),
        IconButton(
          icon: const Icon(Icons.add),
          onPressed: () {
            Get.toNamed('/addusuario')?.then((_) async {
              await Get.find<ControllerListaUsuario>().buscaListaCompletaUsuarios();
            });
          },
        ),
      ],
    );
  }

  //
  //
  //
  Expanded circular() {
    return Expanded(
      child: Column(
        children: [
          SizedBox(height: 60),
          Center(child: CircularProgressIndicator()),
          SizedBox(height: 15),
          TextoSimples(texto: 't_045'.tr, tamanho: 16),
        ],
      ),
    );
  }

  //
  //
  //
  Widget _buildAvatar(Usuario user) {
    //
    if (user.profile.toString().isNotEmpty) {
      Uint8List profilePicture = base64Decode(user.profile.toString());
      //
      return Container(
        height: 40,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: Color.fromRGBO(240, 240, 240, 1), // Cor da borda
            width: 1, // Largura da borda
          ),
        ),
        child: CircleAvatar(backgroundImage: MemoryImage(profilePicture)),
      );
      //
    } else {
      //
      return const CircleAvatar(child: Icon(Icons.person));
      //
    }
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
}
