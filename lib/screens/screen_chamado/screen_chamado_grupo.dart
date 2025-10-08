//
//
//
//
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/screens/screen_chamado/controller/controller_chamado_grupo.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_comun.dart';

//
//
//
class ScreenChamadoGrupo extends StatefulWidget {
  const ScreenChamadoGrupo({super.key});

  @override
  State<ScreenChamadoGrupo> createState() => _ScreenChamadoGrupoState();
}

//
//
//
class _ScreenChamadoGrupoState extends State<ScreenChamadoGrupo> {
  //
  //
  //
  @override
  void initState() {
    super.initState();
    Globais.codRecordGrupoChamado = '';
  }

  //
  //
  //
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ControllerChamadoGrupo>(
      init: ControllerChamadoGrupo(),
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
                    listaGrupo(),
                    //
                  ],
                  //
                ),
                //
              ),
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
            child: TextoSimples(
              texto: 't_110'.tr,
              tamanho: 16,
              cor: Colors.red,
            ),
          ),
          SizedBox(height: 15),
        ],
      ),
    );
  }

  //
  //
  //
  Widget listaGrupo() {
    return GetBuilder<ControllerChamadoGrupo>(
      builder: (ctl) => ListView.builder(
        shrinkWrap: true, // ← diz para ocupar só o espaço necessário
        physics: NeverScrollableScrollPhysics(),
        itemCount: ctl.listaGruposChamadoFiltrada.length,
        itemBuilder: (context, index) {
          return Center(
            child: ListTile(
              onTap: () {
                Globais.codRecordGrupoChamado = ctl
                    .listaGruposChamadoFiltrada[index]
                    .codRecordSolucionadores
                    .toString();
                Globais.codRecordUserChamado = '';
                Get.back();
              },
              //
              leading: _buildAvatar(),
              //
              title: TextoSimples(
                texto: ctl.listaGruposChamadoFiltrada[index].desSolucionadores
                    .toString(),
                tamanho: 16,
              ),
            ),
          );
        },
        //
      ),
    );
  }

  //
  //
  //
  Widget _buildAvatar() {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: Color.fromRGBO(240, 240, 240, 1), // Cor da borda
          width: 1, // Largura da borda
        ),
      ),
      child: CircleAvatar(
        backgroundColor: Colors.white,
        child: Icon(Icons.group),
      ),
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
  Widget barraPesquisa() {
    return GetBuilder<ControllerChamadoGrupo>(
      builder: (ctl) => Padding(
        padding: const EdgeInsets.only(left: 10.0, right: 10.0, top: 10.0),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: TextField(
            controller: ctl.searchController,
            decoration: InputDecoration(
              hintText: 't_078'.tr,
              fillColor: const Color.fromRGBO(245, 245, 245, 1),
              filled: true,
              //
              prefixIcon: IconButton(
                onPressed: () => ctl.atualizarPesquisaGrupo(),
                icon: Icon(Icons.search),
              ),
              //
              suffixIcon: ctl.searchController.text.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () => ctl.limparPesquisaGrupo(),
                    )
                  : null,
              //
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(25),
                borderSide: BorderSide.none,
              ),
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
      title: TextoSimples(texto: 't_077'.tr, tamanho: 13, cor: Colors.white),
      backgroundColor: const Color(0xFF0062C3),
      iconTheme: IconThemeData(color: Colors.white),
    );
  }

  //
  //
}
