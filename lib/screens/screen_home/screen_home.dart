//
//
//
import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:get/get.dart';
import 'package:nexel/main.dart';
import 'package:nexel/preferences/preferences_salvar_usuario.dart';
import 'package:nexel/screens/screen_chamado/screen_lista_chamado.dart';
import 'package:nexel/screens/screen_home/methods/screen_home_logout.dart';
import 'package:nexel/screens/screen_home/methods/screen_home_update_profile.dart';
import 'package:nexel/servico_background/servicos_tela_sinal_aberta.dart';
import 'package:nexel/servico_text_translation/mostrar_bandeira_idioma_selecionado.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_comun.dart';
import 'package:responsive_grid_list/responsive_grid_list.dart';

//
//
//------------------------------------------
double largura = 0.0;
double containerSizelargura = 200;
double containerSizeAltura = 120;
double containerSizeMinwidth = 120;
double gridMenuLeftPadding = 10;
double gridMenuRightPadding = 10;
bool carregandoMenu = true;
bool deviceHorizontal = false;

//
//
//------------------------------------------
class ScreenHome extends StatefulWidget {
  const ScreenHome({super.key});

  @override
  State<ScreenHome> createState() => _ScreenHomeState();
}

//
//
//------------------------------------------
class _ScreenHomeState extends State<ScreenHome> {
  //
  //
  //

  Uint8List? profilePicture;
  String versaoAtual = '1.0.0';

  //
  //
  //---------------------------------------
  @override
  void initState() {
    super.initState();
    //
    inicializarVariaveis();
    //
    atualizaCodRecordServicoBackground();
    //
    //enviar sinal de tela aberta
    enviarSinalTelaAberta();
    //
  }

  //
  //
  //---------------------------------------
  void inicializarVariaveis() async {
    //
    profilePicture = base64Decode(usuario.profile.toString());

    // grava os dados do usuario em preferences
    await gravarPreferenceUsuario();

    //
    //await buscaListaMenuUsuario();

    //
    setState(() {
      carregandoMenu = false;
      Globais.menuOptions;
    });
    //
    //
  }

  //
  //
  //---------------------------------------
  void atualizaCodRecordServicoBackground() async {
    //
    FlutterBackgroundService().invoke('usuario', {
      'ipServidor': usuario.ipServidor,
      'nomeDevice': usuario.nomeDevice,
      'ipDevice': usuario.ipDevice,
      'codRecordUser': usuario.codRecord,
      'token': usuario.token,
    });
    //
  }

  //
  //
  //---------------------------------------
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent, // Mantém a barra transparente
        statusBarIconBrightness: Brightness.light, // Ícones claros (brancos)
      ),
    );

    //
    largura = MediaQuery.of(context).size.width;

    if (largura > 750) {
      setState(() {
        containerSizelargura = 320;
        containerSizeAltura = 120;
        containerSizeMinwidth = 220;
        gridMenuLeftPadding = 40;
        gridMenuRightPadding = 40;
        deviceHorizontal = true;
      });
    } else {
      setState(() {
        containerSizelargura = 200;
        containerSizeAltura = 120;
        containerSizeMinwidth = 120;
        gridMenuLeftPadding = 10;
        gridMenuRightPadding = 10;
        deviceHorizontal = false;
      });
    }

    deviceHorizontal = largura > 880 && alturaTela > 500;

    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: Globais.corBackgroundScaffold,
        drawer: _buildDrawer(),
        body: Column(
          children: [
            //
            deviceHorizontal ? cabecalhoHomeHorizontal() : cabecalhoHomeVertical(),
            //
            carregandoMenu ? circular() : gridMenu(),
            //
          ],
        ),
      ),
    );
  }

  //
  //
  //---------------------------------------
  Expanded circular() {
    return Expanded(
      child: Column(
        children: [
          SizedBox(height: 60),
          Center(child: CircularProgressIndicator()),
          SizedBox(height: 15),
          TextoSimples(texto: 't_095'.tr, tamanho: 16),
        ],
      ),
    );
  }

  //
  //
  //---------------------------------------
  Widget cabecalhoHomeVertical() {
    //
    String olaNomeUsuario = 't_094'.tr;
    olaNomeUsuario = '$olaNomeUsuario ${usuario.nomeUsuario}';
    //
    return Container(
      height: 140,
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
        padding: EdgeInsets.only(left: 10.0, right: 10.0, top: 25.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Builder(
                  builder: (ctx) {
                    return GestureDetector(
                      onTap: () {
                        Scaffold.of(ctx).openDrawer();
                      },
                      child: CircleAvatar(
                        radius: 20,
                        backgroundImage: profilePicture != null
                            ? MemoryImage(profilePicture!)
                            : const AssetImage('lib/assets/user_default.png') as ImageProvider,
                      ),
                    );
                  },
                ),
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
                        backgroundImage: profilePicture != null
                            ? MemoryImage(profilePicture!)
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
              children: [TextoSimples(texto: olaNomeUsuario, tamanho: 15, cor: Colors.white)],
            ),
          ],
        ),
      ),
    );
  }

  //
  //
  //---------------------------------------
  Widget gridMenu() {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.only(
          left: deviceHorizontal ? 60.0 : 10.0,
          right: deviceHorizontal ? 60.0 : 10.0,
        ),
        child: ResponsiveGridList(
          minItemWidth: containerSizeMinwidth,
          children: List.generate(Globais.menuOptions.length, (index) => index + 1).map((i) {
            return InkWell(
              onTap: () {
                Get.toNamed(Globais.menuOptions[i - 1]['screen']);
              },
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  color: Globais.menuOptions[i - 1]['color'],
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
                    Icon(Globais.menuOptions[i - 1]['icon'], color: Colors.white, size: 40),
                    SizedBox(height: 10),
                    TextoSimples(
                      texto: '${Globais.menuOptions[i - 1]['title']}'.tr,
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
    );
  }

  //
  //
  //---------------------------------------
  Widget _buildDrawer() {
    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            accountName: Text(usuario.nomeUsuario ?? ''),
            accountEmail: Text(''),
            currentAccountPicture: GestureDetector(
              onTap: () async {
                await updateProfilePicture();
                setState(() {
                  print('passou aqui após atualizar a figura');
                  profilePicture = base64Decode(usuario.profile.toString());
                });
              }, //_updateProfilePicture,
              child: CircleAvatar(
                backgroundImage: profilePicture != null
                    ? MemoryImage(profilePicture!)
                    : AssetImage('lib/assets/user_default.png') as ImageProvider,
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
                ListTile(leading: Icon(Icons.home), title: Text("Início"), onTap: () => Get.back()),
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
            child: Text('Versão: $versaoAtual', style: TextStyle(fontSize: 12, color: Colors.grey)),
          ),
        ],
      ),
    );
  }

  //
  //
}
