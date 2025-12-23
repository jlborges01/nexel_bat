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
    var userController = TextEditingController(text: '10.42.34.186');
    final passwordController = TextEditingController(text: '1');

    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent, // Mantém a barra transparente
        statusBarIconBrightness: Brightness.light, // Ícones claros (brancos)
      ),
    );

    print(
      'tamanho da tela = ${MediaQuery.of(context).size.width} x ${MediaQuery.of(context).size.height}',
    );

    return Scaffold(
      backgroundColor: Globais.corAppBar,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration:  BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Globais.corAppBar,
              Colors.white,
              Globais.corAppBar,
            ],
            stops: [
              0.0,
              0.7, // até 80% branco
              1.0, // últimos 20% azul
            ],
          ),
        ),
        child: Column(
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.25,
              child: Padding(
                padding: const EdgeInsets.only(top: 15.0),
                child: Center(
                  child: TextoSimples(
                    texto: 'Nexel Server',
                    tamanho: MediaQuery.of(context).size.width < 400 ? 30 : 50,
                    cor: Colors.white,
                  ),
                ),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.only(
                    left: MediaQuery.of(context).size.width <= 400 ? 10 : 200,
                    right: MediaQuery.of(context).size.width <= 400 ? 10 : 200,
                    top: 70.0,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 10.0),
                        child: TextoSimples(texto: 'IP or Hostname server', tamanho: 12),
                      ),
                      EntradaDadosSimples(
                        controllerServidor: userController,
                        iconeSufixo: Icon(Icons.dns_outlined),
                      ),
                      // Botão Entrar
                      SizedBox(height: 30),
                      ElevatedButton.icon(
                        onPressed: () {
                          print('teste');
                        },
                        icon: const Icon(Icons.save),
                        label: Text('Save configuration'),
                        style: ButtonStyle(
                          shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                            RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
                          ),
                          backgroundColor: WidgetStateProperty.all(const Color(0xFF0062C3)),
                          foregroundColor: WidgetStateProperty.all(
                            const Color.fromARGB(255, 255, 255, 255),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
