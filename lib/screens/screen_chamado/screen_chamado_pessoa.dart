//
//
//
import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/models/model_usuario.dart';
import 'package:nexel/screens/screen_chamado/controller/controller_chamado_pessoa.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_comun.dart';

//
//
//
class ScreenChamadoPessoa extends StatefulWidget {
  const ScreenChamadoPessoa({super.key});

  @override
  State<ScreenChamadoPessoa> createState() => _ScreenChamadoPessoaState();
}

//
//
//
class _ScreenChamadoPessoaState extends State<ScreenChamadoPessoa> {
  //
  //
  //
  @override
  void initState() {
    super.initState();
    Globais.codRecordUserChamado = '';
  }

  //
  //
  //
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ControllerChamadoPessoa>(
      init: ControllerChamadoPessoa(),
      builder: (ctl) => Scaffold(
        appBar: appBar(),
        backgroundColor: Colors.white,
        body: ctl.carregando
            ? circular()
            : ctl.erroLeitura
            ? mensagemErroLeitura()
            : ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 800),
                child: ListView(
                  children: [
                    //
                    //
                    barraPesquisa(),
                    //
                    //
                    SizedBox(height: 10),
                    //
                    //
                    listaPessoas(),
                    //
                  ],
                  //
                ),
                //
              ), //
      ),
    );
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

  //
  //
  //
  Widget listaPessoas() {
    return GetBuilder<ControllerChamadoPessoa>(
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
                Globais.codRecordGrupoChamado = '';
                Get.back();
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
      ), //
    );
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
  Widget barraPesquisa() {
    return GetBuilder<ControllerChamadoPessoa>(
      builder: (ctl) => Padding(
        padding: const EdgeInsets.only(left: 10.0, right: 10.0, top: 10.0),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: TextField(
            controller: ctl.searchController,
            decoration: InputDecoration(
              hintText: 't_057'.tr,
              fillColor: const Color.fromRGBO(245, 245, 245, 1),
              filled: true,
              //
              prefixIcon: IconButton(onPressed: () => ctl.pesquisarUsuarioNaLista(), icon: Icon(Icons.search)),
              //
              suffixIcon: ctl.searchController.text.isNotEmpty
                  ? IconButton(icon: const Icon(Icons.clear), onPressed: () => ctl.limparPesquisa())
                  : null,
              //
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(25), borderSide: BorderSide.none),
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
      title: TextoSimples(texto: 't_076'.tr, tamanho: 13, cor: Colors.white),
      backgroundColor: const Color(0xFF0062C3),
      iconTheme: IconThemeData(color: Colors.white),
    );
  }

  //
  //
}
