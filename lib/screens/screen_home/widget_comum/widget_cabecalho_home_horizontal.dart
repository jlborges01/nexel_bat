//
//
//
//---------------------------------------
import 'package:flutter/material.dart';
import 'package:nexel/main.dart';
import 'package:get/get.dart';
import 'package:nexel/screens/screen_home/controller/controller_home.dart';
import 'package:nexel/servico_text_translation/mostrar_bandeira_idioma_selecionado.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_texto_simples.dart';

//
//
//
//---------------------------------------
Widget cabecalhoHomeHorizontal() {
  //
  String olaNomeUsuario = 't_094'.tr;
  olaNomeUsuario = '$olaNomeUsuario ${usuario.nomeUsuario}';
  //
  return Container(
    height: 120,
    width: double.infinity,
    padding: EdgeInsets.only(left: 20.0, right: 20.0),
    decoration: BoxDecoration(
      color: Globais.corAppBar,
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.2), // cor e opacidade da sombra
          offset: const Offset(0, 4), // deslocamento: 0 no eixo X, 4 no eixo Y (sombra pra baixo)
          blurRadius: 3, // suaviza a sombra
          spreadRadius: 0, // controla o quanto a sombra se espalha
        ),
      ],
    ),
    child: Padding(
      padding: EdgeInsets.only(left: 60.0, right: 50.0, top: 25.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // profile picture
              Builder(
                builder: (ctx) {
                  return GestureDetector(
                    onTap: () {
                      Scaffold.of(ctx).openDrawer();
                    },
                    child: CircleAvatar(
                      radius: 20,
                      backgroundImage: Get.find<ControllerHome>().profilePicture != null
                          ? MemoryImage(Get.find<ControllerHome>().profilePicture!)
                          : const AssetImage('lib/assets/user_default.png') as ImageProvider,
                    ),
                  );
                },
              ),
              SizedBox(width: 12),
              TextoSimples(texto: olaNomeUsuario, tamanho: 15, cor: Globais.corAppBar),
              Expanded(child: SizedBox(width: 12)),
              IconButton(
                icon: Icon(Icons.call),
                color: Colors.white,
                onPressed: () {
                  Get.toNamed('/aberturachamado');
                },
              ),
              IconButton(

                icon: Icon(Icons.notifications),
                color: Colors.white,
                onPressed: () {
                  Get.toNamed('/listanotificacao');
                },
              ),
              IconButton(
                icon: const Icon(Icons.message),
                color: Colors.white,
                onPressed: () => Get.toNamed('/listachat'),
              ),
              SizedBox(width: 10),
              //
              BandeiraIdiomas(),
              //
            ],
          ),
          Row(
            children: [
              TextoSimples(
                texto: olaNomeUsuario,
                tamanho: 15,
                cor: Colors.white, //
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
