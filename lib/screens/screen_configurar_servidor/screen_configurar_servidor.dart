//
//
//
// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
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
    return Scaffold(
      backgroundColor: Globais.corBackgroundScaffold,
      body: Center(
        child: Container(
          decoration: boxDecorationBordaSombra(),
          padding: EdgeInsets.only(left: 20.0, right:  20.0, top: 0.0, bottom: 10.0),
          width: MediaQuery.of(context).size.width < 880 ? ( MediaQuery.of(context).size.width * 0.9 ) : ( MediaQuery.of(context).size.width * 0.4 ),
          height: 400,
          child: listaCamposConfiguracao(),
        ),
      ),
    );
  }

  //
  //
  //
  Widget listaCamposConfiguracao() {
    return ListView(
      children: [
        //
        //BandeiraIdiomas(),

        //
        Image.asset('lib/assets/logo_nexel.png', height: 80),

        //
        SizedBox(height: 10),

        //
        Center(child: TextoSimples(texto: 'Server configuration', tamanho: 20, bold: true)),

        //
        SizedBox(height: 20),

        //
        Text(
          'Enter the server IP',
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 16),
        ),

        //
        SizedBox(height: 20),

        //
        EntradaDadosSimples(
          controllerServidor: controllerEnderecoServidor,
          textoHint: 'ex.: 10.112.123.101',
          corPreenchimento: Colors.white,
          iconeSufixo: Icon(Icons.add_business_sharp),
        ),

        //
        SizedBox(height: 20),

        //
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
            foregroundColor: WidgetStateProperty.all(const Color.fromARGB(255, 255, 255, 255)),
          ),
        ),
      ],
    );
  }
}
