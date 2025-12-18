//
//
//
//
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nexel/screens/screen_login/methods/screen_login_validar_login.dart';
import 'package:nexel/servico_text_translation/mostrar_bandeira_idioma_selecionado.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_custom_elevated_button.dart';
import 'package:nexel/widget_comum/widget_entrada_dados_password.dart';
import 'package:nexel/widget_comum/widget_entrada_dados_simples.dart';
import 'package:nexel/widget_comum/widget_texto_simples.dart';
import 'package:get/get.dart';

//
//
class Teste extends StatelessWidget {
  const Teste({super.key});

  @override
  Widget build(BuildContext context) {
    var userController = TextEditingController(text: 'usuario2');
    final passwordController = TextEditingController(text: '1');

    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent, // Mantém a barra transparente
        statusBarIconBrightness: Brightness.light, // Ícones claros (brancos)
      ),
    );

    print('tamanho da tela = ${MediaQuery.of(context).size.width} x ${MediaQuery.of(context).size
        .height}');

    return Scaffold(
      backgroundColor: Globais.corAppBar,
      body: Column(
        children: [
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.25,
            child: Padding(
              padding: const EdgeInsets.only(top: 15.0),
              child: Center(
                child: TextoSimples(texto: 'Login Nexel', tamanho: MediaQuery.of(context).size
                    .width < 400 ? 30 : 50, cor: Colors.white),
              ),
            ),
          ),
          Expanded(
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.only(top: 10, left: 20.0, right: 20.0),
              decoration: BoxDecoration(
                color: Globais.corBackgroundScaffold,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(50),
                  //topRight: Radius.circular(50),
                ),
              ),
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.only(left: MediaQuery.of(context).size.width <= 400 ? 10 :
                  200 ,  right: MediaQuery.of(context).size.width <= 400 ? 10 :
                  200, top: 20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(mainAxisAlignment: MainAxisAlignment.end, children: [BandeiraIdiomas()]),
                      SizedBox(height: 30),
                      Padding(
                        padding: const EdgeInsets.only(left: 10.0),
                        child: TextoSimples(texto: 't_001'.tr, tamanho: 12),
                      ),
                      EntradaDadosSimples(
                        controllerServidor: userController,
                        iconeSufixo: Icon(Icons.person),
                      ),
                      SizedBox(height: 30),
                      Padding(
                        padding: const EdgeInsets.only(left: 10.0),
                        child: TextoSimples(texto: 't_002'.tr, tamanho: 12),
                      ),
                      EntradaDadosPassword(controllerPassword: passwordController),
                      SizedBox(height: 20),
                      // botão esqueci a senha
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
    );
  }
}
