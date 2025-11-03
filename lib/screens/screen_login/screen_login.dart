//
//
//
//
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:get/get.dart';
import 'package:nexel/main.dart';
import 'package:nexel/screens/screen_login/methods/screen_login_validar_login.dart';
import 'package:nexel/servico_background/servicos_recebe_falha_token.dart';
import 'package:nexel/servico_background/servicos_tela_sinal_aberta.dart';
import 'package:nexel/servico_text_translation/mostrar_bandeira_idioma_selecionado.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_comun.dart';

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
        statusBarColor: Colors.black, // Mantém a barra transparente
        statusBarIconBrightness: Brightness.dark, // Ícones claros (brancos)
      ),
    );

    mostrarTelaHorizontal =
        (MediaQuery.of(context).size.width > 750 && MediaQuery.of(context).size.height < 500);

    if (mostrarTelaHorizontal) {
      return PopScope(
        canPop: false,
        child: Scaffold(
          appBar: appBarCustom(),
          backgroundColor:  Colors.white,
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
          backgroundColor: Globais.corBackgroundScaffold,
          body: Center(
            child: Card(
              elevation: 5,
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: SizedBox(
                  width: 350,
                  height: 500,
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                            
                      children: [
                        //
                        // Row com as bandeiras de idiomas
                        Row(mainAxisAlignment: MainAxisAlignment.end, children: [BandeiraIdiomas()]),
                            
                        // espaçamento
                        SizedBox(height: 50),
                            
                        //
                        logoTitulo(),
                            
                        //
                        SizedBox(height: 32),
                        //
                        // input user
                        entradaDados(),
                        //
                      ],
                    ),
                  ),
                ),
              ),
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
            ElevatedButton(
              onPressed: () {
                validarLogin(
                  context,
                  userController.text.trim(),
                  passwordController.text.trim(), //
                );
              },
              style: ButtonStyle(
                shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                  RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
                ),
                backgroundColor: WidgetStateProperty.all(Globais.corAppBar),
                foregroundColor: WidgetStateProperty.all(const Color.fromARGB(255, 255, 255, 255)),
              ),
              child: Text('t_008'.tr, style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }
}
