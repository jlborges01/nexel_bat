//
//
//
import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/models/model_usuario.dart';
import 'package:nexel/screens/screen_configuracao_usuario/methods/screen_usuarios_methods.dart';
import 'package:nexel/screens/screen_configuracao_usuario/screen_configurar_usuario.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_comun.dart';

//
//
List<Usuario> listaUsuarioCompleta = [];
bool gerandoLista = true;

//
//
//
class ScreenConfiguracaoUsuario extends StatefulWidget {
  const ScreenConfiguracaoUsuario({super.key});

  @override
  State<ScreenConfiguracaoUsuario> createState() =>
      _ScreenConfiguracaoUsuarioState();
}

//
//
//
class _ScreenConfiguracaoUsuarioState extends State<ScreenConfiguracaoUsuario>
    with RouteAware {
  //
  //
  //
  @override
  void initState() {
    super.initState();
    inicializarLista();
  }

  //
  //
  //
  void inicializarLista() async {
    gerandoLista = true;

    await buscaListaCompletaUsuarios();

    setState(() {
      listaUsuarioCompleta;
      gerandoLista = false;
    });
  }

  //
  //
  //
  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
              gerandoLista
                  ? circular()
                  : Expanded(
                      child: ListView.builder(
                        itemCount: listaUsuarioCompleta.length,
                        itemBuilder: (context, index) {
                          final user = listaUsuarioCompleta[index];
                          return Center(
                            child: ListTile(
                              onTap: () {
                                print("index da ida [$index]");

                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        ScreenParametrosUsuario(
                                          codRecordUser: user.codRecord
                                              .toString(),
                                          nomeUsuario: user.nomeUsuario
                                              .toString(),
                                          emailUsuario: user.email.toString(),
                                        ),
                                  ),
                                ).then((_) {
                                  if (Globais.alterouStatusUsuario) {
                                    buscaListaCompletaUsuarios();
                                    setState(() {
                                      listaUsuarioCompleta;
                                      gerandoLista = false;
                                    });
                                  }
                                });
                              },
                              leading: _buildAvatar(user),
                              title: TextoSimples(
                                texto:
                                    '${user.userLogin.toString()} - ${user.nomeUsuario.toString()}',
                                tamanho: 16,
                                bold: true,
                                cor: user.indActive == '1'
                                    ? Colors.black
                                    : Colors.grey,
                              ),
                              subtitle: TextoSimples(
                                texto: user.email.toString(),
                                tamanho: 12,
                                cor: user.indActive == '1'
                                    ? Colors.black
                                    : Colors.grey,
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
    );
  }

  //
  //
  //
  AppBar appBar() {
    return AppBar(
      backgroundColor: const Color(0xFF0062C3),
      title: TextoSimples(texto: 't_044'.tr, tamanho: 18, cor: Colors.white),
      iconTheme: IconThemeData(color: Colors.white),
      actions: [
        IconButton(
          icon: const Icon(Icons.add),
          onPressed: () {
            Get.toNamed('/addusuario')?.then((_) {
              buscaListaCompletaUsuarios();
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
}
