//
//
//
// ignore_for_file: use_build_context_synchronously
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_boxdecoration_borda_sombra.dart';
import 'package:nexel/screens/screen_configurar_servidor/methods/screen_servidor_methods.dart';
import 'package:nexel/widget_comum/widget_entrada_dados_simples.dart';
import 'package:nexel/widget_comum/widget_texto_simples.dart';

//
//
//
class ScreenConfigurarServidor extends StatefulWidget {
  const ScreenConfigurarServidor({super.key});

  @override
  State<ScreenConfigurarServidor> createState() => _ScreenConfigurarServidorState();
}

//
//
//
class _ScreenConfigurarServidorState extends State<ScreenConfigurarServidor> {
  //
  //
  //final TextEditingController controllerEnderecoServidor = TextEditingController(text: 'AZCRPBRNEVLA23');
  final TextEditingController controllerEnderecoServidor = TextEditingController(
    text: '10.42.34.186', // default ip do servidor
  );

  //
  //
  @override
  void initState() {
    super.initState();
  }

  //
  //
  @override
  void dispose() {
    super.dispose();
  }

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

    return Scaffold(backgroundColor: Globais.corAppBar, body: listaCamposConfiguracao());
  }

  //
  //
  //
  Widget listaCamposConfiguracao() {
    return Container(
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
          //
          //BandeiraIdiomas(),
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
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.only(top: 10, left: 20.0, right: 20.0),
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
                        controllerServidor: controllerEnderecoServidor,
                        iconeSufixo: Icon(Icons.dns_outlined),
                      ),
                      // Botão Entrar
                      SizedBox(height: 30),
                      ElevatedButton.icon(
                        onPressed: () {
                          salvarConfiguracao(context, controllerEnderecoServidor.text.trim());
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
          ),
        ],
      ),
    );
  }
}
