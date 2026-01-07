//
//
//
//
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

//import 'package:flutter/services.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:get/get.dart';
import 'package:nexel/main.dart';
import 'package:nexel/screens/screen_login/methods/screen_login_validar_login.dart';
import 'package:nexel/servico_background/servicos_recebe_falha_token.dart';
import 'package:nexel/servico_background/servicos_tela_sinal_aberta.dart';
import 'package:nexel/servico_text_translation/mostrar_bandeira_idioma_selecionado.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_custom_elevated_button.dart';
import 'package:nexel/widget_comum/widget_entrada_dados_password.dart';
import 'package:nexel/widget_comum/widget_entrada_dados_simples.dart';
import 'package:nexel/widget_comum/widget_texto_simples.dart';

//
//
//
//
class ScreenLogin extends StatefulWidget {
  const ScreenLogin({super.key});

  @override
  State<ScreenLogin> createState() => _ScreenLoginState();
}

//
//
//
class _ScreenLoginState extends State<ScreenLogin> {
  //
  //
  var userController = TextEditingController(text: usuario.userLogin);
  final passwordController = TextEditingController(text: '1');
  bool mostrarTelaHorizontal = false;

  //
  //
  @override
  void initState() {
    //
    super.initState();

    // busca text translation idioma selecionado até o momento
    //buscarListaTextTranslation();

    //
    FlutterBackgroundService().invoke('usuario', {
      'ipServidor': '',
      'nomeDevice': '',
      'ipDevice': '',
      'codRecordUser': '',
      'token': '',
    }); //

    userController.text = usuario.userLogin.toString();

    //enviar sinal de tela aberta
    enviarSinalTelaAberta();

    // recebe do serviço background falha de token para redirecionar
    recebeFalhaToken();
  }

  //
  //
  @override
  //
  //
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent, // Mantém a barra transparente
        statusBarIconBrightness: Brightness.light, // Ícones claros (brancos)
      ),
    );

    mostrarTelaHorizontal =
        (MediaQuery.of(context).size.width > 750 && MediaQuery.of(context).size.height < 500);

    if (mostrarTelaHorizontal) {
      return PopScope(
        canPop: false,
        child: Scaffold(
          appBar: appBarCustom(),
          backgroundColor: Colors.white,
          body: Row(
            children: [
              SizedBox(
                width: 350,
                child: SingleChildScrollView(
                  child: logoTitulo(), //
                ),
              ),
              Padding(
                padding: EdgeInsets.only(right: 50.0),
                child: entradaDados(), //
              ),
            ],
          ),
        ),
      );
    } else {
      return PopScope(
        canPop: false,
        child: Scaffold(
          backgroundColor: Globais.corAppBar,
          body: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Globais.corAppBar, Colors.white, Globais.corAppBar],
                stops: [
                  0.0,
                  0.7, // até 80% branco
                  1.0, // últimos 20% azul
                ],
              ),
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 60.0, bottom: 20.0),
                  child: Center(
                    child: Image.asset('lib/assets/logo-bat-branco.png', height: 80),
                  ),
                ),
                TextoSimples(
                  texto: 'Login Nexel',
                  tamanho: MediaQuery.of(context).size.width < 400 ? 30 : 50,
                  cor: Colors.white,
                ),
                Expanded(
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.only(top: 10, left: 20.0, right: 20.0),
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: EdgeInsets.only(
                          left: MediaQuery.of(context).size.width <= 400 ? 10 : 200,
                          right: MediaQuery.of(context).size.width <= 400 ? 10 : 200,
                          top: 20.0,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [BandeiraIdiomas()],
                            ),
                            SizedBox(height: 30),
                            //
                            // label user
                            Padding(
                              padding: const EdgeInsets.only(left: 10.0),
                              child: TextoSimples(texto: 't_001'.tr, tamanho: 12),
                            ),
                            //
                            // input user
                            EntradaDadosSimples(
                              controllerServidor: userController,
                              iconeSufixo: Icon(Icons.person),
                            ),
                            SizedBox(height: 30),
                            //
                            // label password
                            Padding(
                              padding: const EdgeInsets.only(left: 10.0),
                              child: TextoSimples(texto: 't_002'.tr, tamanho: 12),
                            ),
                            //
                            // input password
                            EntradaDadosPassword(controllerPassword: passwordController),
                            SizedBox(height: 30),
                            //
                            //
                            // botão esqueci a senha
                            /*
                            Center(
                              child: TextButton(
                                style: TextButton.styleFrom(foregroundColor: Color(0xFF0062C3)),
                                onPressed: () {},
                                child: TextoSimples(
                                  texto: 't_003'.tr,
                                  tamanho: 12,
                                ), // senha // esqueci a senha
                              ),
                            ),
                            */
                            // Botão Entrar
                            customElevatedButton(
                              funcao: () {
                                validarLogin(
                                  context,
                                  userController.text.trim(),
                                  passwordController.text.trim(), //
                                );
                              },
                              texto: 't_008'.tr,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }
  }

  //
  //
  //
  //
  Widget logoTitulo() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // logo do sistema
        Image.asset('lib/assets/logo_nexel.png', height: 70),
        //
        SizedBox(height: 16),
        //
        Center(
          child: Text('t_004'.tr, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        ),
        //
        if (mostrarTelaHorizontal) SizedBox(height: 20),
        if (mostrarTelaHorizontal) BandeiraIdiomas(),
      ],
    );
  }

  //
  //
  //
  //
  AppBar appBarCustom() {
    return AppBar(
      backgroundColor: Globais.corAppBar,
      title: TextoSimples(texto: 'Nexel - Login', cor: Colors.white, tamanho: 16),
      automaticallyImplyLeading: false,
    );
  }

  //
  //
  //
  //
  Widget entradaDados() {
    return SingleChildScrollView(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 350),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,

          children: [
            //
            SizedBox(height: 20),

            // input user
            EntradaDadosSimples(
              controllerServidor: userController,
              iconeSufixo: Icon(Icons.person),
              labelText: 't_001'.tr,
            ),

            //
            SizedBox(height: 16),

            // input senha
            EntradaDadosPassword(
              controllerPassword: passwordController,
              labelTextParameter: 't_002'.tr,
            ),

            //
            SizedBox(height: 5),

            // botão esqueci a senha
            Center(
              child: TextButton(
                style: TextButton.styleFrom(foregroundColor: Color(0xFF0062C3)),
                onPressed: () {},
                child: TextoSimples(texto: 't_003'.tr, tamanho: 12), // senha // esqueci a senha
              ),
            ),

            // Botão Entrar
            customElevatedButton(
              funcao: () {
                validarLogin(
                  context,
                  userController.text.trim(),
                  passwordController.text.trim(), //
                );
              },
              texto: 't_008'.tr,
            ),
          ],
        ),
      ),
    );
  }
}
