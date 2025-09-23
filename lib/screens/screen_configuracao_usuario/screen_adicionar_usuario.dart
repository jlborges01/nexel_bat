//
//
//
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/widget_comum/widget_comun.dart';
import 'package:nexel/screens/screen_configuracao_usuario/methods/screen_usuarios_methods.dart';

//
//
//
final TextEditingController loginController = TextEditingController();
final TextEditingController nomeController = TextEditingController();
final TextEditingController emailController = TextEditingController();
final TextEditingController senhaController = TextEditingController();

bool usuarioAtivoCadastrar = false;

//
//
//
class ScreenAdicionarUsuario extends StatefulWidget {
  const ScreenAdicionarUsuario({super.key});

  @override
  State<ScreenAdicionarUsuario> createState() => _ScreenAdicionarUsuarioState();
}

class _ScreenAdicionarUsuarioState extends State<ScreenAdicionarUsuario> {
  //
  //
  //

  //
  //
  //
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: appBar(),
      body: Padding(
        padding: const EdgeInsets.only(left: 15.0, right: 15.0, top: 30.0),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: ListView(
              children: [
                SizedBox(height: 10),
                //
                EntradaDadosSimples(
                  controllerServidor: loginController,
                  labelText: 't_001'.tr,
                ),
                //
                SizedBox(height: 20),
                //
                EntradaDadosSimples(
                  controllerServidor: nomeController,
                  labelText: 't_061'.tr,
                ),
                //
                SizedBox(height: 20),
                //
                EntradaDadosSimples(
                  controllerServidor: emailController,
                  labelText: 't_051'.tr,
                ),
                //
                SizedBox(height: 20),
                //
                EntradaDadosPassword(
                  controllerPassword: senhaController,
                  labelTextParameter: 't_002'.tr,
                ),
                //
                SizedBox(height: 20),
                //
                Row(
                  children: [
                    SizedBox(
                      width: 100,
                      child: TextoSimples(texto: 't_052'.tr, tamanho: 14),
                    ),
                    Checkbox(
                      value: usuarioAtivoCadastrar,
                      onChanged: (bool? novoValor) {
                        setState(() {
                          usuarioAtivoCadastrar = novoValor ?? false;
                        });
                      },
                    ),
                  ],
                ),
                //
                SizedBox(height: 20),
                // Botão Entrar
                ElevatedButton(
                  onPressed: () => cadastrarUsuario(context),
                  style: ButtonStyle(
                    shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                    backgroundColor: WidgetStateProperty.all(
                      const Color(0xFF0062C3),
                    ),
                    foregroundColor: WidgetStateProperty.all(
                      const Color.fromARGB(255, 255, 255, 255),
                    ),
                  ),
                  child: Text('t_008'.tr, style: TextStyle(fontSize: 16)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  //
  //
  //
  AppBar appBar() {
    return AppBar(
      backgroundColor: const Color(0xFF0062C3),
      title: TextoSimples(texto: 't_006'.tr, tamanho: 18, cor: Colors.white),
      iconTheme: IconThemeData(color: Colors.white),
    );
  }

  //
  //
}
