


//
//
//
//-----------------------------
// Importações
//-----------------------------
import 'package:flutter/material.dart';
import 'package:nexel/screens/screen_configuracao_usuario/controller/controller_lista_usuario.dart';
import 'package:get/get.dart';
import 'package:nexel/utils/variaveis_globais.dart';



//
//
//-----------------------------
Widget barraPesquisa() {
  return GetBuilder<ControllerCadastroUsuario>(
    builder: (ctl) => Padding(
      padding: const EdgeInsets.only(left: 10.0, right: 10.0, top: 10.0),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 800),
        child: TextField(
          controller: ctl.searchController,
          decoration: InputDecoration(
            hintText: 't_057'.tr,
            fillColor: Colors.white,
            filled: true,
            //
            prefixIcon: IconButton(
              onPressed: () => ctl.pesquisarUsuarioNaLista(),
              icon: Icon(Icons.search),
            ),
            //
            suffixIcon: ctl.searchController.text.isNotEmpty
                ? IconButton(icon: const Icon(Icons.clear), onPressed: () => ctl.limparPesquisa())
                : null,
            //
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
              borderSide: BorderSide.none,
            ),
            //
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
              borderSide: BorderSide(
                color: Globais.corAppBar, // borda branca ao focar
                width: 1.5,
              ),
            ),
            focusColor: Colors.white,
          ),
        ),
      ),
    ),
  );
}
