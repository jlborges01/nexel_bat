
//
//
//-----------------------------
import 'package:flutter/material.dart';
import 'package:nexel/screens/screen_chamado/controller/controller_chamado.dart';
import 'package:get/get.dart';


//
//
//-----------------------------
Widget barraPesquisa() {
  return GetBuilder<ControllerChamado>(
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
          ),
        ),
      ),
    ),
  );
}
