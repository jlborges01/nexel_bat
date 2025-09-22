//
//
//
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:get/get.dart';
import 'package:nexel/main.dart';
import 'package:nexel/preferences/preferences_salvar_usuario.dart';
import 'package:nexel/screens/screen_home/controller/screen_home_buscar_menu.dart';
import 'package:nexel/screens/screen_home/controller/screen_home_logout.dart';
import 'package:nexel/screens/screen_home/controller/screen_home_update_profile.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/bandeira_idiomas.dart';
import 'package:nexel/widget_comum/widget_comun.dart';
import 'package:responsive_grid_list/responsive_grid_list.dart';

//import '../../services/servicos_buscar_lista_mensagens_chat.dart';

//
//
//
List<String> listaMenuUsuario = [];
List<Map<String, dynamic>> menuOptions = [];
double largura = 0.0;
double containerSizelargura = 200;
double containerSizeAltura = 120;
double containerSizeMinwidth = 120;
double gridMenuLeftPadding = 10;
double gridMenuRightPadding = 10;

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
  String versaoAtual = '1.0.0';

  //
  //
  @override
  void initState() {
    super.initState();

    profilePicture = base64Decode(usuario.profile.toString());

    // grava os dados do usuario em preferences
    gravarPreferenceUsuario();

    //
    buscaListaMenuUsuario();

    //
    //iniciarServico();
  }

  //
  //
  //
  void iniciarServico() async {
    //
    final service = FlutterBackgroundService();
    service.startService();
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
    final scaffoldKey = GlobalKey<ScaffoldState>();
    largura = MediaQuery.of(context).size.width;

    if (largura > 750) {
      setState(() {
        containerSizelargura = 320;
        containerSizeAltura = 120;
        containerSizeMinwidth = 220;
        gridMenuLeftPadding = 40;
        gridMenuRightPadding = 40;
      });
    } else {
      setState(() {
        containerSizelargura = 200;
        containerSizeAltura = 120;
        containerSizeMinwidth = 120;
        gridMenuLeftPadding = 10;
        gridMenuRightPadding = 10;
      });
    }

    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: Colors.white,
        drawer: _buildDrawer(),
        key: scaffoldKey,
        body: Column(
          children: [
            Container(
              color: const Color(0xFF0062C3),
              height: 140,
              width: double.infinity,
              child: Padding(
                padding: EdgeInsets.only(left: 10.0, right: 10.0, top: 25.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            print('chamou drawer');
                            scaffoldKey.currentState?.openDrawer();
                          },
                          child: CircleAvatar(
                            radius: 16,
                            backgroundImage: profilePicture != null
                                ? MemoryImage(profilePicture!)
                                : const AssetImage(
                                        'lib/assets/user_default.png',
                                      )
                                      as ImageProvider,
                          ),
                        ),
                        Expanded(child: SizedBox(width: 12)),
                        IconButton(
                          icon: Icon(Icons.call),
                          color: Colors.white,
                          onPressed: () {},
                        ),
                        IconButton(
                          icon: Icon(Icons.notifications),
                          color: Colors.white,
                          onPressed: () {},
                          tooltip: 'Ajuda',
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
            Expanded(
              child: ResponsiveGridList(
                minItemWidth: containerSizeMinwidth,
                children:
                    List.generate(
                      menuOptions.length,
                      (index) => index + 1,
                    ).map((i) {
                      return InkWell(
                        onTap: () {
                          print(
                            'clicoum em abrir chamado: [${menuOptions[i - 1]['screen']}]',
                          );

                          if (menuOptions[i - 1]['screen'] ==
                              'ScreenConfiguracaoUsuario') {
                            Get.toNamed('/usuarios');
                          }

                          if (menuOptions[i - 1]['screen'] ==
                              'ChatListScreenBAT') {
                            Globais.procurarNovasMensagens = false;

                            Get.toNamed('/listachat');
                          }

                          if (menuOptions[i - 1]['screen'] ==
                              'ScreenAberturaChamado') {
                            Globais.procurarNovasMensagens = false;

                            Get.toNamed('/aberturachamado');
                          }
                        },
                        child: Container(
                          margin: const EdgeInsets.symmetric(
                            vertical: 8,
                            horizontal: 8,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            color: menuOptions[i - 1]['color'],
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.black26,
                                spreadRadius: 1,
                                blurRadius: 5,
                                offset: Offset(5, 5),
                              ),
                            ],
                          ),
                          width: containerSizelargura,
                          height: containerSizeAltura,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                menuOptions[i - 1]['icon'],
                                color: Colors.white,
                                size: 40,
                              ),
                              SizedBox(height: 10),
                              TextoSimples(
                                texto: menuOptions[i - 1]['title'],
                                tamanho: 16,
                                cor: Colors.white,
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            accountName: Text(usuario.nomeUsuario ?? ''),
            accountEmail: Text(''),
            currentAccountPicture: GestureDetector(
              onTap: () {
                updateProfilePicture();
                setState(() {
                  profilePicture = base64Decode(usuario.profile.toString());
                });
              }, //_updateProfilePicture,
              child: CircleAvatar(
                backgroundImage: profilePicture != null
                    ? MemoryImage(profilePicture!)
                    : AssetImage('assets/user_default.png') as ImageProvider,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 20.0),
            child: Row(
              children: [
                TextoSimples(texto: '${usuario.codFabrica}', tamanho: 14),
                SizedBox(width: 6),
                TextoSimples(texto: '-', tamanho: 14),
                SizedBox(width: 6),
                TextoSimples(texto: '${usuario.desFabrica}', tamanho: 14),
              ],
            ),
          ),
          Divider(thickness: 1),
          Expanded(
            child: ListView(
              children: [
                ListTile(
                  leading: Icon(Icons.home),
                  title: Text("Início"),
                  onTap: () => Get.back(),
                ),
                ListTile(
                  leading: Icon(Icons.settings),
                  title: Text("Configurar conexão"),
                  onTap: () {
                    Get.back();
                    //_confirmarRemoverConexao();
                  },
                ),
                ListTile(
                  leading: Icon(Icons.exit_to_app),
                  title: Text("Logout"),
                  onTap: () {
                    Get.back();
                    logout();
                  },
                ),
              ],
            ),
          ),
          Divider(height: 1),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              'Versão: $versaoAtual',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }
}
