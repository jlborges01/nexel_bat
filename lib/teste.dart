//
//
//
//
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:nexel/main.dart';
import 'package:nexel/screens/screen_login/methods/screen_login_validar_login.dart';
//import 'package:nexel/servico_text_translation/mostrar_bandeira_idioma_selecionado.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_comun.dart';

//
//
//
//
class Teste extends StatefulWidget {
  const Teste({super.key});

  @override
  State<Teste> createState() => _TesteState();
}

//
//
//
class _TesteState extends State<Teste> {
  //
  //
  var userController = TextEditingController(text: usuario.userLogin);
  final passwordController = TextEditingController(text: '1');

  //
  //
  @override
  void initState() {
    //
    super.initState();
  }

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

    if (MediaQuery.of(context).size.width > 750 && MediaQuery.of(context).size.height < 500 ) {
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
          appBar: appBarCustom(),
          backgroundColor: Colors.white,
          body: SingleChildScrollView(
            padding: EdgeInsets.only(left: 20.0, right: 20.0, top: 70.0),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 400),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,

                  children: [
                    //
                    // Row com as bandeiras de idiomas
                    //BandeiraIdiomas(),

                    // espaçamento
                    SizedBox(height: 50),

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
        //BandeiraIdiomas(),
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
                validarLogin(context, userController.text.trim(), passwordController.text.trim());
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
