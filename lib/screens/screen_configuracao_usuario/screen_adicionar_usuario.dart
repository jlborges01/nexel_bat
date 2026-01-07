//
//
//-----------------------------------------------------------
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/screens/screen_configuracao_usuario/controller/controller_lista_usuario.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_boxdecoration_borda_sombra.dart';
import 'package:nexel/widget_comum/widget_custom_elevated_button.dart';
import 'package:nexel/widget_comum/widget_entrada_dados_password.dart';
import 'package:nexel/widget_comum/widget_entrada_dados_simples.dart';
import 'package:nexel/widget_comum/widget_texto_simples.dart';

//
//
//-----------------------------------------------------------
class ScreenAdicionarUsuario extends StatefulWidget {
  const ScreenAdicionarUsuario({super.key});

  @override
  State<ScreenAdicionarUsuario> createState() => _ScreenAdicionarUsuarioState();
}

//
//
//-----------------------------------------------------------
class _ScreenAdicionarUsuarioState extends State<ScreenAdicionarUsuario> {
  //
  //
  //
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ControllerCadastroUsuario>(
      builder: (ctl) => Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          children: [
            appBarPersonalizado(context),
            Expanded(
              child: Container(
                margin: const EdgeInsets.only(left: 25.0, right: 25.0, top: 50.0),
                padding: const EdgeInsets.all(25.0),
                width: MediaQuery.of(context).size.width < 880
                    ? MediaQuery.of(context).size.width * 0.8
                    : MediaQuery.of(context).size.width * 0.5,
                height: 500,
                decoration: boxDecorationBordaSombra(),
                child: ListView(
                  children: [
                    //
                    EntradaDadosSimples(
                      controllerServidor: ctl.loginController,
                      labelText: 't_001'.tr,
                    ),
                    //
                    SizedBox(height: 20),
                    //
                    EntradaDadosSimples(
                      controllerServidor: ctl.nomeController,
                      labelText: 't_061'.tr,
                    ),
                    //
                    SizedBox(height: 20),
                    //
                    EntradaDadosSimples(
                      controllerServidor: ctl.emailController,
                      labelText: 't_051'.tr,
                    ),
                    //
                    SizedBox(height: 20),
                    //
                    EntradaDadosPassword(
                      controllerPassword: ctl.senhaController,
                      labelTextParameter: 't_002'.tr,
                    ),
                    //
                    SizedBox(height: 20),
                    //
                    Row(
                      children: [
                        SizedBox(width: 100, child: TextoSimples(texto: 't_052'.tr, tamanho: 14)),
                        Checkbox(
                          value: ctl.usuarioAtivoCadastrar,
                          onChanged: (bool? novoValor) {
                            ctl.usuarioAtivoCadastrar = novoValor ?? false;
                            ctl.update();
                          },
                        ),
                      ],
                    ),
                    //
                    SizedBox(height: 20),
                    // Botão Entrar
                    customElevatedButton(
                      funcao: () {
                        ctl.cadastrarUsuario(context);
                      },
                      texto: 't_008'.tr,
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

  //
  //
  //
  Widget appBarPersonalizado(BuildContext context) {
    return Container(
      height: 75,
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
        padding: EdgeInsets.only(top: 35.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(width: 15),
            IconButton(
              onPressed: () {
                Get.back();
              },
              icon: const Icon(Icons.arrow_back),
              color: Colors.white,
            ),
            SizedBox(width: 5),
            TextoSimples(
              texto: 't_006'.tr,
              tamanho: 18,
              cor: Colors.white, //
            ),
          ],
        ),
      ), //
    );
  }

  //
  //
}
