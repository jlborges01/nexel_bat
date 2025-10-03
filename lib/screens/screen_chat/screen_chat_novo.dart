//
//
//
import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/models/model_usuario.dart';
import 'package:nexel/screens/screen_chat/controller/controller_chat_novo.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_comun.dart';

//
//
//
//
final TextEditingController _pesquisaController = TextEditingController();

//
//
//
class ScreenNovoChat extends StatefulWidget {
  const ScreenNovoChat({super.key});

  @override
  State<ScreenNovoChat> createState() => _ScreenNovoChatState();
}

//
//
//
class _ScreenNovoChatState extends State<ScreenNovoChat> {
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
  void dispose() {
    Get.delete<ControllerChatNovo>();
    super.dispose();
  }

  //
  //
  //
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ControllerChatNovo>(
      init: ControllerChatNovo(),
      builder: (ctl) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: appBar(),
          body: ctl.gerandoListaUsuarios
              ? circular()
              : ListView(
                  children: [
                    //
                    SizedBox(height: 20),
                    //
                    barraPesquisa(),
                    //
                    SizedBox(height: 10),
                    //
                    ListView.builder(
                      shrinkWrap: true, // ← diz para ocupar só o espaço necessário
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: ctl.listaUsuarioCompletaFiltrada.length,
                      itemBuilder: (context, index) {
                        final user = ctl.listaUsuarioCompletaFiltrada[index];
                        return Center(
                          child: ListTile(
                            onTap: () {
                              ctl.buscarCodRecordChat(user.codRecord ?? '', user.profile ?? '', user.nomeUsuario ?? '');
                            },
                            leading: _buildAvatar(user),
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
                    ),
                  ],
                ),
        );
      },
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
  Center circular() {
    return Center(
      child: ListView(
        children: [
          SizedBox(height: 60),
          Center(child: CircularProgressIndicator()),
          SizedBox(height: 15),
          Center(child: TextoSimples(texto: 't_045'.tr, tamanho: 16)),
        ],
      ),
    );
  }

  //
  //
  //
  AppBar appBar() {
    return AppBar(
      title: TextoSimples(texto: 't_056'.tr, tamanho: 18, cor: Colors.white),
      backgroundColor: Globais.corAppBar,
      iconTheme: IconThemeData(color: Colors.white),
    );
  }

  //
  //
  //
  Padding barraPesquisa() {
    return Padding(
      padding: const EdgeInsets.only(left: 10.0, right: 10.0),
      child: GetBuilder<ControllerChatNovo>(
        builder: (ctl) {
          return ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: TextField(
              controller: _pesquisaController,
              decoration: InputDecoration(
                hintText: 't_057'.tr,
                fillColor: const Color.fromRGBO(245, 245, 245, 1),
                filled: true,
                prefixIcon: IconButton(
                  onPressed: () {
                    //
                    if (_pesquisaController.text.isEmpty) {
                      //
                      ctl.limparListaUsuarioFiltrado();
                      //
                    } else {
                      //
                      ctl.filtrarListaUsuario(_pesquisaController.text.trim());
                      //
                    }
                  },
                  icon: Icon(Icons.search),
                ),
                suffixIcon: _pesquisaController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          //
                          _pesquisaController.text = '';
                          //
                          ctl.limparListaUsuarioFiltrado();
                          //
                        },
                      )
                    : null,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(25), borderSide: BorderSide.none),
              ),
              //onChanged: (value){}//_filtrarChats,
            ),
          );
        },
      ),
    );
  }

  //
  //
  //
}
