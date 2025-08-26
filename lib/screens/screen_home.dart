//
//
//
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:get/get_utils/src/extensions/export.dart';
import 'package:nexel/main.dart';
import 'package:nexel/preferences/preferences.dart';
import 'package:nexel/widget_comum/bandeira_idiomas.dart';
import 'package:nexel/widget_comum/widget_comun.dart';

//
//
//
class ScreenHome extends StatefulWidget {
  const ScreenHome({super.key});

  @override
  State<ScreenHome> createState() => _ScreenHomeState();
}

//
//
//
class _ScreenHomeState extends State<ScreenHome> {
  //
  //
  //

  Uint8List? profilePicture;

  //
  //
  @override
  void initState() {
    super.initState();

    profilePicture = base64Decode(usuario.profile.toString());

    // grava os dados do usuario em preferences
    gravarPreferenceUsuario();

    //
    iniciarServico();
  }

  //
  //
  //
  void iniciarServico() async {
    //

    print('vai executar service.StartService() ');

    final service = FlutterBackgroundService();

    service.startService();

    //await Future.delayed(Duration(seconds: 3));

    service.invoke('usuario', usuario.toJson());
    //
  }

  //
  //
  //
  @override
  Widget build(BuildContext context) {
    //
    String olaNomeUsuario = 't_094'.tr;
    olaNomeUsuario = '$olaNomeUsuario ${usuario.nomeUsuario}';

    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: CustomScrollView(
          slivers: [
            SliverAppBar(
              pinned: true,
              stretch: true,
              elevation: 0,
              toolbarHeight: 120,
              expandedHeight: 120,
              automaticallyImplyLeading: false,
              backgroundColor: const Color(0xFF0062C3), // Roxo Nubank
              titleSpacing: 16,
              title: SizedBox(
                height: 130,
                width: double.infinity,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 16,
                          backgroundImage: profilePicture != null
                              ? MemoryImage(profilePicture!)
                              : const AssetImage('lib/assets/user_default.png')
                                    as ImageProvider,
                        ),
                        Expanded(child: SizedBox(width: 12)),
                        IconButton(
                          icon: Icon(Icons.call),
                          color: Colors.white,
                          onPressed: () {},
                        ),
                        IconButton(
                          icon: const Icon(Icons.message),
                          color: Colors.white,
                          onPressed: () {},
                          tooltip: 'Ajuda',
                        ),
                        SizedBox(width: 10),
                        BandeiraIdiomas(),
                      ],
                    ),
                    Row(
                      children: [
                        TextoSimples(
                          texto: olaNomeUsuario,
                          tamanho: 15,
                          cor: Colors.white,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
